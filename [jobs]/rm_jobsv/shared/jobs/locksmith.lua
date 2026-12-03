while Config == nil do Wait(100) end

Config.jobs.locksmith = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 1,
    reward = {
        money = { min = 900, max = 1400 },
        exp = 110,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "lockpick", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "blank_key", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Locksmith",
        description = "Help stranded citizens get back into their car or home — cut keys on the spot.",
        reqLevel = 1,
        duration = "20 min",
        objectives = { "Find the customer", "Get the lock pattern", "Cut and deliver the key" },
        image = "./images/locksmith.png",
    },
    timeBonus = { time = 7, multiplier = 1.25, perPlayerReduction = 1 },
    dialog = {
        { id = "cutKey", icon = "FaKey", title = "Cut Key Here", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Take the work van", description = "Spawn the locksmith van from the dispatcher to start servicing customers." },
        { label = "Service every customer", description = "Drive to each stranded customer, read their lock pattern, cut the key at your van and deliver it." },
        { label = "Return to the dispatcher", description = "All customers served — head back to the dispatcher to close out the shift." },
    },
    npc = {
        model = "s_m_m_autoshop_01",
        coords = vector4(-292.370, -985.516, 30.080, 299.325),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 24, scale = 1.0 },
    },
    vehicle = {
        model = "youga",
        maxConcurrent = 4,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(-297.940, -990.581, 30.583, 342.457),
            vector4(-301.425, -989.447, 30.583, 339.084),
            vector4(-304.758, -988.385, 30.584, 340.165),
        },
    },
    customerPeds = {
        "a_m_y_business_01", "a_m_y_business_02", "a_f_y_business_01",
        "a_m_m_business_01", "a_f_m_business_02", "a_m_y_genstreet_01",
        "a_f_y_genhot_01", "a_m_m_indian_01",
    },
    customerVehicles = {
        "sentinel", "asea", "fugitive", "premier", "issi",
        "blista", "kuruma", "primo", "stratum",
    },
    slotMin = 5,
    slotMax = 7,
    shiftJobs = 3,
    locations = {
        {
            npcCoords = vector4(-216.166, 403.187, 110.108, 242.295),
            doorCoords = vector4(-214.196, 399.778, 111.298, 201.342),
            vehicleCoords = vector4(-202.617, 410.473, 109.598, 18.616),
        },
        {
            npcCoords = vector4(-14.208, -1446.854, 29.646, 65.467),
            doorCoords = vector4(-14.023, -1441.805, 31.101, 2.122),
            vehicleCoords = vector4(-24.649, -1438.683, 29.979, 179.92)
        },
        {
            npcCoords = vector4(245.691, -1726.799, 28.258, 92.313),
            vehicleCoords = vector4(245.927, -1730.332, 28.685, 46.497),
            doorCoords = vector4(249.84, -1730.571, 28.674, 0),
        },
        {
            npcCoords = vector4(244.675, -1688.091, 28.292, 161.355),
            vehicleCoords = vector4(242.054, -1699.771, 28.497, 231.171),
            doorCoords = vector4(240.795, -1687.813, 28.7, 0),
        },
        {
            npcCoords = vector4(491.972, -1719.457, 28.425, 194.002),
            vehicleCoords = vector4(483.548, -1719.561, 28.774, 251.721),
            doorCoords = vector4(489.549, -1714.063, 28.712, 0),
        },
        {
            npcCoords = vector4(474.695, -1778.38, 27.694, 316.835),
            vehicleCoords = vector4(479.012, -1778.291, 28.01, 273.287),
            doorCoords = vector4(472.32, -1775.213, 28.076, 0),
        },
        {
            npcCoords = vector4(413.233, -1859.4, 26.065, 183.205),
            vehicleCoords = vector4(409.735, -1864.292, 26.2, 223.425),
            doorCoords = vector4(412.399, -1856.155, 26.323, 0),
        },
        {
            npcCoords = vector4(320.931, -1943.667, 23.65, 201.402),
            vehicleCoords = vector4(321.941, -1948.2, 24.003, 230.568),
            doorCoords = vector4(324.371, -1937.625, 24.019, 0),
        },
    },
}
