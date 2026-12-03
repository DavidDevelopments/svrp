--[[ Vitals simulation, injury effects, temperature & environment ]]
Config = Config or {}

--[[ Blood alcohol. Other resources add to it with the export or the event:
       exports['kartik-ambulancejob']:AddBac(source, 0.02)
       TriggerEvent('kartik-ambulancejob:server:drink', source, 0.02)
     A blood test always shows the value; police read it with the breathalyzer item. ]]
Config.Alcohol = {
    enabled = true,
    decayPerHour = 0.015,       -- how fast the body clears it
    legalLimit = 0.08,          -- the breath test says over or under this
    breathItem = 'breathalyzer',
    drinkItems = {              -- our own usable items; other drink scripts use the export above
        beer = 0.02, wine = 0.035, whiskey = 0.055,
    },
    -- the highest level reached applies
    stages = {
        { at = 0.05, symptoms = { 'dizziness' } },
        { at = 0.12, symptoms = { 'dizziness', 'blurred_vision' }, vitals = { hr = 8 } },
        { at = 0.20, symptoms = { 'confusion', 'nausea' }, vitals = { hr = 14, sys = -6 } },
        { at = 0.30, symptoms = { 'confusion', 'passing_out', 'nausea' }, vitals = { hr = 20, rr = -4, spo2 = -6, temp = -0.8 } },
    },
    poisoning = 0.40,           -- above this the patient collapses and needs a medic (false = never)
}

Config.Vitals = {
    tick = 2,               -- server simulation tick (seconds)
    bloodMax = 5000,        -- ml
    bloodRegen = 3,         -- ml per tick when not bleeding & alive
    downBlood = 2600,       -- alive players below this collapse into last stand
    deathBlood = 1500,      -- downed players below this die
    bleedRates = { 4, 12, 28, 60 }, -- ml lost per tick for bleeding severity 1..4
    healthDrain = { 0, 1, 2, 4 },   -- client health lost per tick for bleeding severity 1..4 (screen feedback)
    readingLifetime = 120,  -- seconds a manual reading (stethoscope, bp cuff...) stays visible
    normal = { hr = 76, sys = 120, dia = 80, spo2 = 98, rr = 16, temp = 36.8, glucose = 95 },
    critical = { hrLow = 40, hrHigh = 150, sysLow = 80, spo2Low = 88, tempHigh = 40.0 }, -- code blue thresholds
}

Config.Effects = {
    limp = { enabled = true, clipset = 'move_m@injured', femaleClipset = 'move_f@injured' },
    gtaHealthRegen = true,          -- GTA's own slow health regeneration (false = health only comes back from treatment / heal items)
    noSprintWithLegFracture = true,
    legFractureRagdollChance = 10,  -- % chance per 5s of sprinting with an untreated leg fracture to fall
    -- screen effect strength: 0 = off, 1 = default, up to 2 (true / false also work)
    concussionBlur = 1.0,           -- blur with a head injury
    painPulse = 1.0,                -- red screen pulse at high pain
    lowBloodBlackout = 1.0,         -- screen loses colour at low blood volume
    opioidSway = 1.0,               -- camera sway on opioids
    bleedingDrips = true,           -- blood decals while bleeding
    showStatusHud = true,           -- small status icons (bleeding, fracture, pain) bottom-right
    showStatusHudBody = true,       -- small body map next to the status icons, coloured by injured body part

    -- Taser: player falls, screen flashes and shakes, controls are locked for a few seconds
    taser = { enabled = true, duration = 6, ragdoll = true, screenEffect = 'Dont_tazeme_bro', shake = 0.6 },

    damageFx = {
        enabled = true,
        explosion = { enabled = true, shake = 0.6, tinnitus = true },
        crash = { enabled = true, shake = 0.35 },
        impact = { enabled = true, minDamage = 20 },
        burn = true,
        gas = {
            enabled = true,
            weapons = { 'WEAPON_BZGAS', 'WEAPON_SMOKEGRENADE' },
            radius = 6.0,
            recovery = 0.05,
            masks = { [1] = { 38, 46, 129, 130, 175 } },
        },
        drowning = { enabled = true, startAt = 6.0 },
    },
}

Config.Environment = {
    enabled = true,
    interval = 10,                -- seconds between checks
    weather = {                   -- base ambient temperature in °C
        EXTRASUNNY = 32, CLEAR = 26, NEUTRAL = 24, SMOG = 25, FOGGY = 15, OVERCAST = 18, CLOUDS = 21,
        CLEARING = 17, RAIN = 14, THUNDER = 12, SNOW = -3, BLIZZARD = -10, SNOWLIGHT = 0, XMAS = -4, HALLOWEEN = 12,
    },
    nightOffset = -7,             -- applied between 22:00 and 06:00
    altitudeOffsetPer100m = -0.65,
    waterTemperature = 11,        -- swimming
    interiorTemperature = 21,     -- inside any interior
    vehicleTemperature = 20,      -- inside a closed vehicle
    wetMultiplier = 1.8,          -- wet clothes (after swimming) make cold exposure faster
    coldBelow = 6,                -- ambient °C where cold exposure starts
    hotAbove = 36,
    bodyCooling = 0.08,           -- body °C lost per check at the cold threshold (more when colder)
    hypothermiaAt = 35.0,         -- body temperature that gives the hypothermia disease
    heatDehydrationChance = 4,    -- % per check above hotAbove to become dehydrated
    warmClothing = { [11] = { 43, 50, 69, 70, 72, 76, 77 } }, -- component drawables that protect from cold (jackets)
}
