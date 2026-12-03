--[[ Diagnostic tools, hospital tests and the blood bank ]]
Config = Config or {}

-- reveals = vitals shown after measuring, item = required tool (not consumed, false = hands only), exam = hands-on check (Assess.tsx)
Config.Diagnostics = {
    freeInHospital = true,      -- hospital equipment is available without carrying tools
    freeNearAmbulance = true,   -- ambulance equipment counts as carried tools (within 8m)
    medbagCounts = true,        -- items inside a nearby deployed medical bag can be used
    exams = { pulseTolerance = 20, breathTolerance = 6 }, -- how far (bpm %, breaths/min) a counted rate may be off
    tools = {
        pulse_check    = { label = 'Pulse Check', item = false, reveals = { 'pulse' }, duration = 3000, anim = 'check', exam = 'pulse' },
        airway_check   = { label = 'Airway & Breathing', item = false, reveals = { 'airway', 'rr' }, duration = 4000, anim = 'check', exam = 'breathing' },
        pulse_oximeter = { label = 'Pulse Oximeter', item = 'pulse_oximeter', reveals = { 'hr', 'spo2' }, duration = 3000, anim = 'check' },
        bp_cuff        = { label = 'Blood Pressure Cuff', item = 'bp_cuff', reveals = { 'bp' }, duration = 5000, anim = 'check' },
        thermometer    = { label = 'Thermometer', item = 'thermometer', reveals = { 'temp' }, duration = 3000, anim = 'check' },
        stethoscope    = { label = 'Stethoscope', item = 'stethoscope', reveals = { 'lungs', 'heart' }, duration = 5000, anim = 'stethoscope', exam = 'auscultation' },
        ultrasound     = { label = 'Ultrasound (FAST)', item = 'ultrasound', reveals = { 'fast' }, duration = 6000, anim = 'check', exam = 'ultrasound' },
        penlight       = { label = 'Penlight', item = 'penlight', reveals = { 'pupils' }, duration = 3000, anim = 'check' },
        glucometer     = { label = 'Glucometer', item = 'glucometer', reveals = { 'glucose' }, duration = 4000, anim = 'check' },
    },
}

-- kind: imaging | blood | culture | dna (these need a sample: sampleItem, default blood_tube) | surgery; tests can share a station
Config.HospitalTests = {
    xray = {
        label = 'X-Ray', station = 'xray', kind = 'imaging', duration = 8000, minigame = 'scan', fee = 250,
        viewer = 'xray', -- radiograph workstation (Config.Imaging) instead of the minigame; false = minigame
        detects = { 'fracture' },
    },
    ct = {
        label = 'CT Scan', station = 'ct', kind = 'imaging', duration = 9000, minigame = 'scan', fee = 450,
        viewer = 'ct',
        detects = { 'fracture', 'internal', 'concussion', 'pneumo', 'tamponade' },
    },
    mri = {
        label = 'MRI Scan', station = 'mri', kind = 'imaging', duration = 12000, minigame = 'hold', fee = 600,
        viewer = 'mri', -- read automatically like CT: concussion / brain bleed, spinal cord, bleeding in chest or belly, bone bruising
        detects = { 'internal', 'concussion', 'fracture', 'infection' },
    },
    bloodtest = {
        label = 'Blood Test', station = 'lab', kind = 'blood', duration = 10000, minigame = 'pipette', fee = 180,
        requiresSample = true,  -- a blood sample (blood_tube) must be taken from the patient first
        detects = { 'bloodtype', 'wbc', 'glucose', 'toxicology', 'diseases' },
    },
    culture = {
        label = 'Blood Culture', station = 'lab', kind = 'culture', duration = 14000, minigame = 'pipette', fee = 300,
        requiresSample = true,
        detects = { 'bacterial', 'sepsis', 'infection' },
    },
    -- identifies a dead body from a DNA swab (permadeath)
    dna = {
        label = 'DNA Analysis', station = 'lab', kind = 'dna', duration = 12000, minigame = 'pipette', fee = 350,
        requiresSample = true, sampleItem = 'dna_sample',
    },
    surgery = {
        label = 'Surgery', station = 'surgery', kind = 'surgery', duration = 20000, minigame = 'surgery', fee = 2500,
        requiresSedation = true, grade = 'surgery',
        treats = { 'internal', 'shrapnel' },
        bloodLoss = 300, failBloodLoss = 700, -- ml lost on a successful / failed operation
    },
}

