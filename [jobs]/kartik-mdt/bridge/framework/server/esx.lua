if not detectCore('es_extended') then
    return
end

local function formatPlayerData(PlayerData)
    if not PlayerData or not next(PlayerData) then
        return false
    end
    return {
        source = PlayerData.source,
        citizenId = PlayerData.identifier,
        firstName = PlayerData.variables.firstName,
        lastName = PlayerData.variables.lastName,
        name = PlayerData.variables.firstName .. " " .. (PlayerData.variables.lastName or ""),
        phone = (GetPhoneNumber and GetPhoneNumber(PlayerData.identifier, PlayerData.source)) or "0000000000",
        metadata = PlayerData.metadata,
        licences = PlayerData.metadata.licences,
        jobData = {
            name = PlayerData.job.name,
            label = PlayerData.job.label,
            onduty = (PlayerData.metadata and (PlayerData.metadata.onduty == 1 or PlayerData.metadata.onduty == true)) or false,
            grade = {
                name = PlayerData.job.grade_name,
                level = PlayerData.job.grade
            },
            isBoss = PlayerData.job.isBoss or false
        }
    }
end

function setJob(citizenId, department, rank)
    local player = ESX.GetPlayerFromIdentifier(citizenId)
    if player then
        player.setJob(department, rank, true)
    end

    local sharedJobs = ESX.GetJobs()
    local sharedJobData = sharedJobs and sharedJobs[department]
    if not sharedJobData then
        return
    end
    local sharedGradeData = sharedJobData.grades and sharedJobData.grades[tostring(rank)]
    if not sharedGradeData then
        return
    end
    return MySQL.update.await("update users set job = @job, job_grade = @job_grade where identifier = @citizenid", {
        job = department,
        job_grade = rank,
        citizenid = citizenId
    })
end

function removeBankMoney(citizenId, amount)
    local player = ESX.GetPlayerFromIdentifier(citizenId)
    if player then
        player.removeAccountMoney('bank', amount)
        return true
    else
        return false
    end
end

function setMetadata(citizenId, key, value)
    local player = ESX.GetPlayerFromIdentifier(citizenId)
    local metaValue = value
    if type(value) == 'boolean' then
        metaValue = value and 1 or 0
    end

    if player then
        if player.setMeta then
            player.setMeta(key, metaValue)
        else
            local metadata = (player.getMeta and player.getMeta()) or player.get('metadata') or {}
            metadata[key] = metaValue
            player.set('metadata', metadata)
        end

        local current = (player.getMeta and player.getMeta()) or player.get('metadata') or {}
        current[key] = metaValue
        return MySQL.update.await('UPDATE users SET metadata = ? WHERE identifier = ?', {
            json.encode(current),
            citizenId
        })
    end

    local result = MySQL.single.await('SELECT metadata FROM users WHERE identifier = ?', { citizenId })
    if not result then return false end
    local metadata = {}
    if result.metadata and result.metadata ~= "" then
        local ok, decoded = pcall(json.decode, result.metadata)
        if ok and type(decoded) == "table" then metadata = decoded end
    end
    metadata[key] = metaValue
    return MySQL.update.await('UPDATE users SET metadata = ? WHERE identifier = ?', {
        json.encode(metadata),
        citizenId
    })
end

