if GetResourceState('qb-core') ~= 'started' then return end

QBCore = exports["qb-core"]:GetCoreObject()
Jobs = {}
PlayerData = {}
Gangs = {}

local function updatePlayerData(data)
    if not data or not next(data) then return false end
    PlayerData = {
        name = data.charinfo.firstname .. " " .. data.charinfo.lastname,
        phone = data.charinfo.phone,
        gender = data.charinfo.gender == 1 and "Female" or "Male",
        citizenid = data.citizenid,
        jobData = {
            name = data.job.name,
            label = data.job.label,
            grade = {
                name = data.job.grade.name,
                level = data.job.grade.level
            },
            isBoss = data.job.isboss,
            onDuty = data.job.onduty
        },
        gangData = {
            name = data.gang.name,
            label = data.gang.label,
            grade = {
                name = data.gang.grade.name,
                level = data.gang.grade.level
            },
            isBoss = data.job.isboss,
        },
        items = data.items
    }
end

CreateThread(function()
    updatePlayerData(QBCore.Functions.GetPlayerData())
    getJobs()

end)

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    Wait(1500)
    updatePlayerData(QBCore.Functions.GetPlayerData())
    TriggerServerEvent("kartik-policejob:server:PlayerLoaded")
    getJobs()
    Wait(1000)
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function()
    updatePlayerData(QBCore.Functions.GetPlayerData())
    Wait(1000)
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

RegisterNetEvent('QBCore:Client:OnGangUpdate', function(gang)
    updatePlayerData(QBCore.Functions.GetPlayerData())
    Wait(1000)

end)

function getVehicleDisplayName(hash)
    if not hash then return "Unknown" end
    if QBCore and QBCore.Shared and QBCore.Shared.VehicleHashes then
        local displayName = QBCore.Shared.VehicleHashes[hash] and QBCore.Shared.VehicleHashes[hash].name or GetDisplayNameFromVehicleModel(hash)
        return displayName
    else
        return GetDisplayNameFromVehicleModel(hash)
    end
end

RegisterNetEvent('QBCore:Client:SetDuty', function(state)
    Wait(2000)
    if not PlayerData.jobData then return end
    PlayerData.jobData.onDuty = state 
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

function GetPlayerData()
    return PlayerData
end

function getJobs()
    Jobs = {}
    local sharedJobs = QBCore.Shared.Jobs
    for job, jobData in pairs(sharedJobs) do
        local roles = {}
        for grade, data in pairs(jobData.grades) do
            local role = {grade = grade, label = data.name }
            table.insert(roles, role)
        end
        local data = { name = job, label = jobData.label, grades = roles }
        table.insert(Jobs, data)
    end
end

function getGangs()
    Gangs = {}
    local sharedGangs = QBCore.Shared.Gangs
    for job, jobData in pairs(sharedGangs) do
        local roles = {}
        for grade, data in pairs(jobData.grades) do
            local role = {grade = grade, label = data.name }
            table.insert(roles, role)
        end
        local data = { name = job, label = jobData.label, grades = roles }
        table.insert(Gangs, data)
    end
end

function returnJobs()
    return Jobs
end

function returnGangs()
    return Jobs
end


function IsPlayerLoggedIn()
    return LocalPlayer.state.isLoggedIn
end

exports('returnGangs', returnGangs)
exports('returnJobs', returnJobs)
exports('getVehicleDisplayName', getVehicleDisplayName)
exports('isPlayerPolice', isPlayerPolice)
exports('GetPlayerData', GetPlayerData)
exports('IsPlayerLoggedIn', IsPlayerLoggedIn)