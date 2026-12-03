while Config == nil do Wait(100) end

Config.jobs.taxi = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 2,
    reward = {
        money = { min = 900, max = 1400 },
        exp = 110,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "air_freshener", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "lost_wallet", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Taxi",
        beginnerFriendly = true,
        description = "Pick up NPC fares across the city and deliver them to their destinations.",
        reqLevel = 1,
        duration = "12 min",
        objectives = { "Pick up fares", "Drop them off safely", "Keep the customer happy" },
        image = "./images/taxi.png",
    },
    dialog = {
        { id = "hailTaxi", icon = "FaHand", title = "Hail Taxi", key = "E", keyId = 38, order = 1 },
        { id = "dropOff", icon = "FaFlagCheckered", title = "Drop Off", key = "E", keyId = 38, order = 1 },
        { id = "pickLuggage", icon = "FaSuitcase", title = "Pick Up Luggage", key = "E", keyId = 38, order = 1 },
        { id = "placeLuggage", icon = "FaSuitcase", title = "Place in Trunk", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Pick up customer", description = "Drive to the pickup marker and let the customer board." },
        { label = "Drop off customer", description = "Drive carefully to the destination and drop them off." },
    },
    npc = {
        model = "u_m_y_proldriver_01",
        coords = vector4(901.376, -173.738, 73.068, 232.279),
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 5, scale = 1.0, shortRange = false },
        taxiStand = { sprite = 198, color = 5, scale = 1.0 },
        customer = { sprite = 280, color = 2, scale = 1.0, shortRange = false },
        destination = { sprite = 280, color = 5, scale = 1.0, shortRange = false },
    },
    vehicle = {
        model = "taxi",
        maxConcurrent = 5,
        leaderOnly = false,
        vehicleSpawnCoords = {
            vector4(920.142, -163.655, 74.416, 99.067),
            vector4(918.307, -167.189, 74.215, 100.553),
            vector4(916.273, -170.780, 74.042, 101.71),
            vector4(913.686, -159.704, 74.388, 195.471),
            vector4(911.485, -163.441, 73.976, 196.032),
        },
    },
    customerModels = {
        "a_m_m_skater_01",
        "a_f_y_business_02",
        "a_m_o_soucent_01",
        "a_f_m_bevhills_01",
        "a_m_y_business_02",
    },
    minTripDistance = 500.0,
    nextCustomerDelay = 8,
    luggageChance = 0.9,
    fare = {
        startFare = 50,
        perKm = 220,
    },
    satisfaction = {
        start = 50,
        speedThreshold = 100.0,
        speedPenaltyPerSec = 1,
        crashPenalty = 10,
        distancePenaltyPerKm = 4,
        bailoutThreshold = 15,
        bailoutSpeedKmh = 8.0,
        safeDriveGainInterval = 12,
        safeDriveGainAmount = 2,
        safeDriveMinSpeedKmh = 10.0,
        notifyDebounceMs = 4000,
        idleBailoutMs = 45000,
        idleMoveSpeedKmh = 3.0,
        pickupTimeoutMs = 90000,
    },
    questionTimeout = 15,
    questionInterval = { min = 25, max = 45 },
    questionGoodGain = 5,
    questionBadLoss = 5,
    zones = {
        {
            heading = 160.0,
            poly = {
                vector3(334.229, -250.280, 53.897),
                vector3(307.080, -238.901, 54.171),
                vector3(309.410, -236.147, 54.029),
                vector3(336.190, -246.048, 53.931),
            }
        },
        {
            heading = 190.0,
            poly = {
                vector3(-879.547, -824.536, 19.066),
                vector3(-879.619, -820.876, 19.003),
                vector3(-871.784, -820.850, 19.379),
                vector3(-871.857, -824.319, 19.374)
            }
        },
        {
            heading = 235,
            poly = {
                vector3(50.471, -1081.159, 28.432),
                vector3(55.231, -1083.661, 28.423),
                vector3(50.672, -1092.175, 28.374),
                vector3(45.501, -1090.425, 28.378),
            }
        },
        {
            heading = 75,
            poly = {
                vector3(83.74, -1108.121, 28.278),
                vector3(78.86, -1106.805, 28.299),
                vector3(81.969, -1095.805, 28.299),
                vector3(87.009, -1096.97, 28.285),
            }
        },
    },
    questions = {
        { question = "How long have you been driving a taxi?", answers = { "Just started today.", "A few years now.", "None of your business." }, correctIndex = 2 },
        { question = "Do you know a good restaurant downtown?", answers = { "I have no idea.", "Pearls is great for seafood.", "I never eat out." }, correctIndex = 2 },
        { question = "What's the fastest route to the airport?", answers = { "I'll take the freeway.", "I usually guess.", "Why would I tell you?" }, correctIndex = 1 },
        { question = "Can you slow down a bit?", answers = { "Sure, no problem.", "We're already late.", "I drive how I want." }, correctIndex = 1 },
        { question = "Mind if I open the window?", answers = { "Go ahead.", "I prefer the AC on.", "No, leave it shut." }, correctIndex = 1 },
        { question = "Is the meter running correctly?", answers = { "Yes, it's calibrated.", "Probably.", "Stop questioning me." }, correctIndex = 1 },
        { question = "Do you take card payments?", answers = { "Cash only.", "Card and cash both work.", "Bring me gold bars." }, correctIndex = 2 },
        { question = "What's your favorite part of the city?", answers = { "Vinewood at sunset.", "I hate this city.", "I never leave the cab." }, correctIndex = 1 },
        { question = "Can you recommend a hotel near here?", answers = { "The Richman is nice.", "I don't know any.", "Sleep in the cab." }, correctIndex = 1 },
        { question = "Have you had a busy day?", answers = { "Pretty steady, yeah.", "None of your business.", "Stop talking, please." }, correctIndex = 1 },
        { question = "Do you mind if I make a quick call?", answers = { "Go right ahead.", "Keep it short.", "No phones in my cab." }, correctIndex = 1 },
        { question = "Is this neighborhood safe at night?", answers = { "Mostly, stay alert.", "It's a warzone.", "How should I know?" }, correctIndex = 1 },
        { question = "Can you turn the music down?", answers = { "Of course.", "I like it loud.", "Buy your own cab." }, correctIndex = 1 },
        { question = "Do you know any local events tonight?", answers = { "There's a show at Bahama.", "I don't follow that stuff.", "Stop asking questions." }, correctIndex = 1 },
        { question = "Mind taking the scenic route?", answers = { "Sure, it's nicer.", "Time is money.", "Sit back and shut up." }, correctIndex = 1 },
        { question = "Are tips appreciated?", answers = { "Always, thank you.", "Whatever you want.", "You'd better tip big." }, correctIndex = 1 },
        { question = "Could you crank the AC?", answers = { "On it.", "It's already cold.", "Roll the window down." }, correctIndex = 1 },
        { question = "Do you ever take long-haul fares?", answers = { "Sure, anywhere you need.", "Only short rides.", "Walk if it's far." }, correctIndex = 1 },
        { question = "How's traffic at this hour?", answers = { "Usually flows fine.", "I never check.", "Why do you care?" }, correctIndex = 1 },
        { question = "Do you have a recommended coffee shop?", answers = { "Bean Machine is solid.", "I drink mine at home.", "Ask someone else." }, correctIndex = 1 },
        { question = "Mind if I sit up front?", answers = { "Be my guest.", "Back seat only.", "Why would you ask?" }, correctIndex = 1 },
        { question = "Will the fare be reasonable?", answers = { "Standard meter rate.", "I'll surprise you.", "Bring a fat wallet." }, correctIndex = 1 },
        { question = "Do you accept reservations ahead of time?", answers = { "Call dispatch anytime.", "I never plan ahead.", "Walk-ins only." }, correctIndex = 1 },
        { question = "Can you stop by an ATM on the way?", answers = { "No problem at all.", "Only if it's quick.", "Find one yourself." }, correctIndex = 1 },
        { question = "Have you ever had a celebrity in your cab?", answers = { "A couple, actually.", "I don't notice.", "None of your business." }, correctIndex = 1 },
        { question = "Is it okay if I eat in the cab?", answers = { "Just don't make a mess.", "Please don't.", "Try it and see." }, correctIndex = 1 },
        { question = "Do you know any shortcuts around traffic?", answers = { "I know a few back roads.", "The main road is fine.", "Trade secret." }, correctIndex = 1 },
        { question = "Could we swing by a pharmacy quickly?", answers = { "Yeah, where to?", "After this fare.", "Not part of the route." }, correctIndex = 1 },
        { question = "Mind if I open a window for some air?", answers = { "Of course not.", "AC is better.", "Keep them closed." }, correctIndex = 1 },
        { question = "Do you know what time the malls close?", answers = { "Around 9 most nights.", "I never go there.", "Look it up yourself." }, correctIndex = 1 },
    },
}
