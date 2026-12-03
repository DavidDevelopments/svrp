if not detectCore('qbx_core') then return end

policeCount = 0

local function formatPlayerData(PlayerData)
    if not PlayerData or not next(PlayerData) then return false end
    local money = PlayerData.money or {}
    return {
        source = PlayerData.source,
        citizenId = PlayerData.citizenid,
        license = PlayerData.license,
        firstName = PlayerData.charinfo.firstname,
        lastName =  PlayerData.charinfo.lastname,
        name = PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname,
        phone = PlayerData.charinfo.phone,
        bank = money.bank or 0,
        cash = money.cash or 0,
        jobData = {
            name = PlayerData.job.name,
            label = PlayerData.job.label,
            grade = {
                name = PlayerData.job.grade.name,
                level = PlayerData.job.grade.level
            },
            isBoss = PlayerData.job.isboss,
            onDuty = PlayerData.job.onduty
        },
        metadata = PlayerData.metadata,
        callsign = PlayerData.metadata and PlayerData.metadata.callsign,
    }
end

function GetPlayerByCitizenId(citizenid)
    local player = exports.qbx_core:GetPlayerByCitizenId(citizenid)
    if not player then return false end
    return formatPlayerData(player.PlayerData)
end

function GetOfflinePlayerByCitizenId(citizenid)
    local player = exports.qbx_core:GetOfflinePlayer(citizenid)
    if not player then return false end
    return formatPlayerData(player.PlayerData)
end

function GetPlayerData(source)
    local player = exports.qbx_core:GetPlayer(source)
    if not player then return false end
    return formatPlayerData(player.PlayerData)
end

function AddPlayerBank(citizenId, totalamount, reason)
    local player = exports.qbx_core:GetPlayerByCitizenId(citizenId)
    if not player then
        player = exports.qbx_core:GetOfflinePlayer(citizenId)
        if not player or not player.PlayerData then return false end
        local bank = player.PlayerData.money.bank or 0
        local newBank = bank + totalamount
        return MySQL.update.await('UPDATE players SET money = ? WHERE citizenid = ?', {
            json.encode({
                crypto = player.PlayerData.money.crypto,
                cash = player.PlayerData.money.cash,
                bank = newBank
            }), citizenId
        }) > 0
    end
    return player.Functions.AddMoney("bank", totalamount, reason)
end

function RemovePlayerBank(citizenId, totalamount, reason)
    local player = exports.qbx_core:GetPlayerByCitizenId(citizenId)
    if not player then
        player = exports.qbx_core:GetOfflinePlayer(citizenId)
        if not player or not player.PlayerData then return false end
        local bank = player.PlayerData.money.bank or 0
        local newBank = bank - totalamount
        return MySQL.update.await('UPDATE players SET money = ? WHERE citizenid = ?', {
            json.encode({
                crypto = player.PlayerData.money.crypto,
                cash = player.PlayerData.money.cash,
                bank = newBank
            }), citizenId
        }) > 0
    end
    return player.Functions.RemoveMoney("bank", totalamount, reason)
end

function RemovePlayerCash(src, totalCash, reason)
    return exports.qbx_core:RemoveMoney(src, "cash", totalCash, reason)
end

function AddPlayerCash(src, totalCash, reason)
    return exports.qbx_core:AddMoney(src, "cash", totalCash, reason)
end

function InsertVehicleIntoDB(license, citizenId, model, props, plate)
    MySQL.insert.await(
        "INSERT INTO player_vehicles (license, citizenid, vehicle, hash, mods, plate, garage) VALUES(?, ?, ?, ?, ?, ?, ?)",
        {license, citizenId, model, joaat(model), props, plate, Config.DefaultGarage})
end

function fetchPlate(plate)
    return MySQL.scalar.await('SELECT plate FROM player_vehicles WHERE plate = ?', { plate })
end

function IsVehicleOwned(plate)
    if not plate then return false end
    plate = cleanPlate(plate)
    
    if OwnershipCache[plate] ~= nil then
        return OwnershipCache[plate]
    end

    if _G.VehicleCache and _G.VehicleCache[plate] then 
        OwnershipCache[plate] = true
        return true 
    end

    -- 3. Fallback to DB query
    local result = MySQL.scalar.await("SELECT 1 FROM player_vehicles WHERE REPLACE(UPPER(plate), ' ', '') = ? OR REPLACE(UPPER(fakeplate), ' ', '') = ?", {plate, plate})
    local isOwned = result ~= nil
    
    -- Populate cache
    OwnershipCache[plate] = isOwned
    return isOwned
end

function getJobs()
    local sharedJobs = exports.qbx_core:GetJobs()
    return sharedJobs or {}
end

