Config = {}

-----------------------------------------------------------
-- 🌐 LOCALE / LANGUAGE
-----------------------------------------------------------
-- Set the language for all notifications, UI text, and messages.
-- Available: 'en', 'de', 'fr', 'es', 'it', 'ru', 'pl', 'cs', 'el', 'tr', 'zh'
Config.Locale = 'en'

-----------------------------------------------------------
-- 🎯 STANDALONE MODE - FULLY INDEPENDENT SHOP SYSTEM
-----------------------------------------------------------
--[[
    ⭐ THIS SCRIPT IS NOW FULLY STANDALONE! ⭐

    ✅ Works WITHOUT any framework (ESX/QBCore/QBox)
    ✅ Can run ALONGSIDE qb-shops, qb-weapons, or any other shop scripts
    ✅ NO conflicts - all scripts work together peacefully
    ✅ Optional ox_inventory support (will use it if available)
    ✅ Uses native GTA functions for weapons and items

    📝 STANDALONE MODE FEATURES:
    • Player money tracked via StateBags (persists during session)
    • Weapons given directly using GiveWeaponToPed native
    • Items logged to console (you can integrate with your own inventory)
    • Works out-of-the-box with zero dependencies (except ox_lib for UI)
    • Default starting money: $5,000 cash, $50,000 bank

    🔧 TO USE WITH A FRAMEWORK:
    Change Config.Framework to 'esx', 'qbcore', or 'qbox'
    Change Config.Inventory to 'ox_inventory' or 'qb-inventory'

    💡 TIP: You can run this alongside qb-shops for different locations!
]]

-----------------------------------------------------------
-- FRAMEWORK & AUTO-DETECTION
-----------------------------------------------------------
-- Framework: 'auto', 'standalone', 'esx', 'qbcore', or 'qbox'
-- 'auto' = Auto-detect (checks qbx_core, qb-core, es_extended)
-- 'standalone' = Works without any framework (uses native game functions)
Config.Framework = 'qbox'

-- Inventory System (community_bridge compatible)
-- 'auto' = Auto-detect whichever inventory resource is running
-- You can also force a specific one from the list below:
--   'ox_inventory'        OX Inventory (Overextended)
--   'qb-inventory'        QB Inventory
--   'qs-inventory'        Quasar Inventory
--   'ps-inventory'        Project Sloth Inventory
--   'codem-inventory'     Codem Inventory
--   'core_inventory'      Core Inventory
--   'jpr-inventory'       JPR Inventory
--   'origen_inventory'    Origen Inventory
--   'tgiann-inventory'    Tgiann Inventory
--   'standalone'          No inventory (weapons via natives, items logged to console)
Config.Inventory = 'ox_inventory'

-- Vehicle Key System (used for restock van)
-- 'auto' = Auto-detect whichever key resource is running on your server
-- You can also force a specific one from the list below:
--   'qb-vehiclekeys'        QBCore default keys
--   'qbx_vehiclekeys'       QBox vehicle keys
--   'qs-vehiclekeys'        Quasar vehicle keys
--   'Renewed-Vehiclekeys'   Renewed vehicle keys
--   'wasabi_carlock'         Wasabi car lock
--   't1ger_keys'             T1ger keys
--   'mk_vehiclekeys'         MK vehicle keys
--   'MrNewbVehicleKeys'      MrNewb vehicle keys
--   'cd_garage'              Codesign garage keys
--   'okokGarage'             okok Garage keys
--   'jaksams_VehiclesKeys'   Jaksam vehicle keys
--   'mVehicle'               mVehicle keys
--   'F_RealCarKeysSystem'    F Real Car Keys
--   'mono_carkeys'           Mono car keys
--   'none'                   No key system (player enters van without keys)
--   custom function          Config.VehicleKeys = function(vehicle, plate) ... end
Config.VehicleKeys = 'auto'

-- Auto-disable if conflicting shop systems are detected
-- Set to FALSE for standalone mode (allows running alongside qb-shops, qb-weapons, etc.)
Config.AutoDisable = false

