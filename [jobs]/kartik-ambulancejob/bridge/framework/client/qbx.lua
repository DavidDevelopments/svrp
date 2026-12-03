if GetResourceState('qbx_core') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Framework then return end

local Framework = { name = 'qbx' }
Bridge.Framework = Framework

function Framework.GetPlayerData()
    local pd = exports.qbx_core:GetPlayerData()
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

--- hunger or thirst at 0 (qbx_core drains health then)
function Framework.IsStarving()
    local state = LocalPlayer.state
    return (state.hunger or 100) <= 0 or (state.thirst or 100) <= 0
end

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:loaded')
end)

RegisterNetEvent('qbx_core:client:playerLoggedOut', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:unloaded')
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:jobUpdated')
end)

RegisterNetEvent('QBCore:Client:SetDuty', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:jobUpdated')
end)
