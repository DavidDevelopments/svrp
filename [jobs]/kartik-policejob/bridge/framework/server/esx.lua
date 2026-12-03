if not detectCore('es_extended') then return end

ESX = ESX or exports.es_extended:getSharedObject()

onDuty = onDuty or {}

local function formatPlayerData(PlayerData)
    if not PlayerData or not next(PlayerData) then
        return false
    end
     local accounts = {}
    for _, acc in ipairs(PlayerData.accounts) do
        accounts[acc.name] = acc.money
    end
    return {
        source = PlayerData.source,
        license = PlayerData.identifier,
        citizenId = PlayerData.identifier,
        firstName = PlayerData.variables.firstName,
        lastName = PlayerData.variables.lastName,
        name = PlayerData.variables.firstName .. " " .. (PlayerData.variables.lastName or ""),
        phone = "0000000000",
        bank = accounts["bank"] or 0,
        cash = accounts["money"] or 0,
        jobData = {
            name = PlayerData.job.name,
            label = PlayerData.job.label,
            grade = {
                name = PlayerData.job.grade_name,
                level = PlayerData.job.grade
            },
            isBoss = PlayerData.job.grade_name == "boss" or false,
            onDuty = onDuty[PlayerData.source] == true
        },
        metadata = PlayerData.metadata,
        callsign = PlayerData.metadata and PlayerData.metadata.callsign,
    }
end

function GetPlayerByCitizenId(citizenid)
    local player = ESX.GetPlayerFromIdentifier(citizenid)
    if not player then
        return false
    end
    return formatPlayerData(player)
end

function GetOfflinePlayerByCitizenId(citizenid)
    local player = ESX.GetPlayerFromIdentifier(citizenid)
    if not player then
        return false
    end
    return formatPlayerData(player)
end

function GetPlayerData(source)
    local player = ESX.GetPlayerFromId(source)
    if not player then
        return false
    end
    return formatPlayerData(player)
end

function AddPlayerBank(citizenId, totalamount, reason)
    local player = ESX.GetPlayerFromIdentifier(citizenId)

    if not player then
        local accountsJson = MySQL.scalar.await(
            "SELECT accounts FROM users WHERE identifier = ?",
            { citizenId }
        )

        if not accountsJson then return false end

        local accounts = json.decode(accountsJson)
        accounts.bank = (accounts.bank or 0) + totalamount

        return MySQL.update.await(
            "UPDATE users SET accounts = ? WHERE identifier = ?",
            { json.encode(accounts), citizenId }
        ) > 0
    end

    local success, result = pcall(function()
        return player.addAccountMoney("bank", totalamount, reason)
    end)
    if not success then
        return false
    end

    return true
end

function RemovePlayerBank(citizenId, totalamount, reason)
    local player = ESX.GetPlayerFromIdentifier(citizenId)

    if not player then
        local accountsJson = MySQL.scalar.await(
            "SELECT accounts FROM users WHERE identifier = ?",
            { citizenId }
        )

        if not accountsJson then return false end

        local accounts = json.decode(accountsJson)
        accounts.bank = (accounts.bank or 0) - totalamount

        return MySQL.update.await(
            "UPDATE users SET accounts = ? WHERE identifier = ?",
            { json.encode(accounts), citizenId }
        ) > 0
    end

    local success, result = pcall(function()
        return player.removeAccountMoney("bank", totalamount, reason)
    end)
    if not success then
        return false
    end

    return true
end

function RemovePlayerCash(src, totalCash, reason)
    local xPlayer = ESX.GetPlayerFromId(src)
    accountType = "money"
    local balance = xPlayer.getAccount(accountType)
    if balance.money < totalCash then
        return false
    end
    local success, result = pcall(function()
        return xPlayer.removeAccountMoney(accountType, totalCash, reason)
    end)
    if not success then
        return false
    end

    return true
end

function AddPlayerCash(src, totalCash, reason)
    local xPlayer = ESX.GetPlayerFromId(src)
    accountType = "money"
    local success, result = pcall(function()
        return xPlayer.addAccountMoney(accountType, amount, reason)
    end)
    if not success then
        return false
    end

    return true
