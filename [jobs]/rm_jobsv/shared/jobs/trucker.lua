while Config == nil do Wait(100) end

Config.jobs.trucker = {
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
                -- { name = "cargo_box", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "electronics", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Trucker",
        description = "Pick up a trailer at the depot, deliver it across the city and return.",
        reqLevel = 1,
        duration = "10 min",
        objectives = { "Hook up the trailer", "Deliver to the dropoff", "Return to the depot" },
        image = "./images/trucker.png",
    },
    timeBonus = { time = 10, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "dropTrailer", icon = "FaTruckRampBox", title = "Drop Trailer", key = "E", keyId = 38, order = 1 },
        { id = "finishRun", icon = "FaFlagCheckered", title = "Finish Run", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Go to the dispatcher", description = "Talk to the dispatcher and start your shift." },
        { label = "Take the work truck", description = "Spawn the truck from the dispatcher." },
        { label = "Hook up your trailer", description = "Drive the truck to the trailer marker and back into it." },
        { label = "Deliver to dropoff", description = "Haul the trailer to the dropoff marker." },
        { label = "Return to depot to finish", description = "Drive the truck back to the depot to close the shift." },
    },
    npc = {
        model = "s_m_m_trucker_01",
        coords = vector4(-272.096, -2496.596, 6.296, 139.814),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 3, scale = 1.0, shortRange = false },
        trailer = { sprite = 479, color = 5, scale = 0.85, shortRange = false },
        dropoff = { sprite = 1, color = 5, scale = 0.85, shortRange = false },
        depot = { sprite = 1, color = 3, scale = 0.85, shortRange = false },
    },
    vehicle = {
        model = "hauler",
        maxConcurrent = 4,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(-258.025, -2493.261, 6.238, 51.294),
        },
    },
    depotCoords = vector4(-303.424, -2592.688, 6.000, 318.0),
    trailerModels = { "trailers", "trailerlogs", "trailers2", "trailers3", "trailers4" },
    trailerSpawns = {
        vector4(-501.330, -2843.101, 6.389, 45.235),
        vector4(-506.697, -2847.44, 7.819, 45.235),
        vector4(-511.809, -2850.716, 7.819, 45.235),
        vector4(-515.345, -2854.997, 7.819, 45.235),
        vector4(-523.756, -2865.414, 7.819, 45.235),
        vector4(-495.856, -2838.74, 7.819, 45.235),
        vector4(-487.432, -2830.067, 7.819, 45.235),
        vector4(-482.662, -2826.113, 7.819, 45.235),
        vector4(-477.915, -2820.807, 7.819, 45.235),
        vector4(-469.125, -2811.953, 7.819, 45.235),
        vector4(-464.517, -2807.882, 7.819, 45.235),
        vector4(-460.518, -2803.464, 7.819, 45.235),
        vector4(-456.271, -2798.381, 7.819, 45.235),
        vector4(-450.683, -2794.129, 7.819, 45.235),
        vector4(-446.087, -2788.818, 7.819, 45.235),
    },
    trailerDropoffs = {
        ["trailers4"] = {
            vector4(-271.036, 6034.699, 33.517, 46.31),
            vector4(-266.374, 6039.591, 33.759, 46.97),
            vector4(-254.923, 6050.85, 34.03, 47.436),
        },
        ["trailers"] = {
            vector4(140.732, 6601.874, 33.663, 180.905),
            vector4(145.778, 6596.49, 33.653, 181.186),
            vector4(150.658, 6591.417, 33.663, 180.905),
        },
        ["trailerlogs"] = {
            vector4(-798.996, 5413.399, 35.784, 19.319),
            vector4(-599.4, 5292.784, 72.058, 266.361),
            vector4(-599.385, 5297.629, 71.978, 266.026),
            vector4(-599.454, 5303.106, 71.875, 260.55),
        },
        ["trailers3"] = {
            vector4(162.352, 6437.201, 33.39, 75.921),
            vector4(155.658, 6432.128, 33.388, 75.921),
            vector4(137.857, 6408.46, 33.346, 75.901),
        },
        ["trailers2"] = {
            vector4(144.387, 6414.764, 33.072, 70.62),
            vector4(148.705, 6420.302, 33.12, 75.901),
            vector4(151.557, 6426.543, 33.132, 75.48),
        },
    },
}