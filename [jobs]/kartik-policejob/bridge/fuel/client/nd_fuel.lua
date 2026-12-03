if (GetResourceState('nd_fuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['nd_fuel']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)