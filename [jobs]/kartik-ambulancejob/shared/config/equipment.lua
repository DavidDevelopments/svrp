--[[ Stretcher, wheelchair, crutch, med bag, body bag, monitor, treatment props ]]
Config = Config or {}

Config.Stretcher = {
    enabled = true,
    item = 'stretcher',         -- item to deploy a stretcher anywhere (false = ambulances only)
    models = { 'kartik_stretcher', 'fernocot', 'strykergurney', 'v_med_emptybed' },
    pushOffset = { 0.0, 1.35, -0.45 },   -- stretcher position relative to the pushing player (z only used when pushOnGround = false)
    pushOnGround = true,                 -- keep the wheels on the ground while pushing (props with the origin on the floor, like kartik_stretcher)
    pushRot = { 0.0, 0.0, 90.0 },
    patientOffset = { 0.0, 0.0, 0.95 },  -- patient position relative to the stretcher (0.95 fits kartik_stretcher's 0.76 m deck)
    patientRot = { 0.0, 0.0, 90.0 },
    pushAnim = { dict = 'missfinale_c2ig_11', clip = 'pushcar_offcliff_m', flag = 49 }, -- leaning push, legs walk freely
    patientAnim = { dict = 'anim@gangops@morgue@table@', clip = 'body_search', flag = 1 },
    maxDistance = 3.0,   -- max distance between the patient and the stretcher when placing them on it
    -- raise / lower / sit up / fold swap to these models (same origin, kartik-ambulancejob-props); patientZ = patient height on the deck
    -- patientX = along the deck, higher moves the patient toward the backrest
    positions = {
        flat   = { model = 'kartik_stretcher',        patientZ = 0.95 },
        low    = { model = 'kartik_stretcher_low',    patientZ = 0.52 },
        sit    = { model = 'kartik_stretcher_sit',    patientZ = 0.95, patientX = 0.18, anim = { dict = 'amb@world_human_picnic@male@base', clip = 'base', flag = 1 } },
        folded = { model = 'kartik_stretcher_folded', patientZ = 0.39 },
    },
    autoBedDistance = 2.0,               -- letting go of a stretcher this close to a free hospital bed moves the patient onto it (false = off)
    cprPositions = { 'low', 'folded' },  -- CPR on a patient on the stretcher, the rescuer rides along while someone pushes
    cprOffset = { 0.0, 0.62, 1.0 },      -- rescuer position from the stretcher origin
    cprRot = { 0.0, 0.0, 180.0 },
}

Config.Wheelchair = {
    enabled = true,
    item = 'wheelchair',
    models = { 'iak_wheelchair', 'prop_wheelchair_01' }, -- first streamed prop model is used, vehicle models are skipped
    seatOffset = { 0.0, 0.05, 0.4 },
    seatRot = { 0.0, 0.0, 180.0 },
    sitAnim = { dict = 'missfinale_c2leadinoutfin_c_int', clip = '_leadin_loop2_lester', flag = 1 },
    sitEnterAnim = false,
    sitExitAnim = false,
    pushAnim = { dict = 'anim@heists@box_carry@', clip = 'idle', flag = 51 },
    pushOffset = { 0.0, 0.85, -0.45 },
    speed = 1.6,        -- self propelled meters per second
    turnSpeed = 90.0,   -- degrees per second
}

Config.Crutch = {
    enabled = true,
    item = 'crutch',
    models = { 'prop_mads_crutch01', 'v_med_crutch01', 'prop_cs_walking_stick' },
    bone = 57005,
    offset = { 0.95, -0.36, -0.2 },
    rot = { -20.0, -87.0, -20.0 },
    clipset = 'move_heist_lester', -- walk style while holding the crutch
}

Config.MobilityAids = {
    -- false = blocked. aim = aim & shoot guns, melee = punches & melee weapons, limp = limping walk, speed = max walk speed 0..1
    -- crawl = can't stand, crawl only (W/S, A/D). stumble = every X seconds of walking, chance % to fall for time ms
    -- orders without the aid in hand (rest / crutch / wheelchair / recovery after a revive), then while using the aid
    effects = {
        recovery        = { sprint = false, jump = false },
        rest            = { sprint = false, jump = false, limp = true },
        crutch          = { sprint = false, jump = false, limp = true, aim = true, melee = false, speed = 0.35, stumble = { every = 5, chance = 30, time = 2000 } },
        wheelchair      = { sprint = false, jump = false, limp = true, aim = false, melee = false, speed = 0.35, crawl = true },
        usingCrutch     = { sprint = false, jump = false, aim = false, melee = false },
        usingWheelchair = { aim = false, melee = false },
    },
    -- aid broken legs need until the fracture heals, even without doctor's orders ('rest' | 'crutch' | 'wheelchair' | false)
    -- a doctor can order something stricter; a crutch is refused while a wheelchair is needed
    legFractures = { one = 'crutch', both = 'wheelchair' },
    reassess = true,            -- medics can change a patient's mobility orders by targeting them (permission "Mobility orders")
    requireHealed = 'off',      -- lowering orders needs leg fractures to be: 'off' | 'cast' (in a cast) | 'healed' (gone)
    assessTime = 3000,          -- ms of the assessment animation
    -- a crutch / wheelchair handed out on discharge or with a leg cast is taken back (item removed, deployed chair removed)
    -- once neither the order nor the broken legs need it any more
    takeBack = true,
}

-- medics can run while moving someone (false = walking only)
Config.Sprint = {
    stretcher = false,      -- pushing a stretcher
    carry = false,          -- carrying someone over the shoulder
    escort = false,         -- escorting / dragging someone
    wheelchair = false,     -- pushing someone in a wheelchair
}

Config.MedBag = {
    enabled = true,
    item = 'medbag',
    models = { 'xm_prop_x17_bag_med_01a' },
    slots = 20,
    weight = 30000,
    useRadius = 5.0,     -- items inside can be used for treatments within this distance
    access = 'ems',      -- who can open / pick up a placed bag: 'ems' (on-duty medics + whoever placed it) | 'anyone'
    placeAnim = { dict = 'pickup_object', clip = 'pickup_low', flag = 0 },
    -- packed into a brand-new bag the first time it is deployed, never again for the same bag
    startingSupplies = {
        enabled = true,
        cooldownMinutes = 720,
        items = {
            { item = 'bandage', amount = 10 },
            { item = 'gauze', amount = 10 },
            { item = 'pressure_dressing', amount = 5 },
            { item = 'hemostatic_gauze', amount = 3 },
            { item = 'tourniquet', amount = 2 },
            { item = 'antiseptic', amount = 3 },
            { item = 'suture_kit', amount = 2 },
            { item = 'splint', amount = 2 },
            { item = 'cervical_collar', amount = 1 },
            { item = 'chest_seal', amount = 2 },
            { item = 'decompression_needle', amount = 1 },
            { item = 'airway_kit', amount = 1 },
            { item = 'io_needle', amount = 1 },
            { item = 'morphine', amount = 3 },
            { item = 'fentanyl', amount = 2 },
            { item = 'epinephrine', amount = 2 },
            { item = 'naloxone', amount = 2 },
            { item = 'saline_bag', amount = 2 },
            { item = 'pulse_oximeter', amount = 1 },
            { item = 'bp_cuff', amount = 1 },
            { item = 'stethoscope', amount = 1 },
        },
    },
}

Config.BodyBag = {
    enabled = true,
    item = 'bodybag',

    -- kartik_bodybag needs kartik-ambulancejob-props, xm_prop_body_bag is the base game fallback
    models = { 'kartik_bodybag', 'xm_prop_body_bag' },
    minDeadTime = 60,          -- seconds the patient must be dead before being bagged
    duration = 10000,
    policeCanUse = true,
    morgueReward = 250,        -- paid to the medic delivering the body to the morgue
    respawnAfter = 120,        -- seconds after bagging before the patient can respawn (0 = right away)
    hideBody = true,          -- hide the player inside the bag (true for live use; false only while testing the bag)
    wipeInventory = nil,       -- nil = same as Config.Death.wipeInventory, true/false to override for body bags
    keepItems = nil,           -- nil = Config.Death.keepItems
    -- per job overrides (coords / hospital / wipe) live in Config.Death.jobRules[job].bodyBag
}

Config.Monitor = {
    enabled = true,
    item = 'patient_monitor',

    -- also the model dropdown for Bedside Monitors in the hospital creator
    models = { 'kartik_patientmonitor', 'kartik_patientmonitor_compact', 'v_med_oscillator4', 'v_med_oscillator3', 'prop_monitor_01a' },
    connectRadius = 4.0,        -- patient must stay within this distance or the leads disconnect
    renderDistance = 8.0,
    pollInterval = 3000,        -- ms between vitals updates on a monitor screen

    -- 'prop' = drawn on the monitor screen | 'floating' = sprite above the prop facing the camera
    screenMode = 'prop',

    -- screen per model: offset from prop origin (x right, y forward, z up), size in metres; tune with /monitoradjust
    screens = {
        -- exact: taken from the model (screen glass faces +Y, 16:10 DUI centred on the glass)
        ['kartik_patientmonitor']         = { offset = { 0.0, 0.100, 1.252 }, width = 0.30, height = 0.1875, pitch = 0.0 },
        ['kartik_patientmonitor_compact'] = { offset = { 0.0, 0.100, 0.172 }, width = 0.30, height = 0.1875, pitch = 0.0 },
        ['v_med_oscillator4'] = { offset = { 0.0, 0.12, 0.25 }, width = 0.30, height = 0.20, pitch = 0.0 },
        ['v_med_oscillator3'] = { offset = { 0.0, 0.10, 0.20 }, width = 0.26, height = 0.17, pitch = 0.0 },
        ['prop_monitor_01a']  = { offset = { 0.0, 0.06, 0.30 }, width = 0.38, height = 0.26, pitch = 5.0 },
        default               = { offset = { 0.0, 0.10, 0.25 }, width = 0.30, height = 0.20, pitch = 0.0 },
    },
    adjustCommand = 'monitoradjust', -- Config.Debug or admins only, false to disable
    screenOffset = { 0.0, 0.0, 0.85 }, -- 'floating' mode: where the screen is drawn relative to the prop
    screenSize = 0.18,
    alarmSound = { name = 'Beep_Red', set = 'DLC_HEIST_HACKING_SNAKE_SOUNDS', range = 12 },
}

Config.TreatmentProps = {
    enabled = true,
    zoneBones = {
        head = 31086, neck = 39317, chest = 24818, abdomen = 11816,
        larm = 61163, rarm = 28252, lleg = 63931, rleg = 36864,
    },
    -- a leg cast takes the shoes off (the cast covers the foot); drawable of component 6 for the freemode peds, false = keep shoes
    barefoot = { male = 34, female = 35 },
    props = {
        -- positions are per body part; tune them live on yourself in /emsadmin -> Tools -> Prop positions (ENTER copies the line)

        bandage = {
            models = { 'kartik_bandage', 'prop_gaffer_arm_bind' },
            zones = {
                -- the forearm bone starts at the elbow: move along X to sit mid-forearm
                larm = { pos = { 0.14, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 } },
                rarm = { pos = { 0.14, 0.0, 0.0 }, rot = { 0.0, 0.0, 180.0 } },
                lleg = { pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 90.0, 0.0 } },
                rleg = { pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 90.0, 0.0 } },
            },
        },
        -- high on the upper arm / thigh; bone = optional bone id that overrides zoneBones for this prop
        tourniquet = {
            models = { 'kartik_tourniquet', 'prop_gaffer_arm_bind' },
            zones = {
                larm = { bone = 45509, pos = { 0.12, 0.0, 0.0 }, rot = { 0.0, 90.0, 0.0 } },
                rarm = { bone = 40269, pos = { 0.12, 0.0, 0.0 }, rot = { 0.0, 90.0, 0.0 } },
                lleg = { bone = 58271, pos = { 0.15, 0.0, 0.0 }, rot = { 0.0, 90.0, 0.0 } },
                rleg = { bone = 51826, pos = { 0.15, 0.0, 0.0 }, rot = { 0.0, 90.0, 0.0 } },
            },
        },
        splint = {
            models = { 'prop_gaffer_leg_bind', 'prop_gaffer_arm_bind' },
            zones = {
                -- limb props run along +X like the forearm / calf bone: centre them along X, no rotation
                larm = { pos = { 0.13, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_armsplint', 'prop_gaffer_arm_bind' } },
                rarm = { pos = { 0.13, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_armsplint', 'prop_gaffer_arm_bind' } },
                lleg = { pos = { 0.22, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_legsplint', 'prop_gaffer_leg_bind' } },
                rleg = { pos = { 0.22, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_legsplint', 'prop_gaffer_leg_bind' } },
            },
        },
        cast = {
            models = { 'prop_gaffer_leg_bind', 'prop_gaffer_arm_bind' },
            zones = {
                larm = { pos = { 0.13, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_armcast', 'prop_gaffer_arm_bind' } },
                rarm = { pos = { 0.13, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_armcast', 'prop_gaffer_arm_bind' } },
                -- long leg cast: thigh, shin and foot pieces each ride their own bone, so the cast bends with the leg.
                -- pos / rot / models on the zone = the short shin cast, used when the pieces are not streamed
                lleg = {
                    pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_legcast', 'prop_gaffer_leg_bind' }, barefoot = true,
                    parts = {
                        { part = 'thigh', bone = 58271, model = 'kartik_legcast_thigh', pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 } },
                        { part = 'shin', bone = 63931, model = 'kartik_legcast_shin', pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 } },
                        { part = 'foot', bone = 14201, model = 'kartik_legcast_foot', pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 } },
                    },
                },
                rleg = {
                    pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 }, models = { 'kartik_legcast', 'prop_gaffer_leg_bind' }, barefoot = true,
                    parts = {
                        { part = 'thigh', bone = 51826, model = 'kartik_legcast_thigh', pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 } },
                        { part = 'shin', bone = 36864, model = 'kartik_legcast_shin', pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 } },
                        { part = 'foot', bone = 52301, model = 'kartik_legcast_foot', pos = { 0.0, 0.0, 0.0 }, rot = { 0.0, 0.0, 0.0 } },
                    },
                },
            },
        },
        collar = {
            models = { 'kartik_neckcollar', 'prop_gaffer_arm_bind' },
            zones = { neck = { pos = { 0.015, -0.005, 0.0 }, rot = { 0.0, 90.0, 0.0 } } },
        },
        oxygen = {
            models = { 'kartik_oxygenmask', 'p_s_scuba_mask_s' },
            zones = { head = { pos = { 0.0, 0.06, 0.0 }, rot = { 0.0, 90.0, 0.0 } } },
        },
        iv = {
            models = { 'prop_cs_pills' },
            zones = { larm = { pos = { 0.12, 0.0, 0.02 }, rot = { 0.0, 0.0, 0.0 } } },
            duration = 300, -- seconds the IV stays visible
        },
    },
}