-- Resources to check for conflicts (disabled in standalone mode)
Config.ConflictResources = {
    -- Commented out to allow parallel operation with other shop scripts
    -- 'qb-shops',
    -- 'qb-weapons',
}

-- Check ox_inventory shops file (disabled in standalone mode)
Config.CheckOxInventoryShops = false

-- Sync shop locations from ox_inventory/data/shops.lua (disabled in standalone mode)
Config.SyncOxInventoryShops = false

-----------------------------------------------------------
-- INTERACTION SETTINGS
-----------------------------------------------------------
-- Use NPCs at shop locations (true = spawn NPCs, false = no NPCs, just interaction points)
Config.UseNPCs = true

-- Interaction type: 'target' (ox_target/qtarget/qb-target) or 'drawtext' (ox_lib/qb-core drawtext)
Config.InteractionType = 'drawtext'

-- Target system to use (only if InteractionType = 'target')
-- Options: 'ox_target', 'qtarget', 'qb-target'
Config.TargetSystem = 'bucky-target'

-- DrawText system to use (only if InteractionType = 'drawtext')
-- Options:
--   'ox_lib'                       — ox_lib TextUI (lib.showTextUI / lib.hideTextUI)
--   'qb-core'                      — QBCore DrawText (exports['qb-core']:DrawText / HideText)
--   'esx'                          — ESX TextUI (exports['esx_textui']:TextUI / HideUI)
--   'qbox'                         — QBox (uses ox_lib TextUI internally)
--   'custom'(highly recommended)   — Premium centered NUI drawtext (built-in, no dependency)
Config.DrawTextSystem = 'custom'

-- Interaction distance for drawtext
Config.DrawTextDistance = 2.0

-- Payment types allowed: 'cash', 'bank', or 'both'
Config.DefaultPayment = 'both'

-- Target interaction distance
Config.TargetDistance = 2.0

-----------------------------------------------------------
-- CATEGORIES
-----------------------------------------------------------
Config.Categories = {
    ['food_drinks'] = {
        label = 'Food & Drinks',
        icon  = 'fastfood',
        description = 'Snacks, drinks, and fresh meals prepared for your journey.',
    },
    ['alcohol'] = {
        label = 'Alcohol & Spirits',
        icon  = 'liquor',
        description = 'Premium beers, wines, and spirits for every occasion.',
    },
    ['snacks'] = {
        label = 'Snacks & Candy',
        icon  = 'cookie',
        description = 'Quick bites and sweet treats to satisfy your cravings.',
    },
    ['tobacco'] = {
        label = 'Tobacco & Accessories',
        icon  = 'smoking_rooms',
        description = 'Cigarettes, rolling papers, lighters, and more.',
    },
    ['tools'] = {
        label = 'Tools',
        icon  = 'construction',
        description = 'Essential equipment and high-grade gear for every task.',
    },
    ['electronics'] = {
        label = 'Electronics',
        icon  = 'devices',
        description = 'Cutting-edge smartphones and premium technological gadgets.',
    },
    ['medical'] = {
        label = 'Medical',
        icon  = 'medical_services',
        description = 'First-aid supplies and medical essentials for emergencies.',
    },
    ['weapons'] = {
        label = 'Weapons',
        icon  = 'security',
        description = 'Firearms and melee weapons for personal protection.',
    },
    ['ammo'] = {
        label = 'Ammunition',
        icon  = 'brightness_1',
        description = 'Various ammunition types for different firearms.',
    },
    ['police_weapons'] = {
        label = 'Police Weapons',
        icon  = 'badge',
        description = 'Law enforcement grade firearms and equipment.',
    },
    ['police_equipment'] = {
        label = 'Police Equipment',
        icon  = 'shield',
        description = 'Essential gear for law enforcement officers.',
    },
    ['ems_equipment'] = {
        label = 'EMS Equipment',
        icon  = 'ambulance',
        description = 'Medical equipment and supplies for emergency services.',
    },
    ['mechanic_parts'] = {
        label = 'Vehicle Parts',
        icon  = 'car_repair',
        description = 'Auto parts and repair supplies for mechanics.',
    },
}

