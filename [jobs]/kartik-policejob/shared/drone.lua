Config.Drone = {
    item       = 'police_drone',
    remoteItem = 'drone_remote',
    model      = 'xs_prop_arena_drone_02',
    wreckModel = 'm23_2_prop_m32_drone_brk_01a',
    deadModel  = 'ch_prop_casino_drone_broken01a',

    follow = {
        offset       = vector3(-1.0, -1.0, 1.1),
        lerp         = 0.04,
        maxStep      = 0.35,
        returnStep   = 0.12,
        returnAt     = 3.0,
        bobAmp       = 0.04,
        bobFreq      = 1.5,
        yawLerp      = 0.06,
        headingDelay = 1.8,
    },

    anim = { dict = 'amb@world_human_gardener_plant@male@base', clip = 'base', ms = 3000 },

    stash = { slots = 6, weight = 5000 },

    -- Can a civilian open a landed drone's storage / loot a wreck? False = police-only.
    AllowCivilianLoot = false,

    fpv = {
        maxRange    = 350.0,
        moveSpeed   = 0.10,
        ascendSpeed = 0.10,
        yawSpeed    = 10.0,
        pitchSpeed  = 8.0,
        camZOffset  = -0.16,
        stayOnExit  = true,
    },

    damage = {
        enabled         = true,
        maxHealth       = 600,
        perHit          = 25,
        wreckCleanupMin = 5,
    },

    battery = {
        enabled         = true,
        item            = 'drone_battery',
        emptyItem       = 'drone_battery_empty',
        drainPerSecond  = 0.025,
        lowThreshold    = 10,
        lowWarnEvery    = 180,
        groundedPollSec = 2,
    },

    sound = {
        defaultOn = true,
        flyLoop   = 'Flight_Loop',
        flyRef    = 'DLC_BTL_Drone_Sounds',
        flip      = 'Win',
        flipRef   = 'dlc_vw_casino_lucky_wheel_sounds',
    },

    light = {
        enabled    = true,
        r = 255, g = 245, b = 200,
        distance   = 25.0,
        brightness = 5.0,
        radius     = 40.0,
        falloff    = 5.0,
        angle      = 45.0,
    },
}
