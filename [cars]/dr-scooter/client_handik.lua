local MODEL <const> = joaat('labscoot')
local IK_ARM_LEFT <const>, IK_ARM_RIGHT <const> = 3, 4
local TASK_EXIT_VEHICLE <const> = 2
local BLEND_IN <const>, BLEND_OUT <const> = 150, 150

local GetVehiclePedIsIn <const> = GetVehiclePedIsIn
local GetIsTaskActive <const> = GetIsTaskActive
local IsPedRagdoll <const> = IsPedRagdoll
local SetIkTarget <const> = SetIkTarget

local flags = 4
local enabled = true

CreateThread(function()
    Wait(1000)
    SetHandlingFloat('labscoot', 'CHandlingData', 'fPetrolConsumptionRate', 0.0)
end)

local function ridingLabscoot(ped, veh)
    if veh == 0 or GetEntityModel(veh) ~= MODEL then return false end
    if GetPedInVehicleSeat(veh, -1) ~= ped then return false end
    return true
end

CreateThread(function()
    local current, boneL, boneR = 0, -1, -1

    while true do
        local wait = 250
        local ped <const> = PlayerPedId()
        local veh <const> = enabled and GetVehiclePedIsIn(ped, false) or 0

        if veh ~= current then
            current, boneL, boneR = 0, -1, -1

            if ridingLabscoot(ped, veh) then
                current = veh
                if GetEntityBoneIndexByName(veh, 'gripref_l') ~= -1 then
                    boneL, boneR = 41479, 41421
                else
                    boneL, boneR = 46652, 46530
                end
            end
        end

        if current ~= 0 then
            if GetIsTaskActive(ped, TASK_EXIT_VEHICLE) or IsPedRagdoll(ped) then
                current = 0
            else
                SetIkTarget(ped, IK_ARM_LEFT, current, boneL, 0.0, 0.0, 0.0, flags, BLEND_IN, BLEND_OUT)
                SetIkTarget(ped, IK_ARM_RIGHT, current, boneR, 0.0, 0.0, 0.0, flags, BLEND_IN, BLEND_OUT)
                wait = 0
            end
        end

        Wait(wait)
    end
end)

exports('labscootHandIkState', function() return enabled, flags end)

exports('setLabscootHandIk', function(state, ikFlags)
    enabled = state ~= false
    if type(ikFlags) == 'number' then flags = ikFlags end
    return enabled, flags
end)
