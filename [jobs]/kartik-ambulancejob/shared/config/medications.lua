--[[ Medications and fluids ]]
Config = Config or {}

-- effects last `duration` s (glucose & blood instant), sedate = s unconscious, reverse = classes cancelled, treats = disease tokens
Config.Medications = {
    morphine = {
        label = 'Morphine', item = 'morphine', route = 'IV', duration = 600, class = 'opioid', anim = 'inject',
        effects = { pain = -60, hr = -12, sys = -14, rr = -4 },
        addiction = { type = 'opioid', gain = 22 }, overdose = { doses = 3, window = 900 },
        prescription = true, dosages = { '5 mg', '10 mg' }, fee = 120,
    },
    fentanyl = {
        label = 'Fentanyl', item = 'fentanyl', route = 'IV', duration = 300, class = 'opioid', anim = 'inject',
        effects = { pain = -80, hr = -8, sys = -10, rr = -6 },
        addiction = { type = 'opioid', gain = 35 }, overdose = { doses = 2, window = 600 },
        fee = 180,
    },
    epinephrine = {
        label = 'Epinephrine', item = 'epinephrine', route = 'IV', duration = 180, class = 'stimulant', anim = 'inject',
        effects = { hr = 35, sys = 30, pain = -10 }, reviveBoost = 25, treats = { 'anaphylaxis' }, fee = 150, selfUse = true,
    },
    naloxone = {
        label = 'Naloxone (Narcan)', item = 'naloxone', route = 'Nasal', duration = 60, class = 'antidote', anim = 'inject',
        effects = { rr = 4 }, reverse = { 'opioid', 'sedative' }, treats = { 'opioid_overdose' }, fee = 90, selfUse = true,
    },
    propofol = {
        label = 'Propofol', item = 'propofol', route = 'IV', duration = 120, class = 'sedative', anim = 'inject',
        effects = { hr = -10, sys = -18, rr = -5, pain = -40 }, sedate = 90, fee = 200,
    },
    paracetamol = {
        label = 'Paracetamol', item = 'paracetamol', route = 'Oral', duration = 900, class = 'analgesic', anim = 'pill',
        effects = { pain = -15, temp = -1.2 }, treats = { 'fever' }, prescription = true, dosages = { '500 mg', '1 g' }, fee = 20, selfUse = true,
        heal = { amount = 10, duration = 30 }, -- % of max health over seconds (also: stopBleedingChance, maxBleeding, clearStunChance)
    },
    ibuprofen = {
        label = 'Ibuprofen', item = 'ibuprofen', route = 'Oral', duration = 900, class = 'anti_inflammatory', anim = 'pill',
        effects = { pain = -20, temp = -0.6 }, treats = { 'inflammation' }, prescription = true, dosages = { '200 mg', '400 mg' }, fee = 20, selfUse = true,
        heal = { amount = 15, duration = 30, clearStunChance = 100 },
    },
    tramadol = {
        label = 'Tramadol', item = 'tramadol', route = 'Oral', duration = 1200, class = 'opioid', anim = 'pill',
        effects = { pain = -40, hr = -4 }, addiction = { type = 'opioid', gain = 10 }, overdose = { doses = 4, window = 1800 },
        prescription = true, dosages = { '50 mg', '100 mg' }, fee = 60, selfUse = true,
    },
    antibiotics = {
        label = 'Antibiotics', item = 'antibiotics', route = 'Oral', duration = 1800, class = 'antibiotic', anim = 'pill',
        effects = {}, infection = 1, treats = { 'bacterial' }, prescription = true, dosages = { '250 mg', '500 mg' }, fee = 80, selfUse = true,
    },
    antihistamine = {
        label = 'Antihistamine', item = 'antihistamine', route = 'Oral', duration = 1200, class = 'antihistamine', anim = 'pill',
        effects = {}, treats = { 'allergy' }, prescription = true, dosages = { '10 mg' }, fee = 25, selfUse = true,
    },
    cough_syrup = {
        label = 'Cough Syrup', item = 'cough_syrup', route = 'Oral', duration = 1200, class = 'antitussive', anim = 'drink',
        effects = {}, treats = { 'respiratory' }, prescription = true, dosages = { '10 ml', '20 ml' }, fee = 25, selfUse = true,
    },
    anxiolytic = {
        label = 'Anti-Anxiety Medication', item = 'anxiolytic', route = 'Oral', duration = 1800, class = 'sedative', anim = 'pill',
        effects = { hr = -8 }, treats = { 'anxiety' }, prescription = true, dosages = { '0.5 mg', '1 mg' }, fee = 40, selfUse = true,
    },
    antiviral = {
        label = 'Antiviral', item = 'antiviral', route = 'Oral', duration = 1800, class = 'antiviral', anim = 'pill',
        effects = {}, treats = { 'viral' }, prescription = true, dosages = { '75 mg' }, fee = 70, selfUse = true,
    },
    antiemetic = {
        label = 'Antiemetic', item = 'antiemetic', route = 'Oral', duration = 1200, class = 'antiemetic', anim = 'pill',
        effects = {}, treats = { 'nausea' }, prescription = true, dosages = { '4 mg', '8 mg' }, fee = 25, selfUse = true,
    },
    glucose_gel = {
        label = 'Glucose Gel', item = 'glucose_gel', route = 'Oral', duration = 60, class = 'glucose', anim = 'pill',
        effects = { glucose = 70 }, treats = { 'hypoglycemia' }, fee = 20, selfUse = true,
    },
    insulin = {
        label = 'Insulin', item = 'insulin', route = 'SubQ', duration = 60, class = 'insulin', anim = 'inject',
        effects = { glucose = -120 }, treats = { 'hyperglycemia' }, prescription = true, dosages = { '5 units', '10 units' }, fee = 60, selfUse = true,
    },
    oxygen_mask = {
        label = 'Oxygen Mask', item = 'oxygen_mask', route = 'Inhaled', duration = 600, class = 'oxygen', anim = 'check',
        effects = { spo2 = 8, rr = -2 }, prop = 'oxygen', consume = false, fee = 60,
    },
    saline_bag = {
        label = 'Saline IV (500ml)', item = 'saline_bag', route = 'IV', duration = 1, class = 'fluid', anim = 'iv',
        effects = { blood = 350, sys = 8 }, treats = { 'dehydration' }, prop = 'iv', fee = 90,
    },
    saline_bag_small = {
        label = 'Saline IV (250ml)', item = 'saline_bag_small', route = 'IV', duration = 1, class = 'fluid', anim = 'iv',
        effects = { blood = 175, sys = 4 }, treats = { 'dehydration' }, prop = 'iv', fee = 55,
    },
    electrolytes = {
        label = 'Electrolyte Drink', item = 'electrolytes', route = 'Oral', duration = 1, class = 'fluid', anim = 'drink',
        effects = { blood = 50 }, treats = { 'dehydration' }, selfUse = true, fee = 10,
    },
    vicodin = {
        label = 'Vicodin', item = 'vicodin', route = 'Oral', duration = 1200, class = 'opioid', anim = 'pill',
        effects = { pain = -35, temp = -0.4, hr = -3 }, addiction = { type = 'opioid', gain = 12 }, overdose = { doses = 4, window = 1800 },
        treats = { 'fever' }, prescription = true, dosages = { '5/325 mg', '10/325 mg' }, fee = 70, selfUse = true,
    },
    melatonin = {
        label = 'Melatonin', item = 'melatonin', route = 'Oral', duration = 1800, class = 'hypnotic', anim = 'pill',
        effects = { hr = -4 }, treats = { 'sleep' }, prescription = true, dosages = { '3 mg', '5 mg' }, fee = 15, selfUse = true,
    },
    magnesium = {
        label = 'Magnesium Sulfate', item = 'magnesium', route = 'IV', duration = 300, class = 'antiarrhythmic', anim = 'inject',
        effects = { hr = -6 }, fixesTorsades = true, fee = 110,
    },
    amiodarone = {
        label = 'Amiodarone', item = 'amiodarone', route = 'IV', duration = 300, class = 'antiarrhythmic', anim = 'inject',
        effects = { hr = -10, sys = -6 }, defibBonus = true, fee = 160,
    },
    aspirin = {
        label = 'Aspirin (chewable)', item = 'aspirin', route = 'Oral', duration = 1800, class = 'antiplatelet', anim = 'pill',
        effects = { pain = -5 }, treats = { 'mi' }, dosages = { '300 mg' }, fee = 15, selfUse = true,
    },
    nitroglycerin = {
        label = 'Nitroglycerin Spray', item = 'nitroglycerin', route = 'Sublingual', duration = 600, class = 'vasodilator', anim = 'pill',
        effects = { pain = -25, sys = -18, hr = 6 }, treats = { 'mi' }, prescription = true, dosages = { '0.4 mg' }, fee = 45, selfUse = true,
    },
    alteplase = {
        label = 'Alteplase (clot buster)', item = 'alteplase', route = 'IV', duration = 900, class = 'thrombolytic', anim = 'inject',
        effects = { sys = -6 }, treats = { 'stroke', 'mi' }, fee = 650,
    },
    thermal_blanket = {
        label = 'Thermal Blanket', item = 'thermal_blanket', route = 'External', duration = 900, class = 'warming', anim = 'check',
        effects = { temp = 1.2 }, warming = true, treats = { 'warming' }, fee = 30, selfUse = true,
    },
}
