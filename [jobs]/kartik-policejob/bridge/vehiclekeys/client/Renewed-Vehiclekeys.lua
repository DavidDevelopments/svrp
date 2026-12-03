if (GetResourceState('Renewed-Vehiclekeys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    exports["Renewed-Vehiclekeys"]:addKey(plate)
end

function RemoveVehicleKeys(plate, veh)
    exports['Renewed-Vehiclekeys']:removeKey(plate)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)