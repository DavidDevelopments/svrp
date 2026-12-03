--[[ Check-in, discharge, billing, insurance, lockers, uniforms, terminals ]]
Config = Config or {}

Config.CheckIn = {
    enabled = true,
    price = 1000,
    account = 'bank',
    toSociety = true,

    -- Check-in is DISABLED when this many medics (or more) are on duty in the whole city. false = ignore
    maxMedicsOnDuty = 3,

    -- check-in disabled while `count` on-duty medics are within `radius` m of the desk
    nearbyMedics = { enabled = true, radius = 40.0, count = 1 },

    canPayForOthers = true,      -- check in a downed player you brought to the desk
    baseTime = 15,               -- seconds in bed
    timePerInjury = 4,           -- extra seconds per injured body part
    curesDiseases = false,       -- AI treatment also cures diseases?
    castFractures = true,        -- broken arms / legs leave in a cast (neck in a collar) and heal over Config.Healing.castHeal; false = healed on the spot
    giveAid = true,              -- a leg cast leaves with the crutch / wheelchair Config.MobilityAids.legFractures needs (put to use with Discharge.equipAid)
    bedCamera = true,
    -- numbered tickets with a triage colour, listed on the waiting room TV; with medics around the desk hands out a ticket to wait for one
    tickets = { enabled = true, prefix = 'A', keepMinutes = 45 },

    -- "Describe symptoms" at the desk: with medics available it pages them, otherwise the desk doctor diagnoses and prescribes
    consultation = {
        enabled = true,
        price = 250,            -- consultation fee (check-in insurance cover applies)
        referWhenMedics = 1,    -- this many available medics (or more) = page them instead of diagnosing. false = always diagnose
        pageCooldown = 60,      -- seconds between pages from one player
        days = 7,               -- prescription validity
    },
}

Config.Discharge = {
    options = {
        { id = 'fit',        label = 'Fit – no restrictions',          minutes = 0 },
        { id = 'rest',       label = 'Rest – no running or jumping',   minutes = 10 },
        { id = 'crutch',     label = 'Crutches required',              minutes = 15, giveItem = 'crutch' },
        { id = 'wheelchair', label = 'Wheelchair required',            minutes = 10, giveItem = 'wheelchair' },
    },
    default = 'rest',
    maxMinutes = 120,       -- the medic sets each patient's duration on discharge (minutes above are the default), up to this
    equipAid = true,        -- crutch / wheelchair orders: the aid is put in hand / the patient seated, not just given as an item
    autoBill = true,       -- suggests a bill based on treatments performed
    billPercentToMedic = 25, -- % of the paid bill paid to the medic (rest goes to society)

    -- true = pay the medic from society when an external bill is sent | false = the billing resource's own commission
    externalCommission = false,
}

Config.Billing = {
    enabled = true,
    maxAmount = 25000,
    account = 'bank',
}

Config.Insurance = {
    enabled = true,
    account = 'bank',
    toSociety = true,
    -- plans, prices and what they discount are managed in the EMS tablet (permission "Insurance plans")
}

Config.Lockers = { slots = 40, weight = 120000 }

-- components / props: [id] = { drawable, texture }
Config.Uniforms = {
    {
        label = 'Paramedic',
        grade = 0,
        male = {
            components = { [3] = { 85, 0 }, [4] = { 96, 0 }, [6] = { 25, 0 }, [8] = { 129, 0 }, [11] = { 250, 0 } },
            props = {},
        },
        female = {
            components = { [3] = { 109, 0 }, [4] = { 99, 0 }, [6] = { 24, 0 }, [8] = { 159, 0 }, [11] = { 258, 0 } },
            props = {},
        },
    },
    {
        label = 'Doctor',
        grade = 2,
        male = {
            components = { [3] = { 90, 0 }, [4] = { 24, 0 }, [6] = { 10, 0 }, [8] = { 31, 0 }, [11] = { 118, 0 } },
            props = {},
        },
        female = {
            components = { [3] = { 101, 0 }, [4] = { 23, 0 }, [6] = { 29, 0 }, [8] = { 38, 0 }, [11] = { 114, 0 } },
            props = {},
        },
    },
}

Config.Terminals = {
    enabled = true,
    renderDistance = 12.0,   -- the in-world screen is drawn within this distance
    boardInterval = 2000,    -- ms between server checks of the board; screens only get it when something changed
    screenMode = 'tv',       -- 'tv' = TV prop with the board on its screen, 'floating' = floating screen, false = no world screen

    -- kartik_tv_* come from kartik-ambulancejob-props; a board can pick its own size in the creator
    tvModel = 'kartik_tv_55',

    tvModels = { 'kartik_tv_32', 'kartik_tv_43', 'kartik_tv_55', 'kartik_tv_65' },

    -- TV glass: offset from the TV origin (x right, y forward, z up), width / height in metres
    tvScreens = {
        kartik_tv_32 = { offset = { 0.0, 0.0745, 0.009 }, width = 0.7084, height = 0.3985 },
        kartik_tv_43 = { offset = { 0.0, 0.0745, 0.009 }, width = 0.9519, height = 0.5355 },
        kartik_tv_55 = { offset = { 0.0, 0.0745, 0.009 }, width = 1.2176, height = 0.6849 },
        kartik_tv_65 = { offset = { 0.0, 0.0745, 0.009 }, width = 1.4390, height = 0.8094 },
    },

    -- 'glass' = sharp board on the TV glass | 'rendertarget' = the model's own screen texture (low resolution)
    tvDraw = 'glass',
    tvAdjustCommand = 'tvadjust', -- Config.Debug or admins: only needed for TV models missing from tvScreens (ENTER prints the line to F8)
    tvRenderTarget = nil,    -- rendertarget: nil = looked up from tvModel; set it for custom TV models
    tvOffset = { 0.0, 0.0, 1.9 }, -- TV position from the terminal point when it has no own TV position (x right, y forward, z up)
    tvHeading = 0.0,         -- extra rotation added to the point heading
    screenOffset = { 0.0, 0.0, 1.2 }, -- 'floating' only
    screenSize = 0.32,       -- 'floating' only
    maxScreens = 1,
    transportSpeed = 22.0,   -- m/s used to estimate ETA when the ambulance is not moving
    transportTimeout = 900,  -- seconds before a pre-alert expires
    arrivalRadius = 35.0,    -- pre-alert clears when the medic arrives this close to the hospital
    codeBlueAlarm = { name = 'Beep_Red', set = 'DLC_HEIST_HACKING_SNAKE_SOUNDS', range = 20 }, -- sound at the board while its hospital has a code blue (false = silent)
}

-- imaging screens (hospital creator: "Imaging screen" on a wall or on a rolling stand): mirror the x-ray / CT workstation live
Config.ImagingScreens = {
    enabled = true,
    renderDistance = 15.0,     -- the screen is drawn within this distance
    maxScreens = 2,            -- live screens at once per player (nearest first)
    linkDistance = 8.0,        -- a screen shows a scanner (x-ray / CT / MRI table) within this distance
    onePerTable = true,        -- true = every table is shown on its own nearest screen only; false = a screen shows its nearest table even if another screen does too
    holdSeconds = 300,         -- the last film stays up this long after the exam
    tvModel = 'kartik_tv_55',
    standModels = { 'kartik_tv_stand' },   -- first that is streamed (kartik-ambulancejob-props)
    standMount = { 0.0, 0.075, 1.45 },   -- TV back panel on the stand's plate (x right, y forward, z up from the floor)
}
