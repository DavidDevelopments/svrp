--[[ Ambulance models and EMS garages ]]
Config = Config or {}

-- model lists everywhere: the first model that exists in the game is used
Config.Ambulances = {
    ambulance = { stretcherOffset = { 0.0, -1.9, 0.35 }, stretcherRot = { 0.0, 0.0, 90.0 }, rearDistance = 4.0, monitor = true },
    lguard    = { stretcherOffset = { 0.0, -1.6, 0.35 }, stretcherRot = { 0.0, 0.0, 90.0 }, rearDistance = 3.5, monitor = true },
    polmav    = { stretcherOffset = { 0.0, 0.9, -0.35 }, stretcherRot = { 0.0, 0.0, 90.0 }, rearDistance = 4.0, monitor = true },
}

Config.Garages = {
    plate = 'EMS',          -- plate prefix, a random number is appended
    fuel = 100.0,
    -- livery = spawn livery index (native or mod-kit), extras = { ['1'] = true, ['2'] = false }; also works on shop entries
    presets = {
        ambulance = {
            { model = 'ambulance', label = 'Ambulance', grade = 0, livery = 0, extras = {} },
            { model = 'lguard',    label = 'Lifeguard SUV', grade = 1 },
        },
        air = {
            { model = 'polmav',    label = 'Air Ambulance', grade = 2, livery = 1 },
        },
        boat = {
            { model = 'dinghy',    label = 'Rescue Dinghy', grade = 1 },
        },
    },

    owned = {
        enabled = true,
        account = 'bank',
        recoveryFee = 750,       -- recover a vehicle that was not stored (destroyed / lost)
        toSociety = true,        -- recovery fee goes to the society
        sellPercent = 50,        -- % of the price refunded when selling
        maxPerMedic = 3,
        shop = {
            car = {
                { model = 'ambulance', label = 'Ambulance', price = 25000, grade = 0 },
                { model = 'lguard',    label = 'Lifeguard SUV', price = 35000, grade = 1 },
                { model = 'fbi2',      label = 'Supervisor SUV', price = 60000, grade = 3 },
            },
            air = {
                { model = 'polmav',    label = 'Air Ambulance', price = 250000, grade = 2 },
            },
            boat = {
                { model = 'dinghy',    label = 'Rescue Dinghy', price = 40000, grade = 1 },
            },
        },
        -- mod type -> label & price per level (index 1 = level 0 / stock ... ). GTA mod types: 11 engine, 12 brakes, 13 transmission, 15 suspension, 16 armor, 18 turbo
        upgrades = {
            { mod = 11, label = 'Engine',       prices = { 0, 2500, 5000, 9000, 14000 } },
            { mod = 12, label = 'Brakes',       prices = { 0, 1500, 3000, 6000 } },
            { mod = 13, label = 'Transmission', prices = { 0, 2000, 4000, 7500 } },
            { mod = 15, label = 'Suspension',   prices = { 0, 1000, 2000, 3500, 5000 } },
            { mod = 16, label = 'Armor',        prices = { 0, 3000, 6000, 9000, 12000, 16000 } },
            { mod = 18, label = 'Turbo',        prices = { 0, 12000 }, toggle = true },
        },
    },
}
