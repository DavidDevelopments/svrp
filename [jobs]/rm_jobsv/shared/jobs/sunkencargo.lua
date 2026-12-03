while Config == nil do Wait(100) end

Config.jobs.sunkenCargo = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 4,
    reward = {
        money = { min = 2000, max = 2800 },
        exp = 220,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "salvage_part", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "pearl", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Salvage Diver",
        description = "Recover sunken cargo crates from the sea floor with a submersible.",
        reqLevel = 1,
        duration = "20 min",
        objectives = { "Get a submersible", "Recover the sunken crates", "Return to the dispatcher" },
        image = "./images/sunkencargo.png",
    },
    timeBonus = { time = 20, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "attachRope", icon = "FaAnchor", title = "Attach Rope", key = "E", keyId = 38, order = 1 },
        { id = "detachRope", icon = "FaLinkSlash", title = "Detach Rope", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Get a submersible", description = "Spawn a submersible from the dock to dive." },
        { label = "Recover the crates", description = "Attach the rope to each sunken crate and surface it." },
        { label = "Return to the dispatcher", description = "Head back to the dispatcher to close the shift." },
    },
    npc = {
        model = "s_m_y_dockwork_01",
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 47, scale = 1.0 },
        crate = { sprite = 455, color = 47, scale = 0.9 },
        dropoff = { sprite = 478, color = 3, scale = 0.9 },
    },
    vehicle = {
        model = "submersible2",
        maxConcurrent = 4,
        leaderOnly = false,
    },
    crateCount = 1,
    locations = {
        {
            npcCoords = vector4(-2187.831, -408.921, 12.151, 228.715),
            dropCoords = vector3(-2266.605, -469.499, -0.403),
            dropRadius = 8.0,
            zones = {
                { center = vector3(-2838.0, -376.0, 2.0), radius = 100.0, depth = 15.0 },
                { center = vector3(-2950.0, -450.0, 2.0), radius = 80.0, depth = 25.0 },
                { center = vector3(-3100.0, -300.0, 2.0), radius = 120.0, depth = 35.0 },
            },
            vehicleSpawnCoords = {
                vector4(-2202.515, -501.234, 0.125, 133.533),
                vector4(-2215.824, -482.190, 0.758, 101.447)
            },
        },
    },
}

