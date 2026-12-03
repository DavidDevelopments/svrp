while Config == nil do Wait(100) end

Config.jobs.newspaper = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 3,
    reward = {
        money = { min = 600, max = 1000 },
        exp = 80,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "newspaper", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "printer_ink", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Newsroom",
        beginnerFriendly = true,
        description = "Write the morning paper, print copies on the press, and deliver newspapers across town.",
        reqLevel = 1,
        duration = "15 min",
        objectives = { "Write the edition", "Print copies", "Deliver newspapers" },
        image = "./images/newspaper.png",
    },
    timeBonus = { time = 15, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "enterPress", icon = "FaDoorOpen", title = "Enter Press Floor", key = "E", keyId = 38, order = 1 },
        { id = "exitPress", icon = "FaDoorOpen", title = "Exit", key = "E", keyId = 38, order = 1 },
        { id = "writeEdition", icon = "FaLaptop", title = "Write Edition", key = "E", keyId = 38, order = 1 },
        { id = "printCopy", icon = "FaPrint", title = "Print Copy", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Write pages at the laptop", description = "Use the editor's laptop on the press floor to write each page." },
        { label = "Print copies on the press", description = "Run the printers on the press floor to print each copy." },
        { label = "Deliver newspapers around town", description = "Drive around town and throw papers at each delivery marker." },
    },
    npc = {
        model = "s_m_m_lsmetro_01",
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 17, scale = 1.0 },
        printFloor = { sprite = 525, color = 17, scale = 1.0 },
    },
    vehicle = {
        model = "cruiser",
        maxConcurrent = 3,
        leaderOnly = false,
    },
    bucketBase = 12000,
    editionCount = 1,
    printsPerEdition = 1,
    editionContent = {
        headlines = {
            "BREAKING NEWS", "MAYOR RESIGNS TODAY", "MARKET CRASH SHOCK",
            "VINEWOOD STAR ARRESTED", "STORM HITS LOS SANTOS", "BANK HEIST FOILED",
            "GANG WAR ERUPTS", "MERRYWEATHER SCANDAL", "TRAIN DERAILS DOWNTOWN",
            "CITY HALL ON FIRE", "POLICE STRIKE BEGINS", "OIL SPILL OFF COAST",
        },
        subheads = {
            "Los Santos 2024", "Special Weazel Report", "Exclusive Coverage Today",
            "Citizens Demand Answers", "Breaking Investigation", "Late Night Edition",
            "Public Safety Alert", "Inside the Story", "Eyewitness Account", "Officials Respond",
        },
        bodyPool = {
            "Weazel News Report", "Vinewood Tonight", "Mayor Press Release", "Lifeinvader Update",
            "Bahama Mamas Opens", "Sandy Shores Storm", "Maze Bank Tower", "Del Perro Pier Fest",
            "Vespucci Beach Run", "Paleto Bay Festival", "Mission Row Patrol", "Pillbox Hospital News",
            "Rockford Hills Gala", "Grove Street Rally", "Davis Court Update", "Strawberry Block Party",
            "Cypress Flats Raid", "La Mesa Yard Sale", "Chumash Pier Repair", "Banham Canyon Hike",
        },
    },
    locations = {
        {
            vehicleSpawnCoords = {
                vector4(-108.863, -1384.947, 28.913, 13.418),
                vector4(-106.056, -1384.239, 28.930, 11.762),
                vector4(-103.284, -1383.672, 28.942, 8.961),
            },
            npcCoords = vector4(-110.900, -1386.925, 28.350, 350.632),
            enterCoords = vector4(-128.272, -1394.158, 29.560, 214.112),
            exitCoords = vector4(179.030, -1000.810, -99.000, 181.901),
            laptop = vector4(172.900, -1000.061, -99.000, 6.29),
            printers = {
                vector4(170.08786010742, -1001.3831787109, -99.366302490234, 90.0),
                vector4(176.60009765625, -1001.5938720703, -99.366302490234, 270.0),
                vector4(170.09051513672, -1005.2158813477, -99.366302490234, 90.0),
                vector4(176.61940002441, -1003.5059204102, -99.366302490234, 270.0),
            },
            destinations = {
                vector3(-63.664, -1455.887, 32.114),
                vector3(275.77, -1690.1, 28.276),
                vector3(245.499, -1691.052, 28.269),
                vector3(263.585, -1704.341, 28.231),
                vector3(249.902, -1721.064, 28.227),
                vector3(227.344, -1711.012, 28.293),
                vector3(244.424, -1728.428, 28.263),
                vector3(222.119, -1719.778, 28.234),
                vector3(225.666, -1744.986, 28.231),
                vector3(216.54, -1748.559, 28.165),
                vector3(206.752, -1730.78, 28.182),
                vector3(104.841, -1691.97, 28.259),
                vector3(94.952, -1683.566, 28.24),
                vector3(85.952, -1670.105, 28.145),
                vector3(99.15, -1660.415, 28.295),
                vector3(117.176, -1648.34, 28.292),
                vector3(128.711, -1642.21, 28.292),
                vector3(168.207, -1631.964, 28.292),
                vector3(129.077, -1576.528, 28.294),
            }
        },
    },
}
