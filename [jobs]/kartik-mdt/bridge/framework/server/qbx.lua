if not detectCore('qbx_core') then return end

local function formatPlayerData(PlayerData)
    if not PlayerData or not next(PlayerData) then return false end
    return {
        source = PlayerData.source,
        citizenId = PlayerData.citizenid,
        firstName = PlayerData.charinfo.firstname,
        lastName =  PlayerData.charinfo.lastname,
        name = PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname,
        phone = (GetPhoneNumber and GetPhoneNumber(PlayerData.citizenid, PlayerData.source)) or PlayerData.charinfo.phone,
        licences = PlayerData.metadata.licences,
        metadata = PlayerData.metadata,
        jobData = {
            name = PlayerData.job.name,
            label = PlayerData.job.label,
            onduty = PlayerData.job.onduty,
            grade = {
                name = PlayerData.job.grade.name,
                level = PlayerData.job.grade.level
            },
            isBoss = PlayerData.job.isboss or PlayerData.job.isBoss or false
        }
    }
end


function setJob(citizenId, department, rank)
    return exports["qbx_core"]:SetJob(citizenId, department, rank)
end

-- Qbox keeps every job a player has held in player_groups; SetJob only swaps the primary one,
-- so firing also has to drop them from the job group or they stay on the roster
function removeFromJob(citizenId, jobName)
    local ok, err = pcall(function() return exports["qbx_core"]:RemovePlayerFromJob(citizenId, jobName) end)
    if not ok then
        print(('[kartik-mdt] RemovePlayerFromJob failed for %s (%s): %s'):format(citizenId, jobName, tostring(err)))
    end
    return ok
end

function isJobMember(citizenId, jobName)
    local ok, members = pcall(function() return exports.qbx_core:GetGroupMembers(jobName, 'job') end)
    if not ok or type(members) ~= 'table' then return false end
    for _, member in ipairs(members) do
        if member.citizenid and string.lower(member.citizenid) == string.lower(citizenId) then
            return true
        end
    end
    return false
end

function removeBankMoney(citizenId, amount)
    local player = exports["qbx_core"]:GetPlayerByCitizenId(citizenId)
    if player then
        player.Functions.RemoveMoney('bank', amount)
        return true
    else
        return false
    end    
end

function getWeaponDisplayName(hash)
    local displayName = exports.qbx_core:GetWeapons(hash)?.label
    return displayName or (getItemName and getItemName(hash)) or hash
end

function setMetadata(citizenId, metadata, value)
    return exports["qbx_core"]:SetMetadata(citizenId, metadata, value)
end

function GetRawMetadata(citizenid, key)
    local okOnline, player = pcall(function() return exports.qbx_core:GetPlayerByCitizenId(citizenid) end)
    if okOnline and player and player.PlayerData and player.PlayerData.metadata then
        return player.PlayerData.metadata[key]
    end
    local ok, offline = pcall(function() return exports.qbx_core:GetOfflinePlayer(citizenid) end)
    if not ok then
        print(('[kartik-mdt] GetOfflinePlayer failed for %s: %s'):format(citizenid, tostring(offline)))
        return nil
    end
    if offline and offline.PlayerData and offline.PlayerData.metadata then
        return offline.PlayerData.metadata[key]
    end
    return nil
end

function GetPlayerByCitizenId(citizenid)
    local player = exports.qbx_core:GetPlayerByCitizenId(citizenid)
    if not player then return false end
    return formatPlayerData(player.PlayerData)
end

function GetOfflinePlayerByCitizenId(citizenid)
    local ok, player = pcall(function() return exports.qbx_core:GetOfflinePlayer(citizenid) end)
    if not ok then
        print(('[kartik-mdt] GetOfflinePlayer failed for %s: %s'):format(citizenid, tostring(player)))
        return false
    end
    if not player then return false end
    return formatPlayerData(player.PlayerData)
end

function GetPlayerData(source)
    local player = exports.qbx_core:GetPlayer(source)
    if not player then return false end
    return formatPlayerData(player.PlayerData)
end


function UpdateLicense(citizenId, licenseType, Status)
    if Status == "approved" then
        Status = true
    else
        Status = false
    end

    local player = exports.qbx_core:GetPlayerByCitizenId(citizenId)
    if player then
        local metadata = player.PlayerData.metadata
        local licenseTable = metadata.licences or {}
        licenseTable[licenseType] = Status
        
        if UpdateBridgeLicense then
            UpdateBridgeLicense(citizenId, licenseType, Status, player.PlayerData.source)
        end
        
        exports["qbx_core"]:SetMetadata(citizenId, 'licences', licenseTable)
        return true
    else
        local ok, offlinePlayer = pcall(function() return exports.qbx_core:GetOfflinePlayer(citizenId) end)
        if not ok then
            print(('[kartik-mdt] GetOfflinePlayer failed for %s: %s'):format(citizenId, tostring(offlinePlayer)))
            return false
        end
        if not offlinePlayer then
            return false
        end
        
        local metadata = offlinePlayer.PlayerData.metadata or {}
        if not metadata.licences then metadata.licences = {} end
        metadata.licences[licenseType] = Status
        
        local metadataJson = json.encode(metadata)
        if UpdateBridgeLicense then
            UpdateBridgeLicense(citizenId, licenseType, Status, false)
        end
        
        return MySQL.update.await("UPDATE players SET metadata = ? WHERE citizenid = ?", {
            metadataJson,
            citizenId
        })
    end
end

