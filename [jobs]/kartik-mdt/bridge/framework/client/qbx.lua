if not detectCore('qbx_core') then return end

PlayerData = {}
Jobs = {}

local function updatePlayerData(data)
    if not data or not next(data) then return false end
    PlayerData = {
        name = data.charinfo.firstname .. " " .. data.charinfo.lastname,
        phone = (GetPhoneNumber and GetPhoneNumber(data.citizenid)) or data.charinfo.phone,
        gender = data.charinfo.gender == 1 and (locale?.female or "Female") or (locale?.male or "Male"),
        citizenid = data.citizenid,
        jobData = {
            name = data.job.name,
            label = data.job.label,
            grade = {
                name = data.job.grade.name,
                level = data.job.grade.level
            },
            isBoss = data.job.isboss or data.job.isBoss or false,
            onDuty = data.job.onduty
        }
    }
end

CreateThread(function()
    updatePlayerData(QBX.PlayerData)
    Wait(2000)
    if RefreshActiveCalls then RefreshActiveCalls() end
end)

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    Wait(1500)
    updatePlayerData(QBX.PlayerData)
    if RefreshActiveCalls then RefreshActiveCalls() end
    createZones()
end)

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    if forceCloseUI then forceCloseUI() end
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(jobData)
    Wait(1500)
    updatePlayerData(QBX.PlayerData)
    
    local data = jobData
    if Config.Permissions[data.name] then
        PlayerData.jobData.onDuty = data.onduty -- To sync MDT and QBCore Duty
        ToggleDuty(data.onduty)
    end
    
    if RefreshActiveCalls then RefreshActiveCalls() end
    TriggerEvent('kartik-mdt:client:onJobUpdate', PlayerData.jobData)
end)

function getCurrentJob()
    if not PlayerData or not PlayerData.jobData then return false end
    local job = PlayerData.jobData
    return {
        job = job.name,
        jobLabel = job.label
    }
end

function getCurrentJobRank()
    if not PlayerData then return false end
    local job = PlayerData.jobData.grade
    return {
        rankLabel = job.name,
        rank = job.level
    }
end

function hasManagePermission()
    if not PlayerData then return false end
    local job = getCurrentJob().job
    local permissions = Config.Permissions[job]
    return permissions 
        and permissions['management_rank'] 
        and getCurrentJobRank().rank >= permissions['management_rank']
end

function getVehicleDisplayName(hash)
    if not hash then return "Unknown" end
    local numHash = tonumber(hash) or GetHashKey(hash)
    local strModel = tostring(hash)
    local displayName = exports.qbx_core:GetVehiclesByHash(numHash)?.name
    if not displayName then 
        displayName = GetDisplayNameFromVehicleModel(numHash)
        if displayName and displayName ~= "CARNOTFOUND" and displayName ~= "UNKNOWN" then return displayName end
        local vehicleList = Config.VehicleList or {}
        return vehicleList[strModel] or vehicleList[numHash] or displayName
    end
    return displayName
end

function getWeaponDisplayName(hash)
    local displayName = exports.qbx_core:GetWeapons(hash)?.label
    return displayName or "Unknown Weapon"
end

RegisterNetEvent('kartik-mdt:client:updatePlayerDuty', function()
    TriggerServerEvent('QBCore:ToggleDuty')
end)

RegisterNetEvent('QBCore:Client:SetDuty', function(state)
    local jobData = getCurrentJob()
    if not jobData then return end
    if Config.Permissions[jobData.job] then
        PlayerData.jobData.onDuty = state -- To sync MDT and QBCore Duty
        ToggleDuty(state)
    end
end)