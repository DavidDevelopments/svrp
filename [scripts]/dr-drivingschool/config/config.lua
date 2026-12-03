Config = {}

-- Language Setting
Config.Language = AdminConfigLanguage("en",{"ar","de","en","es","fi","fr","he","it","jp","nl","pl","pt","sv","zh"},{["ja"]="jp",["zh-cn"]="zh",["zh-tw"]="zh",["pt-br"]="pt"}) -- en, de, fr, es, pt, it, nl, pl, sv, ar, jp, zh, he, fi
Config.TargetSystem = 'auto' -- auto, ox-target or qb-target
Config.SpeedType = 'kmh' -- 'kmh' or 'mph'

Config.Menu = {
    model = 'u_m_m_jewelsec_01', -- https://docs.fivem.net/docs/game-references/ped-models/
    coords = vector4(-646.56, -2242.2, 4.84, 352.41), -- overridden in civic.lua (see Config.Menu.npcCoords there)
    scenario = 'WORLD_HUMAN_CLIPBOARD', -- https://wiki.rage.mp/wiki/Scenarios
    blip = { -- https://docs.fivem.net/docs/game-references/blips/
        enabled = true,
        sprite = 56,
        color = 3,
        scale = 0.7
    }
}

-- Exam Settings
Config.Exam = {
    passingScore = 70,
    practicalTimeLimit = 10,
    penaltyCooldown = 2000, -- Cooldown time (ms) between penalty points to prevent multiple penalties at once
    refundOnCancel = true, -- true = refund money when exam is cancelled, false = no refund

    sharedTheory = false
    -- true = single shared theory exam (moto questions),
    -- false = separate theory for each license type
}

-- NPC Camera Settings
Config.NPCCamera = {
    enabled = true,
    fov = 80.0,
    distance = 0.58,
    height = 0.04,
    freeze = false,
    shake = 0.03
}

