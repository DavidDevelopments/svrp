if (GetResourceState('wasabi_carlock') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    exports['wasabi_carlock']:GiveKey(plate)
end

function RemoveVehicleKeys(plate, veh)
    exports['wasabi_carlock']:RemoveKey(plate)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)