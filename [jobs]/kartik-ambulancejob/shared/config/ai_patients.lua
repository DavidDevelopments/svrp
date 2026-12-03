--[[ AI patient callouts: locations, complaints, rewards ]]
Config = Config or {}

Config.AIPatients = {
    enabled = true,
    pauseDuringERSShift = 'kartik-ers', -- medics on a shift in this resource get no AI patient calls (and vice versa); false = off
    interval = { 240, 540 },      -- seconds between new calls
    maxActive = 3,
    maxActivePerMedic = 1,
    timeout = 1200,               -- seconds before an unhandled call expires
    spawnDistance = 150.0,        -- NPC spawns when the medic gets this close
    requireRealMedicsBelow = false, -- only generate calls when on-duty medics are below this number (false = always)

    transport = {
        bonus = 60,               -- % extra reward when transported to a hospital
        dropRadius = 20.0,
    },

    rewards = {
        account = 'bank',
        money = { 350, 750 },
        society = 250,            -- paid to the EMS society per resolved call

        items = {
            { item = 'bandage', amount = { 1, 3 }, chance = 45 },
            { item = 'gauze', amount = { 1, 2 }, chance = 30 },
            { item = 'saline_bag', amount = { 1, 1 }, chance = 10 },
        },
    },

    peds = {
        'a_m_m_business_01', 'a_m_y_hipster_01', 'a_f_y_hipster_02', 'a_m_m_farmer_01', 'a_f_m_bevhills_01',
        'a_m_y_beach_01', 'a_f_y_tourist_01', 'a_m_m_tramp_01', 'a_f_m_fatwhite_01', 'a_m_y_skater_01',
        'a_m_o_soucent_02', 'a_f_y_eastsa_03', 'a_m_m_mexlabor_01', 'a_f_o_genstreet_01', 'a_m_y_runner_01',
    },

    -- z is snapped to the ground on spawn
    locations = {
        vec4(195.1, -933.8, 30.7, 144.0),   vec4(-1290.4, -1117.2, 6.9, 90.0),  vec4(-1640.0, -1000.5, 13.0, 50.0),
        vec4(1167.6, -642.2, 62.4, 280.5),  vec4(312.1, 176.6, 103.8, 250.0),   vec4(-63.6, -1808.9, 27.1, 230.0),
        vec4(-705.3, -913.6, 19.2, 90.0),   vec4(-1037.2, -2737.1, 20.2, 330.0), vec4(826.6, -1026.5, 26.3, 90.0),
        vec4(-561.6, 286.9, 82.2, 265.0),   vec4(126.7, -1286.3, 29.3, 30.0),    vec4(-1223.6, -907.4, 12.3, 30.0),
        vec4(374.5, 328.9, 103.6, 250.0),   vec4(-3036.1, 592.3, 7.8, 290.0),    vec4(1730.1, 6418.6, 35.0, 214.1),
        vec4(1961.2, 3741.9, 32.3, 300.0),  vec4(-154.3, 6312.1, 31.4, 315.0),   vec4(2556.3, 381.5, 108.6, 355.0),
        vec4(-2966.0, 390.1, 15.0, 85.0),   vec4(1135.9, -982.1, 46.4, 280.0),   vec4(-47.9, -1757.2, 29.4, 50.0),
        vec4(-1487.1, -380.2, 40.2, 135.0), vec4(24.4, -1346.6, 29.5, 270.0),    vec4(547.4, 2671.8, 42.2, 5.0),
        vec4(2677.9, 3281.4, 55.2, 330.0),  vec4(-2193.6, 4290.2, 49.2, 60.0),   vec4(1698.9, 4924.0, 42.1, 55.0),
        vec4(-1820.5, 792.6, 138.1, 130.0), vec4(-3242.6, 1001.4, 12.8, 355.0),  vec4(1392.6, 3604.1, 34.9, 200.0),
    },

    -- scene = 'crash': a wrecked car with the patient trapped in the driver's seat; they have to be extracted first
    crash = {
        vehicles = { 'asea', 'premier', 'emperor', 'tailgater', 'fugitive', 'primo', 'stanier', 'intruder' },
        extractTime = 8000,  -- ms to get them out
        clearAfter = 90,     -- seconds the wreck stays once the call is over
    },

    -- posture: sit | lie | writhe | stand | unconscious | seizure, transport: 'required' | 'optional' | false, weight = pick chance
    -- hits = rolled like real damage (Config.DamageClasses), so every crash is different
    complaints = {
        { id = 'not_well',      label = 'Not Feeling Well', dispatch = 'Caller says a person feels unwell and dizzy.', posture = 'sit', diseases = { 'influenza' }, weight = 8, transport = 'optional' },
        { id = 'fever',         label = 'Fever', dispatch = 'Person with very high temperature, sweating heavily.', posture = 'sit', diseases = { 'influenza' }, weight = 6, transport = 'optional' },
        { id = 'nausea',        label = 'Nausea', dispatch = 'Person vomiting on the sidewalk.', posture = 'stand', diseases = { 'food_poisoning' }, weight = 6, transport = false },
        { id = 'dizziness',     label = 'Dizziness', dispatch = 'Person is dizzy and struggling to stand.', posture = 'sit', diseases = { 'dehydration' }, weight = 6, transport = 'optional' },
        { id = 'fainting',      label = 'Fainting', dispatch = 'Someone collapsed and is barely responsive.', posture = 'lie', diseases = { 'dehydration' }, weight = 5, transport = 'optional' },
        { id = 'dehydration',   label = 'Dehydration', dispatch = 'Jogger collapsed from the heat.', posture = 'lie', diseases = { 'dehydration' }, weight = 5, transport = false },
        { id = 'chest_pain',    label = 'Chest Pain', dispatch = 'Middle aged person clutching their chest.', posture = 'sit', diseases = { 'heart_attack' }, weight = 5, transport = 'required' },
        { id = 'stroke',        label = 'Possible Stroke', dispatch = 'Older person with a drooping face, slurred speech and a weak arm.', posture = 'sit', diseases = { 'stroke' }, weight = 4, transport = 'required' },
        { id = 'breathing',     label = 'Difficulty Breathing', dispatch = 'Person struggling to breathe.', posture = 'sit', diseases = { 'pneumonia' }, weight = 4, transport = 'required' },
        { id = 'allergic',      label = 'Allergic Reaction', dispatch = 'Person with a swollen face after eating, struggling to breathe.', posture = 'lie', diseases = { 'anaphylaxis' }, weight = 4, transport = 'optional' },
        { id = 'headache',      label = 'Severe Headache', dispatch = 'Person with severe headache and sensitivity to light.', posture = 'sit', diseases = { 'migraine' }, weight = 4, transport = false },
        { id = 'broken_arm',    label = 'Broken Arm', dispatch = 'Skateboarder fell and is holding their arm.', posture = 'sit', injuries = { { zone = 'larm', fracture = 1, bruise = 2 } }, weight = 7, transport = 'required' },
        { id = 'broken_leg',    label = 'Broken Leg', dispatch = 'Person fell from a wall and cannot walk.', posture = 'writhe', injuries = { { zone = 'rleg', fracture = 2, bleeding = 2, wound = 2, woundType = 'laceration' } }, weight = 6, transport = 'required' },
        { id = 'sprain',        label = 'Sprained Ankle', dispatch = 'Runner twisted their ankle.', posture = 'sit', injuries = { { zone = 'lleg', bruise = 3 } }, weight = 6, transport = false },
        { id = 'minor_burn',    label = 'Minor Burn', dispatch = 'Cook burned their arm on a grill.', posture = 'stand', injuries = { { zone = 'rarm', burn = 2 } }, weight = 5, transport = false },
        { id = 'infected',      label = 'Infected Wound', dispatch = 'Homeless person with an infected wound on the leg.', posture = 'sit', injuries = { { zone = 'lleg', wound = 2, woundType = 'laceration', infection = 2 } }, weight = 4, transport = 'optional' },
        { id = 'bleeding',      label = 'Bleeding Injury', dispatch = 'Person cut their arm on broken glass and is bleeding heavily.', posture = 'writhe', injuries = { { zone = 'rarm', bleeding = 3, wound = 2, woundType = 'laceration' } }, blood = 3800, weight = 6, transport = 'optional' },
        { id = 'unconscious',   label = 'Unconscious Person', dispatch = 'Person found unconscious in the street.', posture = 'unconscious', diseases = { 'opioid_overdose' }, weight = 4, transport = 'required' },
        { id = 'seizure',       label = 'Seizure', dispatch = 'Person having a seizure.', posture = 'seizure', injuries = { { zone = 'head', bruise = 1, concussion = 1 } }, weight = 3, transport = 'required' },
        { id = 'diabetic',      label = 'Diabetic Emergency', dispatch = 'Diabetic person confused and shaking.', posture = 'sit', diseases = { 'hypoglycemia' }, weight = 5, transport = false },
        { id = 'panic',         label = 'Panic Attack', dispatch = 'Person hyperventilating and panicking.', posture = 'sit', diseases = { 'panic_attack' }, weight = 5, transport = false },
        { id = 'hypothermia',   label = 'Hypothermia', dispatch = 'Hiker found shivering and confused in the cold.', posture = 'sit', diseases = { 'hypothermia' }, weight = 3, transport = 'optional' },
        { id = 'insomnia',      label = 'Exhaustion', dispatch = 'Person has not slept for days and keeps nodding off.', posture = 'sit', diseases = { 'insomnia' }, weight = 3, transport = false },
        { id = 'crash',         label = 'Vehicle Crash', dispatch = 'Car hit a pole at speed, the driver is still inside and barely moving.', scene = 'crash', posture = 'lie',
          hits = { { class = 'vehicle', zone = 'head', amount = 45 }, { class = 'vehicle', zone = 'neck', amount = 40 }, { class = 'vehicle', zone = 'chest', amount = 60 }, { class = 'vehicle', zone = 'abdomen', amount = 50 }, { class = 'vehicle', zone = 'lleg', amount = 50 } },
          weight = 5, transport = 'required' },
        { id = 'unknown',      label = 'Unknown Medical Problem', dispatch = 'Caller reports a person needs medical help, unknown problem.', posture = 'lie', random = true, weight = 5, transport = 'optional' },
    },
}
