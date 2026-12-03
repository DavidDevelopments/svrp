Config = Config or {}

Config.HandTools = {
    enabled = true,
    bone = 57005,
    pos = { 0.09, 0.03, -0.02 },
    rot = { 0.0, 0.0, -90.0 },
    adjustCommand = 'handtooladjust',
    tools = {
        bandage = { model = 'kartik_bandage' },
        gauze = { model = 'kartik_gauze' },
        pressure_dressing = { model = 'kartik_gauze' },
        hemostatic_gauze = { model = 'kartik_gauze' },
        clean_wound = { model = 'kartik_gauze' },
        burn_dressing = { model = 'kartik_gauze' },
        tourniquet = { model = 'kartik_tourniquet' },
        irrigate_wound = { model = 'kartik_saline' },
        suture = { model = 'kartik_needleholder' },
        remove_cast = { model = 'kartik_shears' },
        chest_seal = { model = 'kartik_chestseal' },
        needle_decompression = { model = 'kartik_syringe' },
        pericardiocentesis = { model = 'kartik_syringe' },
        chest_drain = { model = 'kartik_scalpel' },
        skin_graft = { model = 'kartik_scalpel' },
        iv = { model = 'kartik_syringe' },
        ['tool:pulse_oximeter'] = { model = 'kartik_fingerclip' },
        ['tool:stethoscope'] = { model = 'kartik_stethoscope' },
        ['tool:ultrasound'] = { model = 'kartik_ultrasound_probe' },
        ['tool:penlight'] = { model = 'kartik_penlight' },
        ['tool:glucometer'] = { model = 'kartik_glucometer' },
        ['med:naloxone'] = { model = 'kartik_naloxone' },
        ['med:epinephrine'] = { model = 'kartik_epipen' },
        inject = { model = 'kartik_syringe' },
        transfuse = { model = 'kartik_bloodbag' },
        plate = { model = 'kartik_armor_plate' },
        ifak = { model = 'kartik_ifak_open' },
        scalpel = { model = 'kartik_scalpel' },
        forceps = { model = 'kartik_forceps' },
        needleholder = { model = 'kartik_needleholder' },
        syringe = { model = 'kartik_syringe' },
        bloodtube = { model = 'kartik_bloodtube' },
    },
}

Config.XrayAim = {
    enabled = true,
    models = { 'kartik_xray_arm' },
    radius = 6.0,
    startOffset = 0.55,
    speed = 0.45,
    tolerance = 0.07,
    falloff = 0.35,
    camHeight = 2.3,
    timeLimit = 30,
}

Config.LabBench = {
    enabled = true,
    radius = 8.0,
    reach = 1.4,
    centrifuges = { 'kartik_centrifuge' },
    analyzers = { 'kartik_blood_analyzer' },
    tubeModel = 'kartik_bloodtube',
    centrifugeSlot = { 0.0, 0.0, 0.32 },
    analyzerSlot = { 0.12, 0.0, 0.30 },
    spinShare = 0.4,
}

Config.SurgeryTools = {
    enabled = true,
    steps = {
        extraction = { false, 'scalpel', 'forceps', 'forceps', 'forceps', 'forceps', 'needleholder' },
        fixation = { 'scalpel', 'forceps', false, false, 'needleholder' },
        embolization = { 'syringe', false, false, false },
        suture = { 'needleholder' },
        iv = { 'syringe' },
    },
}

Config.SurgerySite = {
    enabled = true,
    inserts = { abdomen = 'kartik_incision_abdomen', chest = 'kartik_incision_chest', limb = 'kartik_incision_limb' },
    zones = { abdomen = 'abdomen', chest = 'chest', larm = 'limb', rarm = 'limb', lleg = 'limb', rleg = 'limb' },
    drapeLift = 0.006,
    torsoLift = 0.16,
    limbLift = 0.07,
    procedures = {
        extraction = { stages = { 1, 1, 2, 3, 3, 3, 3 }, props = { retractor = { 4, 6 }, hemostat = { 4, 6 }, fragment = { 7, 99 } } },
        fixation = { stages = { 1, 2, 3, 3, 3 }, props = { retractor = { 3, 4 }, plate = { 4, 5 } } },
    },
    props = {
        retractor = { model = 'kartik_retractor_weitlaner', offset = { 0.0, -0.13, 0.012 }, rot = 0.0,
            abdomen = { model = 'kartik_retractor_balfour', offset = { 0.0, 0.0, 0.0 }, rot = 0.0 } },
        hemostat = { model = 'kartik_hemostat', offset = { 0.10, -0.04, 0.004 }, rot = 20.0 },
        fragment = { model = 'kartik_bullet_fragment', offset = { -0.09, 0.06, 0.006 }, rot = 0.0 },
        plate = { model = 'kartik_bone_plate', offset = { 0.0, 0.0, -0.012 }, rot = 0.0,
            abdomen = { model = 'kartik_bone_plate', offset = { 0.0, 0.0, -0.03 }, rot = 0.0 } },
    },
}

Config.FieldKit = {
    traumaCase = {
        enabled = true,
        model = 'kartik_traumacase_open',
        offset = { 0.65, 0.25 },
    },
    aed = {
        enabled = true,
        model = 'kartik_aed',
        offset = { -0.55, 0.35 },
        pads = { model = 'kartik_aed_pads', bone = 24818, pos = { 0.0, 0.12, 0.0 }, rot = { 0.0, 90.0, 0.0 } },
        removeAfter = 120,
    },
    bloodBag = {
        enabled = true,
        model = 'kartik_bloodbag',
        standModels = { 'kartik_ivstand' },
        hook = { -0.06, 0.0, 1.64 },
        radius = 3.0,
    },
}

Config.TheatreProps = {
    enabled = true,
    drape = { model = 'kartik_surgical_drape', along = 0.35, height = 0.14 },
    tray = { model = 'kartik_instrument_tray', along = -1.15, side = 0.0 },
    light = { model = 'kartik_surgical_light', along = 0.2, side = -1.25 },
    machine = { model = 'kartik_anaesthesia_machine', along = 1.35, side = 0.35 },
    screenCloth = false,
}

Config.HospitalEquipment = {
    'kartik_xray_arm', 'kartik_lightbox', 'kartik_ultrasound', 'kartik_centrifuge', 'kartik_blood_analyzer',
    'kartik_tuberack', 'kartik_anaesthesia_machine', 'kartik_surgical_light', 'kartik_instrument_tray',
    'kartik_aed_cabinet', 'kartik_oxygen_tank', 'kartik_ivstand', 'kartik_tv_stand',
}

Config.PublicAed = {
    enabled = true,
    model = 'kartik_aed_cabinet',
    carryModel = 'kartik_aed',
    carry = { bone = 57005, pos = { 0.30, 0.0, -0.02 }, rot = { 0.0, -90.0, 90.0 } },
    joules = 200,
    analyseTime = 5000,
    returnAfter = 10,
    restockMinutes = 5,
    cabinets = {},
}
