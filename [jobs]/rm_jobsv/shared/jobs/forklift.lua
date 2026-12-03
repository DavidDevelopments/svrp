while Config == nil do Wait(100) end

Config.jobs.forklift = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 3,
    reward = {
        money = { min = 1200, max = 1800 },
        exp = 130,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "wooden_pallet", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "storage_crate", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Forklift",
        description = "Pick matching crates from the warehouse shelves and load them onto the conveyor belt.",
        reqLevel = 1,
        duration = "12 min",
        objectives = { "Get a forklift", "Load the conveyor belt", "Run the conveyor" },
        image = "./images/forklift.png",
    },
    timeBonus = { time = 12, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "runBelt", icon = "FaPowerOff", title = "Run Belt", key = "E", keyId = 38, order = 1 },
        { id = "enterWarehouse", icon = "FaDoorOpen", title = "Enter Warehouse", key = "E", keyId = 38, order = 1 },
        { id = "exitWarehouse", icon = "FaDoorOpen", title = "Exit Warehouse", key = "E", keyId = 38, order = 1 },
        { id = "attachCrate", icon = "FaBoxOpen", title = "Attach Crate", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Get a forklift from the Foreman", description = "Spawn a forklift at the loading bay." },
        { label = "Load the belt", description = "Pick up crates with the forklift and place them on the conveyor belt." },
        { label = "Run the conveyor", description = "Start the conveyor to process each set of crates." },
    },
    npc = {
        model = "s_m_m_dockwork_01",
        coords = vector4(787.444, -2996.008, -70.000, 234.434),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 17, scale = 1.0 },
        crate = { sprite = 478, color = 2, scale = 0.8 },
    },
    vehicle = {
        model = "forklift",
        maxConcurrent = 4,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(784.814, -3010.539, -69.547, 316.058),
            vector4(794.045, -3011.217, -69.548, 270.589),
        },
    },
    bucketBase = 13000,
    setsPerShift = 1,
    picksPerSet = 3,
    sets = {
        antiques = {
            "m25_2_prop_m52_crate_m_antiques_01",
            "m25_2_prop_m52_crate_m_antiques_02",
            "m25_2_prop_m52_crate_m_antiques_03",
        },
        jewellery = {
            "m25_2_prop_m52_crate_m_jewellery_01",
            "m25_2_prop_m52_crate_m_jewellery_02",
            "m25_2_prop_m52_crate_m_jewellery_03",
        },
        fake = {
            "m25_2_prop_m52_crate_m_fake_01",
            "m25_2_prop_m52_crate_m_fake_02",
            "m25_2_prop_m52_crate_m_fake_03",
        },
        hazard = {
            "m25_2_prop_m52_crate_m_hazard_01",
            "m25_2_prop_m52_crate_m_hazard_02",
            "m25_2_prop_m52_crate_m_hazard_03",
        },
        tobacco = {
            "m25_2_prop_m52_crate_m_tobacco_01",
            "m25_2_prop_m52_crate_m_tobacco_02",
            "m25_2_prop_m52_crate_m_tobacco_03",
        },
    },
    enterCoords = vector4(-734.137, -2465.830, 13.940, 241.125),
    exitCoords = vector4(782.446, -2997.875, -68.997, 272.414),
    shelves = {
        vector4(793.6025390625, -2992.05078125, -69.99983215332, 0.0),
        vector4(793.6025390625, -2992.05078125, -67.782722473145, 0.0),
        vector4(796.02685546875, -2992.05078125, -69.99983215332, 0.0),
        vector4(796.02685546875, -2992.05078125, -67.782722473145, 0.0),
        vector4(798.39697265625, -2992.05078125, -69.99983215332, 0.0),
        vector4(798.39697265625, -2992.05078125, -67.782722473145, 0.0),
        vector4(800.82135009766, -2992.05078125, -69.99983215332, 0.0),
        vector4(800.82135009766, -2992.05078125, -67.782722473145, 0.0),
        vector4(803.21179199219, -2992.05078125, -69.99983215332, 0.0),
        vector4(803.21179199219, -2992.05078125, -67.782722473145, 0.0),
        vector4(805.6640625, -2992.05078125, -69.99983215332, 0.0),
        vector4(805.6640625, -2992.05078125, -67.782722473145, 0.0),
        vector4(808.02673339844, -2992.05078125, -69.99983215332, 0.0),
        vector4(808.02673339844, -2992.05078125, -67.782722473145, 0.0),

        vector4(808.02673339844, -3002.4895019531, -69.99983215332, 180.00001525879),
        vector4(808.02673339844, -3002.4895019531, -67.782722473145, 180.00001525879),
        vector4(805.681640625, -3002.4895019531, -69.99983215332, 180.00003051758),
        vector4(805.681640625, -3002.4895019531, -67.782722473145, 180.00003051758),
        vector4(803.21234130859, -3002.4895019531, -69.99983215332, 180.00004577637),
        vector4(803.21234130859, -3002.4895019531, -67.782722473145, 180.00004577637),
        vector4(800.86492919922, -3002.4895019531, -69.99983215332, 180.00006103516),
        vector4(800.86492919922, -3002.4895019531, -67.782722473145, 180.00006103516),
        vector4(798.43347167969, -3002.4895019531, -69.99983215332, 180.00007629395),
        vector4(798.43347167969, -3002.4895019531, -67.782722473145, 180.00007629395),
        vector4(796.00311279297, -3002.4895019531, -69.99983215332, 180.00009155273),
        vector4(796.00311279297, -3002.4895019531, -67.782722473145, 180.00009155273),
        vector4(793.61175537109, -3002.4895019531, -69.99983215332, 180.00010681152),
        vector4(793.61175537109, -3002.4895019531, -67.782722473145, 180.00010681152),

        vector4(816.35321044922, -3006.6560058594, -69.99983215332, 270.0),
        vector4(816.35321044922, -3006.6560058594, -67.782722473145, 270.0),
        vector4(816.35321044922, -3009.0568847656, -69.99983215332, 270.0),
        vector4(816.35321044922, -3009.0568847656, -67.782722473145, 270.0),
        vector4(816.35321044922, -3011.478515625, -69.99983215332, 270.0),
        vector4(816.35321044922, -3011.478515625, -67.782722473145, 270.0),
    },
    place = {
        vector4(816.4307861328125, -2991.699951171875, -69.14208221435547, 90.0),
        vector4(816.4307861328125, -2993.711181640625, -69.14208221435547, 90.0),
        vector4(816.4307861328125, -2995.697265625, -69.14208221435547, 90.0),
    },
    beltEndCoords = vector3(816.379, -2985.821, -69.14208221435547),
    controlPanel = vector4(814.944, -2998.676, -69.000, 272.462),
}
