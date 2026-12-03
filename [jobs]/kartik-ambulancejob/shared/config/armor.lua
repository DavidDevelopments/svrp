Config = Config or {}

Config.Armor = {
    enabled = true,
    wearTime = 4000,
    removeTime = 3000,
    plateTime = 2500,
    plateItem = 'armor_plate',
    plateArmor = 25,
    brokenNotify = true,
    tiers = {
        light = {
            item = 'armor_light', label = 'Light Vest', armor = 40, plates = 0, sprint = 1.0,
            clothing = { male = { component = 9, drawable = 1, texture = 0 }, female = { component = 9, drawable = 1, texture = 0 } },
        },
        medium = {
            item = 'armor_medium', label = 'Medium Vest', armor = 60, plates = 1, sprint = 0.95,
            clothing = { male = { component = 9, drawable = 10, texture = 0 }, female = { component = 9, drawable = 10, texture = 0 } },
        },
        heavy = {
            item = 'armor_heavy', label = 'Heavy Vest', armor = 75, plates = 2, sprint = 0.85,
            clothing = { male = { component = 9, drawable = 16, texture = 0 }, female = { component = 9, drawable = 16, texture = 0 } },
        },
    },
    ifak = {
        enabled = true,
        item = 'ifak',
        openTime = 2500,
        contents = {
            { item = 'bandage', count = 2 },
            { item = 'tourniquet', count = 1 },
            { item = 'hemostatic_gauze', count = 1 },
            { item = 'chest_seal', count = 1 },
            { item = 'ibuprofen', count = 2 },
        },
    },
}
