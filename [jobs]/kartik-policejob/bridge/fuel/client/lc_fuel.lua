if (GetResourceState('lc_fuel') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['lc_fuel']:SetFuel(vehicle, fuel)
end

function GetVehicleFuel(vehicle)
    if not DoesEntityExist(vehicle) then return 0 end
    return exports['lc_fuel']:GetFuel(vehicle) or 0
end

exports('SetVehicleFuel', SetVehicleFuel)
exports('GetVehicleFuel', GetVehicleFuel)