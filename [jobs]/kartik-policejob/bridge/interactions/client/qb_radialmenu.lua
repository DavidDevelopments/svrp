local function qbPoliceRunning()
    local state = GetResourceState('qb-policejob')
    return state == 'started' or state == 'starting'
end

local function canRestrain()
    local allowCivs = (Config.Cuffs or {}).AllowCivilians == true
    if not PoliceOnly(allowCivs) then return false end
    return HasPerm('cuff') or allowCivs
end

local actions = {
    ['police:client:CuffPlayer'] = function() if PoliceCuff then PoliceCuff('cuff') end end,
    ['police:client:CuffPlayerSoft'] = function() if PoliceCuff then PoliceCuff('ziptie') end end,
    ['police:client:EscortPlayer'] = function() if PoliceEscort then PoliceEscort() end end,
    ['police:client:PutPlayerInVehicle'] = function() if PoliceVehicle then PoliceVehicle(true) end end,
    ['police:client:PutInVehicle'] = function() if PoliceVehicle then PoliceVehicle(true) end end,
    ['police:client:SetPlayerOutVehicle'] = function() if PoliceVehicle then PoliceVehicle(false) end end,
}

for event, run in pairs(actions) do
    AddEventHandler(event, function()
        if qbPoliceRunning() or not canRestrain() then return end
        run()
    end)
end

AddEventHandler('police:client:SendPoliceEmergencyAlert', function()
    if qbPoliceRunning() then return end
    ExecuteCommand('police_panic')
end)