-- radiograph workstation: which film each body zone shows (web/images/medical/<image>_normal.webp); the break is drawn on it along `bones`.
-- fracture = where the break is on the film: x, y, radius as fractions of the width / height (the medic must click it).
-- crack = no fracture film for this zone: the normal film gets a drawn crack there. flip = mirrored (left limbs).
Config.Imaging = {
    exposure = 1400,    -- ms per image taken
    filmItem = 'xray_film', -- an x-ray gives the medic its films, read on a lightbox (false = no film item)
    zones = {
        head    = { image = 'xray/head',   bones = 'skull' },
        neck    = { image = 'xray/chest',  bones = 'cspine' },
        chest   = { image = 'xray/chest',  bones = 'ribs' },
        abdomen = { image = 'xray/pelvis', bones = 'pelvis' },
        rarm    = { image = 'xray/arm',    bones = 'arm' },
        larm    = { image = 'xray/arm',    bones = 'arm', flip = true },
        rleg    = { image = 'xray/leg',    bones = 'leg' },
        lleg    = { image = 'xray/leg',    bones = 'leg', flip = true },
    },
    -- drawn fractures: the break is drawn on the normal film, somewhere along one of these bone shafts
    -- { x1, y1, x2, y2, width[, flat] } as fractions of the film (flat = 1: a closed crack has no step, e.g. skull); where it lands is stored with the fracture, so every film shows the same break
    bones = {
        skull = { -- along the vault, the crack runs across its edge
            { 0.400, 0.085, 0.230, 0.140, 0.070, 1 },
            { 0.180, 0.170, 0.120, 0.300, 0.070, 1 },
            { 0.600, 0.085, 0.770, 0.140, 0.070, 1 },
            { 0.820, 0.170, 0.880, 0.300, 0.070, 1 },
        },
        cspine = {
            { 0.500, 0.020, 0.500, 0.120, 0.090 }, -- lower neck vertebrae, top of the chest film
        },
        ribs = { -- lateral rib shafts, fitted to the film's bright ridges
            { 0.760, 0.322, 0.845, 0.365, 0.018 },
            { 0.760, 0.392, 0.845, 0.443, 0.018 },
            { 0.760, 0.488, 0.845, 0.535, 0.018 },
            { 0.760, 0.666, 0.845, 0.721, 0.018 },
            { 0.240, 0.261, 0.155, 0.308, 0.018 },
            { 0.240, 0.325, 0.155, 0.372, 0.018 },
            { 0.240, 0.400, 0.155, 0.442, 0.018 },
            { 0.240, 0.483, 0.155, 0.534, 0.018 },
        },
        pelvis = {
            { 0.235, 0.630, 0.180, 0.675, 0.055 }, -- femoral necks
            { 0.765, 0.630, 0.820, 0.675, 0.055 },
            { 0.170, 0.800, 0.172, 0.970, 0.060 }, -- upper femoral shafts
            { 0.829, 0.800, 0.831, 0.970, 0.060 },
        },
        arm = {
            { 0.490, 0.170, 0.489, 0.360, 0.038 }, -- humerus
            { 0.467, 0.510, 0.467, 0.680, 0.022 }, -- ulna
            { 0.495, 0.520, 0.512, 0.680, 0.024 }, -- radius
        },
        leg = {
            { 0.512, 0.400, 0.511, 0.820, 0.066 }, -- tibia
            { 0.410, 0.400, 0.438, 0.800, 0.030 }, -- fibula
        },
    },
    -- CT shows its own cross-sections, never x-ray films: only the regions listed here can be scanned
    -- (arms and legs go to x-ray, as in a real ER). findings in scanned regions are read automatically
    ct = {
        head  = { image = 'scan/ct_head' },
        chest = { image = 'scan/ct_chest' },
    },
    -- MRI: one normal scan per region, findings drawn on it (web/images/medical/<image>.webp).
    -- findings = which site list below each kind of injury is drawn along (drawn bright, as on the fluid-sensitive trauma sequence)
    mri = {
        head    = { image = 'scan/mri_head',   seq = 'T1 · Sagittal', findings = { fracture = 'skull', concussion = 'brain', internal = 'subdural' } },
        neck    = { image = 'scan/mri_neck',   seq = 'T2 · Sagittal', findings = { fracture = 'cspine', cord = 'cord' } },
        chest   = { image = 'scan/mri_chest',  seq = 'T1 · Coronal', findings = { fracture = 'ribs', internal = 'chest' } },
        abdomen = { image = 'scan/mri_pelvis', seq = 'T1 · Coronal', findings = { fracture = 'pelvis', internal = 'pelvis_fluid' } },
        rarm    = { image = 'scan/mri_arm',    seq = 'T1 · Coronal', findings = { fracture = 'arm' } },
        larm    = { image = 'scan/mri_arm',    seq = 'T1 · Coronal', findings = { fracture = 'arm' }, flip = true },
        rleg    = { image = 'scan/mri_leg',    seq = 'T1 · Coronal', findings = { fracture = 'leg' } },
        lleg    = { image = 'scan/mri_leg',    seq = 'T1 · Coronal', findings = { fracture = 'leg' }, flip = true },
    },
    -- where MRI findings sit: { x1, y1, x2, y2, size } as fractions of that scan. Fracture lists keep the order of
    -- Config.Imaging.bones, so a break is on the same bone, the same way along it, as on the x-ray
    mriSites = {
        skull = { -- same four spots as the x-ray skull, on the side view of the vault
            { 0.300, 0.115, 0.440, 0.065, 0.030 },
            { 0.210, 0.200, 0.180, 0.330, 0.030 },
            { 0.560, 0.060, 0.720, 0.085, 0.030 },
            { 0.840, 0.190, 0.890, 0.330, 0.030 },
        },
        brain = { -- contusions: frontal, parietal, occipital, under the frontal lobe
            { 0.300, 0.220, 0.400, 0.180, 0.050 },
            { 0.520, 0.160, 0.660, 0.170, 0.050 },
            { 0.740, 0.250, 0.800, 0.350, 0.050 },
            { 0.280, 0.320, 0.340, 0.380, 0.045 },
        },
        subdural = { -- a bleed lies against the inside of the skull
            { 0.320, 0.160, 0.460, 0.120, 0.025 },
            { 0.550, 0.120, 0.700, 0.150, 0.025 },
            { 0.780, 0.230, 0.820, 0.350, 0.025 },
        },
        cspine = { { 0.410, 0.280, 0.490, 0.860, 0.090 } },
        cord   = { { 0.490, 0.280, 0.575, 0.860, 0.030 } }, -- the cord behind the same vertebra
        ribs = { -- chest wall at the height of the x-ray ribs
            { 0.825, 0.310, 0.830, 0.350, 0.025 },
            { 0.830, 0.390, 0.835, 0.430, 0.025 },
            { 0.835, 0.480, 0.835, 0.520, 0.025 },
            { 0.830, 0.650, 0.825, 0.690, 0.025 },
            { 0.180, 0.260, 0.175, 0.300, 0.025 },
            { 0.175, 0.330, 0.170, 0.370, 0.025 },
            { 0.170, 0.400, 0.165, 0.440, 0.025 },
            { 0.165, 0.490, 0.165, 0.530, 0.025 },
        },
        chest = { -- blood at the lung bases, around the liver and the spleen
            { 0.220, 0.600, 0.300, 0.580, 0.050 },
            { 0.660, 0.600, 0.740, 0.620, 0.050 },
            { 0.190, 0.720, 0.220, 0.850, 0.050 },
            { 0.780, 0.700, 0.800, 0.800, 0.050 },
        },
        pelvis = {
            { 0.235, 0.625, 0.175, 0.665, 0.050 }, -- femoral necks
            { 0.765, 0.625, 0.825, 0.665, 0.050 },
            { 0.195, 0.780, 0.190, 0.960, 0.060 }, -- upper femoral shafts
            { 0.805, 0.780, 0.810, 0.960, 0.060 },
        },
        pelvis_fluid = { -- free blood over the bladder and along the pelvic muscles
            { 0.440, 0.500, 0.560, 0.500, 0.050 },
            { 0.260, 0.220, 0.300, 0.320, 0.050 },
            { 0.700, 0.220, 0.740, 0.320, 0.050 },
        },
        arm = {
            { 0.520, 0.030, 0.520, 0.120, 0.100 }, -- lower humerus (the scan starts at the elbow)
            { 0.455, 0.260, 0.460, 0.780, 0.030 }, -- ulna
            { 0.510, 0.300, 0.540, 0.780, 0.040 }, -- radius
        },
        leg = {
            { 0.515, 0.280, 0.522, 0.800, 0.050 }, -- tibia
            { 0.390, 0.280, 0.440, 0.780, 0.025 }, -- fibula
        },
    },
}

