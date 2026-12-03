if GetResourceState('qbx_core') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Framework then return end

local QBX = exports.qbx_core
local Framework = { name = 'qbx' }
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
    return normalize(QBX:GetPlayer(src))
end

function Framework.GetIdentifier(src)
    local player = QBX:GetPlayer(src)
    return player and player.PlayerData.citizenid
end

function Framework.GetSourceByIdentifier(identifier)
    local player = QBX:GetPlayerByCitizenId(identifier)
    return player and player.PlayerData.source
end

function Framework.GetNameByIdentifier(identifier)
    local player = QBX:GetPlayerByCitizenId(identifier) or QBX:GetOfflinePlayer(identifier)
    if not player then return nil end
    return ('%s %s'):format(player.PlayerData.charinfo.firstname, player.PlayerData.charinfo.lastname)
end

function Framework.GetDobByIdentifier(identifier)
    local player = QBX:GetPlayerByCitizenId(identifier) or QBX:GetOfflinePlayer(identifier)
    return player and player.PlayerData.charinfo and player.PlayerData.charinfo.birthdate or nil
end

function Framework.GetJobNamesByIdentifiers(identifiers)
    local result, offline = {}, {}
    for _, identifier in ipairs(identifiers) do
        local player = QBX:GetPlayerByCitizenId(identifier)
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
    local player = QBX:GetPlayer(src)
    return player and player.PlayerData.job.onduty == true
end

function Framework.SetDuty(src, state)
    QBX:SetJobDuty(src, state)
end

function Framework.SetJob(src, job, grade)
    local player = QBX:GetPlayer(src)
    if not player then return false end
    local ok = pcall(function() QBX:SetJob(player.PlayerData.citizenid, job, grade) end)
    if not ok then return player.Functions.SetJob(job, grade) ~= false end
    return true
end

function Framework.AddMoney(src, account, amount, reason)
    return QBX:AddMoney(src, account, amount, reason) ~= false
end

function Framework.RemoveMoney(src, account, amount, reason)
    return QBX:RemoveMoney(src, account, amount, reason) == true
end

function Framework.GetMoney(src, account)
    return QBX:GetMoney(src, account) or 0
end

function Framework.GetPlayers()
    local list = {}
    for src in pairs(QBX:GetQBPlayers()) do list[#list + 1] = src end
    return list
end

function Framework.IsAdmin(src)
    return QBX:HasPermission(src, 'admin') or QBX:HasPermission(src, 'god') or IsPlayerAceAllowed(src, Config.AdminAce)
end

function Framework.SetMetadata(src, key, value)
    QBX:SetMetadata(src, key, value)
end

--- deletes a character for good (admin Archive). Drops the player when they are on it.
function Framework.DeleteCharacter(identifier)
    return (pcall(function() QBX:DeleteCharacter(identifier) end))
end

--- unloads the active character (the multicharacter bridge reopens the menu)
function Framework.UnloadCharacter(src)
    QBX:Logout(src)
end

function Framework.GetMetadata(src, key)
    local player = QBX:GetPlayer(src)
    return player and player.PlayerData.metadata[key]
end

function Framework.RestoreNeeds(src)
    QBX:SetMetadata(src, 'hunger', 100)
    QBX:SetMetadata(src, 'thirst', 100)
    QBX:SetMetadata(src, 'stress', 0)
end

function Framework.TopUpNeeds(src, min)
    local player = QBX:GetPlayer(src)
    if not player then return end
    local meta = player.PlayerData.metadata or {}
    for _, key in ipairs({ 'hunger', 'thirst' }) do
        if (tonumber(meta[key]) or 100) < min then QBX:SetMetadata(src, key, min) end
    end
end

function Framework.SetDeathMetadata(src, state)
    QBX:SetMetadata(src, 'isdead', state == 'dead')
    QBX:SetMetadata(src, 'inlaststand', state == 'laststand')
end

function Framework.IsUsableItem(item)
    local ok, usable = pcall(function() return QBX:CanUseItem(item) end)
    return ok and usable and true or false
end

function Framework.CreateUsableItem(item, cb)
    QBX:CreateUseableItem(item, function(src, data)
        cb(src, data and data.slot, data and (data.metadata or data.info))
    end)
end

function Framework.GetJobs()
    local jobs = QBX:GetJobs() or {}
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
