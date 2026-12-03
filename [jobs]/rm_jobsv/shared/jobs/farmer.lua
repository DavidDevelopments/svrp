while Config == nil do Wait(100) end

Config.jobs.farmer = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 1200, max = 1800 },
        exp = 130,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "wheat", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "fresh_vegetables", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Farmer",
        description = "Plant, harvest and tend to livestock across the rural farmlands.",
        reqLevel = 1,
        duration = "15 min",
        objectives = { "Plow the field", "Plant the seeds", "Harvest the pumpkins" },
        image = "./images/farmer.png",
    },
    timeBonus = { time = 15, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "plant", icon = "FaSeedling", title = "Plant seeds", key = "E", keyId = 38, order = 1 },
        { id = "water", icon = "FaTint", title = "Water seed", key = "E", keyId = 38, order = 1 },
        { id = "fertilize", icon = "FaSeedling", title = "Fertilize seed", key = "E", keyId = 38, order = 1 },
        { id = "harvest", icon = "FaHandPaper", title = "Pull pumpkin", key = "E", keyId = 38, order = 1 },
        { id = "drop", icon = "FaTruckLoading", title = "Drop into trailer", key = "E", keyId = 38, order = 1 },
        { id = "dump", icon = "FaDumpster", title = "Dump trailer", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Plow the field with the rake", description = "Drive your tractor with the rake trailer over every marked spot to break the soil." },
        { label = "Plant seeds at marked spots", description = "Step out of the tractor, walk up to each marker and plant seeds by hand." },
        { label = "Water and fertilize the seedlings", description = "Apply water or manure to each seedling that needs it." },
        { label = "Wait for the pumpkins to grow", description = "The seedlings need a little time to mature into pumpkins." },
        { label = "Harvest and load pumpkins", description = "Pull each pumpkin off and drop it into the grain trailer." },
        { label = "Dump the trailer at the dump site", description = "Drive the loaded grain trailer to the dump site and empty it." },
        { label = "Return to the foreman", description = "Head back to the farm foreman to close out the shift." },
    },
    npc = {
        model = "a_m_m_farmer_01",
        coords = vector4(2309.426, 4886.221, 40.808, 44.753),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 2, scale = 1.0, shortRange = false },
        field = { sprite = 88, color = 2, scale = 0.8, shortRange = false },
        dump = { sprite = 478, color = 2, scale = 0.8, shortRange = false },
        marker = { sprite = 1, color = 2, scale = 0.4 },
    },
    vehicles = {
        tractor2 = {
            model = "tractor2",
            maxConcurrent = 4,
            leaderOnly = false,
            vehicleSpawnCoords = {
                vector4(2323.767, 4908.434, 41.961, 308.934),
            },
        },
        raketrailer = {
            model = "raketrailer",
            maxConcurrent = 2,
            leaderOnly = false,
            vehicleSpawnCoords = {
                vector4(2316.489, 4896.974, 41.808, 49.757),
            },
        },
        graintrailer = {
            model = "graintrailer",
            maxConcurrent = 2,
            leaderOnly = false,
            vehicleSpawnCoords = {
                vector4(2312.0, 4900.0, 41.808, 49.757),
            },
            pumpkinSlots = { { offset = vector3(-0.720,  1.915, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.074,  1.956, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.680,  1.934, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.720,  1.270, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.036,  1.280, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.691,  1.262, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.695,  0.565, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.051,  0.580, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.640,  0.563, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.672, -0.114, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -0.117, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.692, -0.182, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.695, -0.812, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -0.852, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.691, -0.883, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.684, -1.486, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -1.505, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.710, -1.538, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.738, -2.164, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -2.178, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.714, -2.233, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.385, -2.708, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.313, -2.729, 0.500), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.720,  1.915, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.074,  1.956, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.680,  1.934, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.720,  1.270, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.036,  1.280, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.691,  1.262, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.695,  0.565, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.051,  0.580, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.640,  0.563, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.672, -0.114, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -0.117, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.692, -0.182, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.695, -0.812, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -0.852, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.691, -0.883, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.684, -1.486, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -1.505, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.710, -1.538, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.738, -2.164, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -2.178, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.714, -2.233, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.385, -2.708, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.313, -2.729, 0.854), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.720,  1.915, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.074,  1.956, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.680,  1.934, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.720,  1.270, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.036,  1.280, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.691,  1.262, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.695,  0.565, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.051,  0.580, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.640,  0.563, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.672, -0.114, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -0.117, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.692, -0.182, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.695, -0.812, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -0.852, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.691, -0.883, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.684, -1.486, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -1.505, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.710, -1.538, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.738, -2.164, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.000, -2.178, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.714, -2.233, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3(-0.385, -2.708, 1.251), rotation = vector3(0.0, 0.0, 0.0) }, { offset = vector3( 0.313, -2.729, 1.251), rotation = vector3(0.0, 0.0, 0.0) }},
        },
    },
    dumpCoords = vector3(2302.466, 4886.157, 41.808),
    growTimeSec = 10,
    fields = {
        {
            vector3(2354.949, 5116.086, 48.213),
            vector3(2296.712, 5172.583, 59.172),
            vector3(2258.757, 5135.388, 53.809),
            vector3(2307.372, 5086.756, 46.871),
            vector3(2327.464, 5087.330, 46.190),
        },
        {
            vector3(2077.781, 5184.077, 52.205),
            vector3(2118.502, 5210.594, 56.201),
            vector3(2134.777, 5212.809, 57.017),
            vector3(2192.459, 5152.105, 53.658),
            vector3(2165.882, 5127.65, 47.473),
            vector3(2146.15, 5111.057, 45.444),
        },
        {
            vector3(2216.293, 5174.739, 57.618),
            vector3(2196.956, 5158.595, 54.858),
            vector3(2149.056, 5210.93, 58.161),
            vector3(2169.664, 5209.342, 59.294),
            vector3(2184.444, 5202.467, 59.523),
            vector3(2193.829, 5196.853, 59.592),
        },
        {
            vector3(2495.617, 4884.935, 39.709),
            vector3(2522.691, 4859.611, 37.048),
            vector3(2488.47, 4827.261, 34.19),
            vector3(2475.657, 4827.7, 34.402),
            vector3(2456.666, 4844.161, 36),
        },
        {
            vector3(2530.803, 4852.691, 36.154),
            vector3(2586.809, 4800.473, 32.989),
            vector3(2561.819, 4774.578, 31.925),
            vector3(2544.226, 4774.834, 33.035),
            vector3(2497.594, 4817.658, 34.247),
        },
    },
}
