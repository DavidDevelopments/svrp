lib.locale()

lib.callback.register('mt_dealerships:server:getDealershipMoney', function(source, job)
    return getAccountMoney(job)
end)

lib.callback.register('mt_dealerships:server:getVehicleStock', function(source, job)
    local stock = {}
    if Config.dealerships[job].job then
        local response = MySQL.query.await('SELECT * FROM `dealership_stock` WHERE job LIKE ?', { job })
        for k, v in pairs(response) do
            for a, b in pairs(Config.vehicles) do
                if v.model == b.model then stock[b.model] = v.stock break end
            end
        end
    end
    return stock
end)

lib.callback.register('mt_dealerships:server:checkCanImport', function(source, model, job, quantity)
    quantity = quantity or 1
    local price = math.floor((Config.vehicles[model].price - (Config.vehicles[model].price * (Config.dealerships[job].comissions.buyPercentage / 100))) * quantity)
    if (getAccountMoney(job) >= price) then removeAccountMoney(job, price) return true end
    return false
end)

RegisterNetEvent('mt_dealerships:server:cancelStock', function(model, job, quantity)
    quantity = quantity or 1
    local price = math.floor((Config.vehicles[model].price - (Config.vehicles[model].price * (Config.dealerships[job].comissions.buyPercentage / 100))) * quantity)
    addAccountMoney(job, price)
end)

RegisterNetEvent('mt_dealerships:server:addVehicleStock', function(model, job, quantity)
    local src = source
    quantity = quantity or 1
    local response = MySQL.query.await('SELECT * FROM `dealership_stock` WHERE job LIKE ?', { job })
    local stock = 0
    local vehicleExist = false

    if not GetPlayerName(src) then return end

    for k, v in pairs(response) do 
        if v.model == model then stock = v.stock vehicleExist = true break end
    end

    if vehicleExist then
        MySQL.update('UPDATE `dealership_stock` SET stock = ? WHERE job LIKE ? AND model LIKE ?', { (tonumber(stock) + quantity), job, model })
    else
        MySQL.insert('INSERT INTO `dealership_stock` (model, stock, job) VALUES (?, ?, ?)', { model, quantity, job })
    end

    local description = {}
    if Config.framework == 'qb' then
        local Player = Config.core.Functions.GetPlayer(src)
        description = {
            workerName = Player.PlayerData.charinfo.firstname..' '..Player.PlayerData.charinfo.lastname,
            date = os.date(locale('ui_date_format')),
            vehicle = Config.vehicles[model].brand..' '..Config.vehicles[model].name,
            price = math.floor((Config.vehicles[model].price - (Config.vehicles[model].price * (Config.dealerships[job].comissions.buyPercentage / 100))))
        }
    elseif Config.framework == 'qbx' then
        local Player = exports.qbx_core:GetPlayer(src)
        description = {
            workerName = Player.PlayerData.charinfo.firstname..' '..Player.PlayerData.charinfo.lastname,
            date = os.date(locale('ui_date_format')),
            vehicle = Config.vehicles[model].brand..' '..Config.vehicles[model].name,
            price = math.floor((Config.vehicles[model].price - (Config.vehicles[model].price * (Config.dealerships[job].comissions.buyPercentage / 100))))
        }
    elseif Config.framework == 'esx' then
        local Player = Config.core.GetPlayerFromId(src)
        description = {
            workerName = Player.getName(),
            date = os.date(locale('ui_date_format')),
            vehicle = Config.vehicles[model].brand..' '..Config.vehicles[model].name,
            price = math.floor((Config.vehicles[model].price - (Config.vehicles[model].price * (Config.dealerships[job].comissions.buyPercentage / 100))))
        }
    end

    MySQL.insert('INSERT INTO `dealership_imports` (description, job) VALUES (?, ?)', { json.encode(description), job })
    createLog(webhooks.vehicleImported, locale('logs_vehicle_imported_title'), locale('logs_vehicle_imported_message', GetPlayerName(src), src, Config.vehicles[model].brand..' '..Config.vehicles[model].name, math.floor((Config.vehicles[model].price - (Config.vehicles[model].price * (Config.dealerships[job].comissions.buyPercentage / 100))) * quantity), (tonumber(stock) + quantity), job))
end)

