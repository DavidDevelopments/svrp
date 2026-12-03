if (GetResourceState('Renewed-Fuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['Renewed-Fuel']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)