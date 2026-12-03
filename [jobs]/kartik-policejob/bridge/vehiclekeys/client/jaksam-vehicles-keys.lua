if (GetResourceState('jaksam-vehicles-keys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    TriggerServerEvent("vehicles_keys:selfGiveVehicleKeys", plate)
end

function RemoveVehicleKeys(plate, veh)
    TriggerServerEvent("vehicles_keys:selfRemoveKeys", plate)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)