Config.LicenseTypes = {
    {
        id = 'car', -- Unique identifier for this license type
        label = Locales[Config.Language].Web.web_car_title, -- Display name (from locale)
        description = Locales[Config.Language].Web.web_car_desc, -- Description text (from locale)
        class = 'B', -- License class shown on the UI card
        price = 10000, -- Cost to take the exam
        questionKey = 'car', -- Which question set to use from locale Questions table
        licenseName = 'drive_b', -- License name stored in database
        image = 'b.png', -- Image file shown on the UI card
        practical = {
            startCoords = vector4(-609.73, -2231.21, 6.01, 48.18), -- Spawn position for exam vehicle
            vehicleModel = 'blista', -- Vehicle model used in practical exam
            speedLimit = 70.0, -- Max allowed speed during exam
            maxPenaltyPoints = 5, -- Fail exam if penalty points reach this
            maxDistanceFromCheckpoint = 500.0, -- Fail exam if player goes further than this from checkpoint (anti theft measure, hell yeah)
            checkpointRadius = 10.0, -- Distance to enter a checkpoint
            animations = { -- Animation triggers by checkpoint number (false to disable)
                -- coords = spawn/camera position, w = heading direction
                -- Pedestrian walks perpendicular (heading+90°), Dog runs diagonal (heading+45°)
                -- checkpoint = false to close animation
                pedestrian = { checkpoint = 4, coords = vector4(-647.19, -2158.96, 5.99, 49.73) }, -- Pedestrian crossing
                roadExit = { checkpoint = 8, coords = vector4(-595.17, -2045.0, 6.15, 311.89) }, -- Look left-right camera
                speedChange = { checkpoint = 9, newLimit = 120.0 }, -- Speed limit change at checkpoint
                dog = { checkpoint = 12, coords = vector4(-154.51, -2191.0, 10.28, 18.18) }, -- Dog crossing
                trafficLight = 16 -- Traffic light (uses next checkpoint coords automatically)
            },
            checkpoints = {
                vector3(-622.8, -2218.61, 6.0),
                vector3(-663.36, -2184.33, 5.99),
                vector3(-662.3, -2164.3, 5.99),
                vector3(-648.4, -2146.86, 5.99),
                vector3(-670.62, -2104.82, 5.99),
                vector3(-607.48, -2103.91, 5.99),
                vector3(-599.61, -2049.6, 6.13),
                vector3(-510.39, -2129.51, 9.07),
                vector3(-445.96, -2159.38, 10.31),
                vector3(-304.51, -2165.56, 10.3),
                vector3(-172.69, -2186.39, 10.28),
                vector3(-2.46, -2119.37, 10.14),
                vector3(0.33, -2010.5, 11.73),
                vector3(-143.23, -1926.7, 24.44),
                vector3(-241.39, -1843.06, 29.1),
                vector3(-362.34, -1815.0, 22.6),
                vector3(-486.32, -1889.93, 17.36),
                vector3(-555.6827, -1955.3173, 17.1943),
                vector3(-648.0994, -2047.5490, 16.1132),
                vector3(-734.6831, -2144.1680, 13.4340),
                vector3(-812.69, -2230.65, 17.3),
                vector3(-950.25, -2406.79, 13.81),
                vector3(-1009.1897, -2495.7385, 13.6402),
                vector3(-1079.37, -2622.51, 13.82),
                vector3(-991.21, -2730.75, 13.82),
                vector3(-901.2057, -2678.6025, 13.6329),
                vector3(-828.95, -2566.49, 13.82),
                vector3(-771.4683, -2476.2092, 13.9473),
                vector3(-710.4278, -2386.7651, 14.5087),
                vector3(-647.9816, -2314.7175, 7.3119),
                vector3(-631.28, -2244.96, 5.94)
            }
        }
    },
    {
        id = 'motorcycle', -- Unique identifier for this license type
        label = Locales[Config.Language].Web.web_motorcycle_title, -- Display name (from locale)
        description = Locales[Config.Language].Web.web_motorcycle_desc, -- Description text (from locale)
        class = 'A', -- License class shown on the UI card
        price = 5000, -- Cost to take the exam
        questionKey = 'moto', -- Which question set to use from locale Questions table
        licenseName = 'drive_a', -- License name stored in database
        image = 'a.png', -- Image file shown on the UI card
        practical = {
            startCoords = vector4(-609.73, -2231.21, 6.01, 48.18), -- Spawn position for exam vehicle
            vehicleModel = 'faggio', -- Vehicle model used in practical exam
            speedLimit = 70.0, -- Max allowed speed during exam
            maxPenaltyPoints = 5, -- Fail exam if penalty points reach this
            maxDistanceFromCheckpoint = 500.0, -- Fail exam if player goes further than this from checkpoint
            checkpointRadius = 10.0, -- Distance to enter a checkpoint
            animations = { -- Animation triggers by checkpoint number (false to disable)
                -- coords = spawn/camera position, w = heading direction
                -- Pedestrian walks perpendicular (heading+90°), Dog runs diagonal (heading+45°)
                -- checkpoint = false to close animation
                pedestrian = { checkpoint = 4, coords = vector4(-647.19, -2158.96, 5.99, 49.73) }, -- Pedestrian crossing
                roadExit = { checkpoint = 8, coords = vector4(-595.17, -2045.0, 6.15, 311.89) }, -- Look left-right camera
                speedChange = { checkpoint = 9, newLimit = 120.0 }, -- Speed limit change at checkpoint
                dog = { checkpoint = 12, coords = vector4(-154.51, -2191.0, 10.28, 18.18) }, -- Dog crossing
                trafficLight = 16 -- Traffic light (uses next checkpoint coords automatically)
            },
            checkpoints = {
                vector3(-622.8, -2218.61, 6.0),
                vector3(-663.36, -2184.33, 5.99),
                vector3(-662.3, -2164.3, 5.99),
                vector3(-648.4, -2146.86, 5.99),
                vector3(-670.62, -2104.82, 5.99),
                vector3(-607.48, -2103.91, 5.99),
                vector3(-599.61, -2049.6, 6.13),
                vector3(-510.39, -2129.51, 9.07),
                vector3(-445.96, -2159.38, 10.31),
                vector3(-304.51, -2165.56, 10.3),
                vector3(-172.69, -2186.39, 10.28),
                vector3(-2.46, -2119.37, 10.14),
                vector3(0.33, -2010.5, 11.73),
                vector3(-143.23, -1926.7, 24.44),
                vector3(-241.39, -1843.06, 29.1),
                vector3(-362.34, -1815.0, 22.6),
                vector3(-486.32, -1889.93, 17.36),
                vector3(-555.6827, -1955.3173, 17.1943),
                vector3(-648.0994, -2047.5490, 16.1132),
                vector3(-734.6831, -2144.1680, 13.4340),
                vector3(-812.69, -2230.65, 17.3),
                vector3(-950.25, -2406.79, 13.81),
                vector3(-1009.1897, -2495.7385, 13.6402),
                vector3(-1079.37, -2622.51, 13.82),
                vector3(-991.21, -2730.75, 13.82),
                vector3(-901.2057, -2678.6025, 13.6329),
                vector3(-828.95, -2566.49, 13.82),
                vector3(-771.4683, -2476.2092, 13.9473),
                vector3(-710.4278, -2386.7651, 14.5087),
                vector3(-647.9816, -2314.7175, 7.3119),
                vector3(-631.28, -2244.96, 5.94)
            }
        }
    },
    {
        id = 'truck', -- Unique identifier for this license type
        label = Locales[Config.Language].Web.web_truck_title, -- Display name (from locale)
        description = Locales[Config.Language].Web.web_truck_desc, -- Description text (from locale)
        class = 'C E', -- License class shown on the UI card
        price = 20000, -- Cost to take the exam
        questionKey = 'truck', -- Which question set to use from locale Questions table
        licenseName = 'drive_c', -- License name stored in database
        image = 'c.png', -- Image file shown on the UI card
        practical = {
            startCoords = vector4(-609.73, -2231.21, 6.01, 48.18), -- Spawn position for exam vehicle
            vehicleModel = 'phantom', -- Vehicle model used in practical exam
            speedLimit = 80.0, -- Max allowed speed during exam
            maxPenaltyPoints = 5, -- Fail exam if penalty points reach this
            maxDistanceFromCheckpoint = 500.0, -- Fail exam if player goes further than this from checkpoint
            checkpointRadius = 10.0, -- Distance to enter a checkpoint
            animations = { -- Animation triggers by checkpoint number (false to disable)
                -- coords = spawn/camera position, w = heading direction
                -- Pedestrian walks perpendicular (heading+90°), Dog runs diagonal (heading+45°)
                -- checkpoint = false to close animation
                pedestrian = { checkpoint = 4, coords = vector4(-647.19, -2158.96, 5.99, 49.73) }, -- Pedestrian crossing
                roadExit = { checkpoint = 8, coords = vector4(-595.17, -2045.0, 6.15, 311.89) }, -- Look left-right camera
                speedChange = { checkpoint = 9, newLimit = 120.0 }, -- Speed limit change at checkpoint
                dog = { checkpoint = 12, coords = vector4(-154.51, -2191.0, 10.28, 18.18) }, -- Dog crossing
                trafficLight = 16 -- Traffic light (uses next checkpoint coords automatically)
            },
            checkpoints = {
                vector3(-622.8, -2218.61, 6.0),
                vector3(-663.36, -2184.33, 5.99),
                vector3(-662.3, -2164.3, 5.99),
                vector3(-648.4, -2146.86, 5.99),
                vector3(-670.62, -2104.82, 5.99),
                vector3(-607.48, -2103.91, 5.99),
                vector3(-599.61, -2049.6, 6.13),
                vector3(-510.39, -2129.51, 9.07),
                vector3(-445.96, -2159.38, 10.31),
                vector3(-304.51, -2165.56, 10.3),
                vector3(-172.69, -2186.39, 10.28),
                vector3(-2.46, -2119.37, 10.14),
                vector3(0.33, -2010.5, 11.73),
                vector3(-143.23, -1926.7, 24.44),
                vector3(-241.39, -1843.06, 29.1),
                vector3(-362.34, -1815.0, 22.6),
                vector3(-486.32, -1889.93, 17.36),
                vector3(-555.6827, -1955.3173, 17.1943),
                vector3(-648.0994, -2047.5490, 16.1132),
                vector3(-734.6831, -2144.1680, 13.4340),
                vector3(-812.69, -2230.65, 17.3),
                vector3(-950.25, -2406.79, 13.81),
                vector3(-1009.1897, -2495.7385, 13.6402),
                vector3(-1079.37, -2622.51, 13.82),
                vector3(-991.21, -2730.75, 13.82),
                vector3(-901.2057, -2678.6025, 13.6329),
                vector3(-828.95, -2566.49, 13.82),
                vector3(-771.4683, -2476.2092, 13.9473),
                vector3(-710.4278, -2386.7651, 14.5087),
                vector3(-647.9816, -2314.7175, 7.3119),
                vector3(-631.28, -2244.96, 5.94)
            }
        }
    },
    {
        id = 'helicopter', -- Unique identifier for this license type
        label = Locales[Config.Language].Web.web_helicopter_title, -- Display name (from locale)
        description = Locales[Config.Language].Web.web_helicopter_desc, -- Description text (from locale)
        class = 'H', -- License class shown on the UI card
        price = 50000, -- Cost to take the exam
        questionKey = 'helicopter', -- Which question set to use from locale Questions table
        licenseName = 'drive_h', -- License name stored in database
        image = 'h.png', -- Image file shown on the UI card
        practical = {
            startCoords = vector4(-1147.78, -2864.18, 13.95, 330.0), -- Spawn position for exam vehicle (LSIA Helipad)
            vehicleModel = 'maverick', -- Vehicle model used in practical exam
            speedLimit = 200.0, -- Max allowed speed during exam
            maxPenaltyPoints = 3, -- Fail exam if penalty points reach this
            maxDistanceFromCheckpoint = 1500.0, -- Fail exam if player goes further than this from checkpoint
            checkpointRadius = 30.0, -- Distance to enter a checkpoint (higher for aircraft)
            returnToSchool = true, -- Teleport to driving school NPC after exam
            checkpoints = {
                vector3(-1178.42, -2845.67, 80.0),
                vector3(-1300.0, -2700.0, 120.0),
                vector3(-1400.0, -2500.0, 150.0),
                vector3(-1200.0, -2300.0, 180.0),
                vector3(-1000.0, -2200.0, 150.0),
                vector3(-800.0, -2400.0, 120.0),
                vector3(-900.0, -2600.0, 100.0),
                vector3(-1100.0, -2800.0, 80.0),
                vector3(-1147.78, -2864.18, 50.0)
            }
        }
    },
    {
        id = 'plane', -- Unique identifier for this license type
        label = Locales[Config.Language].Web.web_plane_title, -- Display name (from locale)
        description = Locales[Config.Language].Web.web_plane_desc, -- Description text (from locale)
        class = 'P', -- License class shown on the UI card
        price = 75000, -- Cost to take the exam
        questionKey = 'plane', -- Which question set to use from locale Questions table
        licenseName = 'drive_plane', -- License name stored in database
        image = 'p.png', -- Image file shown on the UI card
        practical = {
            startCoords = vector4(-1089.5035, -3025.0815, 14.1019, 59.7090), -- Spawn position for exam vehicle (LSIA Runway)
            vehicleModel = 'mammatus', -- Vehicle model used in practical exam
            speedLimit = 300.0, -- Max allowed speed during exam
            maxPenaltyPoints = 3, -- Fail exam if penalty points reach this
            maxDistanceFromCheckpoint = 3000.0, -- Fail exam if player goes further than this from checkpoint
            checkpointRadius = 35.0, -- Distance to enter a checkpoint
            returnToSchool = true, -- Teleport to driving school NPC after exam
            checkpoints = {
                vector3(-1400.0, -2600.0, 50.0),
                vector3(-1500.0, -2300.0, 100.0),
                vector3(-1700.0, -2000.0, 150.0),
                vector3(-1900.0, -1700.0, 180.0),
                vector3(-1700.0, -1400.0, 200.0),
                vector3(-1400.0, -1600.0, 180.0),
                vector3(-1200.0, -1900.0, 150.0),
                vector3(-1100.0, -2200.0, 100.0),
                vector3(-1200.0, -2500.0, 60.0),
                vector3(-1089.50, -3025.08, 30.0)
            }
        }
    },
    {
        id = 'boat', -- Unique identifier for this license type
        label = Locales[Config.Language].Web.web_boat_title, -- Display name (from locale)
        description = Locales[Config.Language].Web.web_boat_desc, -- Description text (from locale)
        class = 'S', -- License class shown on the UI card
        price = 15000, -- Cost to take the exam
        questionKey = 'boat', -- Which question set to use from locale Questions table
        licenseName = 'drive_boat', -- License name stored in database
        image = 's.png', -- Image file shown on the UI card
        practical = {
            startCoords = vector4(-845.0047, -1362.3107, 0.0821, 114.1188), -- Spawn position for exam vehicle
            vehicleModel = 'marquis', -- Vehicle model used in practical exam
            speedLimit = 150.0, -- Max allowed speed during exam
            maxPenaltyPoints = 3, -- Fail exam if penalty points reach this
            maxDistanceFromCheckpoint = 4000.0, -- Fail exam if player goes further than this from checkpoint
            checkpointRadius = 25.0, -- Distance to enter a checkpoint
            returnToSchool = true, -- Teleport to driving school NPC after exam
            checkpoints = {
                vector3(-851.2512, -1431.9742, 0.2582),
                vector3(-907.4895, -1601.4080, 0.2058),
                vector3(-1057.2805, -1762.5300, 0.1215),
                vector3(-1269.5303, -1958.5784, 0.7353),
                vector3(-1508.9187, -2095.4800, 3.6229),
                vector3(-1718.0609, -2240.1968, 1.0606),
                vector3(-1914.7104, -2279.3123, 2.8683),
                vector3(-1963.4810, -2112.1958, 1.3079),
                vector3(-1709.8876, -2034.9586, 2.0422),
                vector3(-1467.8180, -1942.9698, 3.6240),
                vector3(-1253.5278, -1944.0570, 0.5369),
                vector3(-1063.2133, -1759.4862, 1.0438),
                vector3(-857.2867, -1560.6960, 0.1946),
                vector3(-783.4478, -1421.5790, 0.1576)
            }
        }
    }
}

