Config.Grapple = {
    enabled      = true,
    item         = 'grapple_gun',
    AllowCivilians = false,

    aimDistance  = 80.0,
    minDistance  = 3.0,
    cooldownMs   = 6000,

    markerOk     = { 80, 220, 120, 180 },
    markerBad    = { 220, 80, 80, 180 },

    gun = {
        model  = 'kpj_grapple_gun',
        bone   = 28422,
        offset = vector3(0.0, 0.0, 0.0),
        rot    = vector3(0.0, 0.0, 0.0),
        muzzle = vector3(0.345, 0.088, 0.0),
    },

    hook = {
        model       = 'kpj_grapple_hook',
        speed       = 160.0,
        minFlightMs = 250,
        maxFlightMs = 500,
        arc         = 0.06,
        maxArc      = 1.5,
        lodgeOffset = 0.05,
    },

    line = {
        model     = 'kpj_grapple_line',
        segment   = 1.25,
        flightSag = 0.03,
    },

    aimPitch = { low = -90.0, high = 90.0 },

    anims = {
        lowReady = { dict = 'move_weapon@pistol@copa', clip = 'idle' },
        aimLow = { dict = 'combat@aim_variations@arrest', clip = 'cop_med_arrest_01', hold = 0.45 },
        aimMed = { dict = 'combat@aim_variations@arrest', clip = 'cop_med_arrest_01', hold = 0.45 },
        aimHigh = { dict = 'combat@aim_variations@arrest', clip = 'cop_med_arrest_01', hold = 0.45 },
        ascend   = { dict = 'missrappel', clip = 'rope_idle' },
        descend  = { dict = 'missrappel', clip = 'rope_slide' },
        topOut   = { dict = 'move_fall', clip = 'clamber_land_stand' },
        land     = { dict = 'missrappel', clip = 'land' },
    },

    pull = {
        maxSpeed     = 12.0,
        accel        = 16.0,
        decel        = 12.0,
        minSpeed     = 1.5,
        topRise      = 0.4,
        hangOffset   = 0.45,
        edgeDrop     = 1.1,
        ledgeProbe   = 0.6,
        ledgeRise    = 2.2,
        downDrop     = 1.5,
        abortControl = 194,
        anchorModel  = 'prop_golf_ball',
    },

    sounds = {
        fire   = { name = 'Activate_Trap', dict = 'DLC_AW_Trap_Controller_Sounds' },
        impact = { name = 'Rappel_Stop',   dict = 'GTAO_Rappel_Sounds' },
        winch  = { name = 'Rappel_Loop',   dict = 'GTAO_Rappel_Sounds' },
        land   = { name = 'Rappel_Land',   dict = 'GTAO_Rappel_Sounds' },
    },

    impactFx = { asset = 'core', name = 'bang_concrete', scale = 1.0 },
}

-- Wall rappel. Stand near an edge, trigger via radial, native task descends.
Config.Rappel = {
    enabled    = true,
    minDrop    = 4.0,                          -- minimum wall height to allow
    maxDrop    = 80.0,                         -- max wall height we'll rappel
    maxProbe   = 3.0,                          -- how far forward to scan for the edge
    cooldownMs = 6000,
    clipset    = 'clipset@anim_heist@hs3f@ig1_rappel@male',
}

-- Vehicle-mounted grappler. Mirrors the structure of the standard LSPDFR-style
-- grappler resource: per-vehicle bumper mount, forward capsule raycast to find
-- the suspect, tether to a rear wheel bone, tyre burst + forced handbrake +
-- capped max speed bring the suspect to a controlled stop.
Config.VehicleGrapple = {
    enabled        = true,

    -- Props from stream/. We only have two, so the stowed/armed states share
    -- `propIdle` and the fired state uses `propDeployed`.
    propIdle       = 'grapplernoropes',
    propDeployed   = 'grapplerropes',

    -- Per-vehicle mount config. Add your patrol vehicle models here so the
    -- prop lines up exactly with the front bumper. Key = vehicle model hash
    -- (use `model_name` literal). If a vehicle isn't listed we fall back to
    -- the chassis root + a model-bounds offset.
    vehicles = {
        [`police`]   = { boneName = 'bumper_f', offset = vector3(-0.6, 0.15, -0.05), rotation = vector3(0.0, 0.0, 0.0) },
        [`police2`]  = { boneName = 'bumper_f', offset = vector3(-0.6, 0.15, -0.05), rotation = vector3(0.0, 0.0, 0.0) },
        [`police3`]  = { boneName = 'bumper_f', offset = vector3(-0.6, 0.15, -0.05), rotation = vector3(0.0, 0.0, 0.0) },
        [`police4`]  = { boneName = 'bumper_f', offset = vector3(-0.6, 0.15, -0.05), rotation = vector3(0.0, 0.0, 0.0) },
        [`policet`]  = { boneName = 'bumper_f', offset = vector3(-0.6, 0.15, -0.05), rotation = vector3(0.0, 0.0, 0.0) },
        [`sheriff`]  = { boneName = 'bumper_f', offset = vector3(-0.6, 0.15, -0.05), rotation = vector3(0.0, 0.0, 0.0) },
        [`sheriff2`] = { boneName = 'bumper_f', offset = vector3(-0.6, 0.15, -0.05), rotation = vector3(0.0, 0.0, 0.0) },
    },

    -- Only vehicles listed in `vehicles` can mount the grappler. Default true:
    -- the chassis-root fallback looks bad on unknown vehicles, so opt-in by
    -- adding the model above rather than allowing every cop car by default.
    restrictToListed = true,

    -- Extra rotation + offset applied to the *deployed* prop on top of the
    -- per-vehicle base. The model is authored standing vertical with its
    -- pivot at the base, so we tip it -90° on X (top now points forward, base
    -- stays at the bumper), push it forward ~1.1m so the net extends ahead of
    -- the car, and drop Z so the net rests flat on the road.
    deployedExtraRotation = vector3(-90.0, 0.0, 0.0),
    deployedExtraOffset   = vector3(0.0, 0.5, -0.2),

    -- Rear-wheel bone names the tether is allowed to anchor onto.
    wheelBones = { 'wheel_lr', 'wheel_rr' },

    -- Forward capsule raycast (matches reference): cast from the cruiser
    -- nose, length / radius in meters.
    raycastLength  = 12.0,
    raycastRadius  = 2.0,

    -- Tyre is burst when the tether locks. Higher = harder pop / more damage.
    burstTyre      = true,
    burstTyreLevel = 700.0,

    -- Rope tuning (mirrors reference main.rope block).
    rope = {
        defaultLength = 10.0,
        maxLength     = 12.0,
        type          = 2,
    },

    -- After hit: yank the suspect's handbrake briefly, then release but cap
    -- their max speed for a few seconds so they roll to a stop without the
    -- cruiser ploughing into them.
    forceHandbrake = {
        enabled               = true,
        timeToForceHandbrake  = 2,     -- seconds
        maxSpeedAfterHandbrake = 40,   -- mph
    },

    -- Optional sound played on deploy (game-internal frontend sound).
    sound = {
        enabled   = true,
        soundName = 'Activate_Trap',
        soundDict = 'DLC_AW_Trap_Controller_Sounds',
    },

    cooldownMs     = 10000,

    -- Key used to fire the grappler once it's armed via the radial menu.
    -- Bound via RegisterKeyMapping; players can rebind in FiveM settings.
    fireKey        = 'B',
}
