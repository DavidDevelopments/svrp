if GetResourceState('es_extended') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Framework then return end

local ESX = exports.es_extended:getSharedObject()
local Framework = { name = 'esx' }
Bridge.Framework = Framework

local accountMap = { cash = 'money', money = 'money', bank = 'bank', black_money = 'black_money' }

local function normalize(xPlayer)
    if not xPlayer then return nil end
    local job = xPlayer.getJob() or {}
    local first = xPlayer.get and xPlayer.get('firstName') or nil
    local last = xPlayer.get and xPlayer.get('lastName') or nil
    local onDuty = job.onDuty
    if onDuty == nil then onDuty = Player(xPlayer.source).state['kaj:duty'] == true end
    return {
        source = xPlayer.source,
        identifier = xPlayer.identifier,
        firstName = first or xPlayer.getName(),
        lastName = last or '',
        name = xPlayer.getName(),
        dob = xPlayer.get and xPlayer.get('dateofbirth') or nil,
        gender = (xPlayer.get and xPlayer.get('sex') == 'f') and 'female' or 'male',
        phone = xPlayer.get and xPlayer.get('phoneNumber') or nil,
        job = {
            name = job.name, label = job.label,
            grade = tonumber(job.grade) or 0,
            gradeLabel = job.grade_label or job.grade_name or '',
            onDuty = onDuty,
            isBoss = job.grade_name == 'boss',
        },
        metadata = xPlayer.getMeta and xPlayer.getMeta() or {},
    }
end

function Framework.GetPlayer(src)
    return normalize(ESX.GetPlayerFromId(src))
end

