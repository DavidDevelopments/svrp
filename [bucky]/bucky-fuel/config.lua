Config = {}

Config.DefaultPrice = 10000000
Config.FuelCapacity = 50000
Config.WholesaleFuelPrice = 2
Config.TankerCapacity = 10000
Config.TankerCost = 5000 -- Cost to start a resupply mission
Config.TankerUnloadTime = 20 -- Seconds to unload a tanker at the station (X stops it; nothing is delivered)
Config.EmployeePayPerDelivery = 500

Config.EnableNPC = false

Config.Upgrades = {
    Price = {
        { cost = 2500000, limit = 15.0 },
        { cost = 5000000, limit = 20.0 },
        { cost = 10000000, limit = 25.0 },
        { cost = 30000000, limit = 50.0 },
    },
    Tank = {
        { cost = 5000000, added = 10000 },
        { cost = 10000000, added = 10000 },
        { cost = 25000000, added = 15000 },
        { cost = 50000000, added = 15000 },
    },
    Truck = {
        { cost = 1500000, added = 5000 },
        { cost = 3000000, added = 5000 },
        { cost = 10000000, added = 25000 },
    },
    -- Protection Subscription (days of termination protection)
    Protection = {
        { cost = 5000000, days = 1 },   -- $5M for 1 day
        { cost = 15000000, days = 2 },  -- $15M for 2 days
        { cost = 30000000, days = 3 },  -- $30M for 3 days
    }
}

-- Brand shown on the station management dashboard, picked by the station's `category`.
-- Stations without a matching category use `default`. A station can override it with
-- brand = { name = '...', short = '...' } in Config.Stations. `short` is painted on the canopy.
Config.FuelBrands = {
    blaine  = { name = 'Blaine County Fuel', short = 'BLAINE FUEL' },
    default = { name = 'Los Santos Fuel',    short = 'LS FUEL' },
}

-- Price demand for passive (background) sales. Customers compare the pump price to the
-- station's certified max price, so each Price Certification upgrade raises what they accept.
-- Litres sold per tick are multiplied by: 1 - Elasticity * (price / maxPrice)^2
-- With 0.41, profit keeps rising with price and peaks at ~92% of the max (charging the full max
-- sells ~41% fewer litres than charging almost nothing). Set Enabled = false for the old behaviour
-- (volume ignores price). The owner dashboard reads these values for its profit estimates.
Config.PriceDemand = {
    Enabled = true,
    Elasticity = 0.41,
}

Config.GlobalFuelConsumptionMultiplier = 4.5  -- Fuel use speed (GTAV Default: 1.0)
Config.SyncFuelBetweenPlayers = true         -- Sync fuel between players
Config.FuelSyncTime = 10                     -- Time between syncs in seconds
Config.DefaultFuelPrice = 1.50               -- Default price per litre if not set by owner
-- Jerry can: fuel is charged at the station's own price per litre and comes out of the
-- station's stock (e.g. $10/L -> a full 50L can costs $500). Refilling only charges for
-- the litres that are missing. The can's fuel is stored on the item (shown in inventory).
Config.JerryCan = {
    Capacity = 50,                           -- Litres a jerry can holds
    ContainerFee = 0,                        -- Extra charge for the can itself when buying (on top of the fuel)
    PourTimePerLitre = 0.4,                  -- Seconds to pour 1 litre into a vehicle
    FillTimePerLitre = 0.2,                  -- Seconds to pump 1 litre into the can at a pump (50L = 10s)
}
Config.RefillTimePerLitre = 0.5              -- Time in seconds to refill 1 litre

Config.PumpModels = {
    'prop_gas_pump_1d',
    'prop_gas_pump_1a',
    'prop_gas_pump_1b',
    'prop_gas_pump_1c',
    'prop_vintage_pump',
    'prop_gas_pump_old2',
    'prop_gas_pump_old3',
    -2007231801,
    1339433404,
    1694452750,
    1933174915,
    -462817101,
    -469694731,
    -164877493
}

Config.NPC = {
    Seller = 's_m_m_linecook',
    Attendant = 's_m_y_strvend_01',
    Scenario = 'WORLD_HUMAN_CLIPBOARD'
}

Config.TruckModel = 'phantom'
Config.TrailerModel = 'tanker'

-- Fuel Depots (Pickup Locations)
-- The player can choose to go to any of these to pick up fuel
Config.FuelDepots = {
    { name = "Fuel Depot 1", coords = vector4(484.9, -2150.08, 5.92, 244.32) },
    { name = "Fuel Depot 2", coords = vector4(2815.02, 1560.3, 24.56, 344.85) },
    { name = "Fuel Depot 3", coords = vector4(2911.5, 4368.29, 50.38, 342.5) },
    { name = "Fuel Depot 4", coords = vector4(1723.98, -1651.68, 112.56, 190.84) },
    { name = "Fuel Depot 5", coords = vector4(-2195.87, 4246.78, 47.79, 40.46) },
}