Config.Blood = {
    types = { 'O-', 'O+', 'A-', 'A+', 'B-', 'B+', 'AB-', 'AB+' },
    distribution = { ['O+'] = 38, ['A+'] = 34, ['B+'] = 9, ['O-'] = 7, ['A-'] = 6, ['AB+'] = 3, ['B-'] = 2, ['AB-'] = 1 },
    -- recipient -> donors it can receive
    compatibility = {
        ['O-']  = { 'O-' },
        ['O+']  = { 'O-', 'O+' },
        ['A-']  = { 'O-', 'A-' },
        ['A+']  = { 'O-', 'O+', 'A-', 'A+' },
        ['B-']  = { 'O-', 'B-' },
        ['B+']  = { 'O-', 'O+', 'B-', 'B+' },
        ['AB-'] = { 'O-', 'A-', 'B-', 'AB-' },
        ['AB+'] = { 'O-', 'O+', 'A-', 'A+', 'B-', 'B+', 'AB-', 'AB+' },
    },
    bagItem = 'blood_bag',
    bagAmount = 500,           -- ml restored
    expiryDays = 14,
    donation = { enabled = true, amount = 500, cooldownMinutes = 120, reward = 250, duration = 15000 },
    reaction = { hr = 40, sys = -35, temp = 2.0, blood = -400, deathChance = 15 }, -- incompatible transfusion
    -- shop-bought universal bags (for low population servers). false = donations only
    shopBags = { enabled = true, type = 'O-', price = 400, grade = 1 },
    sampleItem = 'blood_tube',
}
