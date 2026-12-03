if Config.framework.fuel ~= 'okokgasstation' then return end

madCore.setFuel = function(vehicle, level)
    exports['okokgasstation']:SetFuel(vehicle, level)
end
