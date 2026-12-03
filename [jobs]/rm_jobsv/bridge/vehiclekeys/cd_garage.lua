if Config.framework.vehicleKeysScript ~= "cd_garage" then return end

madCore.giveVehicleKeys = function(vehicle, plate)
    TriggerEvent('cd_garage:AddKeys', exports['cd_garage']:GetPlate(vehicle))
end

madCore.removeVehicleKeys = function(vehicle, plate)
    TriggerEvent('cd_garage:RemoveKeys', vehicle and exports['cd_garage']:GetPlate(vehicle) or plate)
end
