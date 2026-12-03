--[[ Treatments, healing times and treatment animations ]]
Config = Config or {}

-- target 'zone' | 'body', item consumed (false = none), effects: bleedControl, wound, infection, fracture, burn, bruise, pain; fee added to the bill
-- minigame = played hands-on (Assess.tsx), failure = what a failed attempt costs { consume, pain, spo2, blood }
Config.Treatments = {
    bandage = {
        label = 'Bandage', item = 'bandage', target = 'zone', duration = 3500, anim = 'bandage',
        condition = 'bleeding', effects = { bleedControl = 1, pain = -2 }, prop = 'bandage', fee = 40, selfUse = true,
        heal = { amount = 10, duration = 10 }, -- % of max health over seconds (also: stopBleedingChance, maxBleeding, clearStunChance)
    },
    gauze = {
        label = 'Gauze Packing', item = 'gauze', target = 'zone', duration = 4500, anim = 'bandage',
        condition = 'bleeding', effects = { bleedControl = 2 }, prop = 'bandage', fee = 60,
    },
    pressure_dressing = {
        label = 'Pressure Dressing', item = 'pressure_dressing', target = 'zone', duration = 5500, anim = 'bandage',
        condition = 'bleeding', effects = { bleedControl = 3 }, prop = 'bandage', fee = 90,
    },
    hemostatic_gauze = {
        label = 'Hemostatic Gauze', item = 'hemostatic_gauze', target = 'zone', duration = 6000, anim = 'bandage',
        condition = 'bleeding', effects = { bleedControl = 4 }, prop = 'bandage', fee = 140,
    },
    tourniquet = {
        label = 'Tourniquet', item = 'tourniquet', target = 'zone', duration = 4000, anim = 'bandage',
        zones = { 'larm', 'rarm', 'lleg', 'rleg' },
        condition = 'bleeding', effects = { bleedControl = 4, tourniquet = true, pain = 15 }, prop = 'tourniquet', fee = 120,
    },
    remove_tourniquet = {
        label = 'Remove Tourniquet', item = false, target = 'zone', duration = 3000, anim = 'bandage',
        zones = { 'larm', 'rarm', 'lleg', 'rleg' },
        condition = 'tourniquet', effects = { removeTourniquet = true, pain = -10 },
    },
    clean_wound = {
        label = 'Clean Wound', item = 'antiseptic', target = 'zone', duration = 4000, anim = 'bandage',
        condition = 'wound', effects = { wound = 'clean', infection = 1, infectionMax = 1, pain = 5 }, fee = 30,
    },
    irrigate_wound = {
        label = 'Irrigate Wound', item = 'irrigation_kit', target = 'zone', duration = 5000, anim = 'bandage',
        condition = 'infection', effects = { wound = 'clean', infection = 1, infectionMax = 3 }, fee = 60,
    },
    antibiotic_cream = {
        label = 'Antibiotic Cream', item = 'antibiotic_cream', target = 'zone', duration = 3000, anim = 'ointment',
        condition = 'infection', effects = { infection = 1, infectionMax = 2 }, fee = 45, selfUse = true,
    },
    suture = {
        label = 'Suture Wound', item = 'suture_kit', target = 'zone', duration = 9000, anim = 'suture',
        condition = 'wound', requires = { bleedingControlled = true, minWound = 2 },
        effects = { wound = 'close', pain = 8 }, fee = 150,
    },
    palpate = {
        label = 'Palpate (check for fracture)', item = false, target = 'zone', duration = 3000, anim = 'check',
        zones = { 'neck', 'chest', 'abdomen', 'larm', 'rarm', 'lleg', 'rleg' },
        condition = 'any', effects = { palpate = true, pain = 3 },
    },
    splint = {
        label = 'Splint', item = 'splint', target = 'zone', duration = 7000, anim = 'splint',
        zones = { 'larm', 'rarm', 'lleg', 'rleg' },
        condition = 'fracture', effects = { fracture = 'splint', pain = -15 }, prop = 'splint', fee = 120,
        minigame = 'splint', failure = { pain = 15 },
    },
    cervical_collar = {
        label = 'Cervical Collar', item = 'cervical_collar', target = 'zone', duration = 5000, anim = 'check',
        zones = { 'neck' },
        condition = 'fracture', effects = { fracture = 'collar', pain = -10 }, prop = 'collar', fee = 120,
    },
    cast = {
        label = 'Apply Cast', item = 'cast_kit', target = 'zone', duration = 12000, anim = 'splint',
        zones = { 'larm', 'rarm', 'lleg', 'rleg' },
        condition = 'fracture', requires = { known = 'fracture', location = 'hospital', grade = 'cast' },
        effects = { fracture = 'cast', pain = -20 }, prop = 'cast', fee = 400,
    },
    remove_cast = {
        label = 'Remove Cast', item = false, target = 'zone', duration = 6000, anim = 'splint',
        zones = { 'larm', 'rarm', 'lleg', 'rleg' },
        condition = 'cast', requires = { location = 'hospital' }, effects = { removeCast = true },
    },
    burn_dressing = {
        label = 'Burn Dressing', item = 'burn_dressing', target = 'zone', duration = 5000, anim = 'bandage',
        condition = 'burn', effects = { burn = 'dress', pain = -12 }, prop = 'bandage', fee = 90,
    },
    ice_pack = {
        label = 'Ice Pack', item = 'ice_pack', target = 'zone', duration = 3000, anim = 'ointment',
        condition = 'bruise', effects = { bruise = 1, pain = -8 }, fee = 15, selfUse = true,
    },
    -- life-threatening trauma (Config.Trauma)
    chest_seal = {
        label = 'Chest Seal', item = 'chest_seal', target = 'zone', duration = 4000, anim = 'bandage',
        zones = { 'chest' }, condition = 'chest_wound', effects = { seal = true, bleedControl = 2 }, prop = 'bandage', fee = 80,
    },
    needle_decompression = {
        label = 'Needle Decompression', item = 'decompression_needle', target = 'zone', duration = 5000, anim = 'inject',
        zones = { 'chest' }, condition = 'tension', requires = { grade = 'decompression' }, effects = { decompress = true, pain = 5 }, fee = 250,
    },
    chest_drain = {
        label = 'Chest Drain', item = false, target = 'zone', duration = 12000, anim = 'suture',
        zones = { 'chest' }, condition = 'pneumo', requires = { location = 'hospital', grade = 'chestProcedures' }, effects = { drain = true, pain = 10 }, fee = 600,
        minigame = 'chestdrain', failure = { blood = 200, pain = 20 },
    },
    pericardiocentesis = {
        label = 'Pericardiocentesis', item = false, target = 'zone', duration = 10000, anim = 'inject',
        zones = { 'chest' }, condition = 'tamponade', requires = { location = 'hospital', grade = 'chestProcedures' }, effects = { pericardio = true, pain = 5 }, fee = 800,
        minigame = 'pericardio', failure = { blood = 150, pain = 15 },
    },
    pelvic_binder = {
        label = 'Pelvic Binder', item = 'pelvic_binder', target = 'zone', duration = 6000, anim = 'splint',
        zones = { 'abdomen' }, condition = 'fracture', effects = { fracture = 'binder', pain = -12 }, fee = 150,
        minigame = 'binder', failure = { pain = 20 },
    },
    suction_airway = {
        label = 'Suction Airway', item = 'airway_kit', target = 'zone', duration = 5000, anim = 'check',
        zones = { 'neck' }, condition = 'airway_fluid', effects = { airway = 'suction' }, fee = 60,
    },
    skin_graft = {
        label = 'Excision & Skin Graft', item = false, target = 'zone', duration = 15000, anim = 'suture',
        condition = 'burn_deep', requires = { location = 'hospital', grade = 'surgery', unconscious = true }, effects = { graft = true, pain = 10 }, fee = 1500,
        minigame = 'graft', failure = { blood = 250, pain = 10 },
    },
    intubate = {
        label = 'Intubate', item = 'intubation_kit', target = 'zone', duration = 9000, anim = 'check',
        zones = { 'neck' }, condition = 'airway', requires = { unconscious = true, grade = 'advancedAirway' }, effects = { airway = 'tube' }, fee = 350,
        minigame = 'intubation', failure = { consume = true, spo2 = 15 },
    },
}

