if GetResourceState('qb-core') ~= 'started' or GetResourceState('qbx_core') == 'started' then return end
Bridge = Bridge or {}
if Bridge.Framework then return end

local QBCore = exports['qb-core']:GetCoreObject()
local Framework = { name = 'qb' }
Bridge.Framework = Framework

local function normalize(player)
    if not player then return nil end
    local pd = player.PlayerData
    local job = pd.job or {}
    return {
        source = pd.source,
        identifier = pd.citizenid,
        firstName = pd.charinfo.firstname,
        lastName = pd.charinfo.lastname,
        name = ('%s %s'):format(pd.charinfo.firstname, pd.charinfo.lastname),
        dob = pd.charinfo.birthdate,
        gender = pd.charinfo.gender == 1 and 'female' or 'male',
        phone = pd.charinfo.phone,
        job = {
            name = job.name, label = job.label,
            grade = job.grade and job.grade.level or 0,
            gradeLabel = job.grade and job.grade.name or '',
            onDuty = job.onduty == true,
            isBoss = job.isboss == true,
        },
        metadata = pd.metadata or {},
    }
end

function Framework.GetPlayer(src)
    return normalize(QBCore.Functions.GetPlayer(src))
end

function Framework.GetIdentifier(src)
    local player = QBCore.Functions.GetPlayer(src)
    return player and player.PlayerData.citizenid
end

function Framework.GetSourceByIdentifier(identifier)
    local player = QBCore.Functions.GetPlayerByCitizenId(identifier)
    return player and player.PlayerData.source
end

function Framework.GetNameByIdentifier(identifier)
    local player = QBCore.Functions.GetPlayerByCitizenId(identifier)
    if player then
        return ('%s %s'):format(player.PlayerData.charinfo.firstname, player.PlayerData.charinfo.lastname)
    end
    local row = MySQL.single.await('SELECT charinfo FROM players WHERE citizenid = ?', { identifier })
    if not row then return nil end
    local info = json.decode(row.charinfo) or {}
    return ('%s %s'):format(info.firstname or '?', info.lastname or '?')
end

function Framework.GetDobByIdentifier(identifier)
    local player = QBCore.Functions.GetPlayerByCitizenId(identifier)
    if player then return player.PlayerData.charinfo.birthdate end
    local row = MySQL.single.await('SELECT charinfo FROM players WHERE citizenid = ?', { identifier })
    local info = row and json.decode(row.charinfo) or {}
    return info.birthdate
end