function GetRawMetadata(identifier, key)
    if key == 'licences' then
        local licenses = {}
        local player = ESX.GetPlayerFromIdentifier(identifier)
        if player and player.source then
            local done, fetched = false, nil
            TriggerEvent('esx_license:getLicenses', player.source, function(list)
                fetched = list
                done = true
            end)
            local waited = 0
            while not done and waited < 500 do
                Wait(10); waited = waited + 10
            end
            if type(fetched) == 'table' then
                for _, lic in ipairs(fetched) do
                    if lic.type then licenses[lic.type] = true end
                end
                return licenses
            end
        end

        local results = MySQL.query.await('SELECT type FROM user_licenses WHERE owner = ?', { identifier })
        if results then
            for _, row in ipairs(results) do
                licenses[row.type] = true
            end
        end
        return licenses
    end

    local player = ESX.GetPlayerFromIdentifier(identifier)
    if player then
        if player.getMeta then
            local val = player.getMeta(key)
            if val ~= nil then
                if key == 'onduty' then
                    return val == 1 or val == true
                end
                return val
            end
        end
        local md = player.get and player.get('metadata')
        if md then
            local val = md[key]
            if key == 'onduty' then
                return val == 1 or val == true
            end
            return val
        end
    end

    local result = MySQL.single.await('SELECT metadata FROM users WHERE identifier = ?', { identifier })
    if result and result.metadata then
        local ok, metadata = pcall(json.decode, result.metadata)
        if ok and type(metadata) == "table" then
            local val = metadata[key]
            if key == 'onduty' then
                return val == 1 or val == true
            end
            return val
        end
    end
    return nil
end

function GetPlayerByCitizenId(citizenid)
    local player = ESX.GetPlayerFromIdentifier(citizenid)
    if not player then
        return false
    end
    return formatPlayerData(player)
end

function GetOfflinePlayerByCitizenId(identifier)
    local player = ESX.GetPlayerFromIdentifier(identifier)
    if player then
        return formatPlayerData(player)
    end

    local result = MySQL.single.await(
        [[SELECT identifier, firstname, lastname, dateofbirth, sex, job, job_grade, 
                 phone_number, metadata 
          FROM users WHERE identifier = ?]],
        { identifier }
    )

    if not result then
        return false
    end

    local decodedMetadata = {}
    if result.metadata and result.metadata ~= "" then
        local ok, data = pcall(json.decode, result.metadata)
        if ok and type(data) == "table" then
            decodedMetadata = data
        end
    end
    decodedMetadata.licences = decodedMetadata.licences or {}

    local offlinePlayer = {
        source     = 0,
        identifier = result.identifier,
        variables  = {
            firstName   = result.firstname,
            lastName    = result.lastname,
            dateOfBirth = result.dateofbirth,
            sex         = result.sex,
            phone_number= result.phone_number
        },
        metadata   = decodedMetadata,
        job        = {
            name       = result.job or "unemployed",
            label      = result.job or "Unemployed",
            grade_name = tostring(result.job_grade or "0"),
            grade      = result.job_grade or 0,
            isBoss     = false
        }
    }

    return formatPlayerData(offlinePlayer)
end

function GetPlayerData(source)
    local player = ESX.GetPlayerFromId(source)
    if not player then
        return false
    end
    return formatPlayerData(player)
end

function UpdateLicense(citizenId, licenseType, Status)
    local player = ESX.GetPlayerFromIdentifier(citizenId)
    local target = player and player.source

    if Status == "approved" then
        if target then
            TriggerEvent('esx_license:addLicense', target, licenseType, function() end)
        end
        local exists = MySQL.scalar.await('SELECT COUNT(*) FROM user_licenses WHERE type = ? AND owner = ?', {licenseType, citizenId})
        if exists == 0 then
            return MySQL.insert.await('INSERT INTO user_licenses (type, owner) VALUES (?, ?)', {licenseType, citizenId}) ~= nil
        end
        return true
    else
        if target then
            TriggerEvent('esx_license:removeLicense', target, licenseType, function() end)
        end
        return MySQL.update.await('DELETE FROM user_licenses WHERE type = ? AND owner = ?', {licenseType, citizenId}) ~= nil
    end
end

function getWeaponDisplayName(hash)
    local displayName = ESX.GetWeaponLabel(hash)
    return displayName or (getItemName and getItemName(hash)) or hash
end

lib.callback.register("kartik-mdt:server:getESXFrameworkJobs", function(source, citizenId)
    if Jobs then
        return Jobs
    else
        return {}
    end
end)

function GetJobGrades(jobName)
    local sharedJobs = ESX.GetJobs()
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
    return ESX.GetJobs()
