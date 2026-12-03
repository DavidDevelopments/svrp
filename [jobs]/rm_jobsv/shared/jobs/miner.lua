while Config == nil do Wait(100) end

Config.jobs.miner = {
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
                -- { name = "raw_stone", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "iron_ore", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Miner",
        description = "Mine ore at the quarry, load it into the truck and haul it to the dump zone.",
        reqLevel = 1,
        duration = "20 min",
        objectives = { "Get a hauler truck", "Mine ore from rocks", "Dump at the dump zone" },
        image = "./images/miner.png",
    },
    timeBonus = { time = 20, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "mine", icon = "FaHammer", title = "Mine rock", key = "E", keyId = 38, order = 1 },
        { id = "dump", icon = "FaDumpster", title = "Dump ore", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Take a truck", description = "Spawn a hauler truck from the foreman's depot." },
        { label = "Mine ore from the rocks", description = "Swing your pickaxe to break ore off the rocks." },
        { label = "Load the trunk", description = "Stack the mined ore into your truck's trunk." },
        { label = "Drop ore at the crusher", description = "Drive the loaded truck to the crusher and unload each ore." },
        { label = "Return to the foreman", description = "All ore processed. Head back and finish the shift." },
    },
    npc = {
        model = "s_m_y_construct_01",
        coords = vector4(2965.721, 2754.274, 42.192, 197.771),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 17, scale = 1.0 },
        zone = { sprite = 618, color = 46, scale = 0.8 },
        dump = { sprite = 478, color = 5, scale = 0.8 },
    },
    vehicle = {
        model = "bobcatxl",
        maxConcurrent = 2,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(2953.092, 2735.666, 44.051, 287.186),
            vector4(2947.635, 2747.094, 42.966, 285.284),
        },
        trunkSlots = {
            { offset = vector3( 0.250, -1.068, -0.061), rotation = vector3(0.0, 0.0,   0.0) },
            { offset = vector3(-0.166, -1.784, -0.056), rotation = vector3(0.0, 0.0,   0.0) },
            { offset = vector3(-0.264, -2.628, -0.101), rotation = vector3(0.0, 0.0,   0.0) },
            { offset = vector3( 0.205, -2.327, -0.067), rotation = vector3(0.0, 0.0,   0.0) },
            { offset = vector3(-0.420, -1.150, -0.101), rotation = vector3(0.0, 0.0,  97.8) },
            { offset = vector3(-0.336, -1.413,  0.289), rotation = vector3(0.0, 0.0,  37.2) },
            { offset = vector3( 0.331, -1.601,  0.173), rotation = vector3(0.0, 0.0, -10.5) },
            { offset = vector3(-0.382, -2.056,  0.186), rotation = vector3(0.0, 0.0,   0.0) },
            { offset = vector3( 0.478, -2.262,  0.349), rotation = vector3(0.0, 0.0,   0.0) },
            { offset = vector3(-0.066, -2.629,  0.394), rotation = vector3(0.0, 0.0,   0.0) },
        },
    },
    rockModel = "prop_rock_1_e",
    oreModels = { "rm_copper_bronze", "rm_copper_diamond", "rm_copper_gold", "rm_copper_iron" },
    oresPerRock = 3,
    rocks = {
        vector3(2937.9936523438, 2803.7419433594, 40.415378570557),
        vector3(2942.455078125, 2798.9943847656, 39.894119262695),
        vector3(2937.240234375, 2797.3395996094, 39.824779510498),
        vector3(2945.8879394531, 2781.0681152344, 38.532550811768),
        vector3(2941.5637207031, 2775.3642578125, 38.254947662354),
        vector3(2946.6052246094, 2774.48046875, 38.226932525635),
        vector3(2967.9343261719, 2786.0170898438, 38.429180145264),
        vector3(2970.4907226562, 2793.5197753906, 39.51929473877)
    },
    dumpZones = {
        vector3(2681.761, 2799.098, 39.904),
        vector3(2768.659, 2804.028, 40.938),
    },
}
