if (GetResourceState('t1ger_keys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    TriggerServerEvent("t1ger_keys:updateOwnedKeys", plate, true)
end

function RemoveVehicleKeys(plate, veh)
    -- No support
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)