Config.TimeCycle = 'game'                      -- 'game' for in-game 48-min day/night cycle or 'real' for server OS clock

Config.Stations = {
    -- Blaine County & Countryside (Stations 1 – 11)
    { id = 1,  name = "Sandy Shores North",    tier = 4, pumps = 4, price = 7000000,  passiveMin = 17, passiveMax = 24, tankCapacity = 45000, maxTankLevel = 2, maxPriceLevel = 2, maxTruckLevel = 2, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_1.webp", npc = vector4(47.83, 2787.93, 57.88, 134.21) },
    { id = 2,  name = "Harmony",               tier = 4, pumps = 2, price = 6200000,  passiveMin = 15, passiveMax = 21, tankCapacity = 35000, maxTankLevel = 2, maxPriceLevel = 2, maxTruckLevel = 2, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_2.webp", npc = vector4(267.55, 2598.53, 44.82, 19.42) },
    { id = 3,  name = "Grand Senora East",     tier = 5, pumps = 2, price = 4000000,  passiveMin = 9,  passiveMax = 14, tankCapacity = 25000, maxTankLevel = 1, maxPriceLevel = 1, maxTruckLevel = 1, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_3.webp", npc = vector4(1041.52, 2664.12, 39.55, 2.85) },
    { id = 4,  name = "Grand Senora West",     tier = 5, pumps = 2, price = 3800000,  passiveMin = 8,  passiveMax = 13, tankCapacity = 25000, maxTankLevel = 1, maxPriceLevel = 1, maxTruckLevel = 1, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_4.webp", npc = vector4(1201.51, 2654.91, 37.85, 316.74) },
    { id = 5,  name = "Senora Freeway",        tier = 2, pumps = 8, price = 18500000, passiveMin = 48, passiveMax = 62, tankCapacity = 100000, maxTankLevel = 4, maxPriceLevel = 3, maxTruckLevel = 3, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_5.webp", npc = vector4(2545.3, 2592.05, 37.96, 115.07) },
    { id = 6,  name = "Grapeseed",             tier = 4, pumps = 2, price = 6500000,  passiveMin = 15, passiveMax = 22, tankCapacity = 35000, maxTankLevel = 2, maxPriceLevel = 2, maxTruckLevel = 2, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_6.webp", npc = vector4(2673.8, 3266.93, 55.24, 242.87) },
    { id = 7,  name = "Sandy Shores South",    tier = 5, pumps = 2, price = 3600000,  passiveMin = 8,  passiveMax = 12, tankCapacity = 25000, maxTankLevel = 1, maxPriceLevel = 1, maxTruckLevel = 1, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_7.webp", npc = vector4(2004.96, 3781.95, 32.18, 218.77) },
    { id = 8,  name = "Paleto Bay North",      tier = 4, pumps = 2, price = 5500000,  passiveMin = 13, passiveMax = 19, tankCapacity = 35000, maxTankLevel = 2, maxPriceLevel = 2, maxTruckLevel = 2, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_8.webp", npc = vector4(1694.79, 4923.89, 42.23, 57.03) },
    { id = 9,  name = "Paleto Bay",            tier = 4, pumps = 4, price = 7500000,  passiveMin = 18, passiveMax = 25, tankCapacity = 50000, maxTankLevel = 2, maxPriceLevel = 2, maxTruckLevel = 2, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_9.webp", npc = vector4(1705.18, 6426.19, 32.77, 161.98) },
    { id = 10, name = "Paleto South",          tier = 5, pumps = 2, price = 4400000,  passiveMin = 10, passiveMax = 15, tankCapacity = 25000, maxTankLevel = 1, maxPriceLevel = 1, maxTruckLevel = 1, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_10.webp", npc = vector4(168.1, 6632.33, 31.53, 221.29) },
    { id = 11, name = "Cassidy Trail",         tier = 5, pumps = 2, price = 3500000,  passiveMin = 7,  passiveMax = 11, tankCapacity = 20000, maxTankLevel = 1, maxPriceLevel = 1, maxTruckLevel = 1, category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_11.webp", npc = vector4(-88.22, 6415.52, 31.64, 43.63) },

    -- Western Coast & Hills (Stations 12 – 15)
    { id = 12, name = "Chumash",               tier = 2, pumps = 4, price = 15500000, passiveMin = 40, passiveMax = 52, tankCapacity = 60000, maxTankLevel = 4, maxPriceLevel = 3, maxTruckLevel = 3, category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_12.png", npc = vector4(-2555.37, 2315.16, 33.22, 6.65) },
    { id = 13, name = "Banham Canyon",         tier = 5, pumps = 2, price = 4800000,  passiveMin = 11, passiveMax = 16, tankCapacity = 25000, maxTankLevel = 1, maxPriceLevel = 1, maxTruckLevel = 1, category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_13.jpg", npc = vector4(-1816.91, 792.54, 138.08, 227.46) },
    { id = 14, name = "Richman Glen",          tier = 3, pumps = 2, price = 9000000,  passiveMin = 22, passiveMax = 30, tankCapacity = 40000, maxTankLevel = 3, maxPriceLevel = 3, maxTruckLevel = 2, category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_14.jpg", npc = vector4(-1423.22, -274.03, 46.26, 124.02) },
    { id = 15, name = "Pacific Bluffs",        tier = 2, pumps = 4, price = 14500000, passiveMin = 38, passiveMax = 48, tankCapacity = 60000, maxTankLevel = 4, maxPriceLevel = 3, maxTruckLevel = 3, category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_15.jpg", npc = vector4(-2072.2, -316.0, 13.32, 77.05) },

    -- Los Santos City Central & South (Stations 16 – 26)
    { id = 16, name = "Little Seoul",          tier = 1, pumps = 6, price = 26500000, passiveMin = 60, passiveMax = 75, tankCapacity = 75000, maxTankLevel = 4, maxPriceLevel = 4, maxTruckLevel = 3, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_16.jpg", npc = vector4(-716.23, -917.07, 19.21, 174.85) },
    { id = 17, name = "La Puerta",             tier = 3, pumps = 4, price = 11500000, passiveMin = 30, passiveMax = 40, tankCapacity = 45000, maxTankLevel = 3, maxPriceLevel = 3, maxTruckLevel = 2, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_17.jpg", npc = vector4(-525.52, -1223.75, 18.45, 338.58) },
    { id = 18, name = "Davis",                 tier = 3, pumps = 2, price = 10500000, passiveMin = 28, passiveMax = 36, tankCapacity = 40000, maxTankLevel = 3, maxPriceLevel = 3, maxTruckLevel = 2, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_18.jpg", npc = vector4(-58.04, -1753.09, 29.44, 139.64) },
    { id = 19, name = "Strawberry",            tier = 1, pumps = 4, price = 22500000, passiveMin = 50, passiveMax = 65, tankCapacity = 70000, maxTankLevel = 4, maxPriceLevel = 4, maxTruckLevel = 3, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_19.jpg", npc = vector4(289.17, -1255.69, 29.44, 99.51) },
    { id = 20, name = "La Mesa",               tier = 3, pumps = 4, price = 12500000, passiveMin = 32, passiveMax = 42, tankCapacity = 50000, maxTankLevel = 3, maxPriceLevel = 3, maxTruckLevel = 2, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_20.jpg", npc = vector4(816.37, -1040.87, 26.75, 1.52) },
    { id = 21, name = "Murrieta Heights",      tier = 3, pumps = 2, price = 9500000,  passiveMin = 24, passiveMax = 32, tankCapacity = 40000, maxTankLevel = 3, maxPriceLevel = 3, maxTruckLevel = 2, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_21.jpg", npc = vector4(1213.08, -1388.96, 35.38, 181.29) },
    { id = 22, name = "Mirror Park",           tier = 3, pumps = 2, price = 10000000, passiveMin = 26, passiveMax = 34, tankCapacity = 40000, maxTankLevel = 3, maxPriceLevel = 3, maxTruckLevel = 2, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_22.jpg", npc = vector4(1167.16, -323.95, 69.26, 283.5) },
    { id = 23, name = "Downtown Vinewood",     tier = 1, pumps = 4, price = 24000000, passiveMin = 52, passiveMax = 68, tankCapacity = 70000, maxTankLevel = 4, maxPriceLevel = 4, maxTruckLevel = 3, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_23.jpg", npc = vector4(644.45, 263.88, 103.3, 60.88) },
    { id = 24, name = "Tataviam Mountains",    tier = 2, pumps = 6, price = 17000000, passiveMin = 44, passiveMax = 58, tankCapacity = 75000, maxTankLevel = 4, maxPriceLevel = 3, maxTruckLevel = 3, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_24.jpg", npc = vector4(2559.03, 368.65, 108.62, 267.61) },
    { id = 25, name = "Pillbox Hill",          tier = 1, pumps = 6, price = 28000000, passiveMin = 65, passiveMax = 80, tankCapacity = 75000, maxTankLevel = 4, maxPriceLevel = 4, maxTruckLevel = 3, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_25.jpg", npc = vector4(163.46, -1556.69, 29.26, 225.88) },
    { id = 26, name = "South Los Santos",      tier = 4, pumps = 2, price = 5800000,  passiveMin = 14, passiveMax = 20, tankCapacity = 35000, maxTankLevel = 2, maxPriceLevel = 2, maxTruckLevel = 2, category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_26.jpg", npc = vector4(-342.18, -1480.06, 30.75, 265.51) },
}
