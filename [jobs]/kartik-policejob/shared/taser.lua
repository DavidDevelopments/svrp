Config.Taser = {
    Enabled = true, -- false = use a third-party taser instead

    Cartridges = 3,
    StartLoaded = true,
    ReloadMs = 2200,
    Range = 10.0,
    WireLength = 11.5,
    SpreadDegrees = 8.0,
    MovingMissChance = 0.2,
    MovingSpeed = 4.0,

    RideMs = 5000,
    ExtraCycles = 3,
    RecoverMs = 6000,
    LinkMaxMs = 60000,
    AffectNPCs = true,

    DriveStun = {
        Enabled = true,
        Range = 1.4,
        Ms = 2500,
        CooldownMs = 1500,
    },

    Probes = {
        StayIn = true,
        AutoRemoveMs = 600000,
        RemoveMs = 4000,
        SelfRemove = true,
        SelfRemoveMs = 6000,
        Bleed = true,
        BleedIntervalMs = 30000,
    },

    Wire = {
        Color = { 190, 120, 60, 220 },
        Sag = 0.45,
        Segments = 10,
        DrawDistance = 60.0,
        MissLingerMs = 4000,
    },

    ScreenEffect = 'Dont_tazeme_bro',
    ShakeAmount = 0.6,
}
