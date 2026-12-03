while Config == nil do Wait(100) end

Config.jobs.butcher = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 1200, max = 1800 }, -- set min/max to 0 for item-only rewards
        exp = 130,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "raw_meat", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "chicken_breast", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Butcher",
        description = "Process livestock at the slaughterhouse and fulfill bulk orders.",
        reqLevel = 1,
        duration = "18 min",
        objectives = { "Catch the chickens", "Slaughter & shackle", "Package & deliver" },
        image = "./images/butcher.png",
    },
    timeBonus = { time = 13, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "catchChicken", icon = "FaHandFist", title = "Catch Chicken", key = "E", keyId = 38, order = 1 },
        { id = "slaughterChicken", icon = "FaKnife", title = "Slaughter Chicken", key = "E", keyId = 38, order = 1 },
        { id = "pickChicken", icon = "FaHand", title = "Pick Up Chicken", key = "E", keyId = 38, order = 1 },
        { id = "hangChicken", icon = "FaArrowUp", title = "Hang Chicken", key = "E", keyId = 38, order = 1 },
        { id = "packageChicken", icon = "FaBoxOpen", title = "Package Chicken", key = "E", keyId = 38, order = 1 },
        { id = "deliverBox", icon = "FaTruckRampBox", title = "Deliver Box", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Catch the chickens", description = "Approach the chicken pen and catch the chickens, then load them in the cage truck." },
        { label = "Slaughter the chickens", description = "Bring the cage to the slaughterhouse and process each chicken at the station." },
        { label = "Shackle the chickens", description = "Hang the slaughtered chickens on the overhead shackle line for plucking." },
        { label = "Package & deliver", description = "Vacuum-seal the chicken cuts and stack the boxes in the delivery van." },
    },
    npc = {
        model = "s_m_m_linecook",
        coords = vector4(2391.395, 5034.220, 45.073, 42.968),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 17, scale = 1.0 },
        catch = { sprite = 422, color = 47, scale = 1.0 },
        slaughter = { sprite = 154, color = 1, scale = 0.8 },
        shackle = { sprite = 68, color = 1, scale = 0.8 },
        package = { sprite = 478, color = 5, scale = 0.8 },
        delivery = { sprite = 477, color = 2, scale = 1.0 },
    },
    vehicle = {
        model = "rebel",
        leaderOnly = true,
        proximityRange = 25.0,
        vehicleSpawnCoords = {
            vector4(2391.304, 5044.565, 45.820, 238.175),
            vector4(2393.238, 5048.111, 45.870, 245.919),
            vector4(2394.072, 5052.863, 45.960, 260.954),
            vector4(2393.120, 5057.061, 46.059, 266.604),
        },
    },
    vehicleAttachments = {
        cage = {
            model = "prop_dog_cage_02",
            attach = vector3(0.0, -1.6, 0.8),
        },
    },
    catch = {
        coords = vector3(2378.452, 5052.848, 46.444),
        radius = 11.5,
        model = "a_c_hen",
        catchTotal = 12,
        catchChance = 0.5,
    },
    slaughterCoords = {
        vector4(-95.778, 6207.118, 31.024, 308.609),
        vector4(-91.219, 6233.934, 31.089, 127.320),
        vector4(-86.450, 6226.482, 31.089, 124.066),
        vector4(-100.503, 6202.427, 31.024, 224.883),
    },
    shackle = {
        speed = 1.5,
        startCoords = vector4(-91.661, 6241.085, 31.089, 32.696),
        cutCoords = vector3(-87.76675415039062, 6232.20849609375, 32.71477508544922),
        pluckingCoords = vector3(-82.84770202636719, 6229.41455078125, 32.37786483764648),
        washingCoords = vector3(-78.754844665527, 6228.7783203125, 32.736572265625),
    },
    packageCoords = {
        vector4(-99.813, 6210.883, 31.024, 45.153),
        vector4(-102.005, 6208.765, 31.024, 41.804),
        vector4(-103.895, 6206.622, 31.024, 40.679),
        vector4(-105.909, 6204.487, 31.026, 45.611),
    },
    deliveryCoords = vector3(-149.833, 6154.184, 31.206),
}

