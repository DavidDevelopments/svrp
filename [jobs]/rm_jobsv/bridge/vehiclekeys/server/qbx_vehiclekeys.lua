if Config.framework.vehicleKeysScript ~= "qbx_vehiclekeys" then return end

madCore.giveVehicleKeysServer = function(playerId, vehicle)
    exports.qbx_vehiclekeys:GiveKeys(playerId, vehicle, true)
end

madCore.removeVehicleKeysServer = function(playerId, vehicle)
    exports.qbx_vehiclekeys:RemoveKeys(playerId, vehicle, true)
end
