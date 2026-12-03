--[[ EMS Academy: training scenarios run on a mannequin patient, graded against a protocol ]]
Config = Config or {}

Config.Academy = {
    enabled = true,
    requireHospital = true,       -- scenarios can only be started inside a hospital zone
    freeSupplies = true,          -- the kit must be carried, but practising uses nothing up
    cooldown = 15,                -- seconds before the next scenario can be started
    timeLimit = 900,              -- seconds before a running scenario is abandoned
    guided = true,                -- offer Guided runs: the protocol as a live checklist, ticked off as it is worked
    passScore = 70,               -- score needed for a pass
    distinctionScore = 90,
    xpFirstClear = 60,            -- XP for the first pass of a scenario (repeats give nothing)
    leaderboard = 10,             -- best scores shown per scenario (0 = off)

    peds = { 'a_m_y_skater_01', 'a_f_y_hipster_02', 'a_m_m_farmer_01', 'a_f_m_bevhills_01', 'a_m_o_soucent_02' },
}

--[[ SCENARIOS
    A scenario builds a patient exactly like an AI callout does, then grades what the trainee did.
    A Guided run shows `label` as a live checklist item; an Exam run shows nothing until the debrief,
    so write each label as an instruction a trainee can follow without giving the answer away.
    steps    = the protocol in the order it should be worked; `ref` is what AJ.LogRef records
               (a treatment id, 'med:<id>', 'tool:<id>', 'test:<id>' or a procedure id)
    within   = seconds from the start for full marks, half marks after that
    any      = matches when any one of these refs was done
    mistakes = refs that cost marks, with the reason shown in the debrief
    Weights are normalised, so they do not have to add up to 100.
]]
Config.Academy.scenarios = {
    {
        id = 'arterial_bleed',
        label = 'Arterial Bleed',
        difficulty = 1,
        brief = 'Construction worker caught his leg on rebar. Bright red blood, spurting. He is awake and terrified.',
        posture = 'writhe',
        blood = 3600,
        target = 180,
        injuries = { { zone = 'rleg', bleeding = 4, wound = 3, woundType = 'laceration', pain = 45 } },
        steps = {
            { id = 'control', label = 'Control the bleeding before anything else', ref = 'tourniquet', zone = 'rleg', weight = 40, within = 60 },
            { id = 'vitals', label = 'Take a pulse and a blood pressure', any = { 'tool:pulse_oximeter', 'tool:bp_cuff' }, weight = 15 },
            { id = 'fluids', label = 'Replace the lost volume', ref = 'med:saline_bag', weight = 20 },
            { id = 'clean', label = 'Clean the wound', ref = 'clean_wound', zone = 'rleg', weight = 10 },
            { id = 'close', label = 'Close the wound', ref = 'suture', zone = 'rleg', weight = 15 },
        },
        mistakes = {
            { ref = 'suture', zone = 'rleg', before = 'control', penalty = 20, label = 'Sutured a wound that was still bleeding' },
        },
    },
    {
        id = 'cardiac_arrest',
        label = 'Cardiac Arrest',
        difficulty = 3,
        brief = 'Man in his fifties collapsed at the gym. No pulse, no breathing. The monitor shows a shockable rhythm.',
        posture = 'unconscious',
        state = 'dead',
        rhythm = 'vfib',
        target = 240,
        steps = {
            { id = 'cpr', label = 'Start compressions immediately', ref = 'cpr', weight = 30, within = 45 },
            { id = 'defib', label = 'Defibrillate the shockable rhythm', ref = 'defib', weight = 30, within = 120 },
            { id = 'epi', label = 'Give epinephrine between shocks', ref = 'med:epinephrine', weight = 20 },
            { id = 'rosc', label = 'Bring the patient round once you have a pulse', ref = 'help_up', weight = 20 },
        },
        mistakes = {
            { ref = 'defib_no_shock', penalty = 5, label = 'Shocked a rhythm that cannot be shocked' },
            { ref = 'revive_kit', penalty = 25, label = 'Used a revive kit instead of working the arrest' },
        },
    },
    {
        id = 'anaphylaxis',
        label = 'Anaphylaxis',
        difficulty = 2,
        brief = 'Woman ate at a food truck and her face swelled shut within minutes. She can barely move air.',
        posture = 'lie',
        diseases = { 'anaphylaxis' },
        target = 150,
        steps = {
            { id = 'airway', label = 'Listen to the chest', ref = 'tool:stethoscope', weight = 15, within = 45 },
            { id = 'spo2', label = 'Check the oxygen saturation', ref = 'tool:pulse_oximeter', weight = 10 },
            { id = 'epi', label = 'Epinephrine, and fast', ref = 'med:epinephrine', weight = 40, within = 90 },
            { id = 'oxygen', label = 'Put the patient on oxygen', ref = 'med:oxygen_mask', weight = 20 },
            { id = 'antihistamine', label = 'Follow up with an antihistamine', ref = 'med:antihistamine', weight = 15 },
        },
        mistakes = {
            { ref = 'med:morphine', penalty = 20, label = 'Opioid given to a patient who cannot breathe' },
        },
    },
    {
        id = 'opioid_overdose',
        label = 'Opioid Overdose',
        difficulty = 2,
        brief = 'Found unresponsive in an alley. Breathing four times a minute, pupils like pinpoints.',
        posture = 'unconscious',
        diseases = { 'opioid_overdose' },
        target = 180,
        steps = {
            { id = 'pupils', label = 'Check the pupils', ref = 'tool:penlight', weight = 20, within = 60 },
            { id = 'rr', label = 'Count the respiratory rate', ref = 'tool:stethoscope', weight = 15 },
            { id = 'naloxone', label = 'Reverse it with naloxone', ref = 'med:naloxone', weight = 45, within = 120 },
            { id = 'oxygen', label = 'Support the breathing with oxygen', ref = 'med:oxygen_mask', weight = 20 },
        },
        mistakes = {
            { ref = 'med:fentanyl', penalty = 30, label = 'Gave another opioid to an overdose' },
            { ref = 'med:morphine', penalty = 30, label = 'Gave another opioid to an overdose' },
        },
    },
    {
        id = 'gunshot_chest',
        label = 'Gunshot Wound, Chest',
        difficulty = 3,
        brief = 'Single round to the chest outside a liquor store. Awake, grey, and fading fast.',
        posture = 'writhe',
        state = 'laststand',
        blood = 3200,
        target = 300,
        injuries = { { zone = 'chest', bleeding = 3, wound = 3, woundType = 'gunshot', internal = 2, pain = 60 } },
        steps = {
            { id = 'pack', label = 'Pack the chest wound', any = { 'hemostatic_gauze', 'gauze' }, zone = 'chest', weight = 30, within = 60 },
            { id = 'vitals', label = 'Get a blood pressure', ref = 'tool:bp_cuff', weight = 10 },
            { id = 'listen', label = 'Listen for breath sounds', ref = 'tool:stethoscope', weight = 15 },
            { id = 'fluids', label = 'Run fluids', ref = 'med:saline_bag', weight = 20 },
            { id = 'pain', label = 'Treat the pain once the bleeding is controlled', ref = 'med:morphine', weight = 10 },
            { id = 'up', label = 'Bring the patient round', ref = 'help_up', weight = 15 },
        },
        mistakes = {
            { ref = 'med:morphine', before = 'pack', penalty = 20, label = 'Opioid given before the bleeding was controlled' },
        },
    },
    {
        id = 'diabetic',
        label = 'Diabetic Emergency',
        difficulty = 1,
        brief = 'Office worker is confused, sweating and shaking. A colleague says he is diabetic and skipped lunch.',
        posture = 'sit',
        diseases = { 'hypoglycemia' },
        target = 120,
        steps = {
            { id = 'glucose', label = 'Test the blood glucose', ref = 'tool:glucometer', weight = 45, within = 60 },
            { id = 'pupils', label = 'Rule out a head cause', ref = 'tool:penlight', weight = 15 },
            { id = 'sugar', label = 'Give glucose', ref = 'med:glucose_gel', weight = 40, within = 90 },
        },
        mistakes = {
            { ref = 'med:insulin', penalty = 40, label = 'Insulin given to a hypoglycaemic patient' },
        },
    },
    {
        id = 'fall_fracture',
        label = 'Fall From Height',
        difficulty = 2,
        brief = 'Roofer fell two storeys. Screaming about his leg, and he hit his head on the way down.',
        posture = 'writhe',
        target = 240,
        injuries = {
            { zone = 'rleg', fracture = 2, bleeding = 2, wound = 2, woundType = 'laceration' },
            { zone = 'head', concussion = 1, bruise = 2 },
            { zone = 'neck', fracture = 1 },
        },
        steps = {
            { id = 'bleed', label = 'Stop the bleeding', any = { 'bandage', 'gauze', 'pressure_dressing' }, zone = 'rleg', weight = 20, within = 90 },
            { id = 'palpate', label = 'Palpate before you move anything', ref = 'palpate', weight = 15, within = 90 },
            { id = 'collar', label = 'Collar the neck after a fall', ref = 'cervical_collar', zone = 'neck', weight = 25 },
            { id = 'splint', label = 'Splint the fractured leg', ref = 'splint', zone = 'rleg', weight = 20 },
            { id = 'pupils', label = 'Check the pupils for a head injury', ref = 'tool:penlight', weight = 10 },
            { id = 'imaging', label = 'Confirm the fractures on imaging', any = { 'test:xray', 'test:ct' }, weight = 10 },
        },
        mistakes = {
            { ref = 'splint', zone = 'rleg', before = 'palpate', penalty = 10, label = 'Splinted a limb that had not been assessed' },
        },
    },

    {
        id = 'surgery_shrapnel',
        label = 'Surgery: Shrapnel in the Thigh',
        difficulty = 2,
        brief = 'A gas canister blew up next to a mechanic. A metal fragment is stuck deep in his left thigh. He is on your table.',
        posture = 'lie',
        table = 'surgery',
        blood = 4200,
        target = 360,
        injuries = { { zone = 'lleg', wound = 2, woundType = 'shrapnel', bleeding = 1, pain = 40 } },
        steps = {
            { id = 'sedate', label = 'Put the patient under', ref = 'med:propofol', weight = 20 },
            { id = 'extract', label = 'Remove the fragment and close the wound', ref = 'surgery:extraction', zone = 'lleg', weight = 65 },
        },
        mistakes = {
            { ref = 'surgery_failed:extraction', penalty = 30, label = 'The extraction had to be stopped' },
        },
    },
    {
        id = 'surgery_forearm',
        label = 'Surgery: Plating a Broken Forearm',
        difficulty = 2,
        brief = 'Skater landed on an outstretched arm. The forearm is clearly broken and needs a plate.',
        posture = 'lie',
        table = 'surgery',
        target = 420,
        injuries = { { zone = 'rarm', fracture = 2, bruise = 2, pain = 50 } },
        steps = {
            { id = 'xray', label = 'Look at the break on an X-ray first', any = { 'test:xray', 'test:ct' }, weight = 15 },
            { id = 'sedate', label = 'Put the patient under', ref = 'med:propofol', weight = 15 },
            { id = 'fixation', label = 'Plate the fracture', ref = 'surgery:fixation', zone = 'rarm', weight = 60 },
        },
        mistakes = {
            { ref = 'surgery_failed:fixation', penalty = 30, label = 'The plating had to be stopped' },
        },
    },
    {
        id = 'surgery_gunshot',
        label = 'Surgery: Gunshot to the Belly',
        difficulty = 3,
        brief = 'Shop clerk shot once in the stomach. The bullet is still inside and he is bleeding internally.',
        posture = 'lie',
        table = 'surgery',
        blood = 3700,
        target = 480,
        injuries = { { zone = 'abdomen', wound = 3, woundType = 'gunshot', bleeding = 2, internal = 2, pain = 70 } },
        steps = {
            { id = 'fluids', label = 'Replace the lost blood', any = { 'med:saline_bag', 'transfuse' }, weight = 10 },
            { id = 'sedate', label = 'Put the patient under', ref = 'med:propofol', weight = 10 },
            { id = 'bleed', label = 'Stop the internal bleeding', ref = 'surgery:embolization', zone = 'abdomen', weight = 35 },
            { id = 'bullet', label = 'Take the bullet out', ref = 'surgery:extraction', zone = 'abdomen', weight = 35 },
        },
        mistakes = {
            { ref = 'surgery_failed:embolization', penalty = 30, label = 'The bleed could not be stopped on the table' },
            { ref = 'surgery_failed:extraction', penalty = 20, label = 'The bullet extraction had to be stopped' },
        },
    },
    {
        id = 'surgery_spleen',
        label = 'Surgery: Ruptured Spleen',
        difficulty = 3,
        brief = 'Driver hit the steering wheel in a crash. Pale, fast pulse, pain under the left ribs. No wound on the outside.',
        posture = 'lie',
        table = 'surgery',
        blood = 3600,
        target = 480,
        injuries = { { zone = 'chest', internal = 2, bruise = 2, pain = 55 } },
        steps = {
            { id = 'scan', label = 'Find the bleed on a scan', any = { 'test:ct', 'test:mri' }, weight = 20 },
            { id = 'fluids', label = 'Replace the lost blood', any = { 'med:saline_bag', 'transfuse' }, weight = 10 },
            { id = 'sedate', label = 'Put the patient under', ref = 'med:propofol', weight = 10 },
            { id = 'bleed', label = 'Stop the bleeding', ref = 'surgery:embolization', zone = 'chest', weight = 50 },
        },
        mistakes = {
            { ref = 'surgery_failed:embolization', penalty = 35, label = 'The bleed could not be stopped on the table' },
        },
    },
    {
        id = 'surgery_multitrauma',
        label = 'Surgery: Motorbike Crash',
        difficulty = 4,
        brief = 'Rider went over the handlebars at speed. Broken shin, glass in his right arm and bleeding inside the belly. Work out the order.',
        posture = 'lie',
        table = 'surgery',
        blood = 3500,
        target = 720,
        injuries = {
            { zone = 'abdomen', internal = 2, bruise = 2, pain = 40 },
            { zone = 'rleg', fracture = 2, pain = 40 },
            { zone = 'rarm', wound = 2, woundType = 'shrapnel', bleeding = 1 },
        },
        steps = {
            { id = 'fluids', label = 'Replace the lost blood', any = { 'med:saline_bag', 'transfuse' }, weight = 8 },
            { id = 'sedate', label = 'Put the patient under', ref = 'med:propofol', weight = 8 },
            { id = 'bleed', label = 'Stop the internal bleeding', ref = 'surgery:embolization', zone = 'abdomen', weight = 30 },
            { id = 'fixation', label = 'Plate the broken leg', ref = 'surgery:fixation', zone = 'rleg', weight = 26 },
            { id = 'glass', label = 'Remove the glass from the arm', ref = 'surgery:extraction', zone = 'rarm', weight = 20 },
        },
        mistakes = {
            { ref = 'surgery_failed:embolization', penalty = 30, label = 'The bleed could not be stopped on the table' },
            { ref = 'surgery_failed:fixation', penalty = 15, label = 'The plating had to be stopped' },
            { ref = 'surgery_failed:extraction', penalty = 10, label = 'The extraction had to be stopped' },
        },
    },
}
