-----------------------------------------------------------
-- GENERAL SHOPS CONFIGURATION
-- 24/7 Markets, Liquor Stores, Hardware Stores
-- Vectors synced from ox_inventory/data/shops.lua
-----------------------------------------------------------

ConfigShops = {}

Config.Shops = {

    ---====================================================
    ---  LTD GASOLINE  (convenience store / gas station)
    ---====================================================
    ['ltd_davis'] = {
        label = 'LTD Gasoline',
        categories = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(-46.53, -1758.65, 29.42, 50.0) },
        blip  = { sprite = 52, color = 1, scale = 0.7, label = 'LTD Gasoline' },
        boss  = {
            enabled = true, coords = vec4(-44.13, -1747.98, 29.28, 30.0),
            lifetimePrice = 250000, rentalPrice = 25000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(-60.34, -1744.66, 27.71, 48.19), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(-40.9, -1751.84, 29.42, 50.0) },
        },
    },

    -- -====================================================
    -- -  24/7 MARKETS  (food & drinks only)
    -- -====================================================
    ['247_strawberry'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(24.39, -1347.68, 29.5, 268.77) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(31.09, -1340.46, 28.5, 52.96),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(15.91, -1343.71, 27.66, 178.12), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(26.03, -1338.97, 28.5, 1.7) },
        },
    },
    ['247_sandy'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(1959.99, 3739.98, 32.34, 300.21) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(1959.0, 3742.0, 32.34, 300.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(1973.41, 3745.65, 30.63, 206.43), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(1959.0, 3745.0, 32.34, 120.0) },
        },
    },
    ['247_route68'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(549.22, 2671.27, 42.16, 105.83) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(547.0, 2673.0, 42.16, 190.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(533.02, 2670.11, 40.67, 8.22), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(546.0, 2675.0, 42.16, 10.0) },
        },
    },
    ['247_vinewood'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(372.35, 326.42, 103.57, 260.7) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(374.0, 328.0, 103.57, 165.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(366.38, 331.72, 101.88, 164.35), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(371.0, 329.0, 103.57, 345.0) },
        },
    },
    ['247_chumash'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(-3039.0, 584.41, 7.91, 24.36) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(-3040.0, 587.0, 7.91, 195.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(-3044.86, 598.41, 5.89, 287.2), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(-3037.0, 589.0, 7.91, 15.0) },
        },
    },
    ['247_banham'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(-3242.23, 999.78, 12.83, 1.1) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(-3243.0, 1002.0, 12.83, 355.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(-3243.73, 992.05, 10.84, 270.99), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(-3240.0, 1003.0, 12.83, 175.0) },
        },
    },
    ['247_paleto'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(1727.79, 6415.32, 35.04, 246.33) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(1727.0, 6416.0, 35.04, 245.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(1718.04, 6417.29, 31.84, 153.8), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(1726.0, 6418.0, 35.04, 65.0) },
        },
    },
    ['247_grapeseed'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(1697.2, 4923.09, 42.06, 322.97) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(1697.0, 4925.0, 42.06, 55.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(1693.32, 4917.89, 40.45, 54.08), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(1695.0, 4927.0, 42.06, 235.0) },
        },
    },
    ['247_senora'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(2677.88, 3279.24, 55.24, 329.37) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(2677.0, 3282.0, 55.24, 150.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(2685.51, 3291.84, 53.61, 237.94), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(2676.0, 3283.0, 55.24, 330.0) },
        },
    },
    ['247_harmony'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(2557.14, 380.54, 108.62, 358.0) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(2556.0, 383.0, 108.62, 180.0),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(2566.06, 385.08, 106.83, 176.1), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(2555.0, 385.0, 108.62, 0.0) },
        },
    },
    ['247_little_soul'] = {
        label = '24/7 Market',
        categories = { 'food_drinks', 'snacks' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(-705.94, -914.53, 19.22, 90.87) },
        blip  = { sprite = 59, color = 17, scale = 0.7, label = '24/7 Market' },
        boss  = {
            enabled = true, coords = vec4(-709.57, -905.01, 18.22, 81.35),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(-724.73, -916.52, 17.38, 90.11), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(-705.6, -904.36, 18.22, 3.63) },
        },
    },

    ---====================================================
    ---  ROB'S LIQUOR  (alcohol, tobacco, drinks)
    ---====================================================
    ['liquor_vespucci'] = {
        label = "Rob's Liquor",
        categories = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(-1221.26, -908.18, 12.33, 34.0) },
        blip  = { sprite = 93, color = 1, scale = 0.7, label = "Rob's Liquor" },
        boss  = {
            enabled = true, coords = vec4(-1221.34, -916.38, 11.33, 0.0),
            lifetimePrice = 150000, rentalPrice = 15000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(-1220.77, -894.94, 10.94, 124.25), pickupLocation = PICKUP_ALCOHOL, deliveryLocation = vec4(-1219.85, -910.96, 12.33, 33.0) },
        },
    },
    ['liquor_mirrorpark'] = {
        label = "Rob's Liquor",
        categories = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vec4(1133.9, -983.18, 46.42, 281.78) },
        blip  = { sprite = 93, color = 1, scale = 0.7, label = "Rob's Liquor" },
        boss  = {
            enabled = true, coords = vec4(1133.0, -980.0, 46.41, 276.0),
            lifetimePrice = 150000, rentalPrice = 15000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(1138.24, -973.64, 44.99, 275.71), pickupLocation = PICKUP_ALCOHOL, deliveryLocation = vec4(1132.0, -984.0, 46.41, 96.0) },
        },
    },
    ['liquor_morningwood'] = {
        label = "Rob's Liquor",
        categories = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(-1486.6, -377.32, 40.16, 128.49) },
        blip  = { sprite = 93, color = 1, scale = 0.7, label = "Rob's Liquor" },
        boss  = {
            enabled = true, coords = vec4(-1488.0, -377.0, 40.16, 314.0),
            lifetimePrice = 150000, rentalPrice = 15000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(-1499.64, -378.71, 39.19, 129.71), pickupLocation = PICKUP_ALCOHOL, deliveryLocation = vec4(-1485.0, -376.0, 40.16, 134.0) },
        },
    },
    ['liquor_highway'] = {
        label = "Rob's Liquor",
        categories = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(-2966.17, 391.63, 15.04, 86.67) },
        blip  = { sprite = 93, color = 1, scale = 0.7, label = "Rob's Liquor" },
        boss  = {
            enabled = true, coords = vec4(-2968.0, 392.0, 15.04, 265.0),
            lifetimePrice = 150000, rentalPrice = 15000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(-2969.48, 400.97, 13.46, 81.41), pickupLocation = PICKUP_ALCOHOL, deliveryLocation = vec4(-2965.0, 393.0, 15.04, 85.0) },
        },
    },
    ['liquor_route68'] = {
        label = "Rob's Liquor",
        categories = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(1165.25, 2710.99, 38.16, 180.57) },
        blip  = { sprite = 93, color = 1, scale = 0.7, label = "Rob's Liquor" },
        boss  = {
            enabled = true, coords = vec4(1164.0, 2711.0, 38.16, 359.0),
            lifetimePrice = 150000, rentalPrice = 15000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(1157.18, 2717.53, 38.16, 179.0), pickupLocation = PICKUP_ALCOHOL, deliveryLocation = vec4(1163.0, 2713.0, 38.16, 179.0) },
        },
    },
    ['liquor_sandy'] = {
        label = "Rob's Liquor",
        categories = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
        ped   = { model = 'mp_m_shopkeep_01', coords = vector4(1392.09, 3606.34, 34.98, 201.25) },
        blip  = { sprite = 93, color = 1, scale = 0.7, label = "Rob's Liquor" },
        boss  = {
            enabled = true, coords = vec4(1392.0, 3607.0, 35.01, 20.0),
            lifetimePrice = 150000, rentalPrice = 15000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(1385.16, 3595.44, 33.26, 197.61), pickupLocation = PICKUP_ALCOHOL, deliveryLocation = vec4(1390.0, 3608.0, 35.01, 200.0) },
        },
    },
}
