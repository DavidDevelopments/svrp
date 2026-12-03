if GetResourceState('es_extended') ~= 'started' then return end

ESX = ESX or exports.es_extended:getSharedObject()

PlayerData = {}
Jobs = {}

local function updatePlayerData(data)
    if not data or not next(data) then return false end
    PlayerData = {
        name = data.firstName .. " " .. data.lastName,
        phone = "0000000000",
        gender = data.gender == 1 and "Female" or "Male",
        citizenid = data.identifier,
        jobData = {
            name = data.job.name,
            label = data.job.label,
            grade = {
                name = data.job.grade_name,
                level = data.job.grade
            },
            isBoss = data.job.grade_name == "boss" or false,
            onDuty = data.job.onduty
        }
    }
end

CreateThread(function()
    while not ESX.IsPlayerLoaded() do
        Wait(1000)
    end
    updatePlayerData(ESX.GetPlayerData())
    getJobs()

end)

RegisterNetEvent('esx:playerLoaded', function()
    Wait(1500)
    updatePlayerData(ESX.GetPlayerData())
    TriggerServerEvent("kartik-policejob:server:PlayerLoaded")
    getJobs()
    Wait(1000)
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

RegisterNetEvent('esx:setJob', function(job, lastJob)
    Wait(2500)
    updatePlayerData(ESX.GetPlayerData())
    Wait(1000)
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

RegisterNetEvent('QBCore:Client:SetDuty', function(state)
    PlayerData.jobData.onDuty = state 
    TriggerEvent('kartik-policejob:client:jobUpdated')
end)

function getVehicleDisplayName(hash)
    return GetDisplayNameFromVehicleModel(hash)
end

exports('getVehicleDisplayName', getVehicleDisplayName)

function GetPlayerData()
    return PlayerData
end

exports('GetPlayerData', GetPlayerData)

function getJobs()
    local sharedJobs
    for _ = 1, 3 do
        local ok, response = pcall(lib.callback.await, "kartik-policejob:server:getESXFrameworkJobs", false)
        if ok and type(response) == 'table' and next(response) then
            sharedJobs = response
            break
        end
        Wait(2000)
    end
    if not sharedJobs then return end
    Jobs = {}
    for job, jobData in pairs(sharedJobs) do
        local roles = {}
        for grade, data in pairs(jobData.grades or {}) do
            local role = {
                grade = grade,
                label = data.name
            }
            table.insert(roles, role)
        end
        local data = {
            name = job,
            label = jobData.label,
            grades = roles
        }
        table.insert(Jobs, data)
    end
end

function returnJobs()
    return Jobs
end

function IsPlayerLoggedIn()
    return ESX.IsPlayerLoaded()
end

exports('returnJobs', returnJobs)
exports('IsPlayerLoggedIn', IsPlayerLoggedIn)