RegisterNetEvent('mt_dealerships:server:addVehicleDatabase', function(model, mods, plate, dealership, employee)
    local src = source
    local comission = 0

    if not GetPlayerName(src) then return end

    if dealership.job then
        comission = math.floor((Config.vehicles[model].price - (Config.vehicles[model].price * (Config.dealerships[dealership.job].comissions.sellComission / 100))))
    end

    if Config.framework == 'qbx' then
        local Player = exports.qbx_core:GetPlayer(src)
        Player.Functions.RemoveMoney(dealership.currency or 'bank', Config.vehicles[model].price)
        addVehicleToGarage(Player.PlayerData, model, mods, plate, dealership)

        if dealership.job and employee then
            local Employee = exports.qbx_core:GetPlayer(tonumber(employee))
            Employee.Functions.AddMoney(dealership.currency or 'bank', (Config.vehicles[model].price - comission))
            addAccountMoney(dealership.job, comission)
        elseif dealership.job then
            addAccountMoney(dealership.job, Config.vehicles[model].price)
        end
    elseif Config.framework == 'qb' then
        local Player = Config.core.Functions.GetPlayer(src)
        Player.Functions.RemoveMoney(dealership.currency or 'bank', Config.vehicles[model].price)
        addVehicleToGarage(Player.PlayerData, model, mods, plate, dealership)

        if dealership.job and employee then
            local Employee = Config.core.Functions.GetPlayer(tonumber(employee))
            Employee.Functions.AddMoney(dealership.currency or 'bank', (Config.vehicles[model].price - comission))
            addAccountMoney(dealership.job, comission)
        elseif dealership.job then
            addAccountMoney(dealership.job, Config.vehicles[model].price)
        end
    elseif Config.framework == 'esx' then
        local Player = Config.core.GetPlayerFromId(src)
        Player.removeAccountMoney(dealership.currency or 'bank', Config.vehicles[model].price)
        addVehicleToGarage(Player, model, mods, plate, dealership)

        if dealership.job and employee then
            local Employee = Config.core.GetPlayerFromId(tonumber(employee))
            Employee.addAccountMoney(dealership.currency or 'bank', (Config.vehicles[model].price - comission))
            addAccountMoney(dealership.job, comission)
        elseif dealership.job then
            addAccountMoney(dealership.job, Config.vehicles[model].price)
        end
    end

    if dealership.job and dealership.useStock then
        local response = MySQL.query.await('SELECT * FROM `dealership_stock` WHERE job LIKE ?', { dealership.job })
        local stock = 0
        for k, v in pairs(response) do 
            if v.model == model then stock = v.stock break end
        end
        MySQL.update('UPDATE `dealership_stock` SET stock = ? WHERE job LIKE ? AND model LIKE ?', { (tonumber(stock) - 1), dealership.job, model })
    end

    if dealership.job then
        local Employee = nil
        if Config.framework == 'qb' then
            local Player = Config.core.Functions.GetPlayer(src)
            if employee then Employee = Config.core.Functions.GetPlayer(tonumber(employee)) end
            description = {
                sellerName = (Employee ~= nil) and (Employee.PlayerData.charinfo.firstname .. ' ' .. Employee.PlayerData.charinfo.lastname) or 'N/A',
                buyerName = Player.PlayerData.charinfo.firstname..' '..Player.PlayerData.charinfo.lastname,
                date = os.date(locale('ui_date_format')),
                vehicle = Config.vehicles[model].brand..' '..Config.vehicles[model].name,
                plate = plate,
                price = Config.vehicles[model].price
            }
        elseif Config.framework == 'qbx' then
            local Player = exports.qbx_core:GetPlayer(src)
            if employee then Employee = exports.qbx_core:GetPlayer(tonumber(employee)) end
            description = {
                sellerName = (Employee ~= nil) and (Employee.PlayerData.charinfo.firstname .. ' ' .. Employee.PlayerData.charinfo.lastname) or 'N/A',
                buyerName = Player.PlayerData.charinfo.firstname..' '..Player.PlayerData.charinfo.lastname,
                date = os.date(locale('ui_date_format')),
                vehicle = Config.vehicles[model].brand..' '..Config.vehicles[model].name,
                plate = plate,
                price = Config.vehicles[model].price
            }
        elseif Config.framework == 'esx' then
            local Player = Config.core.GetPlayerFromId(src)
            if employee then Employee = Config.core.GetPlayerFromId(tonumber(employee)) end
            description = {
                sellerName = (Employee ~= nil) and (Employee.getName()) or 'N/A',
                buyerName = Player.getName(),
                date = os.date(locale('ui_date_format')),
                vehicle = Config.vehicles[model].brand..' '..Config.vehicles[model].name,
                plate = plate,
                price = Config.vehicles[model].price
            }
        end
        MySQL.insert('INSERT INTO `dealership_sells` (description, job) VALUES (?, ?)', { json.encode(description), dealership.job })
        if employee then TriggerClientEvent('mt_dealerships:client:notify', tonumber(employee), locale('notify_vehicle_sold', (Config.vehicles[model].price - comission)), 'success') end
    end
    createLog(webhooks.vehicleImported, locale('logs_vehicle_bought_title'), locale('logs_vehicle_bought_message', GetPlayerName(src), src, Config.vehicles[model].brand..' '..Config.vehicles[model].name, Config.vehicles[model].price, dealership.label))
end)

