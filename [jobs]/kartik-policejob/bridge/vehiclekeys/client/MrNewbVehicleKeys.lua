if (GetResourceState('MrNewbVehicleKeys') ~= "started") then return end

function GiveVehicleKeys(plate, veh)
    exports['MrNewbVehicleKeys']:GiveKeysByPlate(plate)
end

function RemoveVehicleKeys(plate, veh)
    exports['MrNewbVehicleKeys']:RemoveKeysByPlate(plate)
end

exports('RemoveVehicleKeys', RemoveVehicleKeys)
exports('GiveVehicleKeys', GiveVehicleKeys)