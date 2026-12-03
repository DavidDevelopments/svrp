if not detectCore('es_extended') then return end

PlayerData = {}
Jobs = {}

local function updatePlayerData(data)
    if not data or not next(data) then return false end
    PlayerData = {
        name = data.firstName .. " " .. data.lastName,
        phone = (GetPhoneNumber and GetPhoneNumber(data.identifier)) or "0000000000",
        gender = data.gender == 1 and (locale?.female or "Female") or (locale?.male or "Male"),
        citizenid = data.identifier,
        jobData = {
            name = data.job.name,
            label = data.job.label,
            grade = {
                name = data.job.grade_name,
                level = data.job.grade
            },
            isBoss = data.job.isBoss or false,
            onDuty = data.job.onduty
        }
    }
end

CreateThread(function()
    while not ESX.IsPlayerLoaded() do
        Wait(1000)
    end
    updatePlayerData(ESX.GetPlayerData())
    Wait(2000)
    if RefreshActiveCalls then RefreshActiveCalls() end
end)

RegisterNetEvent('esx:playerLoaded', function()
    Wait(1500)
    updatePlayerData(ESX.GetPlayerData())
    createZones()
    if RefreshActiveCalls then RefreshActiveCalls() end
end)

RegisterNetEvent('esx:onPlayerLogout', function()
    if forceCloseUI then forceCloseUI() end
end)

RegisterNetEvent('esx:setJob', function(job, lastJob)
    Wait(2500)
    updatePlayerData(ESX.GetPlayerData())
    if RefreshActiveCalls then RefreshActiveCalls() end
    TriggerEvent('kartik-mdt:client:onJobUpdate', PlayerData.jobData)
end)

function getCurrentJob()
    if not PlayerData or not PlayerData.jobData then return false end
    local job = PlayerData.jobData
    return {
        job = job.name,
        jobLabel = job.label,
    }
end

function getCurrentJobRank()
    if not PlayerData then return false end
    local job = PlayerData.jobData.grade
    return {
        rankLabel = job.name,
        rank = job.level,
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
    local displayName = GetDisplayNameFromVehicleModel(numHash)
    if displayName and displayName ~= "CARNOTFOUND" and displayName ~= "UNKNOWN" then return displayName end
    local vehicleList = Config.VehicleList or {}
    return vehicleList[strModel] or vehicleList[numHash] or displayName
end

function getWeaponDisplayName(hash)
    local displayName = ESX.GetWeaponLabel(hash)
    return displayName or hash
end

RegisterNetEvent('kartik-mdt:client:updatePlayerDuty', function()
    PlayerData.jobData.onDuty = not PlayerData.jobData.onDuty 
    ToggleDuty(PlayerData.jobData.onDuty)
end)