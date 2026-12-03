Bridge = Bridge or {}

local adapters = {
    ['Renewed-Banking'] = {
        add = function(account, amount, reason) return exports['Renewed-Banking']:addAccountMoney(account, amount, reason) end,
        remove = function(account, amount, reason) return exports['Renewed-Banking']:removeAccountMoney(account, amount, reason) end,
        get = function(account) return exports['Renewed-Banking']:getAccountMoney(account) end,
    },
    ['qb-banking'] = {
        add = function(account, amount, reason) return exports['qb-banking']:AddMoney(account, amount, reason) end,
        remove = function(account, amount, reason) return exports['qb-banking']:RemoveMoney(account, amount, reason) end,
        get = function(account) return exports['qb-banking']:GetAccountBalance(account) end,
    },
    ['okokBanking'] = {
        add = function(account, amount) return exports['okokBanking']:AddMoney(account, amount) end,
        remove = function(account, amount) return exports['okokBanking']:RemoveMoney(account, amount) end,
        get = function(account)
            local result = exports['okokBanking']:GetAccount(account)
            if type(result) == 'table' then result = result.money or result.balance end
            return tonumber(result) or 0
        end,
    },
    ['fd_banking'] = {
        add = function(account, amount, reason) return exports['fd_banking']:AddMoney(account, amount, reason) end,
        remove = function(account, amount, reason) return exports['fd_banking']:RemoveMoney(account, amount, reason) end,
        get = function(account) return exports['fd_banking']:GetAccount(account) end,
    },
    ['tgg-banking'] = {
        add = function(account, amount, reason) return exports['tgg-banking']:AddSocietyMoney(account, amount, reason) end,
        remove = function(account, amount, reason) return exports['tgg-banking']:RemoveSocietyMoney(account, amount, reason) end,
        get = function(account) return exports['tgg-banking']:GetSocietyAccountMoney(account) end,
    },
    ['snipe-banking'] = {
        add = function(account, amount) return exports['snipe-banking']:AddMoneyToAccount(account, amount) end,
        remove = function(account, amount) return exports['snipe-banking']:RemoveMoneyFromAccount(account, amount) end,
        get = function(account) return exports['snipe-banking']:GetAccountBalance(account) end,
    },
    ['tgiann-bank'] = {
        add = function(account, amount, reason) return exports['tgiann-bank']:AddJobMoney(account, amount, reason) end,
        remove = function(account, amount, reason) return exports['tgiann-bank']:RemoveJobMoney(account, amount, reason) end,
        get = function(account) return exports['tgiann-bank']:GetJobAccountBalance(account) end,
    },
    ['p_banking'] = {
        add = function(account, amount, reason) return exports['p_banking']:addAccountMoney(account, amount, reason) end,
        remove = function(account, amount, reason) return exports['p_banking']:removeAccountMoney(account, amount, reason) end,
        get = function(account) return exports['p_banking']:getAccountMoney(account) end,
    },
    ['kartik-banking'] = {
        add = function(account, amount, reason) return exports['kartik-banking']:AddAccountMoney(account, amount, reason) end,
        remove = function(account, amount, reason) return exports['kartik-banking']:RemoveAccountMoney(account, amount, reason) end,
        get = function(account) return exports['kartik-banking']:GetAccountMoney(account) end,
    },
    ['esx_addonaccount'] = {
        add = function(account, amount)
            TriggerEvent('esx_addonaccount:getSharedAccount', 'society_' .. account, function(acc) if acc then acc.addMoney(amount) end end)
            return true
        end,
        remove = function(account, amount)
            local done, ok = promise.new(), false
            TriggerEvent('esx_addonaccount:getSharedAccount', 'society_' .. account, function(acc)
                if acc and acc.money >= amount then acc.removeMoney(amount) ok = true end
                done:resolve()
            end)
            Citizen.Await(done)
            return ok
        end,
        get = function(account)
            local done, money = promise.new(), 0
            TriggerEvent('esx_addonaccount:getSharedAccount', 'society_' .. account, function(acc)
                money = acc and acc.money or 0
                done:resolve()
            end)
            Citizen.Await(done)
            return money
        end,
    },
}

local order = { 'Renewed-Banking', 'kartik-banking', 'okokBanking', 'fd_banking', 'tgg-banking', 'snipe-banking', 'tgiann-bank', 'p_banking', 'qb-banking', 'esx_addonaccount' }

local function resolve()
    for _, name in ipairs(order) do
        if GetResourceState(name) == 'started' then return adapters[name] end
    end
end

local adapter
Bridge.Society = {}

function Bridge.Society.AddMoney(amount, reason, account)
    adapter = adapter or resolve()
    if not adapter or not amount or amount <= 0 then return false end
    return adapter.add(account or AJ.SocietyAccount(), math.floor(amount), reason or 'EMS') ~= false
end

function Bridge.Society.RemoveMoney(amount, reason, account)
    adapter = adapter or resolve()
    if not adapter or not amount or amount <= 0 then return false end
    return adapter.remove(account or AJ.SocietyAccount(), math.floor(amount), reason or 'EMS') ~= false
end

function Bridge.Society.GetMoney(account)
    adapter = adapter or resolve()
    if not adapter then return 0 end
    return tonumber(adapter.get(account or AJ.SocietyAccount())) or 0
end
