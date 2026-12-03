if Config.framework.vehicleKeysScript ~= "wasabi_carlock" then return end

madCore.giveVehicleKeys = function(vehicle, plate)
    exports["wasabi_carlock"]:GiveKey(plate)
end

madCore.removeVehicleKeys = function(vehicle, plate)
    exports["wasabi_carlock"]:RemoveKey(plate)
end
