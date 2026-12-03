--[[
    Renewed-Banking · credit module
    Credit score, loans, debit + credit cards, ATM card sessions.

    Everything here runs on real-world time (os.time()).
    Config lives in config.lua → Config.credit / Config.loans / Config.cards.
]]

local CC, CL, CK = Config.credit, Config.loans, Config.cards
local DAY, HOUR = 86400, 3600
local floor, ceil, min, max = math.floor, math.ceil, math.min, math.max

local credit = {}        -- cid -> { score, history = {}, created }
local loans = {}         -- id  -> loan row
local cards = {}         -- number -> card row
local atmSession = {}    -- source -> { number, expires }
local pinFails = {}      -- number -> count

local function now() return os.time() end
local function bankName() return locale('bank_name') end
local function notify(src, msg, kind)
    if src then Notify(src, { title = bankName(), description = msg, type = kind or 'inform' }) end
end

local function clamp(v, a, b) return max(a, min(b, v)) end
local function money(n) return ('$%s'):format(tostring(floor(n)):reverse():gsub('(%d%d%d)', '%1,'):reverse():gsub('^,', '')) end

-----------------------------------------------------------------------
-- persistence
-----------------------------------------------------------------------
local function saveCredit(cid)
    local c = credit[cid]
    MySQL.prepare('INSERT INTO bank_credit (cid, score, history, created) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE score = VALUES(score), history = VALUES(history)',
        { cid, c.score, json.encode(c.history), c.created })
end

local function saveLoan(l)
    MySQL.prepare([[INSERT INTO bank_loans (id, cid, principal, total, remaining, rate, installments, paid, installment, next_due, missed, status, created)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE remaining = VALUES(remaining), paid = VALUES(paid), next_due = VALUES(next_due), missed = VALUES(missed), status = VALUES(status)]],
        { l.id, l.cid, l.principal, l.total, l.remaining, l.rate, l.installments, l.paid, l.installment, l.next_due, l.missed, l.status, l.created })
end

local function saveCard(c)
    MySQL.prepare([[INSERT INTO bank_cards (number, cid, holder, type, account, pin, status, credit_limit, balance, apr, min_due, due_date, next_statement, transactions, created)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE pin = VALUES(pin), status = VALUES(status), credit_limit = VALUES(credit_limit), balance = VALUES(balance), apr = VALUES(apr),
        min_due = VALUES(min_due), due_date = VALUES(due_date), next_statement = VALUES(next_statement), transactions = VALUES(transactions)]],
        { c.number, c.cid, c.holder, c.type, c.account, c.pin, c.status, c.credit_limit, c.balance, c.apr, c.min_due, c.due_date, c.next_statement, json.encode(c.transactions), c.created })
end

CreateThread(function()
    Wait(1500) -- let main.lua create the tables first
    for _, row in ipairs(MySQL.query.await("SELECT * FROM bank_loans WHERE status IN ('active', 'defaulted')") or {}) do
        row.rate = tonumber(row.rate)
        loans[row.id] = row
    end
    for _, row in ipairs(MySQL.query.await("SELECT * FROM bank_cards WHERE status <> 'closed'") or {}) do
        row.apr = tonumber(row.apr)
        row.transactions = json.decode(row.transactions or '[]') or {}
        cards[row.number] = row
    end
end)

local function getCredit(cid)
    if credit[cid] then return credit[cid] end
    local row = MySQL.single.await('SELECT * FROM bank_credit WHERE cid = ?', { cid })
    if row then
        credit[cid] = { score = row.score, history = json.decode(row.history or '[]') or {}, created = row.created }
    else
        credit[cid] = { score = CC.start, history = {}, created = now() }
        saveCredit(cid)
    end
    return credit[cid]
end

--- Records a permanent change in the credit file.
local function creditEvent(cid, delta, label)
    local c = getCredit(cid)
    c.score = clamp(c.score + delta, CC.min, CC.max)
    table.insert(c.history, 1, { t = now(), delta = delta, label = label })
    while #c.history > 40 do table.remove(c.history) end
    saveCredit(cid)
end

