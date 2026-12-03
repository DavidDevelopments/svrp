if GetResourceState('es_extended') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Framework then return end

local ESX = exports.es_extended:getSharedObject()
local Framework = { name = 'esx' }
Bridge.Framework = Framework

function Framework.GetPlayerData()
    local pd = ESX.GetPlayerData()
    if not pd or not pd.identifier then return nil end
    local job = pd.job or {}
    local onDuty = job.onDuty
    if onDuty == nil then onDuty = LocalPlayer.state['kaj:duty'] == true end
    return {
        identifier = pd.identifier,
        name = pd.firstName and ('%s %s'):format(pd.firstName, pd.lastName or '') or GetPlayerName(PlayerId()),
        gender = pd.sex == 'f' and 'female' or 'male',
        job = {
            name = job.name, label = job.label,
            grade = tonumber(job.grade) or 0,
            gradeLabel = job.grade_label or job.grade_name or '',
            onDuty = onDuty,
            isBoss = job.grade_name == 'boss',
        },
    }
end

function Framework.IsLoaded()
    return ESX.IsPlayerLoaded()
end

-- esx_status only pushes values on its tick, so cache them (esx_basicneeds drains health at 0)
local starving = false
AddEventHandler('esx_status:onTick', function(statuses)
    local empty = false
    for _, status in ipairs(statuses or {}) do
        if (status.name == 'hunger' or status.name == 'thirst') and (status.val or 1) <= 0 then empty = true end
    end
    starving = empty
end)

--- hunger or thirst at 0
function Framework.IsStarving()
    return starving
end

RegisterNetEvent('esx:playerLoaded', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:loaded')
end)

RegisterNetEvent('esx:onPlayerLogout', function()
    TriggerEvent('kartik-ambulancejob:bridge:client:unloaded')
end)

RegisterNetEvent('esx:setJob', function()
    SetTimeout(250, function() TriggerEvent('kartik-ambulancejob:bridge:client:jobUpdated') end)
end)

AddStateBagChangeHandler('kaj:duty', ('player:%s'):format(GetPlayerServerId(PlayerId())), function()
    SetTimeout(0, function() TriggerEvent('kartik-ambulancejob:bridge:client:jobUpdated') end)
end)