function GetGroupMembers(group)
    local players = MySQL.query.await("SELECT citizenid, job, charinfo FROM `players` WHERE `job` LIKE '%" .. group .. "%'", {})
    if not players or #players == 0 then
        return {}
    end
    local employees = {}
    for _, player in ipairs(players) do
        local citizenId = player.citizenid
        local jobData = json.decode(player.job)
        local charinfo = json.decode(player.charinfo)
        if jobData and jobData.name == group then
            local name = "Unknown"
            if charinfo then
                name = charinfo.firstname .. " " .. charinfo.lastname
            end
            
            local isOnline = exports.qbx_core:GetPlayerByCitizenId(citizenId) ~= nil
            
            local employeeData = {
                citizenId = citizenId,
                name = name,
                rankIndex = tonumber(jobData.grade.level) or 0,
                status = isOnline and 'Active' or 'Inactive'
            }
            table.insert(employees, employeeData)
        end
    end
    return employees
end

function SetPlayerJob(citizenId, job, grade)
    local player = exports.qbx_core:GetPlayerByCitizenId(citizenId)
    if player then
        exports.qbx_core:SetJob(citizenId, job, grade)
        return true
    else
        -- Handle offline player
        local sharedJobs = exports.qbx_core:GetJobs()
        local jobInfo = sharedJobs[job]
        if not jobInfo then return false end
        
        local grade_clean = tonumber(grade)
        local gradeInfo = jobInfo.grades[tostring(grade_clean)] or jobInfo.grades[grade_clean]
        if not gradeInfo then return false end

        local newJobData = {
            name = job,
            label = jobInfo.label,
            onduty = jobInfo.onduty,
            type = jobInfo.type or 'none',
            grade = {
                name = gradeInfo.name,
                level = grade_clean
            },
            payment = gradeInfo.payment or 0,
            isboss = gradeInfo.isboss or false
        }

        local affected = MySQL.update.await('UPDATE players SET job = ? WHERE citizenid = ?', {
            json.encode(newJobData),
            citizenId
        })
        return affected > 0
    end
end

function RemovePlayerJob(citizenId)
    return SetPlayerJob(citizenId, "unemployed", 0)
end

function GetRealPlate(plate)
    if not plate then return nil end
    plate = cleanPlate(plate)

    -- 1. Check Plate Cache
    if PlateCache[plate] then
        return PlateCache[plate]
    end

    -- 2. Fallback to DB query
    local result = MySQL.single.await("SELECT plate FROM player_vehicles WHERE REPLACE(UPPER(plate), ' ', '') = ? OR REPLACE(UPPER(fakeplate), ' ', '') = ?", {plate, plate})
    local realPlate = plate
    if result then
        realPlate = cleanPlate(result.plate)
    end

    -- Populate cache
    PlateCache[plate] = realPlate
    return realPlate
end

function UpdateVehicleMods(plate, mods)
    plate = cleanPlate(plate)
    return MySQL.update.await("UPDATE player_vehicles SET mods = ? WHERE REPLACE(UPPER(plate), ' ', '') = ?", {
        json.encode(mods), plate
    }) > 0
end

function ToggleDuty(source, status)
    if status == nil then
        local player = exports.qbx_core:GetPlayer(source)
        status = not player.PlayerData.job.onduty
    end
    exports.qbx_core:SetJobDuty(source, status)
    SendNotification(source, 'Business Duty', 'You are now ' .. (status and 'On' or 'Off') .. ' duty', status and 'success' or 'error')
end

function IsAdmin(source)
    return exports.qbx_core:HasPermission(source, 'admin')
end

-- Resolve a plate to its registered owner. Returns { name, citizenid } or nil.
function GetVehicleOwner(plate)
    if not plate or plate == '' then return nil end
    plate = cleanPlate(plate)
    local row = MySQL.single.await(
        "SELECT citizenid FROM player_vehicles WHERE REPLACE(UPPER(plate), ' ', '') = ? LIMIT 1",
        { plate })
    if not row or not row.citizenid then return nil end
    local player = GetPlayerByCitizenId(row.citizenid) or GetOfflinePlayerByCitizenId(row.citizenid)
    local name = player and player.name
        or (player and ((player.firstName or '') .. ' ' .. (player.lastName or '')))
        or 'Unknown'
    return { name = name, citizenid = row.citizenid }
end

exports('IsAdmin', IsAdmin)
exports('GetGroupMembers', GetGroupMembers)
exports('getJobs', getJobs)
exports('GetPlayerByCitizenId', GetPlayerByCitizenId)
exports('GetPlayerData', GetPlayerData)
exports('GetOfflinePlayerByCitizenId', GetOfflinePlayerByCitizenId)
exports('RemovePlayerCash', RemovePlayerCash)
exports('AddPlayerCash', AddPlayerCash)
exports('InsertVehicleIntoDB', InsertVehicleIntoDB)
exports('fetchPlate', fetchPlate)
exports('IsVehicleOwned', IsVehicleOwned)
exports('GetRealPlate', GetRealPlate)
exports('UpdateVehicleMods', UpdateVehicleMods)
exports('cleanPlate', cleanPlate)
exports('RemovePlayerBank', RemovePlayerBank)
exports('AddPlayerBank', AddPlayerBank)
exports('SetPlayerJob', SetPlayerJob)
exports('RemovePlayerJob', RemovePlayerJob)
exports('ToggleDuty', ToggleDuty)
exports('GetVehicleOwner', GetVehicleOwner)

