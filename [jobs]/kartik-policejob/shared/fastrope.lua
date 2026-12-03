Config.FastRope = {
    Enabled = true,
    Perm = 'fastrope',

    Models = {},
    MinSeat = 1,

    MinHeight = 3.0,
    MaxHeight = 45.0,
    MaxSpeed = 4.0,
    AbortSpeed = 14.0,

    UseNative = true,
    NativeMinHeight = 8.0,
    NativeMinRopeHeight = 10.0,

    SlideSpeed = 6.5,
    BrakeSpeed = 1.8,
    SlideAccel = 9.0,
    StartDrop = 0.9,
    HangOut = 0.32,
    ReleaseHeight = 1.55,

    RopeType = 2,
    MaxRopeLength = 55.0,
    RopeSlack = 0.4,
    RopeRange = 300.0,
    LandedStowMs = 4000,
    LandedHeight = 1.6,

    DoorOutset = 0.85,
    DoorUp = 0.95,
    SeatBones = { left = 'seat_dside_r', right = 'seat_pside_r' },
    Anchors = {},

    CooldownMs = 4000,
    ThrowMs = 900,

    Keys = { Rope = 74, Descend = 38, Brake = 33 },

    Anims = {
        throw = {
            { dict = 'mp_common', clip = 'givetake1_a' },
        },
        slide = {
            { dict = 'missrappel', clip = 'rope_slide' },
            { dict = 'missrappel', clip = 'rappel_loop' },
            { dict = 'missrappel', clip = 'rappel_idle' },
            { dict = 'random@arrests', clip = 'idle_2_hands_up' },
            { dict = 'random@mugging3', clip = 'handsup_standing_base' },
        },
        land = {
            { dict = 'missrappel', clip = 'rappel_land' },
            { dict = 'move_fall', clip = 'land_roll' },
        },
    },

    Sounds = {
        throw = { name = 'Activate_Trap', set = 'DLC_AW_Trap_Controller_Sounds' },
    },
}
