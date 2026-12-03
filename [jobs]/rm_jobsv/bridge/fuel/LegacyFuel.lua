if Config.framework.fuel ~= 'LegacyFuel' then return end

madCore.setFuel = function(vehicle, level)
    exports['LegacyFuel']:SetFuel(vehicle, level)
end