end

function InsertVehicleIntoDB(license, citizenId, model, props, plate)
    MySQL.insert.await(
        "INSERT INTO owned_vehicles (owner, vehicle, plate, garage) VALUES(?, ?, ?, ?)",
        {license, props, plate, Config.DefaultGarage})
end

function fetchPlate(plate)
    return MySQL.scalar.await("SELECT plate FROM owned_vehicles WHERE plate = ?", { plate })
end

function GetCopCount()
    return #ESX.GetExtendedPlayers('job', 'police')
end

local function getJobsFromDatabase()
    local jobs = {}
    local ok, rows = pcall(MySQL.query.await, 'SELECT name, label FROM jobs')
    if not ok or type(rows) ~= 'table' then return jobs end
    for _, row in ipairs(rows) do
        jobs[row.name] = { name = row.name, label = row.label, grades = {} }
    end
    local gradesOk, grades = pcall(MySQL.query.await, 'SELECT job_name, grade, name, label, salary FROM job_grades')
    if gradesOk and type(grades) == 'table' then
        for _, g in ipairs(grades) do
            local job = jobs[g.job_name]
            if job then
                job.grades[tostring(g.grade)] = { job_name = g.job_name, grade = g.grade, name = g.name, label = g.label, salary = g.salary }
            end
        end
    end
    return jobs
end

function getJobs()
    local ok, sharedJobs = pcall(function() return ESX.GetJobs() end)
    if ok and type(sharedJobs) == 'table' and next(sharedJobs) then
        return sharedJobs
    end
    return getJobsFromDatabase()
end

function GetGroupMembers(group)
    local players = MySQL.query.await("SELECT identifier, job, job_grade, firstname, lastname FROM `users` WHERE `job` = ?", { group })
    if not players or #players == 0 then
        return {}
    end
    local employees = {}
    for _, player in ipairs(players) do
        local xPlayer = ESX.GetPlayerFromIdentifier(player.identifier)
        local isOnline = xPlayer ~= nil
        
        local employeeData = {
            citizenId = player.identifier,
            name = player.firstname .. " " .. player.lastname,
            rankIndex = tonumber(player.job_grade) or 0,
            status = isOnline and 'Active' or 'Inactive'
        }
        table.insert(employees, employeeData)
    end
    return employees
end

function SetPlayerJob(citizenId, job, grade)
    local xPlayer = ESX.GetPlayerFromIdentifier(citizenId)
    if xPlayer then
        xPlayer.setJob(job, grade)
        return true
    else
        return MySQL.update.await('UPDATE users SET job = ?, job_grade = ? WHERE identifier = ?', {
            job, grade, citizenId
        }) > 0
    end
end

function RemovePlayerJob(citizenId)
    return SetPlayerJob(citizenId, "unemployed", 0)
end


function IsVehicleOwned(plate)
    if not plate then return false end
    plate = cleanPlate(plate)

    if OwnershipCache[plate] ~= nil then
        return OwnershipCache[plate]
    end

    local result = MySQL.scalar.await("SELECT plate FROM owned_vehicles WHERE REPLACE(UPPER(plate), ' ', '') = ? ", { plate })
    local isOwned = result ~= nil

    OwnershipCache[plate] = isOwned
    return isOwned
end

function GetRealPlate(plate)
    if not plate then return nil end
    plate = cleanPlate(plate)

    if PlateCache[plate] then
        return PlateCache[plate]
    end

    local result = MySQL.single.await("SELECT plate FROM owned_vehicles WHERE REPLACE(UPPER(plate), ' ', '') = ?", {plate})
    local realPlate = plate
    if result then
        realPlate = cleanPlate(result.plate)
    end

    PlateCache[plate] = realPlate
    return realPlate
end

function UpdateVehicleMods(plate, mods)
    plate = cleanPlate(plate)
    return MySQL.update.await("UPDATE owned_vehicles SET vehicle = ? WHERE REPLACE(UPPER(plate), ' ', '') = ?", {
        json.encode(mods), plate
    }) > 0
end