end

function GetSharedVehicles()
    return {} -- ESX typically handles vehicles through custom shops/lookups
end

function GetEmployees(jobName)
    local result = MySQL.query.await('SELECT identifier, firstname, lastname, job, job_grade FROM users WHERE job = ?', { jobName })
    local employees = {}
    if result then
        local sharedJobs = ESX.GetJobs()
        local jobData = sharedJobs[jobName]
        for _, row in ipairs(result) do
            local gradeLabel = tostring(row.job_grade)
            if jobData and jobData.grades[tostring(row.job_grade)] then
                gradeLabel = jobData.grades[tostring(row.job_grade)].label or jobData.grades[tostring(row.job_grade)].name
            end
            
            -- Check if online
            local isOnline = false
            local player = ESX.GetPlayerFromIdentifier(row.identifier)
            if player then isOnline = true end

            table.insert(employees, {
                citizenid = row.identifier,
                name = row.firstname .. ' ' .. row.lastname,
                job = row.job,
                grade = {
                    level = row.job_grade,
                    name = gradeLabel
                },
                isOnline = isOnline
            })
        end
    end
    return employees
end


function SetPlayerName(identifier, firstName, lastName)
    if not identifier or not firstName or not lastName then return false end

    local player = ESX.GetPlayerFromIdentifier(identifier)
    if player then
        player.set('firstName', firstName)
        player.set('lastName', lastName)
        MySQL.update.await('UPDATE users SET firstname = ?, lastname = ? WHERE identifier = ?', {
            firstName,
            lastName,
            identifier
        })
        return true
    else
        local result = MySQL.single.await('SELECT firstname, lastname FROM users WHERE identifier = ?', { identifier })
        if result then
            local update = MySQL.update.await('UPDATE users SET firstname = ?, lastname = ? WHERE identifier = ?', {
                firstName,
                lastName,
                identifier
            })
            return update and update > 0
        end
    end
    return false
end

CreateThread(function()
    Wait(6000)
    GetJobs()
end)

function IsPlayerAdmin(source)
    local player = ESX.GetPlayerFromId(source)
    if not player then return false end
    local group = player.getGroup()
    return group == 'admin' or group == 'superadmin' or group == '_dev' or IsPlayerAceAllowed(source, "command")
end

AddEventHandler('esx:playerLoaded', function(playerId)
    if EnsureDutyClockIn then
        SetTimeout(500, function() EnsureDutyClockIn(playerId) end)
    end
end)

function SetDuty(source, duty)
    local player = ESX.GetPlayerFromId(source)
    if not player then return false end

    setMetadata(player.identifier, 'onduty', duty)
    TriggerClientEvent('esx:setJob', source, player.job)
    return true
end

-- Vehicle state external override (see qbx.lua for docs). Default no-op.
function GetExternalVehicleState(plate)
    return nil
end

function ForfeitVehicle(plate)
    local row = MySQL.single.await("SELECT owner FROM owned_vehicles WHERE plate = ? OR TRIM(plate) = TRIM(?) LIMIT 1", { plate, plate })
    if not row then return false end
    local ok, removed = pcall(MySQL.update.await, "DELETE FROM owned_vehicles WHERE plate = ? OR TRIM(plate) = TRIM(?)", { plate, plate })
    if not ok or not removed or removed == 0 then return false end
    return true, row.owner
end

function GetCitizenVehicles(citizenid)
    local list = {}
    local result = MySQL.query.await("SELECT plate, vehicle, stored, parking FROM owned_vehicles WHERE owner = ?", {citizenid})
    for _, v in ipairs(result or {}) do
        local vehicleData = v.vehicle and json.decode(v.vehicle) or {}
        local model = vehicleData.model or "Unknown"
        table.insert(list, {
            plate = v.plate,
            model = model,
            state = (v.stored == 1 and "garage") or "out",
            garage = v.parking or "Unknown"
        })
    end
    return list
end