-----------------------------------------------------------------------
-- score
-----------------------------------------------------------------------
local function cardsOf(cid, kind)
    local out = {}
    for _, c in pairs(cards) do
        if c.cid == cid and c.status ~= 'blocked' and c.status ~= 'closed' and (not kind or c.type == kind) then out[#out + 1] = c end
    end
    table.sort(out, function(a, b) return a.created < b.created end)
    return out
end

local function loansOf(cid)
    local out = {}
    for _, l in pairs(loans) do if l.cid == cid then out[#out + 1] = l end end
    table.sort(out, function(a, b) return a.created < b.created end)
    return out
end

local function utilization(cid)
    local limit, used = 0, 0
    for _, c in ipairs(cardsOf(cid, 'credit')) do
        limit += c.credit_limit
        used += c.balance
    end
    if limit <= 0 then return nil end
    return used / limit
end

--- Returns score, factors[]
local function scoreOf(cid)
    local c = getCredit(cid)
    local factors = {}

    local weeks = floor((now() - c.created) / (7 * DAY))
    local age = min(weeks * CC.agePerWeek, CC.ageMax)
    factors[#factors + 1] = { key = 'age', label = 'Credit age', impact = age,
        detail = weeks == 1 and '1 week on file' or ('%d weeks on file'):format(weeks) }

    local util = utilization(cid)
    local utilImpact = 0
    if util then
        for _, step in ipairs(CC.utilization) do
            if util < step.below then utilImpact = step.impact break end
        end
        factors[#factors + 1] = { key = 'util', label = 'Card utilization', impact = utilImpact,
            detail = ('%d%% of your limit in use'):format(floor(util * 100 + 0.5)) }
    else
        factors[#factors + 1] = { key = 'util', label = 'Card utilization', impact = 0, detail = 'No credit card yet' }
    end

    local onTime, missed = 0, 0
    for _, h in ipairs(c.history) do
        if h.delta > 0 then onTime += 1 elseif h.delta < -10 then missed += 1 end
    end
    factors[#factors + 1] = { key = 'history', label = 'Payment history', impact = c.score - CC.start,
        detail = ('%d on time · %d missed'):format(onTime, missed) }

    local score = clamp(c.score + age + utilImpact, CC.min, CC.max)
    return score, factors
end

local function bandOf(score)
    for _, b in ipairs(CC.bands) do if score >= b.score then return b.label end end
    return CC.bands[#CC.bands].label
end

local function tierFor(tiers, score)
    for _, t in ipairs(tiers) do if score >= t.score then return t end end
end

-----------------------------------------------------------------------
-- helpers
-----------------------------------------------------------------------
local function ctx(source)
    local Player = GetPlayerObject(source)
    if not Player then return end
    return Player, GetIdentifier(Player), GetCharacterName(Player)
end

local function genId(prefix, len)
    local s = prefix
    for _ = 1, len do s = s .. math.random(0, 9) end
    return s
end

local function newCardNumber(kind)
    local n
    repeat n = genId(kind == 'credit' and '88479' or '88470', 11) until not cards[n]
    return n
end

local function hashPin(cid, pin) return tostring(GetHashKey(('rb:%s:%s'):format(cid, pin))) end
local function validPin(pin) return type(pin) == 'string' and pin:match('^%d%d%d%d$') ~= nil end

local function personalTx(cid, title, amount, message, issuer, receiver, kind)
    if not BankInternal.players[cid] then BankInternal.updatePlayerAccount(cid) end
    return BankInternal.handleTransaction(cid, title, amount, message, issuer, receiver, kind)
end

local function cardTx(card, title, amount, kind, message)
    table.insert(card.transactions, 1, { trans_id = genId('C', 9), title = title, amount = amount, trans_type = kind,
        receiver = kind == 'withdraw' and title or card.holder, issuer = card.holder, message = message or '', time = now() })
    while #card.transactions > 60 do table.remove(card.transactions) end
end

local function canUseAccount(source, cid, account)
    if account == cid then return true end
    for _, acc in ipairs(BankInternal.getBankData(source)) do
        if acc.id == account then return true end
    end
    return false
end

local function accountName(source, account)
    for _, acc in ipairs(BankInternal.getBankData(source)) do
        if acc.id == account then return acc.name end
    end
    return account
end

local function publicCard(source, c, held)
    local out = {
        number = c.number, last4 = c.number:sub(-4), type = c.type, holder = c.holder,
        account = c.account, accountName = c.type == 'debit' and accountName(source, c.account) or nil,
        status = c.status, held = held and (held[c.number] or (held.__esx and held.__esx[c.type])) and true or false,
        created = c.created,
    }
    if c.type == 'credit' then
        out.limit = c.credit_limit
        out.balance = c.balance
        out.available = max(0, c.credit_limit - c.balance)
        out.apr = c.apr
        out.minDue = c.min_due
        out.dueDate = c.due_date
        out.nextStatement = c.next_statement
        out.transactions = c.transactions
    end
    return out
end

--- Everything the UI needs for loans, cards and credit.
local function buildFinance(source)
    local _, cid = ctx(source)
    if not cid then return nil end
    local score, factors = scoreOf(cid)
    local c = getCredit(cid)
    local held = GetHeldCardNumbers(source)

    local outLoans, active, blocked = {}, 0, false
    for _, l in ipairs(loansOf(cid)) do
        if l.status == 'active' then active += 1 end
        if l.status == 'defaulted' then blocked = true end
        outLoans[#outLoans + 1] = {
            id = l.id, principal = l.principal, total = l.total, remaining = l.remaining, rate = l.rate,
            installments = l.installments, paid = l.paid, installment = l.installment,
            nextDue = l.next_due, missed = l.missed, status = l.status, created = l.created,
            late = l.status == 'active' and now() > l.next_due,
        }
    end

    local tier = tierFor(CL.tiers, score)
    local loanOffer = { eligible = false, terms = CL.terms, intervalHours = CL.intervalHours, fee = CL.originationFee, graceHours = CL.graceHours }
    if not CL.enabled then loanOffer.reason = 'Loans are not offered at this branch.'
    elseif blocked then loanOffer.reason = 'Clear your defaulted loan before applying again.'
    elseif active >= CL.maxActive then loanOffer.reason = 'You already have the maximum number of active loans.'
    elseif not tier or score < CL.minScore then loanOffer.reason = ('A score of %d or more is needed.'):format(CL.minScore)
    else
        loanOffer.eligible = true
        loanOffer.max = tier.max
        loanOffer.rate = tier.rate
    end

    local outCards, hasCredit, debitCount = {}, false, 0
    for _, card in ipairs(cardsOf(cid)) do
        outCards[#outCards + 1] = publicCard(source, card, held)
        if card.type == 'credit' then hasCredit = true else debitCount += 1 end
    end
    local ctier = tierFor(CK.credit.tiers, score)
    local creditOffer = { eligible = false }
    if hasCredit then creditOffer.reason = 'You already hold a credit card.'
    elseif not ctier or score < CK.credit.minScore then creditOffer.reason = ('A score of %d or more is needed.'):format(CK.credit.minScore)
    else creditOffer = { eligible = true, limit = ctier.limit, apr = ctier.apr } end

    return {
        now = now(),
        score = score, band = bandOf(score), min = CC.min, max = CC.max,
        factors = factors, history = c.history,
        loans = outLoans, loanOffer = loanOffer,
        cards = outCards, creditOffer = creditOffer,
        fees = { debit = CK.debitFee, reissue = CK.reissueFee, advance = CK.cashAdvanceFee, lateCard = CK.credit.lateFee, lateLoan = CL.lateFee },
        canIssueDebit = debitCount < CK.maxDebitCards,
        statementDays = CK.credit.statementDays, paymentDays = CK.credit.paymentDays,
        rules = CC.events, created = c.created,
    }
end

-- the UI shows msg itself, so no ox_lib notify here
local function reply(source, ok, msg)
    return { ok = ok, msg = msg, accounts = BankInternal.getBankData(source), finance = buildFinance(source) }
end

local function chargeBank(Player, cid, name, amount, title, message)
    if GetFunds(Player).bank < amount then return false end
    if not RemoveMoney(Player, amount, 'bank', message) then return false end
    personalTx(cid, title, amount, message, name, bankName(), 'withdraw')
    return true
end

-----------------------------------------------------------------------
-- loans
-----------------------------------------------------------------------
local function quote(amount, rate, installments)
    local years = installments * CL.intervalHours / 8760
    local total = amount + ceil(amount * rate * years)
    return total, ceil(total / installments)
end

local function payInstallment(l, Player, cid, name, auto)
    local amount = min(l.installment, l.remaining)
    if not chargeBank(Player, cid, name, amount, ('Loan %s'):format(l.id),
        ('%s installment %d/%d'):format(auto and 'Auto-paid' or 'Paid', l.paid + 1, l.installments)) then
        return false
    end
    local onTime = now() <= l.next_due + CL.graceHours * HOUR
    l.paid += 1
    l.remaining -= amount
    l.next_due += CL.intervalHours * HOUR
    if onTime then creditEvent(cid, CC.events.loanOnTime, ('Loan %s installment on time'):format(l.id)) end
    if l.remaining <= 0 then
        l.remaining = 0
        l.status = 'paid'
        creditEvent(cid, CC.events.loanPaidOff, ('Loan %s repaid'):format(l.id))
        loans[l.id] = nil
    end
    saveLoan(l)
    return true, amount
end

lib.callback.register('Renewed-Banking:server:loanApply', function(source, data)
    local Player, cid, name = ctx(source)
    if not Player then return false end
    local fin = buildFinance(source)
    local offer = fin.loanOffer
    if not offer.eligible then return reply(source, false, offer.reason) end

    local amount = floor(tonumber(data.amount) or 0)
    local term = floor(tonumber(data.term) or 0)
    local termOk = false
    for _, t in ipairs(CL.terms) do if t == term then termOk = true end end
    if not termOk then return reply(source, false, 'Pick one of the offered terms.') end
    if amount < 500 or amount > offer.max then return reply(source, false, ('Amount must be between $500 and %s.'):format(money(offer.max))) end

    local total, installment = quote(amount, offer.rate, term)
    local fee = floor(amount * CL.originationFee)
    local id
    repeat id = genId('L', 7) until not loans[id]

    local l = {
        id = id, cid = cid, principal = amount, total = total, remaining = total, rate = offer.rate,
        installments = term, paid = 0, installment = installment,
        next_due = now() + CL.intervalHours * HOUR, missed = 0, status = 'active', created = now(),
    }
    loans[id] = l
    saveLoan(l)
    creditEvent(cid, CC.events.inquiry, 'Loan application')

    AddMoney(Player, amount - fee, 'bank', ('Loan %s payout'):format(id))
    personalTx(cid, ('Loan %s'):format(id), amount - fee,
        fee > 0 and ('Loan payout (%s fee)'):format(money(fee)) or 'Loan payout', bankName(), name, 'deposit')
    return reply(source, true, ('Loan approved. %s paid into your account.'):format(money(amount - fee)))
end)

lib.callback.register('Renewed-Banking:server:loanPay', function(source, data)
    local Player, cid, name = ctx(source)
    local l = Player and loans[data.id]
    if not l or l.cid ~= cid then return reply(source, false, 'Loan not found.') end
    if l.status ~= 'active' then return reply(source, false, 'This loan can only be paid off in full.') end
    local ok, paid = payInstallment(l, Player, cid, name, false)
    if not ok then return reply(source, false, locale('not_enough_money')) end
    return reply(source, true, ('Installment of %s paid.'):format(money(paid)))
end)

lib.callback.register('Renewed-Banking:server:loanPayoff', function(source, data)
    local Player, cid, name = ctx(source)
    local l = Player and loans[data.id]
    if not l or l.cid ~= cid then return reply(source, false, 'Loan not found.') end
    local amount = l.remaining
    if not chargeBank(Player, cid, name, amount, ('Loan %s'):format(l.id), 'Loan paid off') then
        return reply(source, false, locale('not_enough_money'))
    end
    if l.status == 'active' then creditEvent(cid, CC.events.loanPaidOff, ('Loan %s repaid'):format(l.id)) end
    l.remaining, l.status = 0, 'paid'
    saveLoan(l)
    loans[l.id] = nil
    return reply(source, true, ('Loan %s cleared.'):format(l.id))
end)

-----------------------------------------------------------------------
-- cards
-----------------------------------------------------------------------
local function issue(source, cid, name, kind, account, pinHash, extra)
    local number = newCardNumber(kind)
    local c = {
        number = number, cid = cid, holder = name, type = kind, account = account, pin = pinHash,
        status = 'active', credit_limit = 0, balance = 0, apr = 0, min_due = 0, due_date = 0,
        next_statement = 0, transactions = {}, created = now(),
    }
    if extra then for k, v in pairs(extra) do c[k] = v end end
    local item = kind == 'credit' and CK.creditItem or CK.debitItem
    if not GiveCardItem(source, item, { number = number, last4 = number:sub(-4), holder = name, type = kind, account = account }) then
        return nil
    end
    cards[number] = c
    saveCard(c)
    return c
end

lib.callback.register('Renewed-Banking:server:cardIssue', function(source, data)
    local Player, cid, name = ctx(source)
    if not Player then return false end
    if not validPin(data.pin) then return reply(source, false, 'PIN must be 4 digits.') end
    local account = data.account or cid
    if not canUseAccount(source, cid, account) then return reply(source, false, 'You cannot link a card to that account.') end
    if #cardsOf(cid, 'debit') >= CK.maxDebitCards then return reply(source, false, 'You already hold the maximum number of debit cards.') end
    if CK.debitFee > 0 and not chargeBank(Player, cid, name, CK.debitFee, 'Card services', 'Debit card issue fee') then
        return reply(source, false, locale('not_enough_money'))
    end
    local c = issue(source, cid, name, 'debit', account, hashPin(cid, data.pin))
    if not c then
        if CK.debitFee > 0 then AddMoney(Player, CK.debitFee, 'bank', 'Card fee refund') end
        return reply(source, false, 'Your pockets are full.')
    end
    return reply(source, true, ('Debit card •••• %s issued.'):format(c.number:sub(-4)))
end)

lib.callback.register('Renewed-Banking:server:cardApply', function(source, data)
    local Player, cid, name = ctx(source)
    if not Player then return false end
    if not validPin(data.pin) then return reply(source, false, 'PIN must be 4 digits.') end
    local offer = buildFinance(source).creditOffer
    if not offer.eligible then return reply(source, false, offer.reason) end
    creditEvent(cid, CC.events.inquiry, 'Credit card application')
    local c = issue(source, cid, name, 'credit', cid, hashPin(cid, data.pin), {
        credit_limit = offer.limit, apr = offer.apr, next_statement = now() + CK.credit.statementDays * DAY,
    })
    if not c then return reply(source, false, 'Your pockets are full.') end
    return reply(source, true, ('Approved. %s limit on card •••• %s.'):format(money(offer.limit), c.number:sub(-4)))
end)

local function ownCard(source, number)
    local Player, cid, name = ctx(source)
    local c = Player and cards[number]
    if not c or c.cid ~= cid then return nil end
    return c, Player, cid, name
end

lib.callback.register('Renewed-Banking:server:cardToggle', function(source, data)
    local c = ownCard(source, data.number)
    if not c or c.status == 'blocked' then return reply(source, false, 'Card not found.') end
    c.status = c.status == 'active' and 'frozen' or 'active'
    pinFails[c.number] = nil
    saveCard(c)
    return reply(source, true, c.status == 'frozen' and 'Card frozen. It will be declined everywhere.' or 'Card unfrozen.')
end)

lib.callback.register('Renewed-Banking:server:cardPin', function(source, data)
    local c, _, cid = ownCard(source, data.number)
    if not c then return reply(source, false, 'Card not found.') end
    if not validPin(data.pin) then return reply(source, false, 'PIN must be 4 digits.') end
    c.pin = hashPin(cid, data.pin)
    pinFails[c.number] = nil
    if c.status == 'locked' then c.status = 'active' end
    saveCard(c)
    return reply(source, true, 'PIN updated.')
end)

lib.callback.register('Renewed-Banking:server:cardReplace', function(source, data)
    local c, Player, cid, name = ownCard(source, data.number)
    if not c or c.status == 'blocked' then return reply(source, false, 'Card not found.') end
    if CK.reissueFee > 0 and not chargeBank(Player, cid, name, CK.reissueFee, 'Card services', 'Card replacement fee') then
        return reply(source, false, locale('not_enough_money'))
    end
    RemoveCardItem(source, c.type == 'credit' and CK.creditItem or CK.debitItem, c.number)
    local n = issue(source, cid, name, c.type, c.account, c.pin, {
        credit_limit = c.credit_limit, balance = c.balance, apr = c.apr, min_due = c.min_due,
        due_date = c.due_date, next_statement = c.next_statement, transactions = c.transactions,
    })
    if not n then
        if CK.reissueFee > 0 then AddMoney(Player, CK.reissueFee, 'bank', 'Card fee refund') end
        return reply(source, false, 'Your pockets are full.')
    end
    c.status = 'blocked'
    c.balance, c.min_due = 0, 0
    saveCard(c)
    return reply(source, true, ('Card •••• %s blocked. New card •••• %s issued.'):format(c.number:sub(-4), n.number:sub(-4)))
end)

lib.callback.register('Renewed-Banking:server:cardCancel', function(source, data)
    local c = ownCard(source, data.number)
    if not c or c.status == 'blocked' then return reply(source, false, 'Card not found.') end
    if c.type == 'credit' and c.balance > 0 then return reply(source, false, 'Pay the balance before closing this card.') end
    RemoveCardItem(source, c.type == 'credit' and CK.creditItem or CK.debitItem, c.number)
    c.status = 'closed'
    saveCard(c)
    cards[c.number] = nil
    return reply(source, true, ('Card •••• %s closed.'):format(c.number:sub(-4)))
end)

local function applyCardPayment(c, amount)
    c.balance = max(0, c.balance - amount)
    if c.min_due > 0 then
        c.min_due = max(0, c.min_due - amount)
        if c.min_due == 0 and c.due_date > 0 then
            if now() <= c.due_date then creditEvent(c.cid, CC.events.cardOnTime, ('Card •••• %s paid on time'):format(c.number:sub(-4))) end
            c.due_date = 0
        end
    end
    if c.balance == 0 then c.min_due, c.due_date = 0, 0 end
end

lib.callback.register('Renewed-Banking:server:cardPay', function(source, data)
    local c, Player, cid, name = ownCard(source, data.number)
    if not c or c.type ~= 'credit' then return reply(source, false, 'Card not found.') end
    local amount = min(floor(tonumber(data.amount) or 0), c.balance)
    if amount < 1 then return reply(source, false, 'Nothing to pay.') end
    if not chargeBank(Player, cid, name, amount, ('Card •••• %s'):format(c.number:sub(-4)), 'Credit card payment') then
        return reply(source, false, locale('not_enough_money'))
    end
    applyCardPayment(c, amount)
    cardTx(c, 'Payment received', amount, 'deposit', 'From personal account')
    saveCard(c)
    return reply(source, true, ('%s paid to card •••• %s.'):format(money(amount), c.number:sub(-4)))
end)

-----------------------------------------------------------------------
-- ATM sessions
-----------------------------------------------------------------------
lib.callback.register('Renewed-Banking:server:getHeldCards', function(source)
    local _, cid = ctx(source)
    if not cid then return {} end
    local held = GetHeldCardNumbers(source)
    local out = {}
    for _, c in ipairs(cardsOf(cid)) do
        local p = publicCard(source, c, held)
        if p.held then out[#out + 1] = p end
    end
    -- cards found on someone else (stolen/borrowed) also work with the right PIN
    for number in pairs(held) do
        local c = cards[number]
        if c and c.cid ~= cid and c.status ~= 'blocked' then out[#out + 1] = publicCard(source, c, held) end
    end
    return out
end)

lib.callback.register('Renewed-Banking:server:atmAuth', function(source, data)
    local number, pin = data.number, data.pin
    local c = cards[number]
    local held = GetHeldCardNumbers(source)
    if not c or not (held[number] or (held.__esx and held.__esx[c.type])) then
        return { ok = false, msg = 'Card not readable.' }
    end
    if c.status == 'frozen' then return { ok = false, msg = 'Card declined. It has been frozen.' } end
    if c.status == 'locked' then return { ok = false, msg = 'Card locked. Visit a branch to reset the PIN.' } end
    if c.status ~= 'active' then return { ok = false, msg = 'Card declined.' } end

    if not validPin(pin) or hashPin(c.cid, pin) ~= c.pin then
        pinFails[number] = (pinFails[number] or 0) + 1
        local left = CK.pinAttempts - pinFails[number]
        if left <= 0 then
            c.status = 'locked'
            saveCard(c)
            return { ok = false, msg = 'Too many wrong PINs. Card locked.', locked = true }
        end
        return { ok = false, msg = ('Wrong PIN. %d attempt%s left.'):format(left, left == 1 and '' or 's') }
    end
    pinFails[number] = nil
    atmSession[source] = { number = number, expires = now() + 600 }

    local Player = GetPlayerObject(source)
    local result = { ok = true, card = publicCard(source, c, held), foreign = c.cid ~= GetIdentifier(Player) }
    if c.type == 'debit' then
        if c.account == c.cid then
            -- the card owner's personal account; only shown if it is the player's own
            local cid = GetIdentifier(Player)
            if c.cid == cid then
                result.accounts = { BankInternal.getBankData(source)[1] }
            else
                local owner = GetPlayerObjectFromID(c.cid)
                if not owner then return { ok = false, msg = 'Card issuer unavailable. Try again later.' } end
                local f = GetFunds(owner)
                result.accounts = { { id = c.cid, type = locale('personal'), name = c.holder, frozen = 0, amount = f.bank, cash = GetFunds(Player).cash, transactions = {} } }
            end
        else
            local acc = BankInternal.accounts[c.account]
            if not acc then return { ok = false, msg = 'Linked account closed.' } end
            result.accounts = { acc }
        end
    else
        result.accounts = { {
            id = 'card:' .. c.number, type = 'Credit', name = ('Credit •••• %s'):format(c.number:sub(-4)),
            frozen = 0, amount = max(0, c.credit_limit - c.balance), cash = GetFunds(Player).cash,
            transactions = c.transactions, isCredit = true,
        } }
    end
    return result
end)

AddEventHandler('playerDropped', function() atmSession[source] = nil end)

lib.callback.register('Renewed-Banking:server:cashAdvance', function(source, data)
    local s = atmSession[source]
    if not s or s.expires < now() then return { ok = false, msg = 'Session expired. Insert your card again.' } end
    local c = cards[s.number]
    if not c or c.type ~= 'credit' or c.status ~= 'active' then return { ok = false, msg = 'Card declined.' } end
    local amount = floor(tonumber(data.amount) or 0)
    if amount < 1 then return { ok = false, msg = locale('invalid_amount', 'withdraw') } end
    local fee = ceil(amount * CK.cashAdvanceFee)
    if c.balance + amount + fee > c.credit_limit then return { ok = false, msg = 'Over your available credit.' } end
    local Player = GetPlayerObject(source)
    AddMoney(Player, amount, 'cash', 'Cash advance')
    c.balance += amount + fee
    cardTx(c, 'Cash advance', amount + fee, 'withdraw', ('ATM cash %s + %s fee'):format(money(amount), money(fee)))
    saveCard(c)
    return { ok = true, msg = ('%s dispensed. %s fee added to your card.'):format(money(amount), money(fee)), accounts = { {
        id = 'card:' .. c.number, type = 'Credit', name = ('Credit •••• %s'):format(c.number:sub(-4)),
        frozen = 0, amount = max(0, c.credit_limit - c.balance), cash = GetFunds(Player).cash,
        transactions = c.transactions, isCredit = true,
    } } }
end)

lib.callback.register('Renewed-Banking:server:atmEnd', function(source)
    atmSession[source] = nil
    return true
end)

--- ATM withdraw/deposit on a debit card belonging to someone else (stolen/borrowed card).
--- Debit cards on the player's own accounts go through the normal withdraw callback.
lib.callback.register('Renewed-Banking:server:atmForeignWithdraw', function(source, data)
    local s = atmSession[source]
    if not s or s.expires < now() then return { ok = false, msg = 'Session expired. Insert your card again.' } end
    local c = cards[s.number]
    if not c or c.type ~= 'debit' or c.status ~= 'active' or c.account ~= c.cid then return { ok = false, msg = 'Card declined.' } end
    local owner = GetPlayerObjectFromID(c.cid)
    if not owner then return { ok = false, msg = 'Card issuer unavailable. Try again later.' } end
    local amount = floor(tonumber(data.amount) or 0)
    if amount < 1 or GetFunds(owner).bank < amount then return { ok = false, msg = locale('not_enough_money') } end
    local Player = GetPlayerObject(source)
    if not RemoveMoney(owner, amount, 'bank', 'ATM withdrawal') then return { ok = false, msg = locale('not_enough_money') } end
    AddMoney(Player, amount, 'cash', 'ATM withdrawal')
    personalTx(c.cid, ('ATM •••• %s'):format(c.number:sub(-4)), amount, 'ATM cash withdrawal', c.holder, 'ATM', 'withdraw')
    local f = GetFunds(owner)
    return { ok = true, accounts = { { id = c.cid, type = locale('personal'), name = c.holder, frozen = 0, amount = f.bank, cash = GetFunds(Player).cash, transactions = {} } } }
end)

lib.callback.register('Renewed-Banking:server:getFinance', function(source)
    return buildFinance(source)
end)

-----------------------------------------------------------------------
-- billing cycle (loans + credit card statements)
-----------------------------------------------------------------------
local function processDue()
    local t = now()
    for _, l in pairs(loans) do
        if l.status == 'active' and t >= l.next_due then
            local owner = GetPlayerObjectFromID(l.cid)
            local paid = false
            if owner then
                paid = payInstallment(l, owner, l.cid, GetCharacterName(owner), true)
                if paid then notify(GetPlayerSource(owner), ('Loan %s: installment auto-paid.'):format(l.id), 'inform') end
            end
            if not paid and t > l.next_due + CL.graceHours * HOUR then
                l.missed += 1
                l.remaining += CL.lateFee
                l.next_due += CL.intervalHours * HOUR
                creditEvent(l.cid, CC.events.loanMissed, ('Loan %s installment missed'):format(l.id))
                if l.missed >= CL.defaultAfterMissed then
                    l.status = 'defaulted'
                    creditEvent(l.cid, CC.events.loanDefault, ('Loan %s defaulted'):format(l.id))
                end
                saveLoan(l)
                if owner then notify(GetPlayerSource(owner), ('Loan %s: payment missed. Your credit score dropped.'):format(l.id), 'error') end
            end
        end
    end

    for _, c in pairs(cards) do
        if c.type == 'credit' and c.status ~= 'blocked' and c.status ~= 'closed' then
            local changed = false
            if c.due_date > 0 and c.min_due > 0 and t > c.due_date then
                c.balance += CK.credit.lateFee
                c.min_due += CK.credit.lateFee
                c.due_date = 0
                cardTx(c, 'Late fee', CK.credit.lateFee, 'withdraw', 'Minimum payment missed')
                creditEvent(c.cid, CC.events.cardLate, ('Card •••• %s payment late'):format(c.number:sub(-4)))
                changed = true
            end
            if c.next_statement > 0 and t >= c.next_statement then
                if c.balance > 0 then
                    local interest = floor(c.balance * c.apr * CK.credit.statementDays / 365)
                    if interest > 0 then
                        c.balance += interest
                        cardTx(c, 'Interest', interest, 'withdraw', ('%.1f%% APR'):format(c.apr * 100))
                    end
                    c.min_due = min(c.balance, max(c.min_due, CK.credit.minPayment, ceil(c.balance * CK.credit.minPaymentPct)))
                    c.due_date = t + CK.credit.paymentDays * DAY
                end
                c.next_statement = t + CK.credit.statementDays * DAY
                changed = true
            end
            if changed then saveCard(c) end
        end
    end
end

CreateThread(function()
    Wait(10000)
    while true do
        local ok, err = pcall(processDue)
        if not ok then print(('^1[Renewed-Banking] billing cycle error: %s^0'):format(err)) end
        Wait(5 * 60 * 1000)
    end
end)

-----------------------------------------------------------------------
-- exports for other resources (shops, phone apps, police MDT)
-----------------------------------------------------------------------

--- Charge a card the player is carrying.
--- opts.cardNumber  pick a specific card (else: first debit, then credit)
--- opts.toAccount   society/job account that receives the money
--- returns success:boolean, reason:string|nil
local function chargeCard(source, amount, merchant, opts)
    opts = opts or {}
    amount = floor(tonumber(amount) or 0)
    if amount < 1 then return false, 'invalid_amount' end
    merchant = merchant or 'Card purchase'
    local held = GetHeldCardNumbers(source)
    local _, cid = ctx(source)
    if not cid then return false, 'no_player' end

    local pick
    if opts.cardNumber then
        local c = cards[opts.cardNumber]
        if c and (held[c.number] or (held.__esx and held.__esx[c.type])) then pick = c end
    else
        for _, kind in ipairs({ 'debit', 'credit' }) do
            for _, c in ipairs(cardsOf(cid, kind)) do
                if not pick and c.status == 'active' and (held[c.number] or (held.__esx and held.__esx[c.type])) then pick = c end
            end
        end
    end
    if not pick then return false, 'no_card' end
    if pick.status ~= 'active' then return false, 'declined' end

    if pick.type == 'credit' then
        if pick.balance + amount > pick.credit_limit then return false, 'insufficient_credit' end
        pick.balance += amount
        cardTx(pick, merchant, amount, 'withdraw', 'Card purchase')
        saveCard(pick)
    elseif pick.account == pick.cid then
        local owner = GetPlayerObjectFromID(pick.cid)
        if not owner or GetFunds(owner).bank < amount then return false, 'insufficient_funds' end
        if not RemoveMoney(owner, amount, 'bank', merchant) then return false, 'insufficient_funds' end
        personalTx(pick.cid, ('Card •••• %s'):format(pick.number:sub(-4)), amount, merchant, pick.holder, merchant, 'withdraw')
    else
        if not RemoveAccountMoney(pick.account, amount) then return false, 'insufficient_funds' end
        BankInternal.handleTransaction(pick.account, ('Card •••• %s'):format(pick.number:sub(-4)), amount, merchant, pick.holder, merchant, 'withdraw')
    end

    if opts.toAccount and BankInternal.accounts[opts.toAccount] then
        AddAccountMoney(opts.toAccount, amount)
        BankInternal.handleTransaction(opts.toAccount, merchant, amount, ('Card payment •••• %s'):format(pick.number:sub(-4)), pick.holder, merchant, 'deposit')
    end
    return true
end
exports('chargeCard', chargeCard)

--- getCreditScore(source | citizenid) -> score, band
exports('getCreditScore', function(who)
    local cid = who
    if type(who) == 'number' then
        local _, c = ctx(who)
        cid = c
    end
    if not cid then return nil end
    local s = scoreOf(cid)
    return s, bandOf(s)
end)

--- addCreditEvent(citizenid, delta, label) for other scripts (e.g. court fines, rent)
exports('addCreditEvent', function(cid, delta, label)
    if type(cid) ~= 'string' or type(delta) ~= 'number' then return false end
    creditEvent(cid, floor(delta), label or 'External report')
    return true
end)
