if not detectCore('qb-core') then return end

QBCore = exports["qb-core"]:GetCoreObject()

local function formatPlayerData(PlayerData)
    if not PlayerData or not next(PlayerData) then return false end
    return {
        source = PlayerData.source,
        citizenId = PlayerData.citizenid,
        firstName = PlayerData.charinfo.firstname,
        lastName =  PlayerData.charinfo.lastname,
        name = PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname,
        phone = (GetPhoneNumber and GetPhoneNumber(PlayerData.citizenid, PlayerData.source)) or PlayerData.charinfo.phone,
        metadata = PlayerData.metadata,
        licences = PlayerData.metadata.licences,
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
    local player = QBCore.Functions.GetPlayerByCitizenId(citizenId)
    if player then
        player.Functions.SetJob(department, tonumber(rank))
    end

    local sharedJobData = QBCore.Shared.Jobs[department]
    if not sharedJobData then
        return
    end

    local sharedGradeData = sharedJobData.grades[rank]
    if not sharedGradeData then
        return
    end

    return MySQL.update.await("update players set job = @jobData where citizenid = @citizenid", {
        jobData = json.encode({
            label = sharedJobData.label,
            name = department,
            isboss = sharedGradeData.isboss or false,
            onduty = sharedJobData.defaultDuty,
            payment = sharedGradeData.payment,
            grade = {
                name = sharedGradeData.name,
                level = rank
            }
        }),
        citizenid = citizenId
    })
end

function setMetadata(citizenId, metadata, value)
    local player = QBCore.Functions.GetPlayerByCitizenId(citizenId)
    if player then
        return player.Functions.SetMetaData(metadata, value)
    end
end

function GetRawMetadata(citizenid, key)
    local okOnline, player = pcall(function() return QBCore.Functions.GetPlayerByCitizenId(citizenid) end)
    if okOnline and player and player.PlayerData and player.PlayerData.metadata then
        return player.PlayerData.metadata[key]
    end
    local okOffline, offline = pcall(function() return QBCore.Functions.GetOfflinePlayerByCitizenId(citizenid) end)
    if okOffline and offline and offline.PlayerData and offline.PlayerData.metadata then
        return offline.PlayerData.metadata[key]
    end
    return nil
end


function removeBankMoney(citizenId, amount)
    local player = QBCore.Functions.GetPlayerByCitizenId(citizenId)
    if player then
        player.Functions.RemoveMoney('bank', amount)
        return true
    else
        return false
    end
end

function GetPlayerByCitizenId(citizenid)
    local player = QBCore.Functions.GetPlayerByCitizenId(citizenid)
    if not player then
        return false
    end
    return formatPlayerData(player.PlayerData)
end

function GetOfflinePlayerByCitizenId(citizenid)
    local player = QBCore.Functions.GetOfflinePlayerByCitizenId(citizenid)
    if not player then
        return false
    end
    return formatPlayerData(player.PlayerData)
end

function GetPlayerData(source)
    local player = QBCore.Functions.GetPlayer(source)
    if not player then
        return false
    end
    return formatPlayerData(player.PlayerData)
end

function getWeaponDisplayName(hash)
    local displayName = QBCore.Shared.Weapons[hash]?.label
    return displayName or (getItemName and getItemName(hash)) or hash
end

function UpdateLicense(citizenId, licenseType, Status)
    if Status == "approved" then
        Status = true
    else
        Status = false
    end

    local player = QBCore.Functions.GetPlayerByCitizenId(citizenId)
    if player then
        local metadata = player.PlayerData.metadata
        local licenseTable = metadata.licences or {}
        licenseTable[licenseType] = Status
        
        if UpdateBridgeLicense then
            UpdateBridgeLicense(citizenId, licenseType, Status, player.PlayerData.source)
        end
        
        player.Functions.SetMetaData('licences', licenseTable)
        return true
    else
        local offlinePlayer = QBCore.Functions.GetOfflinePlayerByCitizenId(citizenId)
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
    local player = QBCore.Functions.GetPlayerByCitizenId(citizenId)
    if player then
        local charInfo = player.PlayerData?.charinfo
        if charInfo then
            charInfo.firstname = firstName
            charInfo.lastname = lastName
            player.Functions.SetPlayerData('charinfo', charInfo)
            return true
        end
        return false
    end
    local result = MySQL.single.await('SELECT charinfo FROM players WHERE citizenid = ?', { citizenId })
    if result and result.charinfo then
        local charInfo = json.decode(result.charinfo)
        if type(charInfo) ~= "table" then return false end
        charInfo.firstname = firstName
        charInfo.lastname = lastName
        local update = MySQL.update.await('UPDATE players SET charinfo = ? WHERE citizenid = ?', {
            json.encode(charInfo),
            citizenId
        })
        return update and update > 0
    end
end

function GetJobGrades(jobName)
    local sharedJobs = QBCore.Shared.Jobs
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
    return QBCore.Shared.Jobs
end

function GetSharedVehicles()
    return QBCore.Shared.Vehicles or {}
end

function GetEmployees(jobName)
    local result = MySQL.query.await('SELECT citizenid, charinfo, job FROM players WHERE job LIKE ?', { '%' .. jobName .. '%' })
    local employees = {}
    if result then
        for _, row in ipairs(result) do
            local jobData = row.job
            if type(jobData) == 'string' then
                local success, decoded = pcall(json.decode, jobData)
                if success and type(decoded) == 'table' then jobData = decoded end
            end
            
            if type(jobData) == 'table' and jobData.name == jobName then
                local charInfo = row.charinfo
                if type(charInfo) == 'string' then
                    local success, decoded = pcall(json.decode, charInfo)
                    if success and type(decoded) == 'table' then charInfo = decoded end
                end
                
                local gradeLabel = jobData.grade and jobData.grade.name or "Unknown"
                local gradeLevel = jobData.grade and jobData.grade.level or 0
                
                -- Check if online
                local isOnline = false
                local name = "Unknown"
                local player = GetPlayerByCitizenId(row.citizenid)
                if player then
                    isOnline = true
                    name = player.firstName .. ' ' .. player.lastName
                elseif type(charInfo) == 'table' then
                    name = (charInfo.firstname or '') .. ' ' .. (charInfo.lastname or '')
                end

                table.insert(employees, {
                    citizenid = row.citizenid,
                    name = name,
                    job = jobData.name,
                    grade = {
                        level = gradeLevel,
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
    return QBCore.Functions.HasPermission(source, 'admin') or QBCore.Functions.HasPermission(source, 'god') or IsPlayerAceAllowed(source, "command")
end

RegisterNetEvent('QBCore:Server:OnPlayerLoaded', function()
    local src = source
    if EnsureDutyClockIn then
        SetTimeout(500, function() EnsureDutyClockIn(src) end)
    end
end)

-- Character unload (multichar switch) - close any open duty row before the new char loads.
RegisterNetEvent('QBCore:Server:OnPlayerUnload', function(playerSource)
    local src = playerSource or source
    if EnsureDutyClockOut then EnsureDutyClockOut(src) end
end)

-- Duty boards / job updates bypass the MDT toggle - keep suspended or on-leave employees off duty.
AddEventHandler('QBCore:Server:SetDuty', function(src, onDuty)
    if onDuty and EnforceDutyRestriction then EnforceDutyRestriction(src) end
end)

AddEventHandler('QBCore:Server:OnJobUpdate', function(src, job)
    if job and job.onduty and EnforceDutyRestriction then EnforceDutyRestriction(src) end
end)

function SetDuty(source, duty)
    local player = QBCore.Functions.GetPlayer(source)
    if player then
        player.Functions.SetJobDuty(duty)
        return true
    end
    return false
end
-- Vehicle state external override (see qbx.lua for docs). Default no-op.
function GetExternalVehicleState(plate)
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
