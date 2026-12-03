RegisterNetEvent('mt_dealerships:server:SetRoutingBucket', function(routing)
    local src = source
    SetPlayerRoutingBucket(src, routing)
end)

lib.callback.register('mt_dealerships:server:canBuyVehicle', function(source, model, dealership)
    local src = source
    if Config.framework == 'qbx' then
        local Player = exports.qbx_core:GetPlayer(src)
        return (Player.Functions.GetMoney(dealership.currency or 'bank') >= Config.vehicles[model].price)
    elseif Config.framework == 'qb' then
        local Player = Config.core.Functions.GetPlayer(src)
        return (Player.Functions.GetMoney(dealership.currency or 'bank') >= Config.vehicles[model].price)
    elseif Config.framework == 'esx' then
        local Player = Config.core.GetPlayerFromId(src)
        return (Player.getAccount(dealership.currency or 'bank').money >= Config.vehicles[model].price)
    end
    return false
end)

lib.callback.register('mt_dealerships:server:getPlayerMoney', function(source, dealership)
    local src = source
    if Config.framework == 'qbx' then
        local Player = exports.qbx_core:GetPlayer(src)
        return Player.Functions.GetMoney(dealership.currency or 'bank')
    elseif Config.framework == 'qb' then
        local Player = Config.core.Functions.GetPlayer(src)
        return Player.Functions.GetMoney(dealership.currency or 'bank')
    elseif Config.framework == 'esx' then
        local Player = Config.core.GetPlayerFromId(src)
        return Player.getAccount(dealership.currency or 'bank').money
    end
    return 0
end)

RegisterNetEvent('mt_dealerships:server:changeShowroomVehicle', function(vehicleId, newVehicle, dealership)
    local response = MySQL.query.await('SELECT * FROM `dealership_showroom` WHERE vehicleID LIKE ?', { vehicleId })
    if response[1]?.vehicle then
        MySQL.update('UPDATE `dealership_showroom` SET vehicle = ? WHERE vehicleID = ?', { newVehicle, vehicleId })
    else
        MySQL.insert('INSERT INTO `dealership_showroom` (vehicle, vehicleID) VALUES (?, ?)', { newVehicle, vehicleId })
    end
    TriggerClientEvent('mt_dealerships:client:changeShowroomVehicle', -1, vehicleId, newVehicle, dealership)
end)

lib.callback.register('mt_dealerships:server:getShowroomVehicle', function(source, vehicleId)
    local response = MySQL.query.await('SELECT * FROM `dealership_showroom` WHERE vehicleID LIKE ?', { vehicleId })
    return response[1]?.vehicle
end)