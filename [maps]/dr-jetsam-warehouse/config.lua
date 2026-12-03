Config = Config or {}

-- ════════════════════════════════════════════════════════════════════════════
--  WAREHOUSE 2 — forklift lift platforms   (OPEN config)
--  Same engine as the JetSam / MRPD elevators: server-owned state, network-time synced
--  rides, the rider carried by a physics-driven platform (on foot or in a forklift).
-- ════════════════════════════════════════════════════════════════════════════

Config.Platforms = {
    Debug = false,

    Interior  = { coords = vector3(1197.37, -3153.94, 6.50), name = 'prompt_jetsamwh2_int' },
    EntitySet = 'lifts',              -- baked platforms, hidden while the moving ones run

    Model = 'prompt_jetsam_wh_platform_anim',

    Levels = { down = 4.393908, up = 5.967894 },   -- platform origin Z (from the 'lifts' set)

    MsPerUnit   = 3000,               -- ms per vertical metre -> ~4.7 s per stroke
    BezierCurve = 'easeBoth',         -- 'linear' | 'easeIn' | 'easeOut' | anything else = ease both

    StateBagPrefix = 'jetsam_wh_platform_',

    UseTarget      = true,            -- ox_target on the two control boxes when ox_target is running
    TargetRadius   = 0.45,
    TargetDistance = 3.0,
    -- Control boxes on the platform's corner posts (platform-local, metres).
    Controls = {
        vector3(-2.598, -2.393, 0.80),
        vector3(2.598, 1.275, 0.80),
    },

    -- Who counts as on the platform (platform-local box). Riders are carried; everyone else
    -- just watches it move.
    RiderBox = { min = vector3(-2.66, -3.61, -0.50), max = vector3(2.66, 2.49, 3.00) },

    -- Where the [E] prompt shows: the rider box + 2.5 m past both open ends (front / back, no
    -- sides: the next bay is only 2.7 m away), reaching down to the lower floor so it can be
    -- called from either level.
    PromptBox = { min = vector3(-2.66, -6.11, -2.00), max = vector3(2.66, 4.99, 3.00) },

    -- prompt-dock crane hoist loop
    Sound = { ambientBank = 'Crane', set = 'CRANE_SOUNDS', name = 'Move_U_D', speed = 0.9 },

    Bays = {
        { coords = vector2(1197.374917, -3165.933164), heading = 90.0, start = 'down' },
        { coords = vector2(1197.374917, -3157.922666), heading = 90.0, start = 'up' },
        { coords = vector2(1197.374917, -3149.855527), heading = 90.0, start = 'down' },
        { coords = vector2(1197.374917, -3141.955137), heading = 90.0, start = 'up' },
    },

    Text = {
        raise       = '[E] Raise platform',
        lower       = '[E] Lower platform',
        moving      = 'Platform moving…',
        targetRaise = 'Raise platform',
        targetLower = 'Lower platform',
    },
}
