if (GetResourceState('qs-vehiclekeys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    local model = GetDisplayNameFromVehicleModel(GetEntityModel(veh))
    exports["qs-vehiclekeys"]:GiveKeys(plate, model)
end

function RemoveVehicleKeys(plate, veh)
    local model = GetDisplayNameFromVehicleModel(GetEntityModel(veh))
    return exports['qs-vehiclekeys']:RemoveKeys(plate, model)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)