-- procedure minigames (suturing, IV access, and at the surgery table bullet extraction, fracture fixation, bleed repair).
-- Config.UI.minigames = false turns them into the plain progress bar and the old one-step surgery
Config.Procedures = {
    maxMistakes = 5,           -- this many mistakes and the procedure fails
    bloodPerMistake = 60,      -- ml lost for every mistake in a procedure that still worked
    failBloodLoss = 500,       -- ml lost when a procedure fails
    failPain = 30,
    ivLineMinutes = 30,        -- an IV line placed with the IV access minigame stays in this long; IV medicines and blood need one
    ivPrep = true,             -- IV access minigame starts with the tourniquet and alcohol swab steps (false = straight to the vein)
    fieldMistakes = 3,         -- mistakes allowed in a procedure minigame before it fails (field and hospital)
    io = { item = 'io_needle', fee = 180 }, -- a downed patient gets an IO line (drill into the shin) instead of an IV when the medic carries the needle; false = always IV
    fixationZones = { 'larm', 'rarm', 'lleg', 'rleg', 'abdomen' }, -- confirmed fractures here are plated at the surgery table
}

Config.Healing = {
    infection = true,            -- false = dirty wounds never get infected (no sepsis either)
    infectionDelay = 600,        -- seconds a dirty open wound takes to become infected
    infectionProgress = 900,     -- seconds between infection levels when untreated
    sepsisDisease = 'sepsis',    -- disease applied at infection level 3
    reopenChance = 4,            -- % per vitals tick a bandaged, unstitched bleeding wound reopens while sprinting / jumping / fighting (0 = never)
    reopenPain = 5,              -- pain added when a wound reopens
    tourniquetSafeTime = 900,    -- seconds before a tourniquet starts causing pain & tissue damage
    tourniquetDamageInterval = 300, -- after the safe time, the limb's tissue damage (ischemic wound) worsens by one level this often (max 3)
    bruiseHeal = 300,            -- seconds per bruise level
    bandagedWoundHeal = 900,     -- seconds for a cleaned & controlled minor wound to heal
    suturedWoundHeal = 600,      -- seconds for a sutured wound to heal
    burnHeal = 1200,             -- seconds per burn level once dressed
    splintHeal = false,          -- seconds a splint needs to heal a fracture (false = splints never heal fractures, casts do)
    castHeal = 1800,             -- seconds a cast needs to heal a fracture
    collarHeal = 1800,           -- seconds a cervical collar needs to heal a neck fracture (false = never)
    restHeal = 2400,             -- seconds a CONFIRMED head / chest fracture (cannot be immobilised) needs to heal on its own (false = never)
    concussionHeal = 900,
    painDecay = 1,               -- pain points removed per tick when stable
}

