lib.locale()
local showroomVehiclesData = {}
local showroomVehicles = {}

RegisterNetEvent('mt_dealerships:client:notify', notify)

createDealerships = function()
    for k, v in pairs(Config.dealerships) do
        if v.enabled then
            if Config.framework == 'esx' and type(v.job) == 'string' then TriggerServerEvent('mt_dealerships:server:registerESXSociety', v.job, v.label) end

            if v.blip.enabled then
                createBlip(v.blip.coords, v.blip.sprite, v.blip.display, v.blip.scale, v.blip.color, v.label)
            end

            for a, b in pairs(v.catalogues) do
                if b.prop and b.propCoords then
                    spawnObj(b.prop, b.propCoords)
                end

                if b.vehicle and b.vehicleCoords then
                    local showroomVehicleModel = lib.callback.await('mt_dealerships:server:getShowroomVehicle', false, k..'_'..a)
                    showroomVehiclesData[k..'_'..a] = { model = showroomVehicleModel or b.vehicle, coords = b.vehicleCoords, color = b.vehicleColor }
                    showroomVehicles[k..'_'..a] = createShowroomVehicle(showroomVehicleModel or b.vehicle, b.vehicleCoords, b.vehicleColor)
                    local options = {
                        {
                            distance = 2.5,
                            icon = locale('target_vehicle_info_icon'),
                            label = locale('target_vehicle_info', Config.vehicles[showroomVehicleModel or b.vehicle].brand, Config.vehicles[showroomVehicleModel or b.vehicle].name, Config.vehicles[showroomVehicleModel or b.vehicle].price),
                            onSelect = function() end,
                            action = function() end,
                            canInteract = function()
                                return ((v.lockCatalogueJob and getPlayerJob() == v.lockCatalogueJob) or (not v.lockCatalogueJob))
                            end
                        },
                        {
                            distance = 2.5,
                            label = locale('target_test_drive'),
                            icon = locale('target_test_drive_icon'),
                            onSelect = function() testVehicle({ model = showroomVehicleModel or b.vehicle, dealership = v }) end,
                            action = function() testVehicle({ model = showroomVehicleModel or b.vehicle, dealership = v }) end,
                            canInteract = function()
                                return ((v.lockCatalogueJob and getPlayerJob() == v.lockCatalogueJob) or (not v.lockCatalogueJob))
                            end
                        },
                        {
                            distance = 2.5,
                            label = locale('target_buy_vehicle'),
                            icon = locale('target_buy_vehicle_icon'),
                            onSelect = function()
                                local alert = lib.alertDialog({ header = locale('ui_confirm_buy_vehicle_title'), content = locale('ui_confirm_buy_vehicle_message'), centered = true, cancel = true })
                                if alert == 'confirm' then buyVehicle({ model = showroomVehicleModel or b.vehicle, dealership = v }) end
                            end,
                            action = function()
                                local alert = lib.alertDialog({ header = locale('ui_confirm_buy_vehicle_title'), content = locale('ui_confirm_buy_vehicle_message'), centered = true, cancel = true })
                                if alert == 'confirm' then buyVehicle({ model = showroomVehicleModel or b.vehicle, dealership = v }) end
                            end,
                            canInteract = function()
                                local result = true
                                if v.job then
                                    local stock = lib.callback.await('mt_dealerships:server:getVehicleStock', false, k)
                                    result = ((not v.job) or (v.allowBuyCatalogue and (not v.useStock)) or (v.allowBuyCatalogue and v.useStock and ((stock[showroomVehicleModel or b.vehicle] or 0) > 0)))
                                end
                                return (result and ((v.lockCatalogueJob and getPlayerJob() == v.lockCatalogueJob) or (not v.lockCatalogueJob)))
                            end
                        },
                    }
                    createEntityTarget(showroomVehicles[k..'_'..a], options, 2.5, 'target_vehicle_'..k..'_'..a)
                end

                local options = {
                    {
                        distance = 2.5,
                        label = locale('target_catalogue'),
                        icon = locale('target_catalogue_icon'),
                        onSelect = function() openCatalogue(k, b.vehicle and (not v.job or getPlayerJob() == v.job) and v.allowChangeVehicle or false, k..'_'..a) end,
                        action = function() openCatalogue(k, b.vehicle and (not v.job or getPlayerJob() == v.job) and v.allowChangeVehicle or false, k..'_'..a) end,
                        canInteract = function()
                            return ((v.lockCatalogueJob and getPlayerJob() == v.lockCatalogueJob) or (not v.lockCatalogueJob))
                        end
                    }
                }
                createSphereZoneTarget(b.coords, b.radius, options, 2.5, 'target_catalogue_'..k..'_'..a)
            end

            if v.job then
                for a, b in pairs(v.dashboards) do
                    local options = {
                        {
                            distance = 2.5,
                            label = locale('target_dashboard'),
                            icon = locale('target_dashboard_icon'),
                            onSelect = function() openDashboard(k) end,
                            action = function() openDashboard(k) end,
                            canInteract = function()
                                return (getPlayerJob() == v.job)
                            end,
                        },
                        {
                            distance = 2.5,
                            label = locale('target_management'),
                            icon = locale('target_management_icon'),
                            onSelect = function() managementMenu() end,
                            action = function() managementMenu() end,
                            canInteract = function()
                                return (b.includeBossMenu and getPlayerJob() == v.job and isPlayerJobBoss())
                            end,
                        }
                    }
                    createSphereZoneTarget(b.coords, b.radius, options, 2.5, 'target_dashboard_'..k..'_'..a)
                end
            end
        end
    end
