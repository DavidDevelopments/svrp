while Config == nil do Wait(100) end

Config.jobs.dockhandler = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 1300, max = 1900 },
        exp = 140,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "cargo_crate", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "shipping_box", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Dockworker",
        description = "Move shipping containers using forklifts at the port.",
        reqLevel = 1,
        duration = "10 min",
        objectives = { "Get a container handler", "Load containers onto the trailer" },
        image = "./images/dockhandler.png",
    },
    timeBonus = { time = 10, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "attachContainer", icon = "FaArrowDown", title = "Attach Container", key = "E", keyId = 38, order = 1 },
        { id = "detachContainer", icon = "FaTruck", title = "Deattach Container", key = "E", keyId = 38, order = 1 },
        { id = "liftFork", icon = "FaArrowUp", title = "Raise Forks", key = "Shift", keyId = 21, order = 2 },
        { id = "lowerFork", icon = "FaArrowDown", title = "Lower Forks", key = "Ctrl", keyId = 36, order = 3 },
    },
    taskbar = {
        { label = "Take a handler", description = "Spawn a container handler from the depot." },
        { label = "Load containers onto trailers", description = "Pick up each container and place it on a trailer." },
    },
    npc = {
        model = "s_m_y_dockwork_01",
        coords = vector4(1220.797, -3005.552, 4.865, 89.143),
    },
    blipOptions = {
        dispatcher = { sprite = 616, color = 3, scale = 1.0, shortRange = false },
        container = { sprite = 478, color = 5, scale = 0.8 },
        trailer = { sprite = 479, color = 3, scale = 0.8 },
    },
    vehicle = {
        model = "handler",
        maxConcurrent = 4,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(1217.343, -2958.739, 6.064, 90.0),
            vector4(1216.998, -2969.417, 6.067, 90.0),
            vector4(1217.051, -2981.502, 6.063, 90.0),
            vector4(1217.171, -2992.880, 6.056, 87.891)
        },
    },
    containerModels = {
        "prop_container_03a",
        "prop_container_03b",
        "prop_container_03mb",
        "prop_contr_03b_ld",
    },
    truckModel = "hauler",
    trailerModel = "trflat",
    locations = {
        {
            containers = {
                vector4(1156.3870849609, -3207.6689453125, 4.8986668586731, 359.96041870117),
                vector4(1152.3922119141, -3207.6689453125, 4.899299621582, 359.96041870117),
                vector4(1148.4580078125, -3207.6689453125, 4.8990712165833, 359.96041870117),
                vector4(1144.2086181641, -3207.6689453125, 4.899299621582, 359.96041870117),
                vector4(1140.2181396484, -3207.6689453125, 4.899299621582, 359.96041870117),
                vector4(1136.2672119141, -3207.6689453125, 4.899299621582, 359.96041870117),
                vector4(1131.9038085938, -3207.6689453125, 4.899299621582, 359.96041870117),
                vector4(1124.0363769531, -3207.6689453125, 4.899299621582, 359.96041870117),
            },
            trailers = {
                vector4(969.424, -3130.800, 5.900, 360.0),
                vector4(965.424, -3130.557, 5.900, 360.0),
                vector4(961.518, -3130.314, 5.900, 360.0),
                vector4(957.333, -3130.162, 5.900, 360.0),
                vector4(953.263, -3130.075, 5.900, 360.0),
                vector4(949.300, -3129.984, 5.900, 360.0),
                vector4(945.259, -3129.947, 5.900, 360.0),
                vector4(941.021, -3129.733, 5.900, 360.0),
            }
        },
        {
            containers = {
                vector4(1147.848, -3288.165, 4.899, 88.006),
                vector4(1147.732, -3284.065, 4.899, 93.006),
                vector4(1147.393, -3279.478, 4.899, 93.006),
                vector4(1147.361, -3275.02, 4.899, 93.006),
                vector4(1147.109, -3270.707, 4.899, 93.006),
                vector4(1147.394, -3265.648, 4.899, 93.006),
            },
            trailers = {
                vector4(1066.684, -3210.411, 6.097, 178.924),
                vector4(1062.381, -3210.269, 6.097, 178.914),
                vector4(1058.67, -3210.143, 6.097, 178.924),
                vector4(1054.485, -3210.571, 6.097, 178.914),
                vector4(1050.625, -3210.452, 6.097, 178.914),
                vector4(1046.437, -3209.828, 6.096, 178.914),
            },
        },
        {
            containers = {
                vector4(1134.066, -3288.4, 4.898, 269.841),
                vector4(1133.961, -3284.115, 4.896, 269.841),
                vector4(1134.1, -3279.069, 4.897, 269.841),
                vector4(1134.005, -3272.997, 4.896, 269.841),
                vector4(1133.641, -3266.432, 4.898, 269.841),
                vector4(1133.061, -3259.907, 4.899, 269.841),
            },
            trailers = {
                vector4(1066.73, -3185.671, 6.097, 357.801),
                vector4(1062.636, -3185.785, 6.096, 357.807),
                vector4(1058.333, -3185.25, 6.095, 357.786),
                vector4(1054.573, -3185.369, 6.095, 357.796),
                vector4(1050.258, -3185.563, 6.095, 357.797),
                vector4(1045.663, -3185.874, 6.095, 357.796),
            },
        },
        {
            containers = {
                vector4(1086.775, -3208.106, 4.899, 3.832),
                vector4(1091.291, -3207.937, 4.899, 3.832),
                vector4(1095.31, -3208.094, 4.899, 358.832),
                vector4(1099.529, -3208.184, 4.899, 358.832),
                vector4(1103.883, -3208.198, 4.899, 358.832),
                vector4(1082.843, -3228.338, 4.892, 358.832),
            },
            trailers = {
                vector4(989.35, -3209.403, 6.095, 181.573),
                vector4(993.345, -3209.458, 6.095, 181.573),
                vector4(997.732, -3209.219, 6.095, 181.573),
                vector4(1001.814, -3209.54, 6.095, 181.574),
                vector4(1005.733, -3209.052, 6.095, 181.574),
                vector4(1009.838, -3209.064, 6.095, 181.574),
            },
        },
        {
            containers = {
                vector4(818.304, -3130.41, 4.899, 359.467),
                vector4(821.959, -3130.237, 4.899, 359.467),
                vector4(826.239, -3130.126, 4.899, 359.467),
                vector4(830.904, -3130.14, 4.899, 359.467),
                vector4(835.517, -3130.043, 4.899, 359.467),
                vector4(840.184, -3129.626, 4.899, 359.467),
            },
            trailers = {
                vector4(892.534, -3153.755, 6.094, 177.568),
                vector4(896.563, -3153.636, 6.094, 177.565),
                vector4(900.514, -3153.801, 6.094, 182.568),
                vector4(904.555, -3154.093, 6.094, 177.568),
                vector4(908.947, -3154.299, 6.094, 177.568),
                vector4(912.9, -3154.424, 6.094, 177.565),
            },
        },
        {
            containers = {
                vector4(867.072, -3144.029, 4.909, 179.722),
                vector4(862.959, -3144.147, 4.899, 179.722),
                vector4(858.585, -3144.285, 4.899, 179.722),
                vector4(854.542, -3144.498, 4.899, 179.722),
                vector4(850.115, -3144.568, 4.899, 179.722),
                vector4(845.433, -3144.646, 4.899, 179.722),
            },
            trailers = {
                vector4(892.696, -3131.142, 6.094, 358.991),
                vector4(896.949, -3130.896, 6.094, 358.991),
                vector4(900.941, -3131.545, 6.094, 358.991),
                vector4(905.078, -3131.488, 6.094, 358.991),
                vector4(909.097, -3131.226, 6.094, 358.991),
                vector4(912.972, -3130.896, 6.094, 358.991),
            },
        },
    }
}
