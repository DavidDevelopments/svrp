Config = Config or {}

-- ════════════════════════════════════════════════════════════════════════════
--  ELEVATORS — JetSam office lifts   (OPEN config)
--  Same engine as the MRPD elevator: server-owned state, network-time synced rides,
--  physics-carried cabin. No floor display; floors are picked with an ox_lib menu.
-- ════════════════════════════════════════════════════════════════════════════

Config.Elevator = {
    -- Elevator type:
    --   'moving' = moving elevators: animated cabin, sliding doors, call buttons, announcer voice
    --   'lifts'  = simple elevators: the static 'lifts' entity set is shown, and [E] at the landing
    --              doors opens a floor menu that teleports you to the chosen floor (nothing moves)
    Mode  = 'moving',
    Debug = false,

    Interior  = { coords = vector3(800.24, -2983.52, 8.50), name = 'prompt_jetsam_int' },
    EntitySet = 'lifts',              -- baked static lifts, hidden while the moving lifts run

    CabinModel = 'prompt_jetsam_prop_elev',    -- same cabin the 'lifts' set uses
    DoorModel  = 'prompt_jetsam_prop_liftdoor', -- same door the 'lifts' set uses (cabin + landing)

    MsPerUnit   = 1400,               -- travel speed (ms per vertical metre) -> ~9.8 s per trip
    BezierCurve = 'linear',           -- 'linear' | 'easeIn' | 'easeOut' | anything else = ease both

    AutoOpenMenu = false,             -- true = floor menu pops the moment you step into the cabin
    UseTarget    = true,              -- ox_target on the call buttons when ox_target is running

    StateBagPrefix = 'jetsam_elevator_',

    -- Cabin Z per floor (building-wide index). Each elevator lists the floors it serves.
    FloorHeights = {
        [1] = 5.037592,
        [2] = 12.015913,
    },
    FloorLabels = {                   -- floor names shown in the menu (translate here)
        [1] = 'Ground Floor',
        [2] = '2nd Floor',
    },

    -- Cabin-local (rotated by the elevator's heading at runtime). Sit just inside the cabin
    -- front, 18 cm behind the landing doors, so the two door sets never touch.
    CabinDoorOffsets = {
        { x = 0.75,  y = -1.36, z = 0.0, heading = 180.0 },
        { x = -0.75, y = -1.36, z = 0.0, heading = 0.0 },
    },

    DoorSlide = 0.72,                 -- metres each leaf slides when opening
    DoorMs    = 1000,                 -- open / close time

    CabinLight = { offsetZ = 2.35, color = { 255, 226, 199 } },   -- in-cabin spotlight (false = off)

    -- move: loop played from the cabin for the ride; stopping it plays the set's own arrival clunk.
    -- Other stock options (swap the line):
    --   { set = 'LIFT_POSH_SOUNDSET', name = 'move', scriptBank = 'LIFTS' }                      -- luxury lift, smoother
    --   { set = 'dlc_ie_garage_elevator_sounds', name = 'elevator_ascending_loop',
    --     scriptBank = 'DLC_IMPORTEXPORT/GARAGE_ELEVATOR' }                                     -- Import/Export car lift, hydraulic
    --   { set = 'freight_elevator_sounds', name = 'motor_01', scriptBank = 'FREIGHT_ELEVATOR' }  -- freight lift, industrial
    --   { set = 'CRANE_SOUNDS', name = 'Move_U_D', ambientBank = 'Crane', speed = 0.9 }          -- prompt-dock crane
    Sounds = {
        move  = { set = 'LIFT_NORMAL_SOUNDSET', name = 'move', scriptBank = 'LIFTS' },   -- GTA passenger lift
        doors = 'MP_PROPERTIES_ELEVATOR_DOORS',
    },

    -- Announcer (Import/Export garage lift voice), played from the cabin. false = off; set any
    -- line to false to skip it. Lines play one after another, never over each other.
    Voice = {
        set          = 'dlc_ie_garage_elevator_sounds',
        scriptBank   = 'DLC_IMPORTEXPORT/GARAGE_ELEVATOR',
        doorsClosing = 'speech_doors_closing',                          -- "Elevator doors closing"
        goingUp      = 'speech_going_up',                               -- "Elevator going up"
        goingDown    = 'speech_going_down',                             -- "Elevator going down"
        floors       = { [1] = 'speech_floor_1', [2] = 'speech_floor_2' },  -- tone + "Level 1" / "Level 2"
        doorsOpening = 'speech_doors_opening',                          -- "Elevator doors opening" (doors open with it)
    },

    -- Call buttons (MRPD button, RT-lit). Place them yourself next to the landing doors.
    -- Every button is its own model, prompt_jetsam_elev_button_<n>, n from Elevators[x].callButtons,
    -- so each one lights on its own (n = the lit cell of the shared texture, 1-4).
    -- Until a floor has its button, [E] in front of the doors calls the lift instead.
    CallButton = {
        model    = 'prompt_jetsam_elev_button_%d',
        distance = 1.2,               -- [E] range when not using ox_target
        light    = true,              -- light the destination's button while the lift travels
        txd      = 'prompt_jetsam_elev_button',
        tex      = 'script_rt_pd_elevator',
    },

    -- Landing doors, exact coords of the 'lifts' entity set (x/y/z, w = heading).
    FloorDoors = {
        [1] = {
            [1] = { coords = vector4(801.783036, -2985.766823, 5.018138, 90.0),  coords2 = vector4(801.783036, -2984.266823, 5.018138, 270.0) },
            [2] = { coords = vector4(801.783036, -2985.766823, 12.000093, 90.0), coords2 = vector4(801.783036, -2984.266823, 12.000093, 270.0) },
        },
        [2] = {
            [1] = { coords = vector4(801.783036, -2982.775124, 5.018138, 90.0),  coords2 = vector4(801.783036, -2981.275124, 5.018138, 270.0) },
            [2] = { coords = vector4(801.783036, -2982.775124, 12.000093, 90.0), coords2 = vector4(801.783036, -2981.275124, 12.000093, 270.0) },
        },
    },

    Elevators = {
        {
            id = 1,
            name = 'JetSam Elevator 1',
            baseCoords = vector3(800.241288, -2985.016823, 5.037592),
            heading = 90.0,
            floors = { 1, 2 },
            callButtons = { [1] = 1, [2] = 2 },   -- floor -> button model number
            motion = 'velocity',      -- physics-carried ride (omit = per-frame teleport)
            spawnZone  = { coords = vector3(800.24, -2985.02, 8.50), radius = 60.0 },
            callZone   = { coords = vec3(803.15, -2985.02, 9.80), size = vec3(2.5, 2.8, 11.0), rotation = 0.0 },
            insideZone = { coords = vec3(800.30, -2985.02, 9.80), size = vec3(2.4, 2.4, 11.0), rotation = 0.0 },
            -- 'lifts' mode: [E] point + teleport destination per floor (in front of the doors)
            landings = {
                [1] = vector4(802.70, -2985.02, 5.04, 270.0),
                [2] = vector4(802.70, -2985.02, 12.02, 270.0),
            },
        },
        {
            id = 2,
            name = 'JetSam Elevator 2',
            baseCoords = vector3(800.241288, -2982.025124, 5.037592),
            heading = 90.0,
            floors = { 1, 2 },
            callButtons = { [1] = 3, [2] = 4 },
            motion = 'velocity',
            spawnZone  = { coords = vector3(800.24, -2982.03, 8.50), radius = 60.0 },
            callZone   = { coords = vec3(803.15, -2982.03, 9.80), size = vec3(2.5, 2.8, 11.0), rotation = 0.0 },
            insideZone = { coords = vec3(800.30, -2982.03, 9.80), size = vec3(2.4, 2.4, 11.0), rotation = 0.0 },
            landings = {
                [1] = vector4(802.70, -2982.03, 5.04, 270.0),
                [2] = vector4(802.70, -2982.03, 12.02, 270.0),
            },
        },
    },

    -- ── Texts (translate here) ─────────────────────────────────────────
    -- Floor names are in FloorLabels above. %s = a floor name, %d = a floor number.
    Text = {
        title       = 'Elevator',               -- floor menu title (both modes)
        goTo        = 'Go to %s',               -- floor menu option description
        floor       = 'Floor %d',               -- floor name when FloorLabels has none
        useLift     = '[E] Use elevator',       -- 'lifts' mode: at the landing doors
        selectFloor = '[E] Select floor',       -- 'moving' mode: inside the cabin
        call        = '[E] Call elevator',      -- 'moving' mode: at the landing doors
        callTarget  = 'Call elevator (%s)',     -- 'moving' mode: ox_target label on a call button
        moving      = 'Elevator is moving…',    -- 'moving' mode: while the lift travels
    },
}
