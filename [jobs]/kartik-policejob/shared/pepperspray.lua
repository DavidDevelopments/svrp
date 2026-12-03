Config.PepperSpray = {
    Enabled = true,
    Item = 'pepper_spray',
    Prop = 'kpj_pepperspray',
    PropBone = 57005,
    PropOffset = vector3(0.10, 0.03, -0.02),
    PropRot = vector3(-90.0, 0.0, 0.0),
    Fallback = {
        Prop = 'ng_proc_spraycan01b',
        PropBone = 57005,
        PropOffset = vector3(0.12, 0.03, -0.02),
        PropRot = vector3(-80.0, 0.0, 0.0),
    },
    Anim = { dict = 'anim@mp_player_intmenu@key_fob@', clip = 'fob_click', phase = 0.35 },

    CapacityMs = 12000,
    Range = 3.5,
    ConeDegrees = 24.0,
    DosePerHit = 14,
    BackOfHeadFactor = 0.25,
    MaxDose = 100,
    NoAimDose = 60,
    DecaySeconds = 30,
    WaterDecayMultiplier = 4.0,
    RainDecayMultiplier = 1.5,
    ImmuneMasks = {},

    NPCFlee = true,
    CoughAnim = { dict = 'timetable@gardener@smoking_joint', clip = 'idle_cough' },

    Particle = { Dict = 'core', Name = 'ent_sht_extinguisher', Scale = 0.3, Color = { 1.0, 0.55, 0.2 } },
    PutAwayControl = 194,
}
