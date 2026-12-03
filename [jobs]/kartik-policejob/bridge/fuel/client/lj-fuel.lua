if (GetResourceState('lj-fuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['lj-fuel']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)