-----------------------------------------------------------
-- ITEMS  (name must match ox_inventory item name)
-----------------------------------------------------------
-- Each item supports optional per-item price limits (absolute $values).
-- These override Config.AllowedPrice for that specific item only.
--   priceMin = 3   → boss cannot set this item below $3
--   priceMax = 10  → boss cannot set this item above $10
-- ['my_item'] = { label = 'My Item', price = 100, category = '...', ..., priceMin = 60, priceMax = 220 },
-- If not set, Config.AllowedPrice min/maxPercent is used as fallback.

Config.Items = {
    -- Food & Drinks
    ['water']        = { label = 'Water Bottle',  price = 5,  category = 'food_drinks', description = 'Stay hydrated on the go.',                                   icon = 'water_drop',              priceMin = 10,  priceMax = 60   },
    ['sandwich']     = { label = 'Sandwich',       price = 12, category = 'food_drinks', description = 'Classic deli sandwich. Restores moderate hunger.',            icon = 'lunch_dining',            priceMin = 8,   priceMax = 25   },
    ['burger']       = { label = 'Deluxe Burger',  price = 22, category = 'food_drinks', description = 'Premium beef patty with artisan ingredients.',               icon = 'lunch_dining',            priceMin = 15,  priceMax = 45   },
    ['hotdog']       = { label = 'Hot Dog',         price = 8,  category = 'food_drinks', description = 'Classic grilled hot dog with all the fixings.',              icon = 'lunch_dining',            priceMin = 5,   priceMax = 18   },
    ['hamburger']    = { label = 'Hamburger',       price = 10, category = 'food_drinks', description = 'Juicy beef hamburger with fresh toppings.',                  icon = 'lunch_dining',            priceMin = 6,   priceMax = 22   },
    ['cola']         = { label = 'Cola',            price = 4,  category = 'food_drinks', description = 'Refreshing carbonated beverage.',                           icon = 'local_cafe',              priceMin = 2,   priceMax = 10   },
    ['sprunk']       = { label = 'Sprunk',          price = 4,  category = 'food_drinks', description = 'A refreshing lemon-lime soda. The essence of life.',        icon = 'local_cafe',              priceMin = 2,   priceMax = 10   },
    ['ecola']        = { label = 'eCola',           price = 4,  category = 'food_drinks', description = 'Delicious cola. Taste the happiness.',                      icon = 'local_cafe',              priceMin = 2,   priceMax = 10   },
    ['coffee']       = { label = 'Hot Coffee',      price = 6,  category = 'food_drinks', description = 'Freshly brewed. Keeps you alert during long night shifts.', icon = 'coffee',                  priceMin = 3,   priceMax = 15   },
    ['energy_drink'] = { label = 'Energy Drink',    price = 15, category = 'food_drinks', description = 'Restores stamina instantly with a boost of energy.',        icon = 'bolt',                    priceMin = 10,  priceMax = 35   },
    ['apple']        = { label = 'Apple',           price = 3,  category = 'food_drinks', description = 'Fresh and crispy apple straight from the orchard.',         icon = 'nutrition',               priceMin = 1,   priceMax = 8    },
    ['pear']         = { label = 'Pear',            price = 3,  category = 'food_drinks', description = 'Sweet and juicy pear. A healthy snack.',                    icon = 'nutrition',               priceMin = 1,   priceMax = 8    },
    ['orange']       = { label = 'Orange',          price = 3,  category = 'food_drinks', description = 'Vitamin C packed citrus fruit.',                            icon = 'nutrition',               priceMin = 1,   priceMax = 8    },
    ['pq_candy']     = { label = "P's & Q's Candy", price = 4,  category = 'food_drinks', description = 'Delicious candy that restores a bit of health.',            icon = 'cookie',                  priceMin = 2,   priceMax = 10   },

    -- Alcohol & Spirits
    ['beer']         = { label = 'Beer',       price = 7,   category = 'alcohol', description = 'Ice cold lager. Perfect after a long day.',                    icon = 'sports_bar',              priceMin = 4,   priceMax = 18   },
    ['whiskey']      = { label = 'Whiskey',    price = 55,  category = 'alcohol', description = 'Aged single malt whiskey. Smooth and rich.',                   icon = 'liquor',                  priceMin = 35,  priceMax = 120  },
    ['vodka']        = { label = 'Vodka',      price = 45,  category = 'alcohol', description = 'Premium distilled vodka. Crystal clear.',                      icon = 'liquor',                  priceMin = 25,  priceMax = 100  },
    ['wine']         = { label = 'Wine',       price = 80,  category = 'alcohol', description = 'Fine red wine from the vineyards of Los Santos.',              icon = 'wine_bar',                priceMin = 50,  priceMax = 180  },
    ['champagne']    = { label = 'Champagne',  price = 150, category = 'alcohol', description = 'Luxury champagne for special celebrations.',                   icon = 'wine_bar',                priceMin = 100, priceMax = 350  },

    -- Tobacco & Accessories
    ['cigarette']    = { label = 'Cigarettes',    price = 3, category = 'tobacco', description = 'Pack of cigarettes. Smoking kills.',                          icon = 'smoking_rooms',           priceMin = 1,   priceMax = 8    },
    ['rolling_paper'] = { label = 'Rolling Paper', price = 3, category = 'tobacco', description = 'Thin papers for hand-rolled cigarettes.',                    icon = 'note',                    priceMin = 1,   priceMax = 8    },
    ['lighter']      = { label = 'Lighter',        price = 2, category = 'tobacco', description = 'Disposable butane lighter.',                                 icon = 'local_fire_department',   priceMin = 1,   priceMax = 6    },

    -- Tools
    ['lockpick']   = { label = 'Lockpick',    price = 200, category = 'tools', description = 'Standard lockpick for basic lock mechanisms.',                   icon = 'key',                     priceMin = 120, priceMax = 450  },
    ['repairkit']  = { label = 'Repair Kit',   price = 350, category = 'tools', description = 'Basic vehicle repair kit for roadside fixes.',                   icon = 'build',                   priceMin = 200, priceMax = 700  },
    ['binoculars'] = { label = 'Binoculars',   price = 120, category = 'tools', description = 'See distant objects clearly.',                                   icon = 'visibility',              priceMin = 80,  priceMax = 250  },

    -- Electronics
    ['phone']  = { label = 'Burner Phone', price = 500, category = 'electronics', description = 'Disposable phone with prepaid minutes.',                       icon = 'smartphone',              priceMin = 300, priceMax = 900  },
    ['radio']  = { label = 'Radio',        price = 250, category = 'electronics', description = 'Handheld two-way radio for group communication.',              icon = 'settings_input_antenna',  priceMin = 150, priceMax = 500  },
    ['camera'] = { label = 'Camera',       price = 800, category = 'electronics', description = 'Digital camera for capturing evidence or memories.',           icon = 'photo_camera',            priceMin = 500, priceMax = 1500 },

    -- Medical
    ['bandage']     = { label = 'Bandage',       price = 50,  category = 'medical', description = 'Basic wound dressing. Heals minor injuries.',               icon = 'healing',                 priceMin = 30,  priceMax = 100  },
    ['firstaid']    = { label = 'First Aid Kit', price = 150, category = 'medical', description = 'Full first-aid kit for moderate injuries.',                  icon = 'emergency',               priceMin = 90,  priceMax = 280  },
    ['painkillers'] = { label = 'Painkillers',   price = 75,  category = 'medical', description = 'Over-the-counter pain relief tablets.',                     icon = 'medication',              priceMin = 45,  priceMax = 150  },

    ['weapon_pistol'] = { label = 'Pistol',      price = 750, category = 'weapons', description = 'Standard pistol for self-defense.',                         icon = 'gavel',                   priceMin = 500, priceMax = 1500 },
}

