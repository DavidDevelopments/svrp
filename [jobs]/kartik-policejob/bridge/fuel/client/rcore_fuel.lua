if (GetResourceState('rcore_fuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['rcore_fuel']:SetVehicleFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)