Config.Animations = {
    bandage     = { dict = 'amb@prop_human_parking_meter@male@base', clip = 'base', flag = 49 }, -- hands forward, working on the patient in front
    ointment    = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', clip = 'machinic_loop_mechandplayer', flag = 49 },
    suture      = { dict = 'mini@repair', clip = 'fixing_a_ped', flag = 1 },
    splint      = { dict = 'mini@repair', clip = 'fixing_a_ped', flag = 1 },
    check       = { dict = 'amb@medic@standing@tendtodead@idle_a', clip = 'idle_a', flag = 1 },
    stethoscope = { dict = 'amb@medic@standing@tendtodead@idle_a', clip = 'idle_b', flag = 1 },
    inject      = { dict = 'amb@prop_human_parking_meter@male@base', clip = 'base', flag = 49, prop = { model = 'prop_syringe_01', bone = 57005, pos = { 0.11, 0.02, -0.02 }, rot = { 90.0, 0.0, 0.0 } } },
    iv          = { dict = 'amb@medic@standing@tendtodead@idle_a', clip = 'idle_c', flag = 1 },
    pill        = { dict = 'mp_suicide', clip = 'pill', flag = 49 },
    drink       = { dict = 'mp_player_intdrink', clip = 'loop_bottle', flag = 49, prop = { model = 'prop_ld_flow_bottle', bone = 18905, pos = { 0.12, 0.008, 0.03 }, rot = { 240.0, -60.0, 0.0 } } },
    give        = { dict = 'mp_common', clip = 'givetake1_a', flag = 49 }, -- handing something over (a medic giving tablets / a drink)
    cpr         = { dict = 'mini@cpr@char_a@cpr_str', clip = 'cpr_pumpchest', flag = 1 },
    cprVictim   = { dict = 'mini@cpr@char_b@cpr_str', clip = 'cpr_pumpchest', flag = 1 },
    kneel       = { dict = 'amb@medic@standing@kneel@base', clip = 'base', flag = 1 },
    tablet      = { dict = 'amb@code_human_in_bus_passenger_idles@female@tablet@base', clip = 'base', flag = 49, prop = { models = { 'kartik_medtablet', 'prop_cs_tablet' }, bone = 60309, pos = { 0.03, 0.002, -0.0 }, rot = { 10.0, 160.0, 0.0 } } },
    labWork     = { dict = 'anim@heists@prison_heiststation@cop_reactions', clip = 'cop_b_idle', flag = 1 }, -- hospital test stations: standing at the console, typing
    bloodDraw   = { dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', clip = 'machinic_loop_mechandplayer', flag = 49, prop = { model = 'prop_syringe_01', bone = 6286, pos = { 0.04, 0.04, 0.0 }, rot = { 125.0, 0.0, 0.0 } } },
    bedside     = { dict = 'mini@repair', clip = 'fixing_a_player', flag = 1 }, -- standing, bent over the bed with the hands at mattress height
    bedsideInject = { dict = 'mini@repair', clip = 'fixing_a_player', flag = 1, prop = { model = 'prop_syringe_01', bone = 57005, pos = { 0.11, 0.02, -0.02 }, rot = { 90.0, 0.0, 0.0 } } },
    kneelTreat  = { dict = 'amb@medic@standing@tendtodead@base', clip = 'base', flag = 1 }, -- kneeling, both hands on a patient on the ground
    kneelInject = { dict = 'amb@medic@standing@tendtodead@base', clip = 'base', flag = 1, prop = { model = 'prop_syringe_01', bone = 57005, pos = { 0.11, 0.02, -0.02 }, rot = { 90.0, 0.0, 0.0 } } },
    standTreat  = { dict = 'amb@prop_human_parking_meter@male@base', clip = 'base', flag = 49 }, -- a standing patient: hands forward instead of kneeling
}

-- a medic giving someone a medication: 'pill' / 'drink' are the patient's own (taking it), the medic hands it over instead.
-- A patient who is down or lying on a bed gets the tending animation ('check') rather than a hand-over
Config.GiveAnimations = { pill = 'give', drink = 'give' }

-- the same treatment looks different by where the patient is (AJ.PatientPosture): these swap the animation
-- lying on a bed / table / stretcher: bent over the bed
Config.BedsideAnimations = {
    suture = 'bedside', splint = 'bedside', check = 'bedside', stethoscope = 'bedside', iv = 'bedside', kneel = 'bedside',
    bandage = 'bedside', ointment = 'bedside', inject = 'bedsideInject',
}
-- down on the ground: kneeling beside them
Config.GroundAnimations = { bandage = 'kneelTreat', ointment = 'kneelTreat', inject = 'kneelInject' }
-- standing up: hands forward, no kneeling or bending over
Config.StandingAnimations = {
    suture = 'standTreat', splint = 'standTreat', check = 'standTreat', stethoscope = 'standTreat', iv = 'standTreat', kneel = 'standTreat',
}
