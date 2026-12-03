--[[ Physiotherapy: a hospital NPC (creator point "Physiotherapy") whose rehab session ends mobility orders early ]]
Config = Config or {}

Config.Physio = {
    enabled = true,
    price = 750,
    account = 'bank',
    toSociety = true,        -- payment goes to the hospital's society
    insurance = true,        -- insurance plans discount it at their "bills" rate
    cooldown = 600,          -- seconds before another session after a failed one

    -- what a passed session leaves each order at: 'fit' = lifted, 'rest' / 'crutch' = stepped down, 'off' = physio can't help
    orders = { rest = 'fit', crutch = 'fit', wheelchair = 'crutch' },

    requirements = {
        served = 25,         -- % of the order (or cast time for broken legs) that must have run first
        legs = 'cast',       -- broken legs must be: 'cast' (a passed session heals them) | 'healed' (no leg fracture left)
        noBleeding = true,   -- open wounds have to be treated first
    },

    -- exercises the patient does during the session, moving to the next one on every good rep
    animations = {
        { dict = 'mini@triathlon', clip = 'idle_e', flag = 1 },
        { dict = 'amb@world_human_jog_standing@male@idle_a', clip = 'idle_a', flag = 1 },
        { dict = 'mini@triathlon', clip = 'idle_f', flag = 1 },
        { dict = 'mini@triathlon', clip = 'idle_d', flag = 1 },
    },

    difficulty = 'normal',   -- preset below used for the minigame
    -- reps = good reps needed, misses = allowed misses, speed = swing % per second, zone = target width %, time = seconds
    difficulties = {
        easy   = { reps = 5, misses = 3, speed = 60,  zone = 24, time = 45 },
        normal = { reps = 6, misses = 2, speed = 80,  zone = 17, time = 40 },
        hard   = { reps = 8, misses = 1, speed = 105, zone = 12, time = 35 },
    },
}
