--[[ Injury impairments: how broken bones, wounds, pain and head injuries affect shooting, driving, movement and carrying ]]
Config = Config or {}

Config.Impairments = {
    enabled = true,
    splintFactor = 0.6,          -- share of a fracture's effect left with a splint (0 - 1)
    castFactor = 0.35,           -- share left with a cast
    painkillerFactor = 0.5,      -- share of pain effects left while a painkiller is active
    woundFrom = 2,               -- untreated arm wound / bleeding level that counts as a badly wounded arm

    shooting = {
        enabled = true,
        armSway = 1.0,           -- aim sway with a broken arm, 1.0 = the crosshair wanders ~3° (open fracture = full, closed = 80%)
        woundSway = 0.4,         -- aim sway with a badly wounded arm
        recoil = 1.2,            -- extra upward kick per shot with a broken arm (degrees)
        painFrom = 60,           -- pain level where aiming starts to shake
        painSway = 0.5,          -- aim sway at 100 pain
        noAimBothArms = true,    -- both arms broken (casts count): no aiming down sights
        twoHanded = 'penalty',   -- broken arm + two-handed weapon: 'penalty' (allowed but it costs you) | 'block' | 'off'
        twoHandedGroups = { 'GROUP_SMG', 'GROUP_RIFLE', 'GROUP_MG', 'GROUP_SHOTGUN', 'GROUP_SNIPER', 'GROUP_HEAVY' },
        twoHandedPenalty = {
            sway = 2.5,          -- aim sway multiplier
            recoil = 2.0,        -- recoil multiplier
            painPerShot = 2,     -- pain added per shot
            worsenChance = 10,   -- % per burst: a closed fracture turns open (bleeds) or a cast / splint cracks (healing restarts)
        },
        reloadDelay = 1500,      -- ms extra before firing again after a reload with a broken or wounded arm (0 = off)
    },

    driving = {
        enabled = true,
        legs = { 'rleg' },       -- legs used for driving (add 'lleg' for manual-gearbox realism)
        steerDrift = 0.25,       -- how far the car wanders with a broken arm (0 - 1 steering)
        minSpeed = 5.0,          -- m/s before steering drift starts
        legPowerLoss = 0.45,     -- engine power lost with a broken driving leg (0 - 1)
        blockWithLegCast = false, -- a cast on a driving leg stops the player from driving at all
        blockBikes = true,       -- a broken leg (either side) or crutch / wheelchair needs: no riding motorbikes or bicycles
        blackout = true,         -- concussion or low blood: short blackouts at speed
        blackoutSpeed = 15.0,    -- m/s
        blackoutChance = 20,     -- % per check
        blackoutInterval = 20,   -- seconds between checks
        blackoutMs = 900,
        lowBloodBelow = 0.65,    -- blood share that counts as low
    },

    movement = {
        enabled = true,
        noJumpLegFracture = true, -- a broken leg (casts count) stops jumping, climbing and vaulting
        swimSlow = 0.35,         -- swim speed lost with a broken leg or arm (0 - 1)
        fallDamage = 15,         -- extra health lost when landing from a fall with a broken leg (0 = off)
        chestStaminaDrain = 15,  -- extra stamina (of 100) lost per second while sprinting with broken ribs or a chest wound
        painSlow = 0.25,         -- walking speed lost at 100 pain, starts from 20 pain (0 - 1)
        painStumbleFrom = 80,    -- pain level where running can make the player stumble (0 = off)
        painStumbleChance = 8,   -- % per 5 s of running
    },

    melee = {
        enabled = true,
        armDamage = 0.5,         -- punch damage left with a broken arm (0 - 1)
        punchPain = 8,           -- pain added when punching with a broken arm (0 = off)
    },

    -- action speed for other scripts (exports getActionSpeed): duration x (1 + arm * arm + pain * pain)
    actions = { arm = 0.6, pain = 0.3 },

    -- how many broken arms (casts and splints count) stop each action, 0 = never
    carrying = {
        enabled = true,
        carry = 1,
        cpr = 1,
        drag = 2,
        stretcher = 2,
    },
}
