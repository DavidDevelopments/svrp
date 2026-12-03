--[[ Symptoms, diseases and addictions ]]
Config = Config or {}

-- effect: cough | sneeze | vomit | faint | blur | shake | stamina | health | clutch | drunk | heartbeat | sweat | none, interval = { min, max } seconds
Config.Symptoms = {
    cough          = { label = 'Coughing',        effect = 'cough',     interval = { 35, 80 } },
    sneezing       = { label = 'Sneezing',        effect = 'sneeze',    interval = { 60, 140 } },
    fever          = { label = 'Fever',           effect = 'sweat',     vitals = { temp = 1.9, hr = 12 } },
    high_fever     = { label = 'High fever',      effect = 'blur',      interval = { 60, 120 }, strength = 0.3, duration = 6, vitals = { temp = 3.0, hr = 22 } },
    fatigue        = { label = 'Fatigue',         effect = 'stamina',   value = 0.7 },
    reduced_stamina = { label = 'Reduced stamina', effect = 'stamina',  value = 0.45 },
    blurred_vision = { label = 'Blurred vision',  effect = 'blur',      interval = { 30, 70 }, strength = 0.5, duration = 8 },
    passing_out    = { label = 'Passing out',     effect = 'faint',     interval = { 150, 300 }, chance = 35, duration = 7 },
    health_loss    = { label = 'Getting weaker',  effect = 'health',    interval = { 20, 20 }, amount = 2 },
    nausea         = { label = 'Nausea',          effect = 'vomit',     interval = { 90, 200 } },
    dizziness      = { label = 'Dizziness',       effect = 'shake',     interval = { 30, 70 }, strength = 0.6, duration = 6 },
    shaking        = { label = 'Shaking',         effect = 'shake',     interval = { 20, 45 }, strength = 0.25, duration = 10 },
    wheezing       = { label = 'Difficulty breathing', effect = 'none', vitals = { spo2 = -7, rr = 8, hr = 10 }, signs = { lungs = 'wheezing' } },
    crackles       = { label = 'Chest congestion', effect = 'cough',    interval = { 40, 90 }, vitals = { spo2 = -5, rr = 6 }, signs = { lungs = 'crackles' } },
    chest_pain     = { label = 'Chest pain',      effect = 'clutch',    interval = { 60, 140 }, vitals = { hr = 18 } },
    confusion      = { label = 'Confusion',       effect = 'drunk',     interval = { 60, 120 }, duration = 15 },
    panic          = { label = 'Panic',           effect = 'heartbeat', interval = { 40, 90 }, duration = 10, vitals = { hr = 30, rr = 8 } },
    headache       = { label = 'Headache',        effect = 'blur',      interval = { 90, 180 }, strength = 0.2, duration = 5 },
    low_bp         = { label = 'Low blood pressure', effect = 'none',   vitals = { sys = -25, hr = 20 } },
    low_glucose    = { label = 'Low blood sugar', effect = 'shake',     interval = { 40, 80 }, strength = 0.3, duration = 8, vitals = { glucose = -55 } },
    high_glucose   = { label = 'High blood sugar', effect = 'stamina',  value = 0.7, vitals = { glucose = 180 } },
    pinpoint_pupils = { label = 'Drowsy',         effect = 'drunk',     interval = { 30, 60 }, duration = 12, vitals = { rr = -8, spo2 = -10 }, signs = { pupils = 'pinpoint' } },
    sweating       = { label = 'Sweating',        effect = 'sweat' },
    sleepy         = { label = 'Exhausted & sleepy', effect = 'blur',   interval = { 50, 110 }, strength = 0.35, duration = 7, vitals = { hr = -4 } },
    shivering      = { label = 'Shivering',       effect = 'shake',     interval = { 15, 35 }, strength = 0.35, duration = 8, vitals = { hr = 8, temp = -1.2 } },
    severe_cold    = { label = 'Severe cold',     effect = 'drunk',     interval = { 60, 120 }, duration = 12, vitals = { hr = -18, rr = -4, temp = -3.0, sys = -12 } },
    crushing_chest_pain = { label = 'Crushing chest pain', effect = 'clutch', interval = { 30, 70 }, vitals = { hr = 22, sys = -8 }, signs = { ecg = 'stemi' } },
    pain_left_arm  = { label = 'Pain spreading to the left arm', effect = 'none' },
    cold_sweat     = { label = 'Cold sweat',      effect = 'sweat',     vitals = { temp = -0.3 } },
    face_droop     = { label = 'Drooping face on one side', effect = 'none', signs = { face = 'droop' } },
    slurred_speech = { label = 'Slurred speech',  effect = 'drunk',     interval = { 50, 110 }, duration = 10 },
    one_side_weak  = { label = 'Weakness on one side', effect = 'stamina', value = 0.5 },
    stroke_pupils  = { label = 'Unequal pupils',  effect = 'blur',      interval = { 60, 120 }, strength = 0.3, duration = 6, vitals = { sys = 25 }, signs = { pupils = 'unequal' } },
}

