if (GetResourceState('qs-fuelstations') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['qs-fuelstations']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)