function Framework.GetIdentifier(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    return xPlayer and xPlayer.identifier
end

function Framework.GetSourceByIdentifier(identifier)
    local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
    return xPlayer and xPlayer.source
end

function Framework.GetNameByIdentifier(identifier)
    local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
    if xPlayer then return xPlayer.getName() end
    local row = MySQL.single.await('SELECT firstname, lastname FROM users WHERE identifier = ?', { identifier })
    return row and ('%s %s'):format(row.firstname or '?', row.lastname or '?') or nil
end

function Framework.GetDobByIdentifier(identifier)
    local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
    if xPlayer and xPlayer.get then return xPlayer.get('dateofbirth') end
    return MySQL.scalar.await('SELECT dateofbirth FROM users WHERE identifier = ?', { identifier })
end

function Framework.GetJobNamesByIdentifiers(identifiers)
    local result, offline = {}, {}
    for _, identifier in ipairs(identifiers) do
        local xPlayer = ESX.GetPlayerFromIdentifier(identifier)
        if xPlayer then result[identifier] = xPlayer.getJob().name else offline[#offline + 1] = identifier end
    end
    if #offline > 0 then
        for _, row in ipairs(MySQL.query.await('SELECT identifier, job FROM users WHERE identifier IN (?)', { offline }) or {}) do
            result[row.identifier] = row.job
        end
    end
    return result
end

function Framework.GetJob(src)
    local p = Framework.GetPlayer(src)
    return p and p.job
end

function Framework.IsOnDuty(src)
    local p = Framework.GetPlayer(src)
    return p and p.job.onDuty == true
end

function Framework.SetJob(src, job, grade)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer or not ESX.DoesJobExist(job, grade) then return false end
    xPlayer.setJob(job, grade)
    return true
end

function Framework.SetDuty(src, state)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end
    local job = xPlayer.getJob()
    if job.onDuty ~= nil then
        xPlayer.setJob(job.name, job.grade, state)
    end
    Player(src).state:set('kaj:duty', state, true)
    TriggerEvent('kartik-ambulancejob:bridge:jobUpdated', src)
end

function Framework.AddMoney(src, account, amount, reason)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return false end
    xPlayer.addAccountMoney(accountMap[account] or account, amount, reason)
    return true
end

function Framework.RemoveMoney(src, account, amount, reason)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return false end
    local acc = accountMap[account] or account
    local current = xPlayer.getAccount(acc)
    if not current or current.money < amount then return false end
    xPlayer.removeAccountMoney(acc, amount, reason)
    return true
end

function Framework.GetMoney(src, account)
    local xPlayer = ESX.GetPlayerFromId(src)
    local acc = xPlayer and xPlayer.getAccount(accountMap[account] or account)
    return acc and acc.money or 0
end

function Framework.GetPlayers()
    local list = {}
    for _, xPlayer in pairs(ESX.GetExtendedPlayers()) do list[#list + 1] = xPlayer.source end
    return list
end

--- unloads the active character (the multicharacter bridge reopens the menu)
function Framework.UnloadCharacter(src)
    TriggerEvent('esx:playerLogout', src)
end

--- deletes a character for good (admin Archive). ESX has no shared API: the users row is removed.
function Framework.DeleteCharacter(identifier)
    local src = Framework.GetSourceByIdentifier(identifier)
    if src then DropPlayer(src, 'This character has been deleted') end
    return (pcall(MySQL.update.await, 'DELETE FROM users WHERE identifier = ?', { identifier }))
end

function Framework.IsAdmin(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    local group = xPlayer and xPlayer.getGroup()
    return group == 'admin' or group == 'superadmin' or group == 'owner' or IsPlayerAceAllowed(src, Config.AdminAce)
end

function Framework.SetMetadata(src, key, value)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not (xPlayer and xPlayer.setMeta) then return end
    if value == false or value == nil then
        local meta = xPlayer.getMeta and xPlayer.getMeta()
        if xPlayer.clearMeta and type(meta) == 'table' and meta[key] ~= nil then xPlayer.clearMeta(key) end
        return
    end
    if value == true then value = 1 end
    xPlayer.setMeta(key, value)
end

function Framework.GetMetadata(src, key)
    local xPlayer = ESX.GetPlayerFromId(src)
    return xPlayer and xPlayer.getMeta and xPlayer.getMeta(key)
end

function Framework.RestoreNeeds(src)
    TriggerClientEvent('esx_status:set', src, 'hunger', 1000000)
    TriggerClientEvent('esx_status:set', src, 'thirst', 1000000)
end

function Framework.TopUpNeeds(src, min)
    local target = math.floor(min * 10000)
    local xPlayer = ESX.GetPlayerFromId(src)
    local statuses = xPlayer and xPlayer.get and xPlayer.get('status')
    for _, name in ipairs({ 'hunger', 'thirst' }) do
        local current
        for _, status in ipairs(type(statuses) == 'table' and statuses or {}) do
            if status.name == name then current = tonumber(status.val) end
        end
        if not current then
            TriggerClientEvent('esx_status:add', src, name, target)
        elseif current < target then
            TriggerClientEvent('esx_status:set', src, name, target)
        end
    end
end

function Framework.SetDeathMetadata(src, state)
    -- esx_ambulancejob compatible metadata (other ESX scripts read `isDead` through Player state / events)
    Framework.SetMetadata(src, 'isDead', state ~= 'alive')
    if state == 'alive' then TriggerClientEvent('esx:onPlayerSpawn', src) end
end

function Framework.IsUsableItem(item)
    local ok, usable = pcall(ESX.GetUsableItems)
    return ok and type(usable) == 'table' and usable[item] ~= nil
end

function Framework.CreateUsableItem(item, cb)
    ESX.RegisterUsableItem(item, function(src, _, data)
        cb(src, data and data.slot, data and (data.metadata or data.info))
    end)
end

function Framework.GetJobs()
    local jobs = ESX.GetJobs and ESX.GetJobs() or {}
    local list = {}
    for name, job in pairs(jobs) do
        local grades = {}
        for _, grade in pairs(job.grades or {}) do
            grades[#grades + 1] = { grade = tonumber(grade.grade) or 0, label = grade.label or grade.name or '?', isBoss = grade.name == 'boss' }
        end
        table.sort(grades, function(a, b) return a.grade < b.grade end)
        list[#list + 1] = { name = name, label = job.label or name, grades = grades }
    end
    table.sort(list, function(a, b) return a.label < b.label end)
    return list
end

--- characters matching a name or exact identifier, one page (offset / limit) plus the total match count
function Framework.SearchCharacters(query, offset, limit)
    local where, params = 'CONCAT(firstname, " ", lastname) LIKE ? OR identifier = ?', { '%' .. query .. '%', query }
    local total = MySQL.scalar.await('SELECT COUNT(*) FROM users WHERE ' .. where, params) or 0
    local rows = MySQL.query.await('SELECT identifier, firstname, lastname, dateofbirth FROM users WHERE ' .. where .. ' ORDER BY lastname, firstname LIMIT ? OFFSET ?', { params[1], params[2], limit or 25, offset or 0 }) or {}
    local result = {}
    for _, row in ipairs(rows) do
        result[#result + 1] = { identifier = row.identifier, name = ('%s %s'):format(row.firstname or '?', row.lastname or '?'), dob = row.dateofbirth }
    end
    return result, total
end

AddEventHandler('esx:playerLoaded', function(src)
    TriggerEvent('kartik-ambulancejob:bridge:playerLoaded', src)
end)

AddEventHandler('esx:playerDropped', function(src)
    TriggerEvent('kartik-ambulancejob:bridge:playerUnloaded', src)
end)

AddEventHandler('esx:setJob', function(src)
    TriggerEvent('kartik-ambulancejob:bridge:jobUpdated', src)
end)
