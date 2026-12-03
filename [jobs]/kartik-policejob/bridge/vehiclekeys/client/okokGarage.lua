if (GetResourceState('okokGarage') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    TriggerServerEvent("okokGarage:GiveKeys", plate)
end

function RemoveVehicleKeys(plate, veh)
    local source = GetPlayerServerId(PlayerId())
    TriggerServerEvent("okokGarage:RemoveKeys", plate, source)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)