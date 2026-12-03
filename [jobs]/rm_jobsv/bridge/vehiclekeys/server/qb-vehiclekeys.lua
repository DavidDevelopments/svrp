if Config.framework.vehicleKeysScript ~= "qb-vehiclekeys" then return end

local plateOf = function(vehicle)
    return (GetVehicleNumberPlateText(vehicle):gsub("^%s*(.-)%s*$", "%1"))
end

madCore.giveVehicleKeysServer = function(playerId, vehicle)
    exports["qb-vehiclekeys"]:GiveKeys(playerId, plateOf(vehicle))
end

madCore.removeVehicleKeysServer = function(playerId, vehicle)
    exports["qb-vehiclekeys"]:RemoveKeys(playerId, plateOf(vehicle))
end