function SetPlayerName(citizenId, firstName, lastName)
    if not citizenId or not firstName or not lastName then return false end
    local player = exports.qbx_core:GetPlayerByCitizenId(citizenId)
    if player then
        local PlayerData = player.PlayerData
        if PlayerData and PlayerData.charinfo then
            PlayerData.charinfo.firstname = firstName
            PlayerData.charinfo.lastname = lastName
            player.Functions.SetPlayerData('charinfo', PlayerData.charinfo)
            return true
        end
        return false
    end
    local result = MySQL.single.await('SELECT charinfo FROM players WHERE citizenid = ?', { citizenId })
    if result and result.charinfo then
        local success, charInfo = pcall(json.decode, result.charinfo)
        if not success or type(charInfo) ~= "table" then return false end

        charInfo.firstname = firstName
        charInfo.lastname = lastName

        local update = MySQL.update.await('UPDATE players SET charinfo = ? WHERE citizenid = ?', {
            json.encode(charInfo),
            citizenId
        })
        return update and update > 0
    end

    return false
end
function GetJobGrades(jobName)
    local sharedJobs = exports.qbx_core:GetJobs()
    if not sharedJobs or not sharedJobs[jobName] then return {} end
    
    local grades = {}
    for level, data in pairs(sharedJobs[jobName].grades) do
        table.insert(grades, {
            level = tonumber(level),
            name = data.label or data.name
        })
    end
    
    table.sort(grades, function(a, b) return a.level < b.level end)
    return grades
end

function GetJobs()
    return exports.qbx_core:GetJobs()
end

function GetSharedVehicles()
    local success, result = pcall(function()
        return exports.qbx_core:GetVehicles()
    end)
    return success and result or {}
end

function GetEmployees(jobName)
    local employees = {}
    
    local pcallSuccess, members = pcall(function()
        return exports.qbx_core:GetGroupMembers(jobName, 'job')
    end)
    
    if pcallSuccess and members and type(members) == 'table' then
        for _, memberData in ipairs(members) do
            local citizenid = memberData.citizenid
            local gradeLevel = memberData.grade
            
            -- Get full player data (offline or online)
            local targetData = GetOfflinePlayerByCitizenId(citizenid)
            if targetData then
                local gradeLabel = targetData.jobData and targetData.jobData.grade.name or "Unknown"
                local actualGradeLevel = targetData.jobData and targetData.jobData.grade.level or gradeLevel
                local name = targetData.name or "Unknown"
                
                local isOnline = false
                if GetPlayerByCitizenId(citizenid) then 
                    isOnline = true 
                end

                table.insert(employees, {
                    citizenid = citizenid,
                    name = name,
                    job = jobName,
                    grade = {
                        level = actualGradeLevel,
                        name = gradeLabel
                    },
                    isOnline = isOnline
                })
            end
        end
    end
    return employees
end

function IsPlayerAdmin(source)
    return exports.qbx_core:HasPermission(source, 'admin') or exports.qbx_core:HasPermission(source, 'god') or IsPlayerAceAllowed(source, "command")
end

RegisterNetEvent('QBCore:Server:OnPlayerLoaded', function()
    local playerSource = source
    if EnsureDutyClockIn then
        SetTimeout(500, function() EnsureDutyClockIn(playerSource) end)
    end
end)

-- Character unload (multichar switch) - close any open duty row before the new char loads.
RegisterNetEvent('QBCore:Server:OnPlayerUnload', function(playerSource)
    if EnsureDutyClockOut then EnsureDutyClockOut(playerSource) end
end)

-- Duty boards / job updates bypass the MDT toggle - keep suspended or on-leave employees off duty.
AddEventHandler('QBCore:Server:SetDuty', function(playerSource, onDuty)
    if onDuty and EnforceDutyRestriction then EnforceDutyRestriction(playerSource) end
end)

AddEventHandler('QBCore:Server:OnJobUpdate', function(playerSource, job)
    if job and job.onduty and EnforceDutyRestriction then EnforceDutyRestriction(playerSource) end
end)

function SetDuty(source, duty)
    local player = exports.qbx_core:GetPlayer(source)
    if player then
        exports.qbx_core:SetJobDuty(player.PlayerData.citizenid, duty)
        return true
    end
    return false
end




-- Vehicle state external override.
-- Return a string state id (e.g. 'stolen', 'impounded') when this framework's
-- impound/stolen-vehicle system has authoritative info for the plate. Return nil
-- (or empty string) to let the MDT-managed state win. Default no-op.
function GetExternalVehicleState(plate)
    -- Example QBX impound integration (uncomment & adapt for your impound script):
    -- local row = MySQL.scalar.await('SELECT 1 FROM player_vehicles WHERE plate = ? AND state = 2', { plate })
    -- if row then return 'impounded' end
    return nil
end

function ForfeitVehicle(plate)
    local row = MySQL.single.await("SELECT citizenid FROM player_vehicles WHERE plate = ? OR TRIM(plate) = TRIM(?) LIMIT 1", { plate, plate })
    if not row then return false end
    local ok, removed = pcall(MySQL.update.await, "DELETE FROM player_vehicles WHERE plate = ? OR TRIM(plate) = TRIM(?)", { plate, plate })
    if not ok or not removed or removed == 0 then return false end
    return true, row.citizenid
end

function GetCitizenVehicles(citizenid)
    local list = {}
    local result = MySQL.query.await("SELECT plate, vehicle, state, garage FROM player_vehicles WHERE citizenid = ?", {citizenid})
    for _, v in ipairs(result or {}) do
        table.insert(list, {
            plate = v.plate,
            model = v.vehicle,
            state = (v.state == 0 and "out") or (v.state == 1 and "garage") or (v.state == 2 and "impounded") or "garage",
            garage = v.garage or "Unknown"
        })
    end
    return list
end