Config.LicenseCardItems = {
    drive_b = 'license_drive_b',
    drive_a = 'license_drive_a',
    drive_c = 'license_drive_c',
    drive_h = 'license_drive_h',
    drive_plane = 'license_drive_plane',
    drive_boat = 'license_drive_boat'
}

Config.ReplacementCardPrice = 500 -- Price to buy a replacement license card from tablet when license is already earned

Config.LicenseCardSharing = {
    enabled = true, -- true = send shown license card to nearby players
    mode = 'closest', -- closest or radius
    radius = 3.0, -- used for both closest and radius mode
    showToSelf = true, -- keep opening your own card UI when using the item
    viewerDurationMs = 7000 -- how long nearby viewers see the card UI
}

Config.Functions = {
    ["helpNotify"] = function(message, icon)
        lib.showTextUI(message, {
            position = "right-center",
            icon = icon,
            style = {
                borderRadius = 1,
                whiteSpace = 'pre-line'
            }
        })
    end,

    ["hideHelpNotify"] = function()
        lib.hideTextUI()
    end,

    ["notify"] = function(type, message)
        lib.notify({
            title = _('Notify'),
            description = message,
            type = type,
            duration = 5000,
        })
    end,

    -- Called when theory exam is passed (client-side)
    -- data: { licenseType = 'car', score = 85 }
    ["onTheoryPassed"] = function(data)
        -- Example: print('Theory passed for ' .. data.licenseType .. ' with score ' .. data.score)
    end,

    -- Called when practical exam is passed (client-side)
    -- data: { licenseType = 'car', licenseName = 'drive_b' }
    ["onPracticalPassed"] = function(data)
        if GetResourceState('dr-wallet') == 'started' then
            TriggerEvent('dr-wallet:cardsRefreshing')
        end
        -- Example: print('Practical passed for ' .. data.licenseType .. ', license: ' .. data.licenseName)
    end,

    -- Called when theory exam is passed (server-side)
    -- source: player server id, data: { licenseType = 'car', score = 85 }
    ["onTheoryPassedServer"] = function(source, data)
        -- Example: print('Theory passed for ' .. data.licenseType .. ' with score ' .. data.score)
    end,

    -- Called when practical exam is passed (server-side)
    -- source: player server id, data: { licenseType = 'car', licenseName = 'drive_b' }
    ["onPracticalPassedServer"] = function(source, data)
        local itemName = Config.LicenseCardItems[data.licenseName]

        if itemName and GetResourceState('ox_inventory') == 'started' then
            local hasCard = exports['ox_inventory']:Search(source, 'count', itemName) or 0

            if hasCard < 1 then
                local licenseClass = 'N/A'
                local licenseLabel = (data.licenseType or 'unknown'):upper()
                local licenseImage = 'images/banners/a.png'
                local holderName = GetPlayerName(source) or ('Player ' .. tostring(source))

                if GetResourceState('qb-core') == 'started' then
                    local qb = exports['qb-core']:GetCoreObject()
                    local player = qb and qb.Functions.GetPlayer(source)
                    local charinfo = player and player.PlayerData and player.PlayerData.charinfo

                    if charinfo then
                        local fullName = ((charinfo.firstname or '') .. ' ' .. (charinfo.lastname or '')):gsub('^%s*(.-)%s*$', '%1')
                        if fullName ~= '' then
                            holderName = fullName
                        end
                    end
                elseif GetResourceState('es_extended') == 'started' then
                    local esx = exports['es_extended']:getSharedObject()
                    local xPlayer = esx and esx.GetPlayerFromId(source)

                    if xPlayer and xPlayer.getName then
                        holderName = xPlayer.getName() or holderName
                    end
                end

                for _, licenseType in ipairs(Config.LicenseTypes) do
                    if licenseType.id == data.licenseType then
                        licenseClass = licenseType.class or licenseClass
                        licenseLabel = licenseType.label or licenseLabel
                        licenseImage = ('images/banners/%s'):format(licenseType.image or 'a.png')
                        break
                    end
                end

                local metadata = {
                    holder = holderName,
                    licenseType = data.licenseType,
                    licenseName = data.licenseName,
                    licenseLabel = licenseLabel,
                    licenseClass = licenseClass,
                    country = 'USA',
                    issuer = 'San Andreas DMV',
                    image = licenseImage,
                    cardNumber = ('SA-%03d-%05d'):format(source, os.time() % 100000),
                    issuedAt = os.date('%d/%m/%Y')
                }

                local ok, response = exports['ox_inventory']:AddItem(source, itemName, 1, metadata)
                if not ok then
                    print(('[vision-drivingschool] Failed to give %s to %s (%s)'):format(itemName, source, response or 'unknown'))
                end
            end
        elseif GetResourceState('cs_license') == 'started' then
            exports['cs_license']:GiveCard(source, data.licenseName)
        end
        -- Example: print('Practical passed for ' .. data.licenseType .. ', license: ' .. data.licenseName)
    end,

    -- Set vehicle fuel level (client-side)
    -- vehicle: vehicle entity, level: 0-100
    ["setFuel"] = function(vehicle)
        if not DoesEntityExist(vehicle) then return end

        -- ox_fuel
        if GetResourceState('legacy') == 'started' then
            exports['legacy']:SetFuel(vehicle, 100.0)
            return
        end

        -- LegacyFuel
        if GetResourceState('LegacyFuel') == 'started' then
            exports['LegacyFuel']:SetFuel(vehicle, 100)
            return
        end

        -- dr-fuel
        if GetResourceState('dr-fuel') == 'started' then
            exports['dr-fuel']:SetFuel(vehicle, 100)
            return
        end

        -- ps-fuel
        if GetResourceState('ps-fuel') == 'started' then
            exports['ps-fuel']:SetFuel(vehicle, 100)
            return
        end

        -- stg-fuel
        if GetResourceState('stg-fuel') == 'started' then
            exports['stg-fuel']:SetFuel(vehicle, 100)
            return
        end

        -- Fallback: native
        SetVehicleFuelLevel(vehicle, 100 + 0.0)
        DecorSetFloat(vehicle, '_FUEL_LEVEL', 100 + 0.0)
    end,

    -- Give vehicle keys to player (client-side)
    -- plate: vehicle plate text, vehicle: vehicle entity
    ["giveKeys"] = function(plate, vehicle)
        if GetResourceState('qb-vehiclekeys') == 'started' then
            TriggerEvent('vehiclekeys:client:SetOwner',plate)
            return
        end
        -- qbx_vehiclekeys
        if GetResourceState('qbx_vehiclekeys') == 'started' then
            TriggerEvent('vehiclekeys:client:SetOwner', plate)
            return
        end
        -- dr-vehiclekeys
        if GetResourceState('dr-vehiclekeys') == 'started' then
            TriggerEvent('vehiclekeys:client:SetOwner', plate)
            return
        end
        -- qs-vehiclekeys
        if GetResourceState('qs-vehiclekeys') == 'started' then
            exports['qs-vehiclekeys']:GiveKeys(plate, vehicle)
            return
        end
        -- wasabi_carlock
        if GetResourceState('wasabi_carlock') == 'started' then
            exports['wasabi_carlock']:GiveKey(plate)
            return
        end
        -- t1ger_keys
        if GetResourceState('t1ger_keys') == 'started' then
            exports['t1ger_keys']:GiveKey(plate)
            return
        end
        -- mk_vehiclekeys
        if GetResourceState('mk_vehiclekeys') == 'started' then
            exports['mk_vehiclekeys']:AddKey(plate)
            return
        end
        -- cd_garage
        if GetResourceState('cd_garage') == 'started' then
            TriggerEvent('cd_garage:AddKeys', plate)
            return
        end
        -- vehicles_keys
        if GetResourceState('vehicles_keys') == 'started' then
            exports['vehicles_keys']:giveKeys(plate)
            return
        end
        -- jaksam
        if GetResourceState('vehicles_keys') == 'started' then
            TriggerEvent('vehicle:keys:giveKeys', plate)
            return
        end
        -- renzu_vehiclekeys
        if GetResourceState('renzu_vehiclekeys') == 'started' then
            exports['renzu_vehiclekeys']:GiveKey(plate)
            return
        end
        -- esx_vehiclelock
        if GetResourceState('esx_vehiclelock') == 'started' then
            exports['esx_vehiclelock']:giveKeys(vehicle, nil, plate)
            return
        end
    end,

    -- Remove vehicle keys from player (client-side)
    -- plate: vehicle plate text, vehicle: vehicle entity
    ["removeKeys"] = function(plate, vehicle)
        -- qbx_vehiclekeys
        if GetResourceState('qbx_vehiclekeys') == 'started' then
            TriggerServerEvent('dr-vehiclekeys:server:RemoveVehicleKeys', plate)
            return
        end
        -- dr-vehiclekeys
        if GetResourceState('dr-vehiclekeys') == 'started' then
            TriggerEvent('vehiclekeys:client:RemoveOwner', plate)
            return
        end
        -- qs-vehiclekeys
        if GetResourceState('qs-vehiclekeys') == 'started' then
            exports['qs-vehiclekeys']:RemoveKeys(plate, vehicle)
            return
        end
        -- wasabi_carlock
        if GetResourceState('wasabi_carlock') == 'started' then
            exports['wasabi_carlock']:RemoveKey(plate)
            return
        end
        -- t1ger_keys
        if GetResourceState('t1ger_keys') == 'started' then
            exports['t1ger_keys']:RemoveKey(plate)
            return
        end
        -- mk_vehiclekeys
        if GetResourceState('mk_vehiclekeys') == 'started' then
            exports['mk_vehiclekeys']:RemoveKey(plate)
            return
        end
        -- cd_garage
        if GetResourceState('cd_garage') == 'started' then
            TriggerEvent('cd_garage:RemoveKeys', plate)
            return
        end
        -- vehicles_keys
        if GetResourceState('vehicles_keys') == 'started' then
            exports['vehicles_keys']:removeKeys(plate)
            return
        end
        -- jaksam
        if GetResourceState('vehicles_keys') == 'started' then
            TriggerEvent('vehicle:keys:removeKeys', plate)
            return
        end
        -- renzu_vehiclekeys
        if GetResourceState('renzu_vehiclekeys') == 'started' then
            exports['renzu_vehiclekeys']:RemoveKey(plate)
            return
        end
        -- esx_vehiclelock
        if GetResourceState('esx_vehiclelock') == 'started' then
            exports['esx_vehiclelock']:removeKeys(vehicle, nil, plate)
            return
        end
    end
}