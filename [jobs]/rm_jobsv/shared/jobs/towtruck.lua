while Config == nil do Wait(100) end

Config.jobs.towtruck = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 1,
    reward = {
        money = { min = 1500, max = 2200 },
        exp = 160,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "scrap_metal", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "car_part", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Tow Truck",
        description = "Recover broken-down vehicles across the city and deliver them to the impound.",
        reqLevel = 1,
        duration = "10 min",
        objectives = { "Tow each broken vehicle", "Deliver to the impound lot" },
        image = "./images/towtruck.png",
    },
    dialog = {
        { id = "deliverVehicle", icon = "FaTruckRampBox", title = "Deliver Vehicle", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Go to the dispatcher", description = "Talk to the dispatcher and start your shift." },
        { label = "Take the work truck", description = "Spawn the flatbed truck from the dispatcher." },
        { label = "Drive to the broken vehicle", description = "Find the marked broken vehicle and hook it up to the flatbed." },
        { label = "Winch the vehicle onto the flatbed", description = "Operate the winch to pull the hooked vehicle onto the bed." },
        { label = "Deliver to the impound", description = "Tow the secured vehicle to the impound drop-off." },
    },
    npc = {
        model = "s_m_m_autoshop_02",
        coords = vector4(392.74, -1632.67, 28.29, 16.8),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 5, scale = 0.8, shortRange = false },
        pickup = { sprite = 225, color = 5, scale = 0.85, shortRange = false },
        dropoff = { sprite = 1, color = 1, scale = 0.85, shortRange = false },
    },
    vehicle = {
        model = "flatbed",
        maxConcurrent = 2,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(395.15, -1625.97, 29.29, 49.44),
            vector4(397.04, -1623.66, 29.29, 51.29),
        },
    },
    nextTargetDelay = 8,
    dropoffCoords = vector4(375.6, -1612.12, 29.29, 220.0),
    targetModels = {
        "blista", "windsor", "oracle", "blade", "coquette3", "hermes",
        "yosemite", "bfinjection", "rancherxl", "baller", "fq2", "asea",
        "regina", "alpha", "buffalo2", "elegy2", "ninef2", "sultan",
        "ardent", "infernus", "rumpo",
    },
    pickupCoords = {
        vector4(2395.19, 2867.69, 40.24, 305.84),
        vector4(2941.62, 3782.37, 52.63, 349.07),
        vector4(2974.03, 4572.22, 52.46, 182.26),
        vector4(1737.28, 6392.59, 35.28, 89.31),
        vector4(114.08, 6604.35, 31.94, 221.94),
        vector4(-586.68, 5694.48, 37.91, 151.12),
        vector4(-2272.5, 4275.96, 45.3, 236.31),
        vector4(-2654.81, 2738.06, 16.7, 172.66),
        vector4(-3138.2, 1090.85, 20.64, 84.11),
        vector4(-1793.07, 763.42, 136.9, 305.44),
        vector4(654.32, 769.88, 205.15, 274.21),
        vector4(1046.3, 706.34, 158.43, 325.63),
        vector4(393.68, -644.36, 28.5, 268.89),
        vector4(1355.67, -584.28, 74.21, 35.87),
        vector4(874.49, -506.73, 57.5, 228.06),
    },
}
