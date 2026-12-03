if (GetResourceState('okokGasStation') ~= "started") then return end

function SetVehicleFuel(vehicle, fuel)
    if not DoesEntityExist(vehicle) then return false end
    exports['okokGasStation']:SetFuel(vehicle, fuel)
end

exports('SetVehicleFuel', SetVehicleFuel)