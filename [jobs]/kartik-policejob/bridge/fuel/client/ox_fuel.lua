if (GetResourceState('ox_fuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    Entity(vehicle).state.fuel = fuel
end

exports('SetVehicleFuel', SetVehicleFuel)