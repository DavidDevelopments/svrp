if GetResourceState('gksphone') ~= 'started' then return end
if not Config.GksphoneJobStatus then return end

local lastState = {}

local function sync()
    if not GetPoliceDepts or not GetOnDutyOfficers then return end
    for job in pairs(GetPoliceDepts()) do
        local open = #GetOnDutyOfficers(job) > 0
        if lastState[job] ~= open then
            local ok = pcall(function() exports.gksphone:JobStatusChange(job, open) end)
            if ok then lastState[job] = open end
        end
    end
end

AddEventHandler('kartik-policejob:bridge:dutyChanged', function()
    SetTimeout(500, sync)
end)

AddEventHandler('playerDropped', function()
    SetTimeout(1000, sync)
end)

CreateThread(function()
    Wait(5000)
    while true do
        sync()
        Wait(30000)
    end
end)
