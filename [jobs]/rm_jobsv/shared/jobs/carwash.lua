while Config == nil do Wait(100) end

Config.jobs.washer = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 600, max = 1000 },
        exp = 80,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "sponge", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "car_wax", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Car Wash",
        beginnerFriendly = true,
        description = "Drive the wash van to stranded drivers and detail their vehicles on the spot.",
        reqLevel = 1,
        duration = "18 min",
        objectives = { "Take the wash van", "Find a customer", "Wash the vehicle", "Return the keys" },
        image = "./images/carwasher.png",
    },
    dialog = {
        { id = "sponge", icon = "FaHandSparkles", title = "Sponge scrub", key = "E", keyId = 38, order = 1 },
        { id = "polish", icon = "FaHandSparkles", title = "Polish & wipe", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Take the wash van from the dispatcher", description = "Spawn the wash van from the depot and head out." },
        { label = "Drive to find a customer", description = "Drive around until dispatch finds a customer." },
        { label = "Spray wash", description = "Spray the vehicle from every side." },
        { label = "Sponge scrub", description = "Scrub the vehicle at the marked spots." },
        { label = "Rinse off", description = "Rinse the vehicle from every side." },
        { label = "Polish & wipe", description = "Polish the vehicle at the marked spots." },
        { label = "Hand the keys back to the customer", description = "Return the keys and collect the payment." },
    },
    npc = {
        model = "s_m_y_xmech_01",
        coords = vector4(-292.370, -985.516, 30.080, 299.325),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 24, scale = 1.0 },
    },
    vehicle = {
        model = "youga",
        maxConcurrent = 4,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(-297.940, -990.581, 30.583, 342.457),
            vector4(-301.425, -989.447, 30.583, 339.084),
            vector4(-304.758, -988.385, 30.584, 340.165),
            vector4(-308.156, -987.371, 30.584, 340.842),
        },
    },
    customerVehicles = { "baller6", "cognoscenti", "felon", "f620", "windsor", "zion", "oracle2", "schafter2", "dubsta", "patriot" },
    customerPeds = { "a_m_y_business_01", "a_m_y_business_02", "a_m_y_business_03", "a_m_m_business_01", "a_m_y_golfer_01", "a_m_m_golfer_01", "a_f_y_business_01", "a_f_y_business_02", "a_f_y_business_03", "a_f_y_business_04", "a_f_m_business_02", "a_f_y_golfer_01" },
    customerLocations = {
        { vehicle = vector4(320.694, 495.336, 151.830, 283.056), ped = vector4(316.403, 500.812, 152.179, 209.359) },
        { vehicle = vector4(216.657, 757.465, 203.997, 58.999), ped = vector4(227.721, 766.077, 203.780, 113.599) },
        { vehicle = vector4(-224.326, 593.197, 189.616, 359.705), ped = vector4(-232.170, 590.763, 189.352, 296.057) },
        { vehicle = vector4(-249.464, 494.680, 124.743, 61.582), ped = vector4(-252.985, 485.515, 126.517, 0.0) },
        { vehicle = vector4(174.814, 482.960, 141.966, 347.424), ped = vector4(169.978, 482.918, 142.374, 285.0) },
        { vehicle = vector4(90.662, 486.180, 147.379, 207.167), ped = vector4(81.106, 485.249, 148.202, 255.0) },
        { vehicle = vector4(-352.481, 476.041, 112.493, 305.387), ped = vector4(-353.846, 470.331, 112.547, 330.0) },
        { vehicle = vector4(-361.336, 513.228, 119.185, 134.411), ped = vector4(-355.108, 508.979, 119.670, 95.0) },
        { vehicle = vector4(-409.963, 557.019, 123.720, 150.946), ped = vector4(-406.997, 566.130, 124.607, 165.0) },
        { vehicle = vector4(-470.143, 542.533, 120.491, 358.945), ped = vector4(-459.282, 538.400, 121.445, 45.0) },
        { vehicle = vector4(-511.455, 577.504, 120.102, 283.019), ped = vector4(-514.021, 583.814, 120.883, 220.0) },
        { vehicle = vector4(-527.942, 529.675, 111.469, 45.338), ped = vector4(-533.189, 525.391, 111.739, 0.0) },
        { vehicle = vector4(-575.372, 498.476, 105.881, 13.320), ped = vector4(-580.513, 496.433, 107.648, 315.0) },
    },
    nextCustomerDelay = { min = 6, max = 14 },
    ropeMaxLength = 35.0,
}
