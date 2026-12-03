Bridge = Bridge or {}

local adapters = {
    qbx_management = function(job) exports.qbx_management:OpenBossMenu('job') end,
    ['qb-management'] = function(job) TriggerEvent('qb-bossmenu:client:OpenMenu') end,
    esx_society = function(job) TriggerEvent('esx_society:openBossMenu', job, function() end, { wash = false }) end,
}
local order = { 'qbx_management', 'qb-management', 'esx_society' }

Bridge.Boss = {}

function Bridge.Boss.Open(job)
    local adapter
    for _, name in ipairs(order) do
        if GetResourceState(name) == 'started' then adapter = adapters[name] break end
    end
    if not adapter then return false end
    adapter(job)
    return true
end