lib.callback.register('mt_dealerships:server:getSells', function(source, dealership)
    local response = MySQL.query.await('SELECT * FROM `dealership_sells` WHERE job LIKE ?', { dealership.job })
    local sells = {}
    for j, i in pairs(response) do
        sells[#sells+1] = json.decode(i.description) 
    end
    return sells
end)

lib.callback.register('mt_dealerships:server:getImportations', function(source, dealership)
    local response = MySQL.query.await('SELECT * FROM `dealership_imports` WHERE job LIKE ?', { dealership.job })
    local importations = {}
    for j, i in pairs(response) do
        importations[#importations+1] = json.decode(i.description) 
    end
    return importations
end)

RegisterNetEvent('mt_dealerships:server:confirmBuyVehicle', function(data)
    data.employee = source
    TriggerClientEvent('mt_dealerships:client:confirmBuyVehicle', data.playerCID, data)
end)

lib.callback.register('mt_dealerships:server:makePlayersList', function(source)
	local onlineList = {}
    if Config.framework == 'qb' then
        for _, v in pairs(Config.core.Functions.GetQBPlayers()) do
            if v then
                onlineList[#onlineList+1] = { value = v.PlayerData.source, text = "["..v.PlayerData.source.."] - "..v.PlayerData.charinfo.firstname..' '..v.PlayerData.charinfo.lastname }
            end
        end
    elseif Config.framework == 'qbx' then
        for _, v in pairs(exports.qbx_core:GetQBPlayers()) do
            if v then
                onlineList[#onlineList+1] = { value = v.PlayerData.source, text = "["..v.PlayerData.source.."] - "..v.PlayerData.charinfo.firstname..' '..v.PlayerData.charinfo.lastname }
            end
        end
    elseif Config.framework == 'esx' then
        for _, v in pairs(GetPlayers()) do
            local Player = Config.core.GetPlayerFromId(tonumber(v))
            if Player then
                onlineList[#onlineList+1] = { value = tonumber(v), text = "["..tonumber(v).."] - "..Player.getName() }
            end
        end
    end
	return onlineList
end)

lib.addCommand(Config.commands.addStock.command, {
    help = locale('command_add_stock_help'),
    params = {
        { name = locale('command_add_stock_vehicle_name'), help = locale('command_add_stock_vehicle_help'), optional = false},
        { name = locale('command_add_stock_amount_name'), help = locale('command_add_stock_amount_help'), optional = true },
        { name = locale('command_add_stock_dealership_name'), help = locale('command_add_stock_dealership_help'), optional = true }
    },
    restricted = Config.commands.addStock.restricted
}, function(source, args)
    local src = source
    if not args or not args[locale('command_add_stock_vehicle_name')] or not args[locale('command_add_stock_amount_name')] or not args[locale('command_add_stock_dealership_name')] then
        TriggerClientEvent('mt_dealerships:client:notify', src, locale('notify_missing_fields'), 'error')
        return
    end
    local response = MySQL.query.await('SELECT * FROM `dealership_stock` WHERE job LIKE ?', { args[locale('command_add_stock_dealership_name')] })
    local stock = 0
    local vehicleExist = false

    for k, v in pairs(response) do 
        if v.model == args[locale('command_add_stock_vehicle_name')] then stock = v.stock vehicleExist = true break end
    end

    if vehicleExist then
        MySQL.update('UPDATE `dealership_stock` SET stock = ? WHERE job LIKE ? AND model LIKE ?', { (tonumber(stock) + tonumber(args[locale('command_add_stock_amount_name')])), args[locale('command_add_stock_dealership_name')], args[locale('command_add_stock_vehicle_name')] })
    else
        MySQL.insert('INSERT INTO `dealership_stock` (model, stock, job) VALUES (?, ?, ?)', { args[locale('command_add_stock_vehicle_name')], tonumber(args[locale('command_add_stock_amount_name')]), args[locale('command_add_stock_dealership_name')] })
    end

    createLog(webhooks.adminCommands, locale('logs_add_stock_command_title'), locale('logs_add_stock_command_message', GetPlayerName(src), src, Config.vehicles[args[locale('command_add_stock_vehicle_name')]].brand..' '..Config.vehicles[args[locale('command_add_stock_vehicle_name')]].name, (tonumber(stock) + args[locale('command_add_stock_amount_name')]), args[locale('command_add_stock_dealership_name')]))
    TriggerClientEvent('mt_dealerships:client:notify', src, locale('notify_stock_added'), 'success')
end)

lib.addCommand(Config.commands.removeStock.command, {
    help = locale('command_remove_stock_help'),
    params = {
        { name = locale('command_add_stock_vehicle_name'), help = locale('command_add_stock_vehicle_help'), optional = false},
        { name = locale('command_add_stock_amount_name'), help = locale('command_add_stock_amount_help'), optional = true },
        { name = locale('command_add_stock_dealership_name'), help = locale('command_add_stock_dealership_help'), optional = true }
    },
    restricted = Config.commands.removeStock.restricted
}, function(source, args)
    local src = source
    if not args or not args[locale('command_add_stock_vehicle_name')] or not args[locale('command_add_stock_amount_name')] or not args[locale('command_add_stock_dealership_name')] then
        TriggerClientEvent('mt_dealerships:client:notify', src, locale('notify_missing_fields'), 'error')
        return
    end
    local response = MySQL.query.await('SELECT * FROM `dealership_stock` WHERE job LIKE ?', { args[locale('command_add_stock_dealership_name')] })
    local stock = 0
    local vehicleExist = false

    for k, v in pairs(response) do 
        if v.model == args[locale('command_add_stock_vehicle_name')] then stock = v.stock vehicleExist = true break end
    end

    if vehicleExist then
        MySQL.update('UPDATE `dealership_stock` SET stock = ? WHERE job LIKE ? AND model LIKE ?', { (tonumber(stock) - tonumber(args[locale('command_add_stock_amount_name')])), args[locale('command_add_stock_dealership_name')], args[locale('command_add_stock_vehicle_name')] })
    elseif not vehicleExist or stock <= 0 then
        TriggerClientEvent('mt_dealerships:client:notify', src, locale('notify_vehicle_no_stock'), 'error')
        return
    end

    TriggerClientEvent('mt_dealerships:client:notify', src, locale('notify_stock_removed'), 'success')
end)

RegisterNetEvent('mt_dealerships:server:registerESXSociety', function(job, label)
    TriggerEvent('esx_society:registerSociety', job, label, 'society_'..job, 'society_'..job, 'society_'..job, { type = 'public' })
end)