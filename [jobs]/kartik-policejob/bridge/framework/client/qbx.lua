if GetResourceState('qbx_core') ~= 'started' then return end
Jobs = {}
Gangs = {}
PlayerData = {}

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
        }
    }
end

CreateThread(function()
    updatePlayerData(QBX.PlayerData)
    getJobs()
    getGangs()
end)

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    Wait(1500)
    updatePlayerData(QBX.PlayerData)
    TriggerServerEvent("kartik-policejob:server:PlayerLoaded")
    getJobs()
    getGangs()
    Wait(1000)
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function()
    updatePlayerData(QBX.PlayerData)
    Wait(1000)
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

RegisterNetEvent('QBCore:Client:OnGangUpdate', function(gang)
    updatePlayerData(QBX.PlayerData)
    Wait(1000)

end)

function getVehicleDisplayName(hash)
    local displayName = exports.qbx_core:GetVehiclesByHash(hash)?.name
    if not displayName then return GetDisplayNameFromVehicleModel(hash) end
    return displayName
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
    local sharedJobs = exports.qbx_core:GetJobs()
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
    local sharedGangs = exports.qbx_core:GetGangs()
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
    return Gangs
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