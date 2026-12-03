if (GetResourceState('hyon_gas_station') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['hyon_gas_station']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)