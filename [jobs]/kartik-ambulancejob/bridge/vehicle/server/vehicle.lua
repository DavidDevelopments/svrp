RegisterNetEvent('kartik-ambulancejob:bridge:giveKeys', function(netId)
    local src = source
    if GetResourceState('qbx_vehiclekeys') ~= 'started' or type(netId) ~= 'number' then return end
    local vehicle = NetworkGetEntityFromNetworkId(netId)
    if not vehicle or vehicle == 0 or not DoesEntityExist(vehicle) then return end
    -- only department vehicles this resource spawned, for a medic standing next to it
    if not Entity(vehicle).state.kajJobVehicle or not AJ.IsMedic(src, true) then return end
    if #(GetEntityCoords(GetPlayerPed(src)) - GetEntityCoords(vehicle)) > 15.0 then return end
    pcall(function() exports.qbx_vehiclekeys:GiveKeys(src, vehicle, true) end)
end)
