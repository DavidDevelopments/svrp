while Config == nil do Wait(100) end

Config.jobs.lumberjack = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 1500, max = 2200 },
        exp = 160,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "wood_log", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "wooden_plank", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Lumberjack",
        description = "Fell trees in Paleto Forest, buck them into logs and haul timber to the sawmill.",
        reqLevel = 1,
        duration = "20 min",
        objectives = { "Get a hauler truck", "Fell and buck trees", "Dump logs at the sawmill" },
        image = "./images/lumberjack.png",
    },
    timeBonus = { time = 10, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "fell", icon = "FaTree", title = "Fell tree", key = "E", keyId = 38, order = 1 },
        { id = "buck", icon = "FaHammer", title = "Buck log", key = "E", keyId = 38, order = 1 },
        { id = "pickup", icon = "FaHandRock", title = "Pick up log", key = "E", keyId = 38, order = 1 },
        { id = "dump", icon = "FaDumpster", title = "Dump logs", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Take a truck", description = "Spawn a hauler truck from the foreman's depot." },
        { label = "Fell a tree", description = "Use your chainsaw to drop a tree and buck it into logs." },
        { label = "Load the trunk", description = "Stack the bucked logs into your truck's trunk." },
        { label = "Dump at the sawmill", description = "Drive the loaded truck to the sawmill and dump the logs." },
    },
    npc = {
        model = "s_m_y_construct_01",
        coords = vector4(-568.340, 5253.295, 69.487, 75.988),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 21, scale = 1.0 },
        zone = { sprite = 79, color = 21, scale = 0.8 },
        dump = { sprite = 478, color = 21, scale = 0.8 },
    },
    vehicle = {
        model = "bobcatxl",
        maxConcurrent = 2,
        leaderOnly = false,
        vehicleSpawnCoords = { vector4(-580.515, 5256.897, 70.005, 332.471) },
        trunkSlots = {
            { offset = vector3(-0.718, -1.138, 0.078), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.386, -1.103, 0.066), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.052, -1.073, 0.067), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3( 0.258, -1.063, 0.061), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3( 0.606, -1.046, 0.070), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.377, -1.732, 0.083), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.059, -1.671, 0.065), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3( 0.289, -1.664, 0.066), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.370, -2.321, 0.069), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.025, -2.303, 0.078), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3( 0.305, -2.296, 0.064), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.376, -2.861, 0.072), rotation = vector3( 0.0, 0.0, 93.5) },
            { offset = vector3( 0.369, -2.871, 0.077), rotation = vector3( 0.0, 0.0, 88.5) },
            { offset = vector3(-0.542, -1.015, 0.302), rotation = vector3( 0.0, 0.0, 91.0) },
            { offset = vector3(-0.560, -1.288, 0.326), rotation = vector3( 0.0, 0.0, 87.2) },
            { offset = vector3( 0.057, -1.000, 0.315), rotation = vector3( 0.0, 0.0, 88.8) },
            { offset = vector3( 0.083, -1.299, 0.345), rotation = vector3( 0.0, 0.0, 89.2) },
            { offset = vector3( 0.609, -1.086, 0.338), rotation = vector3( 0.0, 0.0, -2.8) },
            { offset = vector3(-0.309, -1.477, 0.304), rotation = vector3( 0.0, 0.0, 94.0) },
            { offset = vector3( 0.129, -1.685, 0.345), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3(-0.248, -1.886, 0.299), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3( 0.157, -2.328, 0.284), rotation = vector3( 0.0, 0.0,  1.5) },
            { offset = vector3(-0.236, -2.605, 0.314), rotation = vector3( 0.0, 0.0,  0.0) },
            { offset = vector3( 0.700, -1.473, 0.243), rotation = vector3(93.8, 0.0,  0.0) },
            { offset = vector3( 0.174, -2.868, 0.337), rotation = vector3( 0.0, 0.0, 90.5) },
            { offset = vector3(-0.614, -2.640, 0.319), rotation = vector3( 0.0, 0.0, 22.0) },
            { offset = vector3(-0.578, -1.999, 0.380), rotation = vector3( 0.0, 0.0,  0.0) },
        },
    },
    dumpCoords = vector3(-510.289, 5270.022, 80.567),
    locations = {
        { coords = vector3(-688.250, 5349.968, 67.722), radius = 20.0 },
    },
}
