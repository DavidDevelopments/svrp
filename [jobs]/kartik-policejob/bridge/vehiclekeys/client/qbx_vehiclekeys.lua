if (GetResourceState('qbx_vehiclekeys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    TriggerEvent("qb-vehiclekeys:client:AddKeys", plate)
end

function RemoveVehicleKeys(plate, veh)
    TriggerEvent("qb-vehiclekeys:client:RemoveKeys", plate)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)