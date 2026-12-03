if (GetResourceState('cdn-fuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['cdn-fuel']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)