-----------------------------------------------------------
-- PRICE LIMITS  (for boss-owned shops)
-----------------------------------------------------------
-- How much a boss can raise or lower item prices from the base price.
-- minPercent = lowest allowed price  (50  = 50% of base → $100 item → min $50)
-- maxPercent = highest allowed price (300 = 300% of base → $100 item → max $300)
-- Per-shop overrides: set priceMinPercent / priceMaxPercent inside that shop's boss table.
Config.AllowedPrice = {
    minPercent = 50,    -- Boss cannot set price BELOW this % of base price
    maxPercent = 300,   -- Boss cannot set price ABOVE this % of base price
}

-----------------------------------------------------------
-- SHARED BOSS MENU DEFAULTS (merged with per-shop boss)
-----------------------------------------------------------
Config.BossDefaults = {
    targetSize            = vec3(1.5, 1.5, 2.0),
    targetDistance         = 2.0,
    rentalDurationDays    = 30,
    restockCostMultiplier = 1.5,
    restockBatchSize      = 25,
    maxEmployees          = 10,
    maxWithdrawPerDay     = 100000,
    priceMinPercent       = Config.AllowedPrice.minPercent,  -- pulled from Config.AllowedPrice
    priceMaxPercent       = Config.AllowedPrice.maxPercent,  -- pulled from Config.AllowedPrice
    grades = {
        [1] = { label = 'Cashier',    permissions = { 'restock' } },
        [2] = { label = 'Supervisor', permissions = { 'restock' } },
        [3] = { label = 'Manager',    permissions = { 'restock', 'hire', 'fire' } },
    },
    propModel  = 'prop_cs_box_clothes',
    loadTime   = 8000,
    unloadTime = 5000,
}