function Framework.GetJobNamesByIdentifiers(identifiers)
    local result, offline = {}, {}
    for _, identifier in ipairs(identifiers) do
        local player = QBCore.Functions.GetPlayerByCitizenId(identifier)
        if player then result[identifier] = player.PlayerData.job and player.PlayerData.job.name else offline[#offline + 1] = identifier end
    end
    if #offline > 0 then
        for _, row in ipairs(MySQL.query.await('SELECT citizenid, job FROM players WHERE citizenid IN (?)', { offline }) or {}) do
            local job = row.job and json.decode(row.job)
            result[row.citizenid] = job and job.name or nil
        end
    end
    return result
end

function Framework.GetJob(src)
    local p = Framework.GetPlayer(src)
    return p and p.job
end

function Framework.IsOnDuty(src)
    local player = QBCore.Functions.GetPlayer(src)
    return player and player.PlayerData.job.onduty == true
end

function Framework.SetJob(src, job, grade)
    local player = QBCore.Functions.GetPlayer(src)
    if not player then return false end
    return player.Functions.SetJob(job, grade) ~= false
end

function Framework.SetDuty(src, state)
    local player = QBCore.Functions.GetPlayer(src)
    if not player then return end
    player.Functions.SetJobDuty(state)
    TriggerEvent('QBCore:Server:SetDuty', src, state)
    TriggerClientEvent('QBCore:Client:SetDuty', src, state)
end

function Framework.AddMoney(src, account, amount, reason)
    local player = QBCore.Functions.GetPlayer(src)
    return player and player.Functions.AddMoney(account, amount, reason) or false
end

function Framework.RemoveMoney(src, account, amount, reason)
    local player = QBCore.Functions.GetPlayer(src)
    return player and player.Functions.RemoveMoney(account, amount, reason) or false
end

function Framework.GetMoney(src, account)
    local player = QBCore.Functions.GetPlayer(src)
    return player and player.PlayerData.money[account] or 0
end

function Framework.GetPlayers()
    return QBCore.Functions.GetPlayers()
end

function Framework.IsAdmin(src)
    return QBCore.Functions.HasPermission(src, 'admin') or QBCore.Functions.HasPermission(src, 'god') or IsPlayerAceAllowed(src, Config.AdminAce)
end

--- deletes a character for good (admin Archive)
function Framework.DeleteCharacter(identifier)
    if QBCore.Player.ForceDeleteCharacter then
        return (pcall(QBCore.Player.ForceDeleteCharacter, identifier))
    end
    return (pcall(MySQL.update.await, 'DELETE FROM players WHERE citizenid = ?', { identifier }))
end

--- unloads the active character (the multicharacter bridge reopens the menu)
function Framework.UnloadCharacter(src)
    QBCore.Player.Logout(src)
end

function Framework.SetMetadata(src, key, value)
    local player = QBCore.Functions.GetPlayer(src)
    if player then player.Functions.SetMetaData(key, value) end
end

function Framework.GetMetadata(src, key)
    local player = QBCore.Functions.GetPlayer(src)
    return player and player.PlayerData.metadata[key]
end

function Framework.RestoreNeeds(src)
    local player = QBCore.Functions.GetPlayer(src)
    if not player then return end
    player.Functions.SetMetaData('hunger', 100)
    player.Functions.SetMetaData('thirst', 100)
    player.Functions.SetMetaData('stress', 0)
    TriggerClientEvent('hud:client:UpdateNeeds', src, 100, 100)
end

function Framework.TopUpNeeds(src, min)
    local player = QBCore.Functions.GetPlayer(src)
    if not player then return end
    local meta = player.PlayerData.metadata or {}
    local hunger = math.max(tonumber(meta.hunger) or 100, min)
    local thirst = math.max(tonumber(meta.thirst) or 100, min)
    if hunger == meta.hunger and thirst == meta.thirst then return end
    player.Functions.SetMetaData('hunger', hunger)
    player.Functions.SetMetaData('thirst', thirst)
    TriggerClientEvent('hud:client:UpdateNeeds', src, hunger, thirst)
end

function Framework.SetDeathMetadata(src, state)
    Framework.SetMetadata(src, 'isdead', state == 'dead')
    Framework.SetMetadata(src, 'inlaststand', state == 'laststand')
end

function Framework.IsUsableItem(item)
    local ok, usable = pcall(QBCore.Functions.CanUseItem, item)
    return ok and usable and true or false
end

function Framework.CreateUsableItem(item, cb)
    local function use(src, data)
        cb(src, data and data.slot, data and (data.info or data.metadata))
    end
    QBCore.Functions.CreateUseableItem(item, use)
end

function Framework.GetJobs()
    local jobs = QBCore.Shared.Jobs or {}
    local list = {}
    for name, job in pairs(jobs) do
        local grades = {}
        for level, grade in pairs(job.grades or {}) do
            grades[#grades + 1] = { grade = tonumber(level) or 0, label = grade.name or tostring(level), isBoss = grade.isboss == true }
        end
        table.sort(grades, function(a, b) return a.grade < b.grade end)
        list[#list + 1] = { name = name, label = job.label or name, grades = grades }
    end
    table.sort(list, function(a, b) return a.label < b.label end)
    return list
end

--- characters matching every name term or the exact citizen id, one page (offset / limit) plus the total match count
function Framework.SearchCharacters(query, offset, limit)
    local terms, params, where = {}, {}, {}
    for word in query:gmatch('%S+') do terms[#terms + 1] = word end
    for i = 1, math.min(#terms, 3) do
        where[#where + 1] = 'charinfo LIKE ?'
        params[#params + 1] = '%' .. terms[i] .. '%'
    end
    if #where == 0 then return {}, 0 end
    params[#params + 1] = query
    local clause = ('(%s) OR citizenid = ?'):format(table.concat(where, ' AND '))
    local total = MySQL.scalar.await('SELECT COUNT(*) FROM players WHERE ' .. clause, params) or 0
    local paged = { table.unpack(params) }
    paged[#paged + 1] = limit or 25
    paged[#paged + 1] = offset or 0
    local rows = MySQL.query.await('SELECT citizenid, charinfo FROM players WHERE ' .. clause .. ' ORDER BY citizenid LIMIT ? OFFSET ?', paged) or {}
    local result = {}
    for _, row in ipairs(rows) do
        local info = json.decode(row.charinfo) or {}
        result[#result + 1] = { identifier = row.citizenid, name = ('%s %s'):format(info.firstname or '?', info.lastname or '?'), dob = info.birthdate }
    end
    return result, total
end

AddEventHandler('QBCore:Server:PlayerLoaded', function(player)
    if player and player.PlayerData then
        TriggerEvent('kartik-ambulancejob:bridge:playerLoaded', player.PlayerData.source)
    end
end)

AddEventHandler('QBCore:Server:OnPlayerUnload', function(src)
    TriggerEvent('kartik-ambulancejob:bridge:playerUnloaded', src or source)
end)

AddEventHandler('QBCore:Server:OnJobUpdate', function(src)
    TriggerEvent('kartik-ambulancejob:bridge:jobUpdated', src)
end)

AddEventHandler('QBCore:Server:SetDuty', function(src)
    TriggerEvent('kartik-ambulancejob:bridge:jobUpdated', src)
end)
