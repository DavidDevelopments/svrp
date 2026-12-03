if (GetResourceState('LegacyFuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['LegacyFuel']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)