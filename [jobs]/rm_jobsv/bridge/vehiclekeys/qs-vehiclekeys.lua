if Config.framework.vehicleKeysScript ~= "qs-vehiclekeys" then return end

madCore.giveVehicleKeys = function(vehicle, plate)
    local model = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))
    exports["qs-vehiclekeys"]:GiveKeys(plate, model, true)
end

madCore.removeVehicleKeys = function(vehicle, plate)
    local model = vehicle and GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)) or nil
    exports["qs-vehiclekeys"]:RemoveKeys(plate, model)
end
