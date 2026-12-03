Config = Config or {}

Config.K9 = {
    enabled    = true, -- set false to disable the entire K9 system
    item       = 'k9_whistle',
    command    = 'k9',
    kennelProp = 'prop_doghouse_01',
    kennels = {
        { coords = vec3(457.6, -1002.75, 29.45), size = vec3(2.2, 2.95, 2.5), rotation = 0.0 },
    },

    suspiciousItems = {
        'cocaine', 'meth', 'weed_brick', 'heroin',
        'weapon_pistol', 'weapon_smg', 'weapon_assaultrifle',
    },

    emotes = {
        { label = 'Bark',  dict = 'creatures@rottweiler@amb@world_dog_barking@idle_a', anim = 'idle_a',          duration = 3000 },
        { label = 'Beg',   dict = 'creatures@retriever@amb@world_dog_barking@idle_a', anim = 'idle_b',          duration = 3000 },
        { label = 'Beg 2', dict = 'creatures@rottweiler@tricks@',                     anim = 'beg_loop',        duration = -1   },
        { label = 'Paw',   dict = 'creatures@rottweiler@tricks@',                     anim = 'paw_right_loop',  duration = -1   },
        { label = 'Lay',   dict = 'creatures@rottweiler@amb@sleep_in_kennel@',        anim = 'sleep_in_kennel', duration = -1   },
        { label = 'Sit',   dict = 'creatures@rottweiler@amb@world_dog_sitting@base',  anim = 'base',            duration = -1   },
    },

    breeds = {
        shepherd = {
            name = 'shepherd',
            label = 'German Shepherd',
            description = 'Weapons Specialist\nHP: 600 | Damage: High | Search: Normal\nDetects: Firearms',
            model = `a_c_shepherd`,
            health = 600,
            damage = 40,
            searchSpeed = 4000,
            detectChance = 80,
            specialtyItems = {
                'weapon_pistol', 'weapon_smg', 'weapon_assaultrifle',
            },
        },
        retriever = {
            name = 'retriever',
            label = 'Golden Retriever',
            description = 'Narcotics Specialist\nHP: 300 | Damage: Low | Search: Very Fast\nDetects: Drugs',
            model = `a_c_retriever`,
            health = 300,
            damage = 15,
            searchSpeed = 2000,
            detectChance = 100,
            specialtyItems = {
                'cocaine', 'meth', 'weed_brick', 'heroin',
            },
        },
        rottweiler = {
            name = 'rottweiler',
            label = 'Rottweiler',
            description = 'Guardian/Balanced\nHP: 500 | Damage: Medium | Search: Normal\nDetects: All contraband',
            model = `a_c_rottweiler`,
            health = 500,
            damage = 30,
            searchSpeed = 3000,
            detectChance = 90,
        },
        husky = {
            name = 'husky',
            label = 'Siberian Husky',
            description = 'Tracker\nHP: 450 | Damage: Medium | Search: Fast\nDetects: All contraband',
            model = `a_c_husky`,
            health = 450,
            damage = 25,
            searchSpeed = 2500,
            detectChance = 85,
        },
    },

    ChooseCoat = true,

    Leash = {
        Enabled = true,
        Length = 2.2,
        HandBone = 18905,
        DogBone = 31086,
    },

    MarkSpot = true,
    SearchRange = 6.0,
}