-- Category-specific wholesale pickup locations (global so config-shops.lua can use them)
PICKUP_FOOD      = vec4(919.77, -1256.96, 24.52, 235.33)
PICKUP_ALCOHOL   = vec4(1091.69, -2284.83, 29.15, 34.61)
PICKUP_TOOLS     = vec4(1387.1, -2074.66, 51.0, 243.51)
PICKUP_TOBACCO   = vec4(852.5, 2165.81, 51.28, 326.27)
PICKUP_ELECTRIC  = vec4(798.37, -2521.99, 20.92, 273.71)

-----------------------------------------------------------
-- SHOP LOCATIONS
-----------------------------------------------------------
Config.Shops = {

    ---====================================================
    ---  YOUTOOL HARDWARE  (tools, hardware, electronics)
    ---====================================================
    ['hardware_senora'] = {
        label = 'YouTool Hardware',
        categories = { 'tools', 'hardware', 'electronics' },
        ped   = { model = 's_m_y_ammucity_01', coords = vector4(2747.65, 3472.92, 55.67, 249.65) },
        blip  = { sprite = 402, color = 17, scale = 0.7, label = 'YouTool Hardware' },
        boss  = {
            enabled = false, coords = vec4(2745.0, 3475.0, 55.67, 245.0),
            lifetimePrice = 200000, rentalPrice = 20000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(2755.13, 3480.64, 55.67, 245.0), pickupLocation = PICKUP_TOOLS, deliveryLocation = vec4(2744.0, 3476.0, 55.67, 65.0) },
        },
    },
    ['hardware_lamesa'] = {
        label = 'YouTool Hardware',
        categories = { 'tools', 'hardware', 'electronics' },
        ped   = { model = 's_m_y_ammucity_01', coords = vector4(46.49, -1749.5, 29.64, 59.17) },
        blip  = { sprite = 402, color = 17, scale = 0.7, label = 'YouTool Hardware' },
        boss  = {
            enabled = false, coords = vec4(342.0, -1296.0, 32.51, 180.0),
            lifetimePrice = 200000, rentalPrice = 20000,
            restock = { vanModel = 'mule3', vanSpawn = vec4(351.28, -1290.47, 32.51, 180.0), pickupLocation = PICKUP_TOOLS, deliveryLocation = vec4(340.0, -1295.0, 32.51, 0.0) },
        },
    },
}