Config.DiseaseSettings = {
    enabled = true,            -- false = whole disease system off (symptoms, sepsis, overdose, hypothermia, illness AI callouts, addictions)
    contagion = true,          -- false = diseases never spread between nearby players
    randomCatch = true,        -- false = players never catch random illnesses (only injuries, overdoses, admins, AI patients)
    addictions = true,         -- false = medications never cause dependence / withdrawal
    tick = 10,                 -- seconds between disease updates
    contagionCheck = 30,       -- seconds between contagion checks
    randomCatchCheck = 900,    -- seconds between random catch rolls
    maxDiseasesPerPlayer = 2,
    protectNewPlayers = 3600,  -- seconds of play time before random diseases can be caught
}

-- suspected after every fieldDiagnosis tool, confirmed by the `confirm` test, cured after `treatment.doses` of meds treating a token
Config.Diseases = {
    common_cold = {
        label = 'Common Cold', tokens = { 'viral', 'respiratory' },
        contagious = { radius = 2.0, chance = 3 },
        randomChance = 1.5, -- % per random roll
        stages = {
            { duration = 900,  symptoms = { 'sneezing' } },
            { duration = 1800, symptoms = { 'sneezing', 'cough' } },
        },
        recoverNaturally = 2400, -- seconds after the last stage (false = needs treatment)
        fieldDiagnosis = { 'thermometer', 'stethoscope' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'respiratory', 'viral' }, doses = 1, recovery = 300 },
    },

    influenza = {
        label = 'Influenza', tokens = { 'viral', 'respiratory' },
        contagious = { radius = 2.5, chance = 4 },
        randomChance = 0.8,
        stages = {
            { duration = 600,  symptoms = { 'sneezing', 'fatigue' } },
            { duration = 1800, symptoms = { 'cough', 'fever', 'fatigue' } },
            { duration = 0,    symptoms = { 'cough', 'high_fever', 'reduced_stamina', 'dizziness' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'thermometer', 'stethoscope' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'viral' }, doses = 2, recovery = 600 },
    },

    pneumonia = {
        label = 'Pneumonia', tokens = { 'bacterial', 'respiratory' },
        stages = {
            { duration = 1200, symptoms = { 'cough', 'fever', 'fatigue' } },
            { duration = 0,    symptoms = { 'crackles', 'high_fever', 'reduced_stamina', 'chest_pain' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'thermometer', 'stethoscope', 'pulse_oximeter' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'bacterial' }, doses = 3, recovery = 900 },
        complicationOf = 'influenza', complicationChance = 10, -- % when influenza reaches its last stage
    },

    food_poisoning = {
        label = 'Food Poisoning', tokens = { 'bacterial', 'gastro' },
        stages = {
            { duration = 600,  symptoms = { 'nausea' } },
            { duration = 1200, symptoms = { 'nausea', 'fatigue', 'fever' } },
        },
        recoverNaturally = 1200,
        fieldDiagnosis = { 'thermometer' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'nausea' }, doses = 1, recovery = 300 },
    },

    dehydration = {
        label = 'Dehydration', tokens = { 'metabolic' },
        stages = {
            { duration = 900, symptoms = { 'fatigue', 'headache' } },
            { duration = 0,   symptoms = { 'dizziness', 'passing_out', 'low_bp' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'bp_cuff', 'pulse_oximeter' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'dehydration' }, doses = 1, recovery = 180 },
    },

    sepsis = {
        label = 'Sepsis', tokens = { 'bacterial', 'systemic' },
        stages = {
            { duration = 900, symptoms = { 'high_fever', 'sweating', 'fatigue' } },
            { duration = 0,   symptoms = { 'high_fever', 'low_bp', 'confusion', 'health_loss' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'thermometer', 'bp_cuff', 'pulse_oximeter' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'bacterial' }, doses = 3, recovery = 1200 },
    },

    anaphylaxis = {
        label = 'Allergic Reaction (Anaphylaxis)', tokens = { 'allergy', 'acute' },
        stages = {
            { duration = 240, symptoms = { 'wheezing', 'panic' } },
            { duration = 0,   symptoms = { 'wheezing', 'low_bp', 'passing_out' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'stethoscope', 'pulse_oximeter' },
        confirm = false, -- field diagnosis is enough
        treatment = { tokens = { 'anaphylaxis', 'allergy' }, doses = 1, recovery = 120 },
    },

    hypoglycemia = {
        label = 'Diabetic Emergency (Low Sugar)', tokens = { 'metabolic', 'acute' },
        stages = {
            { duration = 300, symptoms = { 'low_glucose', 'sweating' } },
            { duration = 0,   symptoms = { 'low_glucose', 'confusion', 'passing_out' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'glucometer' },
        confirm = false,
        treatment = { tokens = { 'hypoglycemia' }, doses = 1, recovery = 60 },
    },

    hyperglycemia = {
        label = 'Diabetic Emergency (High Sugar)', tokens = { 'metabolic' },
        stages = {
            { duration = 0, symptoms = { 'high_glucose', 'fatigue', 'blurred_vision' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'glucometer' },
        confirm = false,
        treatment = { tokens = { 'hyperglycemia' }, doses = 1, recovery = 120 },
    },

    --[[ LONG-TERM CONDITIONS
        chronic = never cured, only controlled. Each dose of the medication resets the course timer and
        calms the condition back to stage 1; miss the course and it flares up a stage at a time.
        They are not caught at random: a medic diagnoses them, or an admin adds one in the wound editor. ]]
    diabetes = {
        label = 'Diabetes', tokens = { 'metabolic', 'chronic' },
        chronic = true, courseHours = 12, flareEvery = 1800,
        stages = {
            { duration = 0, symptoms = { 'high_glucose' } },
            { duration = 0, symptoms = { 'high_glucose', 'fatigue', 'blurred_vision' } },
            { duration = 0, symptoms = { 'high_glucose', 'fatigue', 'blurred_vision', 'nausea' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'glucometer' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'hyperglycemia' }, doses = 1 },
    },

    asthma = {
        label = 'Asthma', tokens = { 'respiratory', 'chronic' },
        chronic = true, courseHours = 24, flareEvery = 1200,
        stages = {
            { duration = 0, symptoms = { 'wheezing' } },
            { duration = 0, symptoms = { 'wheezing', 'reduced_stamina' } },
            { duration = 0, symptoms = { 'wheezing', 'reduced_stamina', 'passing_out' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'stethoscope', 'pulse_oximeter' },
        confirm = false,
        treatment = { tokens = { 'respiratory' }, doses = 1 },
    },

    epilepsy = {
        label = 'Epilepsy', tokens = { 'neuro', 'chronic' },
        chronic = true, courseHours = 24, flareEvery = 1800,
        stages = {
            { duration = 0, symptoms = { 'dizziness' } },
            { duration = 0, symptoms = { 'dizziness', 'shaking' } },
            { duration = 0, symptoms = { 'shaking', 'passing_out' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'penlight' },
        confirm = false,
        treatment = { tokens = { 'anxiety' }, doses = 1 },
    },

    hypertension = {
        label = 'High Blood Pressure', tokens = { 'cardiac', 'chronic' },
        chronic = true, courseHours = 24, flareEvery = 2400,
        stages = {
            { duration = 0, symptoms = {} },
            { duration = 0, symptoms = { 'headache' } },
            { duration = 0, symptoms = { 'headache', 'blurred_vision', 'chest_pain' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'bp_cuff' },
        confirm = false,
        treatment = { tokens = { 'inflammation' }, doses = 1 },
    },

    heart_attack = {
        label = 'Heart Attack (STEMI)', tokens = { 'cardiac', 'acute' },
        randomChance = 0.15,
        stages = {
            { duration = 300, symptoms = { 'crushing_chest_pain', 'pain_left_arm', 'cold_sweat', 'nausea' } },
            { duration = 0,   symptoms = { 'crushing_chest_pain', 'pain_left_arm', 'cold_sweat', 'low_bp', 'dizziness', 'passing_out' } },
        },
        collapseAfter = 900, collapseState = 'arrest', collapseCause = 'cardiac',
        recoverNaturally = false,
        fieldDiagnosis = { 'pulse_oximeter', 'bp_cuff', 'stethoscope' },
        confirm = 'bloodtest',
        treatment = { tokens = { 'mi' }, doses = 2, recovery = 600 },
    },

    stroke = {
        label = 'Stroke', tokens = { 'neuro', 'acute' },
        randomChance = 0.1,
        stages = {
            { duration = 600, symptoms = { 'face_droop', 'slurred_speech', 'one_side_weak' } },
            { duration = 0,   symptoms = { 'face_droop', 'slurred_speech', 'one_side_weak', 'confusion', 'stroke_pupils' } },
        },
        collapseAfter = 1500,
        recoverNaturally = false,
        fieldDiagnosis = { 'penlight', 'bp_cuff', 'glucometer' },
        confirm = 'ct',
        scanFinding = 'result_stroke',
        treatment = { tokens = { 'stroke' }, doses = 1, recovery = 900 },
    },

    panic_attack = {
        label = 'Panic Attack', tokens = { 'anxiety' },
        stages = { { duration = 600, symptoms = { 'panic', 'shaking', 'chest_pain' } } },
        recoverNaturally = 300,
        fieldDiagnosis = { 'pulse_oximeter', 'stethoscope' },
        confirm = false,
        treatment = { tokens = { 'anxiety' }, doses = 1, recovery = 60 },
    },

    migraine = {
        label = 'Migraine', tokens = { 'neuro' },
        stages = { { duration = 1200, symptoms = { 'headache', 'nausea', 'blurred_vision' } } },
        recoverNaturally = 600,
        fieldDiagnosis = { 'penlight' },
        confirm = false,
        treatment = { tokens = { 'inflammation', 'fever' }, doses = 1, recovery = 120 },
    },

    transfusion_reaction = {
        label = 'Transfusion Reaction', tokens = { 'allergy', 'acute' },
        stages = { { duration = 0, symptoms = { 'high_fever', 'low_bp', 'shaking' } } },
        recoverNaturally = 900,
        fieldDiagnosis = { 'thermometer', 'bp_cuff' },
        confirm = false,
        treatment = { tokens = { 'allergy', 'anaphylaxis' }, doses = 1, recovery = 120 },
    },

    insomnia = {
        label = 'Insomnia', tokens = { 'sleep' },
        randomChance = 0.7,
        stages = {
            { duration = 1800, symptoms = { 'fatigue', 'headache' } },
            { duration = 0,    symptoms = { 'sleepy', 'reduced_stamina', 'blurred_vision' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'penlight', 'bp_cuff' },
        confirm = false,
        treatment = { tokens = { 'sleep' }, doses = 2, recovery = 600 },
    },

    hypothermia = {
        label = 'Hypothermia', tokens = { 'environmental', 'acute' },
        stages = {
            { duration = 300, symptoms = { 'shivering', 'fatigue' } },
            { duration = 0,   symptoms = { 'shivering', 'severe_cold', 'confusion', 'health_loss' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'thermometer' },
        confirm = false,
        treatment = { tokens = { 'warming' }, doses = 1, recovery = 240 },
        environmental = true, -- given by the environment system, never caught randomly
    },

    opioid_overdose = {
        label = 'Opioid Overdose', tokens = { 'toxic', 'acute' },
        overdose = true,      -- sets the kaj:overdose state bag and overdose events
        collapseAfter = 240,  -- seconds without naloxone before the patient collapses into last stand (false = never)
        stages = {
            { duration = 180, symptoms = { 'pinpoint_pupils' } },
            { duration = 0,   symptoms = { 'pinpoint_pupils', 'passing_out', 'health_loss' } },
        },
        recoverNaturally = false,
        fieldDiagnosis = { 'penlight', 'pulse_oximeter' },
        confirm = false,
        treatment = { tokens = { 'opioid_overdose' }, doses = 1, recovery = 60 },
    },
}

-- dependent at `threshold` points, withdrawal after `withdrawalAfter` seconds without a dose
Config.Addictions = {
    opioid = {
        label = 'Opioid Dependence',
        threshold = 60,
        max = 100,
        decayPerHour = 8,
        withdrawalAfter = 1800,
        withdrawal = {
            { after = 0,    symptoms = { 'sweating', 'shaking' } },
            { after = 1200, symptoms = { 'shaking', 'nausea', 'fatigue', 'panic' } },
            { after = 3000, symptoms = { 'nausea', 'reduced_stamina', 'health_loss' } },
        },
        -- dosing a medication of this class relieves withdrawal immediately
        relievedBy = { 'opioid' },
    },
}
