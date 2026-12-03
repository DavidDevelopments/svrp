if GetResourceState('qb-core') ~= 'started' or GetResourceState('qbx_core') == 'started' then return end
Bridge = Bridge or {}
if Bridge.Framework then return end

local QBCore = exports['qb-core']:GetCoreObject()
local Framework = { name = 'qb' }
Bridge.Framework = Framework

function Framework.GetPlayerData()
    local pd = QBCore.Functions.GetPlayerData()
    if not pd or not pd.citizenid then return nil end
    local job = pd.job or {}
    return {
        identifier = pd.citizenid,
        name = ('%s %s'):format(pd.charinfo.firstname, pd.charinfo.lastname),
        gender = pd.charinfo.gender == 1 and 'female' or 'male',
        job = {
            name = job.name, label = job.label,
            grade = job.grade and job.grade.level or 0,
            gradeLabel = job.grade and job.grade.name or '',
            onDuty = job.onduty == true,
            isBoss = job.isboss == true,
        },
    }
end

function Framework.IsLoaded()
    return LocalPlayer.state.isLoggedIn == true
end

--- hunger or thirst at 0 (qb-core drains health then)
function Framework.IsStarving()
    local meta = (QBCore.Functions.GetPlayerData() or {}).metadata or {}
    return (meta.hunger or 100) <= 0 or (meta.thirst or 100) <= 0
end

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:loaded')
end)

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:unloaded')
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:jobUpdated')
end)

RegisterNetEvent('QBCore:Client:SetDuty', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:jobUpdated')
end)