-----------------------------------------------------------
-- HELPER: Get boss config for a shop (merges with defaults)
-----------------------------------------------------------
function Config.GetBossConfig(shopId)
    local shop = Config.Shops[shopId]
    if not shop or not shop.boss or not shop.boss.enabled then return nil end

    local b = shop.boss
    local d = Config.BossDefaults

    return {
        shopId                = shopId,
        enabled               = true,
        coords                = b.coords,
        targetSize            = b.targetSize or d.targetSize,
        targetDistance         = b.targetDistance or d.targetDistance,
        lifetimePrice         = b.lifetimePrice or 50000,
        rentalPrice           = b.rentalPrice or 10000,
        rentalDurationDays    = b.rentalDurationDays or d.rentalDurationDays,
        restockCostMultiplier = b.restockCostMultiplier or d.restockCostMultiplier,
        restockBatchSize      = b.restockBatchSize or d.restockBatchSize,
        grades                = b.grades or d.grades,
        maxEmployees          = b.maxEmployees or d.maxEmployees,
        maxWithdrawPerDay     = b.maxWithdrawPerDay or d.maxWithdrawPerDay,
        priceMinPercent       = b.priceMinPercent or d.priceMinPercent,
        priceMaxPercent       = b.priceMaxPercent or d.priceMaxPercent,
        restock = {
            vanModel         = b.restock and b.restock.vanModel or 'burrito',
            vanSpawn         = b.restock and b.restock.vanSpawn,
            pickupLocation   = b.restock and b.restock.pickupLocation,
            deliveryLocation = b.restock and b.restock.deliveryLocation,
            propModel        = b.restock and b.restock.propModel or d.propModel,
            loadTime         = b.restock and b.restock.loadTime or d.loadTime,
            unloadTime       = b.restock and b.restock.unloadTime or d.unloadTime,
        },
    }
end

-----------------------------------------------------------
-- MERGE ADDITIONAL CONFIG FILES
-----------------------------------------------------------
-- Merge shops from config-shops.lua, config-ammunitions.lua, config-armory.lua
CreateThread(function()
    Wait(50) -- Small delay to ensure all configs are loaded

    -- Merge general shops (24/7, liquor, hardware)
    if ConfigShops and ConfigShops.Shops then
        for shopId, shopData in pairs(ConfigShops.Shops) do
            if not Config.Shops[shopId] then
                Config.Shops[shopId] = shopData
            end
        end
        print(string.format('^2[ql-shops]^0 Loaded %d shops from config-shops.lua', #ConfigShops.Shops))
    end

    -- Merge ammunitions (weapon shops)
    if ConfigAmmunitions and ConfigAmmunitions.Shops then
        for shopId, shopData in pairs(ConfigAmmunitions.Shops) do
            if not Config.Shops[shopId] then
                Config.Shops[shopId] = shopData
            end
        end
        print(string.format('^2[ql-shops]^0 Loaded %d shops from config-ammunitions.lua', #ConfigAmmunitions.Shops))
    end

    -- Merge armory (police, EMS, mechanic)
    if ConfigArmory and ConfigArmory.Shops then
        for shopId, shopData in pairs(ConfigArmory.Shops) do
            if not Config.Shops[shopId] then
                Config.Shops[shopId] = shopData
            end
        end
        print(string.format('^2[ql-shops]^0 Loaded %d shops from config-armory.lua', #ConfigArmory.Shops))
    end

    -- OxInventory sync (if enabled)
    if OxSync and OxSync.MergeShops then
        Config.Shops = OxSync.MergeShops()
    end
end)
