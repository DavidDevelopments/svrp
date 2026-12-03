--[[ Distress calls, code blue, pager and unit blips ]]
Config = Config or {}

Config.Dispatch = {
    code = '10-52',
    blip = { sprite = 153, color = 1, scale = 1.1, duration = 300 },
    sound = true,
    autoRemoveOnRevive = true,
    codeBlue = { enabled = true, cooldown = 90 }, -- alerts when a monitored patient becomes critical
    call = { enabled = true, cooldown = 120, expiry = 600, maxLength = 120 }, -- Config.Commands.callEms: conscious players call EMS with a short description
}

Config.Pager = {
    enabled = true,
    item = 'pager',
    requireItem = false,    -- true = only medics carrying the pager item get pages
    history = 60,           -- messages kept on the device (EMS channel + pages)
    receptionCooldown = 120, -- seconds between "page a doctor" requests from a hospital terminal
    directCooldown = 15,
    groupCooldown = 2,      -- seconds between messages in the EMS group channel
    sounds = true,
}

Config.UnitBlips = {
    enabled = true,
    interval = 3,          -- seconds
    shareWithPolice = true,
    sprite = 1, color = 1, vehicleSprite = 56, heliSprite = 43, scale = 0.85,
    requireItem = false,   -- e.g. 'radio'
}

Config.Panic = {
    enabled = true,
    fireJobs = { 'fire' },
    extraJobs = {},
    cooldown = 30,
    radial = true,
    external = true,
    commands = { urgent = '1013a', routine = '1013b' },
    keybinds = { urgent = '', routine = '' },
    urgent = {
        code = '10-13A',
        blip = { sprite = 161, color = 1, scale = 1.4, duration = 180 },
        sound = { name = 'Beep_Red', set = 'DLC_HEIST_HACKING_SNAKE_SOUNDS', repeats = 4 },
    },
    routine = {
        code = '10-13B',
        blip = { sprite = 161, color = 47, scale = 1.1, duration = 180 },
        sound = { name = 'TIMER_STOP', set = 'HUD_MINI_GAME_SOUNDSET', repeats = 1 },
    },
}
