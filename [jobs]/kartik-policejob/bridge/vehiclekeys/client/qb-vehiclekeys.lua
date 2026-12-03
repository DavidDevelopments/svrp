if (GetResourceState('qb-vehiclekeys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    TriggerEvent("vehiclekeys:client:SetOwner", plate)
end

function RemoveVehicleKeys(plate, veh)
    TriggerEvent("qb-vehiclekeys:client:RemoveKeys", plate)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)