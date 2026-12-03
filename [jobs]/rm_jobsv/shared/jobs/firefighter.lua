while Config == nil do Wait(100) end

Config.jobs.firefighter = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 1800, max = 2500 },
        exp = 200,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "water_bottle", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "service_medal", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Firefighter",
        description = "Respond to emergencies, extinguish fires and rescue civilians.",
        reqLevel = 1,
        duration = "20 min",
        objectives = { "Get the fire truck", "Extinguish every fire", "Rescue the stranded cat" },
        image = "./images/firefighter.png",
    },
    dialog = {
        { id = "pickCat", icon = "FaCat", title = "Pick Up Cat", key = "E", keyId = 38, order = 1 },
        { id = "releaseCat", icon = "FaCat", title = "Release Cat", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Get a fire truck", description = "Spawn a fire truck from the station." },
        { label = "Take the hose from the truck", description = "Grab a hose from the side of the fire truck." },
        { label = "Extinguish the fires", description = "Use the hose to put out every fire at the scene." },
        { label = "Rescue the stranded cat", description = "Pick up the cat and bring it back to safety." },
        { label = "Return to the dispatcher", description = "Head back to the dispatcher to close the shift." },
    },
    npc = {
        model = "s_m_y_fireman_01",
        coords = vector4(209.095, -1638.139, 28.735, 285.483),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 1, scale = 1.0 },
        fire = { sprite = 436, color = 1, scale = 0.7 },
        cat = { sprite = 442, color = 2, scale = 0.85, shortRange = false },
    },
    vehicle = {
        model = "firetruk",
        maxConcurrent = 1,
        leaderOnly = true,
        vehicleSpawnCoords = {
            vector4(220.639, -1638.276, 29.330, 327.336)
        },
    },
    locations = {
        {
            fireCount = 10,
            fireExtinguishHits = 25,
            area = {
                vector3(324.208, -1758.209, 29.16),
                vector3(326.849, -1751.704, 28.19),
                vector3(330.866, -1756.848, 29.205),
                vector3(326.104, -1761.535, 28.516),
            },
        },
        {
            fireCount = 10,
            fireExtinguishHits = 25,
            area = {
                vector3(-246.911, -1474.139, 30.675),
                vector3(-252.652, -1470.703, 30.837),
                vector3(-249.015, -1457.832, 30.57),
                vector3(-237.843, -1463.92, 30.864),
            },
        },
        {
            fireCount = 10,
            fireExtinguishHits = 25,
            area = {
                vector3(-127.058, -1488.326, 32.673),
                vector3(-130.469, -1492.182, 32.629),
                vector3(-142.514, -1481.692, 32.186),
                vector3(-138.123, -1477.727, 32.852),
            },
        },
        {
            fireCount = 10,
            fireExtinguishHits = 25,
            catChance = 0.35,
            catCoords = vector3(65.174, -1621.392, 29.252),
            area = {
                vector3(45.699, -1634.627, 28.313),
                vector3(59.226, -1617.999, 28.444),
                vector3(66.409, -1628.212, 28.445),
                vector3(54.414, -1641.576, 28.313),
            },
        },
        {
            fireCount = 10,
            fireExtinguishHits = 25,
            area = {
                vector3(132.452, -1598.199, 28.584),
                vector3(140.554, -1587.851, 28.453),
                vector3(143.279, -1591.899, 28.307),
                vector3(133.62, -1601.033, 28.308),
            },
        },
        {
            fireCount = 10,
            fireExtinguishHits = 25,
            catChance = 0.35,
            catCoords = vector3(188.566, -1556.263, 28.228),
            area = {
                vector3(186.65, -1548.919, 28.182),
                vector3(192.245, -1555.889, 28.243),
                vector3(189.286, -1557.672, 28.254),
                vector3(184.948, -1551.866, 28.21),
            },
        },
        {
            fireCount = 10,
            fireExtinguishHits = 25,
            area = {
                vector3(315.798, -1542.43, 30.809),
                vector3(313.229, -1550.823, 28.416),
                vector3(305.492, -1544.077, 28.427),
                vector3(309.876, -1541.656, 28.443),
                vector3(313.32, -1541.146, 28.401),
                vector3(317.496, -1541.569, 28.404),
            },
        },
    },
}