end

RegisterNetEvent('mt_dealerships:client:changeShowroomVehicle', function(vehicleId, newVehicle, dealership)
    DeleteVehicle(showroomVehicles[vehicleId])
    DeleteEntity(showroomVehicles[vehicleId])
    showroomVehicles[vehicleId] = nil
    showroomVehiclesData[vehicleId].model = newVehicle
    showroomVehicles[vehicleId] = createShowroomVehicle(showroomVehiclesData[vehicleId].model, showroomVehiclesData[vehicleId].coords, showroomVehiclesData[vehicleId].color)
    local options = {
        {
            distance = 2.5,
            icon = locale('target_vehicle_info_icon'),
            label = locale('target_vehicle_info', Config.vehicles[newVehicle].brand, Config.vehicles[newVehicle].name, Config.vehicles[newVehicle].price),
            onSelect = function() end,
            action = function() end,
            canInteract = function()
                return ((dealership.lockCatalogueJob and getPlayerJob() == dealership.lockCatalogueJob) or (not dealership.lockCatalogueJob))
            end
        },
        {
            distance = 2.5,
            label = locale('target_test_drive'),
            icon = locale('target_test_drive_icon'),
            onSelect = function() testVehicle({ model = newVehicle, dealership = dealership }) end,
            action = function() testVehicle({ model = newVehicle, dealership = dealership }) end,
            canInteract = function()
                return ((dealership.lockCatalogueJob and getPlayerJob() == dealership.lockCatalogueJob) or (not dealership.lockCatalogueJob))
            end
        },
        {
            distance = 2.5,
            label = locale('target_buy_vehicle'),
            icon = locale('target_buy_vehicle_icon'),
            onSelect = function()
                local alert = lib.alertDialog({ header = locale('ui_confirm_buy_vehicle_title'), content = locale('ui_confirm_buy_vehicle_message'), centered = true, cancel = true })
                if alert == 'confirm' then buyVehicle({ model = newVehicle, dealership = dealership }) end
            end,
            action = function()
                local alert = lib.alertDialog({ header = locale('ui_confirm_buy_vehicle_title'), content = locale('ui_confirm_buy_vehicle_message'), centered = true, cancel = true })
                if alert == 'confirm' then buyVehicle({ model = newVehicle, dealership = dealership }) end
            end,
            canInteract = function()
                local result = true
                if dealership.job then
                    local stock = lib.callback.await('mt_dealerships:server:getVehicleStock', false, dealership.job)
                    result = ((not dealership.job) or (dealership.allowBuyCatalogue and (not dealership.useStock)) or (dealership.allowBuyCatalogue and dealership.useStock and ((stock[newVehicle] or 0) > 0)))
                end
                return (result and ((dealership.lockCatalogueJob and getPlayerJob() == dealership.lockCatalogueJob) or (not dealership.lockCatalogueJob)))
            end
        },
    }
    createEntityTarget(showroomVehicles[vehicleId], options, 2.5, 'target_vehicle_'..vehicleId)
end)

CreateThread(function()
    createDealerships()
end)