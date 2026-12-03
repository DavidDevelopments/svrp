---@param id string | integer
---@param canChangeVehicle boolean
---@param vehicleId any
openCatalogue = function(id, canChangeVehicle, vehicleId)
    local filteredVehicles = {}
    local stock = lib.callback.await('mt_dealerships:server:getVehicleStock', false, id)
    for _, v in pairs(Config.vehicles) do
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
    local playerMoney = lib.callback.await('mt_dealerships:server:getPlayerMoney', false, Config.dealerships[id])
    SendNUI('catalogue', { categories = Config.dealerships[id].categories, vehicles = filteredVehicles, dealership = Config.dealerships[id], locales = localesFile, playerMoney = playerMoney, canChangeVehicle = canChangeVehicle, vehicleId = vehicleId, currencyIcon = Config.dealerships[id].currencyIcon })
    ShowNUI('setVisibleCatalogue', true)
    if Config.useTabletAnimation then tabletAnim() end
end

local testDriveVehicle = nil
local inTestDrive = false

---@param data table
testVehicle = function(data)
    if inTestDrive then return end
    ShowNUI('setVisibleCatalogue', false)
    local coordsPed = GetEntityCoords(cache.ped)
    inTestDrive = true
    Wait(500)
    if data.dealership.testDriveRoutingBucket then 
        TriggerServerEvent('mt_dealerships:server:SetRoutingBucket', 11)
    end
    Wait(500)
    testDriveVehicle = spawnVehicle(data.model, data.dealership.testDriveSpawn)
    TaskEnterVehicle(cache.ped, testDriveVehicle, -1, -1, 1.5, 16, 0)
    exports.mt_lib:showTimer(locale("timer_testdrive_time"), data.dealership.testDriveTime, 'left', function()
        exports.mt_lib:hideTextUI()
        exports.mt_lib:hideTimer()
        removeVehicleKeys(testDriveVehicle)
        DeleteVehicle(testDriveVehicle)
        DeleteEntity(testDriveVehicle)
        testDriveVehicle = nil
        if data.dealership.testDriveRoutingBucket then 
            TriggerServerEvent('mt_dealerships:server:SetRoutingBucket', 0)
        end
        inTestDrive = false
        SetEntityCoords(cache.ped, coordsPed.x, coordsPed.y, coordsPed.z, true, false, false, false)
    end)
    CreateThread(function()
        exports.mt_lib:showTextUI(locale("textui_pess_cancel_test_drive"), "E", "bottom")

        while true do
            if inTestDrive then
                if IsControlJustPressed(0, 38) then
                    exports.mt_lib:hideTextUI()
                    exports.mt_lib:hideTimer()
                    removeVehicleKeys(testDriveVehicle)
                    DeleteVehicle(testDriveVehicle)
                    DeleteEntity(testDriveVehicle)
                    testDriveVehicle = nil
                    if data.dealership.testDriveRoutingBucket then 
                        TriggerServerEvent('mt_dealerships:server:SetRoutingBucket', 0) 
                    end
                    inTestDrive = false
                    SetEntityCoords(cache.ped, coordsPed.x, coordsPed.y, coordsPed.z, true, false, false, false)
                    break
                end
                Wait(0)
            else
                break
            end
        end
    end)
end

---@param data table
buyVehicle = function(data)
    if buyVehicleCooldown and (GetGameTimer() - buyVehicleCooldown) < 2000 then
        notify(locale('notify_purchase_in_progress') or 'Please wait before making another purchase...', 'error')
        return
    end

    buyVehicleCooldown = GetGameTimer()

    if lib.callback.await('mt_dealerships:server:canBuyVehicle', false, data.model, data.dealership) then
        ShowNUI('setVisibleCatalogue', false)
        local plate = generatePlate()
        local vehicle = spawnVehicle(data.model, data.dealership.buySpawn, plate)
        TriggerServerEvent('mt_dealerships:server:addVehicleDatabase', data.model, lib.getVehicleProperties(vehicle), plate, data.dealership, data.employee or nil)
        notify(locale('notify_vehicle_bought'), 'success')
    else notify(locale('notify_no_money_player'), 'error') end
end

RegisterNuiCallback('testDrive', testVehicle)
RegisterNuiCallback('buyVehicle', buyVehicle)
RegisterNuiCallback('changeShowroomVehicle', function(data)
    TriggerServerEvent('mt_dealerships:server:changeShowroomVehicle', data.vehicleId, data.newVehicle, data.dealership)
end)