function ToggleDuty(source, status)
    -- ESX doesn't have a native duty system, we trigger a dedicated event for the client to track it
    if status == nil then
        status = not onDuty[source]
    end
    if status then
        onDuty[source] = true
    else
        onDuty[source] = nil
    end
end

function IsAdmin(source)
    if not source or source <= 0 then return false end
    if IsPlayerAceAllowed(source, 'command') then return true end
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    local group = xPlayer.getGroup()
    return group == 'admin' or group == 'superadmin' or group == 'god'
end

lib.callback.register('kartik-policejob:server:getESXFrameworkJobs', function(source)
    return getJobs()
end)

-- Resolve a plate to its registered owner. Returns { name, citizenid } or nil.
function GetVehicleOwner(plate)
    if not plate or plate == '' then return nil end
    plate = cleanPlate(plate)
    local row = MySQL.single.await(
        "SELECT owner FROM owned_vehicles WHERE REPLACE(UPPER(plate), ' ', '') = ? LIMIT 1",
        { plate })
    if not row or not row.owner then return nil end
    local user = MySQL.single.await(
        'SELECT firstname, lastname FROM users WHERE identifier = ? LIMIT 1',
        { row.owner })
    local name = user
        and (((user.firstname or '') .. ' ' .. (user.lastname or '')):gsub('^%s+', ''):gsub('%s+$', ''))
        or 'Unknown'
    if name == '' then name = 'Unknown' end
    return { name = name, citizenid = row.owner }
end

exports('IsAdmin', IsAdmin)
exports('getJobs', getJobs)
exports('GetPlayerByCitizenId', GetPlayerByCitizenId)
exports('GetPlayerData', GetPlayerData)
exports('GetOfflinePlayerByCitizenId', GetOfflinePlayerByCitizenId)
exports('RemovePlayerCash', RemovePlayerCash)
exports('AddPlayerCash', AddPlayerCash)
exports('InsertVehicleIntoDB', InsertVehicleIntoDB)
exports('fetchPlate', fetchPlate)
exports('IsVehicleOwned', IsVehicleOwned)
exports('UpdateVehicleMods', UpdateVehicleMods)
exports('GetCopCount', GetCopCount)
exports('RemovePlayerBank', RemovePlayerBank)
exports('AddPlayerBank', AddPlayerBank)
exports('GetGroupMembers', GetGroupMembers)
exports('SetPlayerJob', SetPlayerJob)
exports('RemovePlayerJob', RemovePlayerJob)
exports('ToggleDuty', ToggleDuty)
exports('GetVehicleOwner', GetVehicleOwner)

function SetPlayerMetadata(citizenId, key, value)
    local player = ESX.GetPlayerFromIdentifier(citizenId)
    if player then
        if player.setMeta then
            player.setMeta(key, value)
        else
            local metadata = (player.getMeta and player.getMeta()) or player.get('metadata') or {}
            metadata[key] = value
            player.set('metadata', metadata)
        end
        return true
    end
    -- Offline fallback.
    return MySQL.update.await(
        "UPDATE users SET metadata = JSON_SET(COALESCE(metadata, '{}'), CONCAT('$.', ?), ?) WHERE identifier = ?",
        { key, value, citizenId })
end
exports('SetPlayerMetadata', SetPlayerMetadata)

-- Update framework table when vehicle is impounded/seized
function UpdateFrameworkImpoundState(plate, isSeized, fee, reason)
    -- Default/Standard ESX: stored = 0 (out of garage/impounded)
    return MySQL.update.await(
        "UPDATE owned_vehicles SET stored = 0 WHERE REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')",
        { plate }
    )

    -- Option B: Integration with kartik-garages (Uncomment below and comment out/remove Option A above if using kartik-garages)
    --[==[
    local lot = (Config and Config.GaragesImpoundLot) or 'impound'
    local state = isSeized and 3 or 2
    local ownerCanRetrieve = isSeized and 0 or 1
    local impoundData = {
        retrieval_date = os.date("%a %b %d %Y %H:%M:%S %Z", os.time()),
        retrieval_unix = os.time(),
        retrieval_cost = tonumber(fee) or 0,
        charname = "Police Department",
        reason = reason or "Impounded by Law Enforcement"
    }
    return MySQL.update.await(
        [[
            UPDATE player_vehicles
            SET state = ?, garage = ?, impound = 1, impound_retrievable = ?, impound_data = ?
            WHERE REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')
        ]],
        { state, lot, ownerCanRetrieve, json.encode(impoundData), plate }
    )
    --]==]
