while Config == nil do Wait(100) end

Config.jobs.gardener = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 3,
    reward = {
        money = { min = 700, max = 1100 },
        exp = 90,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "flower", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "plant_seeds", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Gardener",
        description = "Maintain and beautify gardens across the city.",
        reqLevel = 1,
        duration = "18 min",
        objectives = { "Mow all grass", "Cut all plants", "Plant and water the flowers" },
        image = "./images/gardener.png",
    },
    timeBonus = { time = 18, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "cutPlant", icon = "FaLeaf", title = "Cut Plant", key = "E", keyId = 38, order = 1 },
        { id = "plantFlower", icon = "FaSeedling", title = "Plant Flower", key = "E", keyId = 38, order = 1 },
        { id = "waterFlower", icon = "FaDroplet", title = "Water Flower", key = "E", keyId = 38, order = 1 },
        { id = "fertilizeFlower", icon = "FaPooStorm", title = "Fertilize Flower", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Mow grass", description = "Drive the lawn mower over every grass patch on the property." },
        { label = "Cut plants", description = "Trim each marked plant by hand with the shears." },
        { label = "Plant flowers", description = "Plant, water and fertilize the flowers at each marker." },
    },
    npc = {
        model = "s_m_m_gardener_01",
        coords = vector4(-292.370, -985.516, 30.080, 299.325),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 2, scale = 1.0, shortRange = false },
        location = { sprite = 469, color = 2, scale = 1.0 },
        grass = { sprite = 1, color = 25, scale = 0.3 },
        plant = { sprite = 1, color = 52, scale = 0.3 },
        flower = { sprite = 1, color = 4, scale = 0.3 },
    },
    vehicle = {
        model = "bison3",
        leaderOnly = true,
        vehicleSpawnCoords = {
            vector4(-297.940, -990.581, 30.583, 342.457),
            vector4(-301.425, -989.447, 30.583, 339.084),
            vector4(-304.758, -988.385, 30.584, 340.165),
        },
    },
    vehicleAttachments = {
        lawnmowers = {
            { model = "prop_lawnmower_01", offset = vector3(-0.299, -0.052, 1.419), rotation = vector3(0.0, 0.0, 180.2) },
            { model = "prop_lawnmower_01", offset = vector3( 0.305, -0.035, 1.430), rotation = vector3(0.0, 0.0, 184.8) },
            { model = "prop_lawnmower_01", offset = vector3(-0.325, -2.191, 1.428), rotation = vector3(0.0, 0.0, 181.0) },
            { model = "prop_lawnmower_01", offset = vector3( 0.314, -2.265, 1.441), rotation = vector3(0.0, 0.0, 180.8) },
        },
        others = {
            { model = "prop_hedge_trimmer_01", offset = vector3(-0.478, -0.755, 1.511), rotation = vector3( 0.0, 0.0,  0.0) },
            { model = "prop_wateringcan",      offset = vector3(-0.407, -1.274, 1.491), rotation = vector3( 0.0, 0.0, 44.8) },
            { model = "prop_wateringcan",      offset = vector3(-0.047, -1.366, 1.511), rotation = vector3( 0.0, 0.0, 93.8) },
            { model = "rm_manure_can",         offset = vector3( 0.354, -1.231, 1.505), rotation = vector3(90.5, 0.0, 58.0) },
        },
    },
    locations = {
        {
            workArea = {
                vec3(-1266.341, -1466.163, 3.399),
                vec3(-1299.879, -1416.689, 3.495),
                vec3(-1321.873, -1416.234, 3.444),
                vec3(-1334.002, -1427.312, 3.448),
                vec3(-1333.751, -1439.827, 3.408),
                vec3(-1270.131, -1469.240, 3.383),
            },
            flowerAmount = function() return math.random(3, 5) end,
            plants = {
                vector4(-1277.9256591797, -1463.8159179688, 3.4766850471497, 350.77630615234),
                vector4(-1290.1909179688, -1456.83984375, 3.6461272239685, 344.78408813477),
                vector4(-1301.1307373047, -1450.9106445312, 3.6026492118835, 348.86529541016),
                vector4(-1311.1805419922, -1447.0137939453, 3.5470087528229, 344.28936767578),
                vector4(-1273.599609375, -1458.3256835938, 3.1998727321625, 311.33792114258),
                vector4(-1279.7340087891, -1450.4249267578, 3.4929685592651, 317.24664306641),
                vector4(-1287.0511474609, -1440.400390625, 3.359530210495, 317.89379882812),
            }
        },
        {
            workArea = {
                vector3(210.189, -2085.531, 18.474),
                vector3(201.451, -2114.748, 15.771),
                vector3(173.423, -2095.163, 16.18),
                vector3(160.889, -2077.192, 16.461),
                vector3(156.864, -2062.153, 17.523),
                vector3(179.669, -2066.34, 19.086),
                vector3(190.517, -2068.874, 18.14),
                vector3(200.31, -2074.451, 17.328),
            },
            flowerAmount = function() return math.random(3, 5) end,
        },
        {
            workArea = {
                vector3(-293.228, -1590.212, 30.868),
                vector3(-269.453, -1603.208, 30.867),
                vector3(-254.074, -1616.109, 30.865),
                vector3(-254.09, -1632.997, 30.862),
                vector3(-262.237, -1637.467, 30.866),
                vector3(-272.228, -1634.51, 30.864),
                vector3(-282.987, -1628.564, 30.859),
                vector3(-301.264, -1614.361, 30.859),
            },
            flowerAmount = function() return math.random(3, 5) end,
            plants = {
                vector4(-300.633, -1611.87, 30.824, 76.027),
                vector4(-297.966, -1605.57, 30.824, 76.027),
                vector4(-294.948, -1596.472, 30.824, 76.027),
                vector4(-296.339, -1617.686, 30.824, 336.027),
                vector4(-287.552, -1623.157, 30.824, 336.027),
            },
        },
        {
            workArea = {
                vector3(-581.766, -49.609, 41.118),
                vector3(-570.883, -22.987, 43.101),
                vector3(-594.632, -21.095, 43.147),
                vector3(-609.2, -25.925, 42.024),
                vector3(-614.016, -42.466, 41.115),
            },
            flowerAmount = function() return math.random(3, 5) end,
            plants = {
                vector4(-586.797, -47.387, 41.277, 171.995),
                vector4(-597.326, -44.441, 41.295, 171.907),
                vector4(-606.837, -42.548, 41.225, 181.9),
            },
        },
        {
            workArea = {
                vector3(-1279.035, -1589.552, 3.261),
                vector3(-1281.101, -1585.716, 3.338),
                vector3(-1280.708, -1578.57, 3.387),
                vector3(-1277.542, -1569.64, 3.448),
                vector3(-1265.64, -1562.83, 3.595),
                vector3(-1253.392, -1557.139, 3.411),
                vector3(-1247.761, -1567.788, 3.3),
            },
            flowerAmount = function() return math.random(3, 5) end,
            plants = {
                vector4(-1277.34, -1587.596, 3.248, 46.296),
                vector4(-1266.724, -1579.836, 3.284, 46.296),
                vector4(-1254.65, -1571.449, 3.47, 46.711),
                vector4(-1260.864, -1561.427, 3.543, 36.296),
            },
        },
        {
            workArea = {
                vector3(-480.789, -129.203, 37.927),
                vector3(-503.194, -141.876, 37.87),
                vector3(-468.38, -201.393, 35.92),
                vector3(-460.986, -205.738, 35.664),
                vector3(-456.993, -211.885, 35.462),
                vector3(-439.035, -201.479, 35.648),
                vector3(-442.271, -195.967, 35.887),
                vector3(-444.41, -197.105, 35.884),
                vector3(-447.648, -191.786, 36.116),
                vector3(-445.242, -190.38, 36.111),
                vector3(-465.75, -154.773, 37.198),
                vector3(-468.385, -156.226, 37.198),
                vector3(-471.713, -150.865, 37.378),
                vector3(-469.176, -149.086, 37.379),
            },
            flowerAmount = function() return math.random(3, 5) end,
            plants = {
                vector4(-469.972, -154.322, 37.239, 310.122),
                vector4(-446.467, -194.142, 35.982, 310.122),
            },
        },
    },
}

