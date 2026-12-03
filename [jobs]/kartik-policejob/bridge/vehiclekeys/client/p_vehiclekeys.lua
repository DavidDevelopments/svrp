if (GetResourceState('p_vehiclekeys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    TriggerServerEvent('p_vehiclekeys:givekeys', plate)
end

function RemoveVehicleKeys(plate, veh)
    TriggerServerEvent('p_vehiclekeys:removekeys', plate)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)
