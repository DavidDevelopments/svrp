while Config == nil do Wait(100) end

Config.jobs.electrician = {
    disabled = false,
    cooldown = 0, -- (Seconds) before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 1600, max = 2300 },
        exp = 170,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "copper_wire", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "spare_fuse", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Electrician",
        description = "Repair traffic lights, street lamps and power boxes across the city grid.",
        reqLevel = 1,
        duration = "15 min",
        objectives = { "Fix every electrical fault", "Return to the dispatcher" },
        image = "./images/electrician.png",
    },
    timeBonus = { time = 15, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "repair", icon = "FaWrench", title = "Repair", key = "E", keyId = 38, order = 1 },
        { id = "adjust", icon = "FaPlug", title = "Adjust Connector", key = "E", order = 1 },
        { id = "rotateExit", icon = "FaPlug", title = "Exit Adjust", key = "E", order = 1 },
        { id = "rotate", icon = "FaRotate", title = "Rotate", key = "Wheel", order = 2 },
    },
    taskbar = {
        { label = "Fix the faults", description = "Diagnose and repair every marked electrical fault around the city." },
        { label = "Return to the foreman", description = "All faults repaired — head back to the dispatcher to close out the shift." },
    },
    npc = {
        model = "s_m_y_construct_01",
        coords = vector4(-292.370, -985.516, 30.080, 299.325),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 5, scale = 1.0 },
        location = { sprite = 1, color = 5, scale = 0.8 },
        locationClaimed = { color = 4 },
    },
    vehicle = {
        model = "bison3",
        maxConcurrent = 4,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(-297.940, -990.581, 30.583, 342.457),
            vector4(-301.425, -989.447, 30.583, 339.084),
            vector4(-304.758, -988.385, 30.584, 340.165),
        },
    },
    totalFaults = 5,
    minigames = { "cable", "fuse", "probe", "scope", "terminal" },
    locations = {
        {
            boxes = {
                { model = "tr_prop_tr_elecbox_01a", coords = vector4(2853.177, 1496.093, 23.724, 254.494) },
                { coords = vector4(2863.415, 1508.171, 23.594, 76.004) },
            },
            connectors = {
                { coords = vector3(2844.629, 1498.141, 23.724), type = "con_l", correctRotation = 346.5 },
                { coords = vector3(2846.181, 1503.459, 23.724), type = "con_i", correctRotation = 253.7 },
                { coords = vector3(2850.152, 1518.297, 23.724), type = "con_l", correctRotation = 255.0 },
                { coords = vector3(2865.008, 1515.789, 23.724), type = "con_l", correctRotation = 170.4 },
            },
        },
        {
            boxes = {
                { coords = vector4(309.758, -240.828, 53.326, 219.005) },
                { model = "tr_prop_tr_elecbox_01a", coords = vector4(301.947, -269.873, 52.995, 159.005) },
            },
            connectors = {
                { coords = vector3(306.566, -248.928, 53.1), type = "con_l", correctRotation = 338.49 },
                { coords = vector3(316.54, -253.158, 52.973), type = "con_l", correctRotation = 157.018 },
                { coords = vector3(309.758, -269.64, 52.94), type = "con_l", correctRotation = 67.635 },
                { coords = vector3(303.588, -266.867, 52.985), type = "con_l", correctRotation = 245.801 },
            },
        },
        {
            { model = "tr_prop_tr_elecbox_01a", coords = vector4(102.058, -968.352, 28.363, 248.728) },
        },
        {
            { coords = vector4(734.167, 123.224, 81.331, 321.487) },
        },
        {
            boxes = {
                { coords = vector4(111.967, 278.28, 108.974, 188.296) },
                { model = "tr_prop_tr_elecbox_01a", coords = vector4(107.99, 299.917, 108.974, 338.296) },
            },
            connectors = {
                { coords = vector3(117.117, 288.649, 108.974), type = "con_l", correctRotation = 153.586 },
                { coords = vector3(111.967, 290.653, 108.974), type = "con_l", correctRotation = 338.733 },
                { coords = vector3(113.807, 294.844, 108.974), type = "con_i", correctRotation = 246.294 },
                { coords = vector3(115.74, 299.917, 108.974), type = "con_l", correctRotation = 159.138 },
                { coords = vector3(111.967, 301.482, 108.974), type = "con_l", correctRotation = 247.466 },
                { coords = vector3(110.435, 298.324, 108.974), type = "con_l", correctRotation = 64.119 },
            },
        },
        {
            { coords = vector4(215.689, -651.707, 37.567, 252.178) },
        },
        {
            boxes = {
                { model = "tr_prop_tr_elecbox_01a", coords = vector4(74.575, -761.907, 30.678, 339.122) },
            },
        },
        {
            { coords = vector4(-271.889, -774.352, 31.262, 143.25) },
        },
        {
            { coords = vector4(-209.307, -867.334, 28.605, 143.25) },
        },
        {
            { coords = vector4(-135.939, -1127.108, 23.947, 143.25) },
        },
        {
            { coords = vector4(-120.168, -1306.892, 28.321, 143.25) },
        }
    },
}
