Config = Config or {}

Config.Anaesthesia = {
    enabled = true,
    mode = 'auto',
    radius = 4.0,
    band = { 40, 60 },
    goodShare = 0.7,
    extraBloodLoss = 450,
    wakeChance = 30,
    anim = { dict = 'missfam4', clip = 'base', flag = 49 },
    prop = { model = 'p_amb_clipboard_01', bone = 36029, pos = { 0.16, 0.08, 0.1 }, rot = { -130.0, -50.0, 0.0 } },
}

Config.SurgeryView = {
    enabled = true,
    fov = 38.0,
    height = 1.15,
    prepSteps = { 'Patient and procedure confirmed', 'Skin cleaned with antiseptic', 'Sterile drapes placed', 'Instruments counted' },
    closeSteps = { 'Instruments counted', 'Wound closed', 'Dressing applied' },
    stepTime = 1100,
    bodyWindow = false,
    scene3d = {
        enabled = true,
        zones = { chest = true },
        fov = 40.0,
        height = 0.46,
    },
}
