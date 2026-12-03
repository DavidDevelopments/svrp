if Config.framework.fuel ~= 'ox_fuel' then return end

madCore.setFuel = function(vehicle, level)
    Entity(vehicle).state.fuel = level
end
