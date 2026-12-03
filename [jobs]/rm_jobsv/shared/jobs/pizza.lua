while Config == nil do Wait(100) end

Config.jobs.pizza = {
    disabled = false,
    cooldown = 0, -- Seconds before this job can be started again after finishing it (0 = disabled)
    maxPlayers = 3,
    reward = {
        money = { min = 1200, max = 1800 },
        exp = 130,
        -- Items given on job completion (only when actual work was done).
        -- guaranteed: every listed item given to every player. random: one item from the pool, rolled by chance.
        items = {
            guaranteed = {
                -- { name = "pizza_slice", min = 1, max = 3 },
            },
            random = {
                chance = 100, -- % chance to give a random item
                pool = {
                    -- { name = "soda_can", min = 1, max = 2 },
                },
            },
        },
    },
    webConfig = {
        name = "Pizzeria",
        description = "Prepare pizzas in the kitchen and deliver them hot before they go cold.",
        reqLevel = 1,
        duration = "15 min",
        objectives = { "Prepare each pizza", "Load the scooter", "Deliver before they go cold" },
        image = "./images/pizza.png",
    },
    timeBonus = { time = 15, multiplier = 1.25, perPlayerReduction = 2 },
    dialog = {
        { id = "rollDough", icon = "FaPizzaSlice", title = "Roll Dough", key = "E", keyId = 38, order = 1 },
        { id = "addToppings", icon = "FaPizzaSlice", title = "Add Toppings", key = "E", keyId = 38, order = 1 },
        { id = "takePizza", icon = "FaBoxOpen", title = "Take Pizza", key = "E", keyId = 38, order = 1 },
        { id = "spreadSauce", icon = "FaPizzaSlice", title = "Spread Sauce", key = "E", keyId = 38, order = 1 },
        { id = "deliver", icon = "FaFlagCheckered", title = "Deliver", key = "E", keyId = 38, order = 1 },
        { id = "enterKitchen", icon = "FaDoorOpen", title = "Enter Kitchen", key = "E", keyId = 38, order = 1 },
        { id = "exitKitchen", icon = "FaDoorOpen", title = "Exit Kitchen", key = "E", keyId = 38, order = 1 },
        { id = "placeOven", icon = "FaFire", title = "Place in Oven", key = "E", keyId = 38, order = 1 },
    },
    taskbar = {
        { label = "Prepare an order", description = "Roll the dough, spread sauce, add toppings and bake the pizza." },
        { label = "Deliver to customers", description = "Drive to each delivery marker and hand the pizza over before it goes cold." },
        { label = "Return to the dispatcher", description = "All deliveries complete — head back to the dispatcher to close out the shift." },
    },
    npc = {
        model = "s_m_y_chef_01",
    },
    blipOptions = {
        dispatcher = { sprite = 280, color = 5, scale = 1.0 },
        pizzeria = { sprite = 267, color = 5, scale = 1.0 },
        delivery = { sprite = 280, color = 5, scale = 1.0, shortRange = false },
        dough = { sprite = 521, color = 5, scale = 0.7 },
        sauce = { sprite = 521, color = 17, scale = 0.7 },
        topping = { sprite = 521, color = 1, scale = 0.7 },
        oven = { sprite = 436, color = 47, scale = 0.8 },
    },
    vehicle = {
        model = "faggio",
        maxConcurrent = 2,
        leaderOnly = false,
    },
    customerModels = {
        "a_m_y_hipster_01",
        "a_f_y_hipster_02",
        "a_m_m_business_01",
        "a_f_y_business_02",
        "a_m_y_skater_01",
    },
    deliveryDurationSec = 180,
    pizzasPerPlayer = 1,
    pizzaProp = "3fe_seluxe_pizza",
    bucketBase = 15000,
    recipes = {
        { id = "margherita", label = "Margherita", toppings = { "tomato", "mozzarella", "basil" } },
        { id = "pepperoni", label = "Pepperoni", toppings = { "tomato", "mozzarella", "pepperoni" } },
        { id = "veggie", label = "Veggie", toppings = { "tomato", "mozzarella", "olive", "pepper", "mushroom", "onion" } },
        { id = "hawaiian", label = "Hawaiian", toppings = { "tomato", "mozzarella", "ham", "pineapple" } },
        { id = "meatlover", label = "Meat Lover", toppings = { "tomato", "mozzarella", "pepperoni", "ham", "bacon", "sausage" } },
        { id = "funghi", label = "Funghi", toppings = { "tomato", "mozzarella", "mushroom", "olive" } },
        { id = "diavola", label = "Diavola", toppings = { "tomato", "mozzarella", "salami", "jalapeno", "olive" } },
        { id = "capricciosa", label = "Capricciosa", toppings = { "tomato", "mozzarella", "ham", "mushroom", "artichoke", "olive" } },
        { id = "quattro", label = "Quattro Formaggi", toppings = { "mozzarella", "parmesan", "ricotta", "gorgonzola" } },
        { id = "marinara", label = "Marinara", toppings = { "tomato", "basil", "olive", "garlic" } },
        { id = "bbq_chicken", label = "BBQ Chicken", toppings = { "bbq", "mozzarella", "chicken", "onion", "corn" } },
        { id = "prosciutto", label = "Prosciutto Funghi", toppings = { "tomato", "mozzarella", "prosciutto", "mushroom", "rocket" } },
        { id = "mexicana", label = "Mexicana", toppings = { "tomato", "mozzarella", "beef", "jalapeno", "onion", "corn" } },
        { id = "tuna", label = "Tonno e Cipolla", toppings = { "tomato", "mozzarella", "tuna", "onion", "olive" } },
        { id = "spinach_ricotta", label = "Spinach & Ricotta", toppings = { "mozzarella", "ricotta", "spinach", "garlic" } },
    },
    deliveryLocations = {
        vector4(-1269.664, -1296.334, 4.004, 290.086),
        vector4(-1285.953, -1268.668, 2.983, 189.897),
        vector4(-1311.355, -1225.332, 3.957, 144.897),
        vector4(-1284.075, -1131.336, 5.791, 114.897),
        vector4(-1292.239, -1103.206, 5.92, 114.897),
        vector4(-1318.903, -1158.382, 3.845, 24.897),
        vector4(-1010.919, -1224.587, 4.819, 214.897),
        vector4(-1001.884, -1219.031, 4.749, 189.897),
        vector4(-1107.771, -1479.368, 3.91, 34.897),
        vector4(-1115.959, -1485.968, 3.721, 34.897),
        vector4(-1136.516, -1471.897, 3.55, 199.897),
    },
    locations = {
        {
            vehicleSpawnCoords = {
                vector4(-1532.755, -915.046, 9.599, 282.852),
                vector4(-1530.337, -917.193, 9.611, 282.647),
            },
            npcCoords = vector4(-1532.219, -907.450, 9.161, 183.466),
            enterCoords = vector4(-1529.393, -909.107, 10.165, 324.368),
            exitCoords = vector4(4391.026, 104.762, 272.569, 340.054),
            stations = {
                dough = {
                    coords = {
                        vector4(4384.813, 108.068, 272.807, 153.933),
                        vector4(4383.756, 108.777, 272.807, 153.933),
                    },
                },
                sauce = {
                    coords = {
                        vector4(4384.678, 111.020, 272.80, 60.0),
                    },
                },
                topping = {
                    coords = {
                        vector4(4385.913, 112.722, 272.807, 60.0),
                    },
                },
                oven = {
                    coords = {
                        vector4(4385.9428710938, 115.34873962402, 271.80334472656, 64.214080810547),
                    },
                    slots = 2,
                    model = "3fe_seluxe_over",
                    bakeDurationSec = 30,
                    slotOffsets = {
                        { x = 0.0, y = 0.0, z = 1.16 },
                        { x = 0.0, y = 0.0, z = 0.93 },
                    },
                },
            },
        },
    },
}