-- Set a metadata key (callsign, etc.) on the player's framework record. Uses the
-- same `metadata.callsign` slot MDT writes to so values stay in sync across resources.
function SetPlayerMetadata(citizenId, key, value)
    return exports.qbx_core:SetMetadata(citizenId, key, value)
end
exports('SetPlayerMetadata', SetPlayerMetadata)

-- Update framework table when vehicle is impounded/seized
function UpdateFrameworkImpoundState(plate, isSeized, fee, reason)
    -- Option A: Direct DB update (Default Qbox/QBCore: state 2 = normal impound, state 3 = seized/police hold)
    local state = isSeized and 3 or 2
    return MySQL.update.await(
        "UPDATE player_vehicles SET state = ? WHERE REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')",
        { state, plate }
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
    -- Default Qbox/QBCore: the car is spawned at the lot, so mark it out (state 0), not garaged
    return MySQL.update.await(
        "UPDATE player_vehicles SET state = 0 WHERE REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')",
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

-- Map of cleaned plate -> true (still impounded: state 2/3) / false (retrieved).
-- Plates that aren't player-owned are left out (unknown).
function GetFrameworkImpoundStates(plates)
    local rows = MySQL.query.await(
        "SELECT plate, state FROM player_vehicles WHERE REPLACE(UPPER(plate), ' ', '') IN (?)",
        { plates }) or {}
    local states = {}
    for _, r in ipairs(rows) do
        local s = tonumber(r.state)
        states[cleanPlate(r.plate)] = s == 2 or s == 3
    end
    return states
end
exports('GetFrameworkImpoundStates', GetFrameworkImpoundStates)


-- Unified duty-change hook: fan QBX duty events into a generic internal event.
AddEventHandler("QBCore:Server:OnJobUpdate", function(src, job)
    if not src or not job then return end
    TriggerEvent("kartik-policejob:bridge:dutyChanged", src, job.onduty == true)
end)
AddEventHandler("qbx_core:server:setDuty", function(state)
    TriggerEvent("kartik-policejob:bridge:dutyChanged", source, state == true)
end)

-- Character logout (multichar) keeps the same src, so playerDropped never fires.
AddEventHandler("QBCore:Server:OnPlayerUnload", function(src)
    TriggerEvent("kartik-policejob:bridge:playerUnloaded", tonumber(src) or source)
end)

AddEventHandler("QBCore:Server:PlayerLoaded", function(player)
    local src = player and player.PlayerData and player.PlayerData.source or source
    TriggerEvent("kartik-policejob:bridge:playerLoaded", tonumber(src))
end)

local function getAnyPlayer(citizenId)
    local player = exports.qbx_core:GetPlayerByCitizenId(citizenId)
    if player then return player, true end
    local ok, offline = pcall(function() return exports.qbx_core:GetOfflinePlayer(citizenId) end)
    if ok and offline and offline.PlayerData then return offline, false end
    return nil, false
end

function SearchCitizens(query, limit)
    local q = '%' .. query:lower() .. '%'
    local rows = MySQL.query.await(
        'SELECT citizenid, charinfo FROM players WHERE LOWER(citizenid) LIKE ? OR LOWER(charinfo) LIKE ? LIMIT ?',
        { q, q, limit }) or {}
    local list = {}
    for _, r in ipairs(rows) do
        local ok, ci = pcall(json.decode, r.charinfo or '{}')
        ci = ok and ci or {}
        list[#list + 1] = { citizenId = r.citizenid, name = ('%s %s'):format(ci.firstname or '', ci.lastname or '') }
    end
    return list
end

function GetCitizenLicenses(citizenId)
    local player = getAnyPlayer(citizenId)
    if not player then return nil end
    local metadata = player.PlayerData.metadata or {}
    return metadata.licences or {}
end

function SetCitizenLicense(citizenId, licenseType, granted)
    local player, online = getAnyPlayer(citizenId)
    if not player then return false end
    local metadata = player.PlayerData.metadata or {}
    local licences = metadata.licences or {}
    licences[licenseType] = granted
    if UpdateBridgeLicense then
        UpdateBridgeLicense(citizenId, licenseType, granted, online and player.PlayerData.source or false)
    end
    if online then
        exports.qbx_core:SetMetadata(citizenId, 'licences', licences)
        return true
    end
    metadata.licences = licences
    return MySQL.update.await('UPDATE players SET metadata = ? WHERE citizenid = ?', { json.encode(metadata), citizenId }) > 0
end
