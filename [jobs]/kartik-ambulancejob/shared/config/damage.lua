--[[ Damage -> injury: body zones, bones, damage classes, weapons ]]
Config = Config or {}

-- severity: bleeding 0-4, wound 0-3, fracture 0-2 (2 = open), burn 0-3, bruise 0-3, infection 0-3, internal 0-2, concussion 0-2
-- abdomen fractures are pelvic fractures. Pneumothorax, tamponade and airway injuries: Config.Trauma
Config.Zones = {
    head    = { label = 'Head' },
    neck    = { label = 'Neck' },
    chest   = { label = 'Chest' },
    abdomen = { label = 'Abdomen' },
    larm    = { label = 'Left Arm',  limb = true },
    rarm    = { label = 'Right Arm', limb = true },
    lleg    = { label = 'Left Leg',  limb = true },
    rleg    = { label = 'Right Leg', limb = true },
}

-- ped bone id -> zone
Config.Bones = {
    [31086] = 'head', [12844] = 'head', [65068] = 'head', [20178] = 'head', [46240] = 'head', [1356] = 'head', [11174] = 'head', [37193] = 'head',
    [39317] = 'neck', [35731] = 'neck',
    [24818] = 'chest', [24817] = 'chest', [64729] = 'chest', [10706] = 'chest',
    [24816] = 'abdomen', [23553] = 'abdomen', [57597] = 'abdomen', [11816] = 'abdomen', [0] = 'abdomen',
    [45509] = 'larm', [61163] = 'larm', [18905] = 'larm', [26610] = 'larm', [4089] = 'larm', [4090] = 'larm', [4137] = 'larm', [4138] = 'larm', [4153] = 'larm', [4154] = 'larm', [4169] = 'larm', [4170] = 'larm', [4185] = 'larm', [4186] = 'larm', [60309] = 'larm',
    [40269] = 'rarm', [28252] = 'rarm', [57005] = 'rarm', [58866] = 'rarm', [58867] = 'rarm', [58868] = 'rarm', [58869] = 'rarm', [58870] = 'rarm', [58871] = 'rarm', [64016] = 'rarm', [64017] = 'rarm', [64064] = 'rarm', [64065] = 'rarm', [64080] = 'rarm', [64081] = 'rarm', [64096] = 'rarm', [64097] = 'rarm', [64112] = 'rarm', [64113] = 'rarm', [28422] = 'rarm', [6286] = 'rarm',
    [58271] = 'lleg', [63931] = 'lleg', [14201] = 'lleg', [2108] = 'lleg', [65245] = 'lleg', [57717] = 'lleg', [46078] = 'lleg',
    [51826] = 'rleg', [36864] = 'rleg', [52301] = 'rleg', [20781] = 'rleg', [35502] = 'rleg', [24806] = 'rleg', [16335] = 'rleg',
}

Config.DamageSettings = {
    enabled = true,
    minDamage = 4,            -- hits below this health loss are ignored
    armorProtects = true,     -- hits fully absorbed by armour only cause bruising
}

