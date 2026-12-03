-----------------------------------------------------------
-- AMMUNATION CONFIGURATION
-- Weapon and Ammo Shops
-- Vectors synced from ox_inventory/data/shops.lua
-----------------------------------------------------------
-- if you want to add as boss managedhops, add the boss config with restock details. See ammunation_6 for example.
-- boss  = {
--             enabled = true, coords = vec4(1959.0, 3742.0, 32.34, 300.0),
--             lifetimePrice = 100000, rentalPrice = 10000,
--             restock = { vanModel = 'burrito', vanSpawn = vec4(1973.41, 3745.65, 30.63, 206.43), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(1959.0, 3745.0, 32.34, 120.0) },
--         },

ConfigAmmunitions = {}

ConfigAmmunitions.Shops = {
    -----------------------------------------------------------
    -- AMMUNATION SHOPS
    -----------------------------------------------------------
    ['ammunation_1'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(-660.92, -934.10, 21.94, 180.0)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        -- if you want as job then uncomment and setup coords
        -- boss  = {
        --     enabled = true, coords = vec4(1959.0, 3742.0, 32.34, 300.0),--bossmenu coords
        --     lifetimePrice = 100000, rentalPrice = 10000,
        --     restock = { vanModel = 'burrito', vanSpawn = vec4(1973.41, 3745.65, 30.63, 206.43), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(1959.0, 3745.0, 32.34, 120.0) },
        -- },
    },

    ['ammunation_2'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(808.86, -2158.50, 29.73, 360.0)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss = {
            enabled = false
        }
    },

    ['ammunation_3'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(1693.57, 3761.60, 34.82, 227.39)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss = {
            enabled = false
        }
    },

    ['ammunation_4'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(-330.29, 6085.54, 31.57, 225.0)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss = {
            enabled = false
        }
    },

    ['ammunation_5'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(252.85, -51.62, 70.0, 70.0)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss = {
            enabled = false
        }
    },

    ['ammunation_6'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(23.68, -1106.46, 29.91, 160.0)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss  = {
            enabled = true, coords = vec4(17.11, -1109.73, 28.8, 247.8),
            lifetimePrice = 100000, rentalPrice = 10000,
            restock = { vanModel = 'burrito', vanSpawn = vec4(26.66, -1114.13, 27.66, 260.16), pickupLocation = PICKUP_FOOD, deliveryLocation = vec4(4.31, -1105.31, 28.8, 73.64) },
        },
    },

    ['ammunation_7'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(2567.98, 292.38, 108.85, 360.0)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss = {
            enabled = false
        }
    },

    ['ammunation_8'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(-1117.64, 2700.26, 18.67, 223.83)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss = {
            enabled = false
        }
    },

    ['ammunation_9'] = {
        label = 'Ammunation',
        categories = { 'weapons', 'ammo' },
        ped = {
            model = 's_m_y_ammucity_01',
            coords = vector4(841.05, -1034.86, 28.31, 360.0)
        },
        blip = {
            sprite = 110,
            color = 1,
            scale = 0.7,
            label = 'Ammunation'
        },
        boss = {
            enabled = false
        }
    },
}