end
exports('UpdateFrameworkImpoundState', UpdateFrameworkImpoundState)

-- Update framework table when vehicle is released
function UpdateFrameworkReleaseState(plate)
    -- Default/Standard ESX: the car is spawned at the lot, so it stays out (stored = 0)
    return MySQL.update.await(
        "UPDATE owned_vehicles SET stored = 0 WHERE REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')",
        { plate }
    )

    -- Option B: Integration with kartik-garages (Uncomment below and comment out/remove Option A above if using kartik-garages)
    --[==[
    return MySQL.update.await(
        [[
            UPDATE player_vehicles
            SET state = 0, impound = 0, impound_retrievable = 0, impound_paid = 0, impound_data = '{}'
            WHERE REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')
        ]],
        { plate }
    )
    --]==]
end
exports('UpdateFrameworkReleaseState', UpdateFrameworkReleaseState)

-- Standard ESX has no impound flag (stored = 0 is both "out" and "impounded"),
-- so only stored = 1 proves the car was collected. Everything else is unknown.
function GetFrameworkImpoundStates(plates)
    local rows = MySQL.query.await(
        "SELECT plate, stored FROM owned_vehicles WHERE REPLACE(UPPER(plate), ' ', '') IN (?)",
        { plates }) or {}
    local states = {}
    for _, r in ipairs(rows) do
        if tonumber(r.stored) == 1 then states[cleanPlate(r.plate)] = false end
    end
    return states
end
exports('GetFrameworkImpoundStates', GetFrameworkImpoundStates)


-- Character logout (multichar) keeps the same src, so playerDropped never fires.
AddEventHandler("esx:playerLogout", function(src)
    TriggerEvent("kartik-policejob:bridge:playerUnloaded", tonumber(src) or source)
end)

AddEventHandler("esx:playerLoaded", function(playerId)
    TriggerEvent("kartik-policejob:bridge:playerLoaded", tonumber(playerId) or source)
end)

function SearchCitizens(query, limit)
    local q = '%' .. query:lower() .. '%'
    local rows = MySQL.query.await(
        'SELECT identifier, firstname, lastname FROM users WHERE LOWER(identifier) LIKE ? OR LOWER(firstname) LIKE ? OR LOWER(lastname) LIKE ? LIMIT ?',
        { q, q, q, limit }) or {}
    local list = {}
    for _, r in ipairs(rows) do
        list[#list + 1] = { citizenId = r.identifier, name = ('%s %s'):format(r.firstname or '', r.lastname or '') }
    end
    return list
end

function GetCitizenLicenses(citizenId)
    local exists = MySQL.scalar.await('SELECT 1 FROM users WHERE identifier = ?', { citizenId })
    if not exists then return nil end
    local held = {}
    for _, row in ipairs(MySQL.query.await('SELECT type FROM user_licenses WHERE owner = ?', { citizenId }) or {}) do
        held[row.type] = true
    end
    return held
end

function SetCitizenLicense(citizenId, licenseType, granted)
    local player = ESX.GetPlayerFromIdentifier(citizenId)
    local target = player and player.source
    if granted then
        local exists = MySQL.scalar.await('SELECT COUNT(*) FROM user_licenses WHERE type = ? AND owner = ?', { licenseType, citizenId })
        if exists and exists > 0 then return true end
        if target then
            TriggerEvent('esx_license:addLicense', target, licenseType, function() end)
            return true
        end
        return MySQL.insert.await('INSERT INTO user_licenses (type, owner) VALUES (?, ?)', { licenseType, citizenId }) ~= nil
    end
    if target then
        TriggerEvent('esx_license:removeLicense', target, licenseType, function() end)
        return true
    end
    return MySQL.update.await('DELETE FROM user_licenses WHERE type = ? AND owner = ?', { licenseType, citizenId }) ~= nil
end
