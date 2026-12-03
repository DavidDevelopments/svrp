if Config.framework.vehicleKeysScript ~= "okokGarage" then return end

madCore.giveVehicleKeys = function(vehicle, plate)
    TriggerServerEvent('okokGarage:GiveKeys', plate)
end

madCore.removeVehicleKeys = function(vehicle, plate)
    TriggerServerEvent('okokGarage:RemoveKeys', plate)
end