-- chance = %, min / max = severity, heavy = damage that adds +1 severity, fracture.pelvis = % for the pelvis (abdomen; none when unset)
Config.DamageClasses = {
    gunshot = {
        label = 'Gunshot wound',
        bleeding  = { chance = 90, min = 2, max = 3, heavy = 40 },
        wound     = { chance = 100, min = 2, max = 3, type = 'gunshot' },
        fracture  = { chance = 25, limbsOnly = false, open = 40, pelvis = 15 },
        internal  = { chance = 40, zones = { 'chest', 'abdomen' } },
        concussion = { chance = 60, zones = { 'head' } },
        pain = 35,
    },
    blade = {
        label = 'Stab / laceration',
        bleeding = { chance = 85, min = 1, max = 3, heavy = 35 },
        wound    = { chance = 100, min = 1, max = 3, type = 'laceration' },
        internal = { chance = 20, zones = { 'chest', 'abdomen' } },
        pain = 25,
    },
    blunt = {
        label = 'Blunt trauma',
        bruise   = { chance = 100, min = 1, max = 3 },
        fracture = { chance = 18, open = 10, pelvis = 4 },
        concussion = { chance = 45, zones = { 'head' } },
        wound    = { chance = 20, min = 1, max = 1, type = 'abrasion' },
        bleeding = { chance = 15, min = 1, max = 1 },
        pain = 20,
    },
    fist = {
        label = 'Punch',
        bruise = { chance = 70, min = 1, max = 1 },
        concussion = { chance = 8, zones = { 'head' } },
        pain = 6,
    },
    fall = {
        label = 'Fall injury',
        bruise   = { chance = 100, min = 1, max = 2 },
        fracture = { chance = 45, zones = { 'lleg', 'rleg', 'larm', 'rarm' }, open = 15, heavy = 60, pelvis = 20 },
        concussion = { chance = 20, zones = { 'head' } },
        pain = 25,
    },
    vehicle = {
        label = 'Vehicle collision',
        bruise   = { chance = 100, min = 1, max = 3 },
        fracture = { chance = 35, open = 20, pelvis = 30 },
        internal = { chance = 25, zones = { 'chest', 'abdomen' } },
        wound    = { chance = 40, min = 1, max = 2, type = 'laceration' },
        bleeding = { chance = 40, min = 1, max = 2 },
        concussion = { chance = 35, zones = { 'head' } },
        pain = 30,
    },
    burn = {
        label = 'Burn',
        burn = { chance = 100, min = 1, max = 3, heavy = 30 },
        pain = 30,
    },
    explosion = {
        label = 'Blast injury',
        burn     = { chance = 70, min = 1, max = 3 },
        bruise   = { chance = 100, min = 2, max = 3 },
        fracture = { chance = 40, open = 40, pelvis = 25 },
        internal = { chance = 45, zones = { 'chest', 'abdomen' } },
        bleeding = { chance = 60, min = 1, max = 3 },
        wound    = { chance = 60, min = 1, max = 3, type = 'shrapnel' },
        concussion = { chance = 60, zones = { 'head' } },
        pain = 45,
    },
    animal = {
        label = 'Animal attack',
        bleeding = { chance = 90, min = 1, max = 3 },
        wound    = { chance = 100, min = 1, max = 3, type = 'bite' },
        pain = 25,
        infectionRisk = 2, -- infections develop faster
    },
    taser = { label = 'Taser', pain = 15 },
    drowning = { label = 'Drowning', spo2 = -30 },
    smoke = { label = 'Smoke inhalation', spo2 = -18, pain = 5 }, -- from kartik-firefighterjob
    other = { label = 'Unknown trauma', bruise = { chance = 60, min = 1, max = 2 }, pain = 10 },
}

-- Weapon groups -> damage class (unsigned hashes from GetWeapontypeGroup)
Config.WeaponGroups = {
    [2685387236] = 'fist',    -- unarmed
    [3566412244] = 'blunt',   -- melee
    [416676503]  = 'gunshot', -- pistols
    [3337201093] = 'gunshot', -- smg
    [970310034]  = 'gunshot', -- rifles
    [1159398588] = 'gunshot', -- mg
    [860033945]  = 'gunshot', -- shotguns
    [3082541095] = 'gunshot', -- snipers
    [2725924767] = 'explosion', -- heavy
    [1548507267] = 'explosion', -- thrown
    [690389602]  = 'taser',   -- stungun
}

-- Specific weapons override the group
Config.Weapons = {
    WEAPON_KNIFE = 'blade', WEAPON_DAGGER = 'blade', WEAPON_MACHETE = 'blade', WEAPON_SWITCHBLADE = 'blade',
    WEAPON_HATCHET = 'blade', WEAPON_BATTLEAXE = 'blade', WEAPON_STONE_HATCHET = 'blade', WEAPON_BOTTLE = 'blade',
    WEAPON_FALL = 'fall', WEAPON_RUN_OVER_BY_CAR = 'vehicle', WEAPON_RAMMED_BY_CAR = 'vehicle',
    WEAPON_FIRE = 'burn', WEAPON_MOLOTOV = 'burn', WEAPON_FLARE = 'burn', WEAPON_PETROLCAN = 'burn',
    WEAPON_EXPLOSION = 'explosion', WEAPON_GRENADE = 'explosion', WEAPON_STICKYBOMB = 'explosion',
    WEAPON_DROWNING = 'drowning', WEAPON_DROWNING_IN_VEHICLE = 'drowning',
    WEAPON_ANIMAL = 'animal', WEAPON_COUGAR = 'animal', WEAPON_BARBED_WIRE = 'blade',
    WEAPON_STUNGUN = 'taser', WEAPON_STUNGUN_MP = 'taser', WEAPON_ELECTRIC_FENCE = 'burn',
}

-- Arena resources (paintball/deathmatch) and the export that says a player is in a match. client = no args, server = (source)
Config.IgnoreDamageResources = {
    ['pug-paintball'] = { client = 'IsInPaintball', server = 'IsInPaintball' },
    nass_paintball = { client = 'inGame' },
    brutal_paintball = { client = 'isInPaintball' },
    ['0r-paintball-v2'] = { client = 'inGame' },
    ['qs-deathmatch'] = { client = 'IsPlayerInDM' },
    ws_ffa_v2 = { client = 'isInZone' },
}

-- Arenas without an export: players inside any sphere count as in paintball. e.g. { coords = vec3(0.0, 0.0, 0.0), radius = 75.0 }
Config.IgnoreDamageZones = {}

-- Seconds a player can lie dead in an arena before we revive them in place (false = leave it to the arena script)
Config.ArenaAutoRevive = 4
