openDashboard = function(id)
    local filteredVehicles = {}
    local stock = lib.callback.await('mt_dealerships:server:getVehicleStock', false, id)
    for k, v in pairs(Config.vehicles) do
        if type(v.shop) == 'table' then
            for j, i in pairs(v.shop) do
                if i == id then
                    for a, c in pairs(Config.dealerships[id].categories) do
                        if v.category == c.id then v.stock = stock[v.model] or 0 filteredVehicles[#filteredVehicles+1] = v end
                    end
                end
            end
        elseif id == v.shop then
            for a, c in pairs(Config.dealerships[id].categories) do
                if v.category == c.id then v.stock = stock[v.model] or 0 filteredVehicles[#filteredVehicles+1] = v end
            end
        end
    end
    local localesFile = json.decode(LoadResourceFile(cache.resource, ('locales/%s.json'):format(Config.locale or 'en')))
    local dealershipMoney = lib.callback.await('mt_dealerships:server:getDealershipMoney', false, id)
    local sells = lib.callback.await('mt_dealerships:server:getSells', false, Config.dealerships[id])
    local importations = lib.callback.await('mt_dealerships:server:getImportations', false, Config.dealerships[id])
    SendNUI('dashboard', { categories = Config.dealerships[id].categories, vehicles = filteredVehicles, dealership = Config.dealerships[id], locales = localesFile, dealershipMoney = dealershipMoney, sells = sells, importations = importations, currencyIcon = Config.dealerships[id].currencyIcon })
    ShowNUI('setVisibleDashboard', true)
    if Config.useTabletAnimation then tabletAnim() end
end

local inImportation = false
local truck = nil
local trailer = nil
local delBlip = nil
local finishBlip = nil
currentImportData = {}
RegisterNuiCallback('stockVehicle', function(data, cb)
    if inImportation then return end

    local input = lib.inputDialog(locale('ui_import_quantity_title'), {
        { type = "number", icon = 'fas fa-car', required = true, label = locale('ui_quantity'), default = 1, min = 1, max = 100 },
    })

    if not input then 
        cb(false)
        return 
    end

    local quantity = input[1]
    if quantity < 1 then 
        notify(locale('notify_invalid_quantity'), 'error')
        cb(false)
        return
    end

    if not data.dealership.needsMission then
        if not lib.callback.await('mt_dealerships:server:checkCanImport', false, data.model, data.dealership.job, quantity) then notify(locale('notify_no_money'), 'error') return end
        TriggerServerEvent('mt_dealerships:server:addVehicleStock', data.model, data.dealership.job, quantity)
        notify(locale('notify_stock_added'), 'success')
        ShowNUI('setVisibleDashboard', false)
        cb(true)
        return
    end
    local spawnTrailer = false
    for k, v in pairs(Config.dealerships[data.dealership.job].pickups) do
        if not IsAnyVehicleNearPoint(v.x, v.y, v.z, 5.0) then spawnTrailer = v end
    end
    if not spawnTrailer then notify(locale('notify_cant_spawn_trailer'), 'error') return end
    if IsAnyVehicleNearPoint(data.dealership.truckSpawn.x, data.dealership.truckSpawn.y, data.dealership.truckSpawn.z, 5.0) then notify(locale('notify_cant_spawn_truck'), 'error') return end
    if not lib.callback.await('mt_dealerships:server:checkCanImport', false, data.model, data.dealership.job, quantity) then notify(locale('notify_no_money'), 'error') return end
    inImportation = true
    currentImportData = { model = data.model, job = data.dealership.job, quantity = quantity }
    SendNUI('importationState', { state = true })
    ShowNUI('setVisibleDashboard', false)

    truck = spawnVehicle(data.dealership.truck, data.dealership.truckSpawn)
    trailer = spawnVehicle(data.dealership.trailer, spawnTrailer)

    delBlip = createBlip(vec3(spawnTrailer.x, spawnTrailer.y, spawnTrailer.z), 523, 4, 0.6, 5, locale('blip_vehicle'))
    SetBlipRoute(delBlip, true)
    SetBlipRouteColour(delBlip, 5)

    CreateThread(function()
        while inImportation do
            if IsVehicleAttachedToTrailer(truck) then
                if delBlip then RemoveBlip(delBlip) delBlip = nil end

                if not finishBlip then
                    finishBlip = createBlip(vec3(data.dealership.truckSpawn.x, data.dealership.truckSpawn.y, data.dealership.truckSpawn.z), 523, 4, 0.6, 5, locale('blip_vehicle_finish'))
                    SetBlipRoute(finishBlip, true)
                    SetBlipRouteColour(finishBlip, 5)
                end

                notify(locale('notify_finish_delivery'), 'info')

                local coords = vec3(data.dealership.truckSpawn.x, data.dealership.truckSpawn.y, data.dealership.truckSpawn.z)
                local finishPoint = lib.points.new({ coords = vec3(data.dealership.truckSpawn.x, data.dealership.truckSpawn.y, data.dealership.truckSpawn.z), distance = 30, })

                function finishPoint:nearby()
                    DrawMarker(2, coords.x, coords.y, coords.z, 0.0, 0.0, 0.0, 180.0, 0.0, 0.0, 0.75, 0.75, 0.75, 255, 255, 255, 255, false, true, 2, false, false, false, false)
                    if self.currentDistance <= 10.0 then
                        local playerVehicle = GetVehiclePedIsIn(cache.ped, false)
                        if playerVehicle ~= truck then
                            exports.mt_lib:showTextUI(locale('textui_wrong_vehicle') or 'You must be in the delivery truck!', "E", "left")
                            return
                        end

                        if not IsVehicleAttachedToTrailer(truck) then
                            exports.mt_lib:showTextUI(locale('textui_no_trailer') or 'You must have the trailer attached!', "E", "left")
                            return
                        end

                        exports.mt_lib:showTextUI(locale('textui_press_deliver_vehicle'), "E", "left")
                        if IsControlJustReleased(0, 38) then
                            inImportation = false
                            SendNUI('importationState', { state = false })
                            removeVehicleKeys(truck)
                            removeVehicleKeys(trailer)
                            DoScreenFadeOut(200)
                            Wait(500)
                            DeleteVehicle(truck)
                            DeleteEntity(truck)
                            truck = nil
                            DeleteVehicle(trailer)
                            DeleteEntity(trailer)
                            trailer = nil
                            if finishBlip then RemoveBlip(finishBlip) finishBlip = nil end
                            Wait(500)
                            DoScreenFadeIn(200)
                            TriggerServerEvent('mt_dealerships:server:addVehicleStock', data.model, data.dealership.job, currentImportData.quantity)
                            notify(locale('notify_stock_added'), 'success')
                            CreateThread(function()
                                Wait(1000)
                                hideTextUI()
                            end)
                            finishPoint:remove()
                            currentImportData = {}
                        end
                    else hideTextUI() end
                end

                break
            else Wait(200) end
        end
    end)

    notify(locale('notify_pick_delivery'), 'success')
    cb(true)
end)

RegisterNuiCallback('cancelStock', function(data, cb)
    if not inImportation then return end
    inImportation = false
    removeVehicleKeys(truck)
    removeVehicleKeys(trailer)
    SendNUI('importationState', { state = false })
    DeleteVehicle(truck)
    DeleteEntity(truck)
    truck = nil
    DeleteVehicle(trailer)
    DeleteEntity(trailer)
    trailer = nil
    RemoveBlip(delBlip) delBlip = nil
    RemoveBlip(finishBlip) finishBlip = nil
    TriggerServerEvent('mt_dealerships:server:cancelStock', currentImportData.model or '', currentImportData.job or '', currentImportData.quantity or 1)
    currentImportData = {}
    cb(true)
end)

RegisterNuiCallback('sellVehicle', function(data, cb)
    lib.callback('mt_dealerships:server:makePlayersList', false, function(onlineList)
        local nearbyList = {}

        if not onlineList then notify(locale('notify_no_nearby'), 'error') ShowNUI('setVisibleDashboard', true) return end

        for _, v in pairs(getPlayersFromCoords(GetEntityCoords(cache.ped), 10.0)) do
            local dist = #(GetEntityCoords(GetPlayerPed(v)) - GetEntityCoords(cache.ped))
            for i = 1, #onlineList do
                if onlineList[i].value == GetPlayerServerId(v) then
                    nearbyList[#nearbyList+1] = { value = onlineList[i].value, label = tostring(onlineList[i].text..' ('..math.floor(dist+0.05)..'m)') }
                end
            end
        end

        local input = lib.inputDialog(locale('ui_confirm_sell_title'), {
            { type = "select", icon = 'far fa-user', required = true, label = locale('ui_player_id'), default = nearbyList[1].value, options = nearbyList },
        })
        if input then
            data.playerCID = input[1]
            TriggerServerEvent('mt_dealerships:server:confirmBuyVehicle', data)
            ShowNUI('setVisibleDashboard', false)
        else ShowNUI('setVisibleDashboard', true) end
    end)
    cb(true)
end)

RegisterNetEvent('mt_dealerships:client:confirmBuyVehicle', function(data)
    local alert = lib.alertDialog({ header = locale('ui_confirm_buy_vehicle_title'), content = locale('ui_confirm_buy_vehicle_message'), centered = true, cancel = true })
    if alert == 'confirm' then buyVehicle(data) end
end)