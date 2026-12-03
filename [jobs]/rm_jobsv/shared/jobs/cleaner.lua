while Config == nil do Wait(100) end

Config.jobs.cleaner = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 2,
    reward = {
        money = { min = 900, max = 1400 },
        exp = 110,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "trash_bag", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "cleaning_kit", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Cleaner",
        beginnerFriendly = true,
        description = "Keep the city pristine — collect waste and sanitize public areas.",
        reqLevel = 1,
        duration = "20 min",
        objectives = { "Mop, wipe and sweep", "Pressure-wash the dirt", "Clear zones" },
        image = "./images/cleaner.png",
    },
    timeBonus = { time = 20, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "pickBucket", icon = "MdMoveDown", title = "Pickup Bucket", key = "E", keyId = 38, order = 1 },
        { id = "scrub", icon = "FaDroplet", title = "Scrub", key = "Mouse 2", keyId = 238, order = 2 },
        { id = "cleanMop", icon = "FaArrowRotateLeft", title = "Clean Mop", key = "G", keyId = 47, order = 3 },
        { id = "putBucket", icon = "MdMoveDown", title = "Putdown Bucket", key = "E", keyId = 38, order = 4 },
    },
    taskbar = {
        { label = "Mop the stains", description = "Use the mop on each stain marker to clean it up." },
        { label = "Wipe the windows", description = "Wipe down every window marker with the cloth." },
        { label = "Sweep the floors", description = "Sweep up the trash piles with the broom." },
        { label = "Pressure-wash the dirt", description = "Use the pressure washer to blast the marked dirt area." },
    },
    npc = {
        model = "s_m_m_autoshop_01",
        coords = vector4(-292.370, -985.516, 30.080, 299.325),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 24, scale = 1.0, shortRange = false },
        location = { sprite = 366, color = 5, scale = 1.0 },
        mops = { sprite = 1, color = 4, scale = 0.3 },
        brooms = { sprite = 1, color = 17, scale = 0.3 },
        cloths = { sprite = 1, color = 3, scale = 0.3 },
        dirts = { sprite = 1, color = 72, scale = 0.3 },
    },
    vehicle = {
        model = "bison",
        leaderOnly = true,
        vehicleSpawnCoords = {
            vector4(-297.940, -990.581, 30.583, 342.457),
            vector4(-301.425, -989.447, 30.583, 339.084),
            vector4(-304.758, -988.385, 30.584, 340.165),
        },
    },
    vehicleAttachments = {
        buckets = {
            { model = "prop_cs_bucket_s", offset = vector3(-0.189, -1.035, 0.256), rotation = vector3(0.0, 0.0, 271.8) },
            { model = "prop_cs_bucket_s", offset = vector3( 0.194, -1.048, 0.253), rotation = vector3(0.0, 0.0, -85.2) },
            { model = "prop_cs_bucket_s", offset = vector3(-0.529, -1.092, 0.516), rotation = vector3(0.0, 0.0,  88.8) },
            { model = "prop_cs_bucket_s", offset = vector3( 0.511, -1.128, 0.574), rotation = vector3(0.0, 0.0, 267.2) },
        },
        washpacks = {
            { model = "rm_washpack", offset = vector3(-0.378, -1.615, 0.152), rotation = vector3(0.0, 0.0,  155.8) },
            { model = "rm_washpack", offset = vector3( 0.067, -1.496, 0.153), rotation = vector3(0.0, 0.0,  175.0) },
            { model = "rm_washpack", offset = vector3( 0.456, -1.770, 0.144), rotation = vector3(0.0, 0.0,  153.8) },
            { model = "rm_washpack", offset = vector3(-0.118, -2.080, 0.172), rotation = vector3(0.0, 0.0, -156.2) },
        },
        others = {
            { model = "prop_tool_broom", offset = vector3(-0.661, -2.198, 0.667), rotation = vector3(-61.8, 162.0, 162.2) },
            { model = "prop_cs_mop_s",   offset = vector3( 0.690, -1.790, 0.500), rotation = vector3( 61.8,  -1.8,   0.0) },
        },
    },
    scrubsPerClean = 2,
    washCompletePct = 90,
    locations = {
        {
            dirts = {
                {
                    vector3(-950.439, 188.792, 65.603),
                    vector3(-950.998, 185.116, 65.603),
                    vector3(-956.648, 186.163, 65.593),
                    vector3(-956.026, 190.25, 65.612),
                },
                {
                    vector3(-953.491, 193.889, 66.403),
                    vector3(-950.12, 192.833, 66.403),
                    vector3(-950.527, 191.47, 66.407),
                    vector3(-953.641, 192.397, 66.406),
                },
            },
            mops = {
                vector3(-958.653, 224.224, 66.355),
                vector3(-959.912, 219.812, 66.355),
                vector3(-961.108, 216.052, 66.355),
                vector3(-957.401, 211.171, 66.755),
                vector3(-952.042, 217.77, 66.355),
                vector3(-950.423, 223.729, 66.355),
                vector3(-953.883, 225.138, 66.355),
                vector3(-960.743, 223.715, 66.345),
            },
            brooms = {
                vector3(-967.621, 218.879, 65.756),
                vector3(-972.591, 223.054, 65.756),
                vector3(-977.605, 220.418, 65.756),
                vector3(-971.485, 217.29, 65.756),
                vector3(-973.762, 208.122, 65.756),
                vector3(-981.801, 205.498, 65.756),
                vector3(-977.02, 202.002, 65.756),
                vector3(-977.938, 214.23, 65.756),
            },
        },
        {
            dirts = {
                {
                    vector3(466.393, -232.376, 52.809),
                    vector3(467.687, -228.911, 52.809),
                    vector3(471.003, -230.185, 52.813),
                    vector3(469.81, -233.584, 52.814),
                },
                {
                    vector3(478.893, -243.683, 52.801),
                    vector3(473.169, -241.665, 52.803),
                    vector3(474.541, -237.007, 52.81),
                    vector3(480.688, -239.109, 52.804),
                },
            },
            mops = {
                vector3(451.177, -238.449, 54.973),
                vector3(442.43, -236.374, 54.977),
                vector3(433.723, -232.659, 54.981),
                vector3(453.157, -232.947, 54.974),
                vector3(455.785, -241.53, 54.971),
                vector3(455.497, -227.457, 54.974),
            },
            brooms = {
                vector3(487.229, -226.831, 52.786),
                vector3(483.842, -225.498, 52.786),
                vector3(484.622, -220.707, 52.786),
                vector3(489.881, -221.533, 52.786),
                vector3(478.508, -229.023, 52.786),
                vector3(485.045, -236.235, 52.793),
                vector3(484.095, -229.448, 52.786),
            },
        },
        {
            dirts = {
                {
                    vector3(202.409, -916.119, 29.703),
                    vector3(207.1, -919.249, 29.703),
                    vector3(201.411, -927.448, 29.709),
                    vector3(196.488, -924.051, 29.707),
                },
                {
                    vector3(232.385, -876.016, 29.503),
                    vector3(240.488, -878.904, 29.502),
                    vector3(237.059, -888.922, 29.508),
                    vector3(229.208, -885.519, 29.514),
                },
            },
            brooms = {
                vector3(222.554, -912.039, 29.692),
                vector3(226.411, -903.601, 29.692),
                vector3(231.823, -896.222, 29.692),
                vector3(223.563, -892.355, 29.692),
                vector3(211.789, -903.071, 29.692),
                vector3(216.063, -907.954, 29.692),
                vector3(222.638, -899.347, 29.692),
                vector3(203.376, -899.884, 30.117),
            },
        },
        {
            dirts = {
                {
                    vector3(312.873, -206.687, 53.098),
                    vector3(313.97, -203.815, 53.098),
                    vector3(318.998, -205.768, 53.104),
                    vector3(318.042, -208.71, 53.104),
                },
                {
                    vector3(326.872, -201.485, 53.101),
                    vector3(330.724, -202.876, 53.1),
                    vector3(328.585, -208.317, 53.106),
                    vector3(324.85, -206.902, 53.109),
                },
            },
            mops = {
                vector3(328.015, -197.127, 53.226),
                vector3(330.775, -191.637, 53.226),
                vector3(336.027, -193.05, 53.226),
                vector3(343.093, -200.362, 53.226),
            },
            brooms = {
                vector3(336.689, -206.834, 53.086),
                vector3(335.018, -214.01, 53.086),
                vector3(332.898, -206.893, 53.086),
                vector3(328.433, -213.293, 53.086),
                vector3(330.509, -216.637, 53.086),
                vector3(326, -218.889, 53.086),
            },
            cloths = {
                vector4(341.788, -212.074, 53.227, 205),
                vector4(312.328, -200.793, 53.227, 20),
                vector4(308.525, -210.793, 53.227, 20),
                vector4(324.051, -226.538, 53.064, 205),
            },
        },
        {
            dirts = {
                {
                    vector3(89.364, -212.199, 53.498),
                    vector3(93.589, -213.515, 53.497),
                    vector3(91.529, -219.29, 53.503),
                    vector3(87.39, -217.722, 53.512),
                },
            },
            mops = {
                vector3(91.995, -222.54, 53.642),
                vector3(98.969, -224.784, 53.642),
                vector3(86.71, -219.565, 53.642),
                vector3(80.055, -218.214, 53.642),
                vector3(101.909, -217.556, 53.641),
            },
            brooms = {
                vector3(92.227, -210.029, 53.491),
                vector3(89.112, -209.793, 53.491),
                vector3(83.836, -208.568, 53.491),
                vector3(84.932, -204.149, 53.491),
                vector3(88.594, -205.945, 53.491),
                vector3(96.406, -199.902, 53.527),
            },
            cloths = {
                vector4(107.733, -205.775, 53.641, 205),
                vector4(104.063, -216.153, 53.641, 205),
                vector4(96.904, -225.168, 53.642, 115),
                vector4(87.936, -222.023, 53.642, 115),
                vector4(78.203, -218.378, 53.642, 115),
            },
        },
    },
}
