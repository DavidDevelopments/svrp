--[[ Interface colours & sounds, radial, keybinds, commands, blips ]]
Config = Config or {}

Config.UI = {
    accent = '#16c79a',     -- primary colour of the interface
    danger = '#ff4d5e',
    temperatureUnit = 'C',  -- C | F
    use24h = true,
    tabletOpenAnim = true,  -- tablet prop & animation while tablet is open
    deviceFrames = true,    -- draw a slim physical device casing around the EMS tablet and the pager
    tabletPageSize = 15,    -- rows per page in tablet lists (records, prescriptions, reports, search), 5-50
    minigames = true,       -- false = every medical minigame (scan, pipette, surgery, CPR, autopsy) is a plain progress bar instead

    -- 'field' = overhead body view with markers | 'panel' = full chart window (medics can switch)
    patientLayout = 'field',
    inspectCamera = true,   -- (panel layout) camera focuses the patient and the selected body part
    soundVolume = 0.5,

    -- files in web/sounds, replace with your own (a generated tone plays when a file fails)
    sounds = {
        pager = 'sounds/pager.wav', alarm = 'sounds/alarm.wav', heartbeat = 'sounds/heartbeat.wav', beep = 'sounds/beep.wav',
        charge = 'sounds/charge.wav', shock = 'sounds/shock.wav', flatline = 'sounds/flatline.wav', success = 'sounds/success.wav', fail = 'sounds/fail.wav',
        cough = 'sounds/cough.wav', sneeze = 'sounds/sneeze.wav',
        cough_male = 'sounds/cough_male.wav', sneeze_male = 'sounds/sneeze_male.wav', -- own recording per voice; add cough_female / sneeze_female the same way
    },
    symptomSoundRange = 12.0, -- metres other players hear coughs & sneezes from (0 = only the sick player)
    voicePitch = { male = 1.0, female = 1.2 }, -- cough & sneeze pitch per ped gender when that voice has no own recording (0.5-2.0)
}

Config.Radial = {
    enabled = true,
    health = true,    -- Health sub menu for everyone: my injuries, call EMS, injury HUD mode & position
    medic = true,     -- EMS sub menu for on-duty medics: tablet, patient care, pager, stretcher, wheelchair
}

-- players can rebind in GTA Settings > Key Bindings > FiveM
Config.Keybinds = {
    tablet    = 'F6',  -- medical tablet (medics)
    distress  = 'G',   -- send distress signal while down
    respawn   = 'E',   -- hold to respawn / call AI medic when allowed
    interact  = 'E',   -- only used when no target resource is running
    injuryHud = '',    -- cycle the injury HUD auto / always / hidden (empty = players bind it themselves)
    editHud   = '',    -- move & resize the injury HUD
}

-- false = command disabled
Config.Commands = {
    tablet       = 'ems',
    admin        = 'emsadmin',         -- admin panel: EMS jobs, permissions, hospitals, report templates, players
    revive       = 'revive',
    reviveAll    = 'reviveall',
    reviveRadius = 'reviveradius',
    heal         = 'heal',
    kill         = 'kill',
    killAll      = 'killall',
    clearDisease = 'curedisease',
    callEms      = '911ems',           -- call EMS while conscious: /911ems [what happened]
}

Config.Blips = {
    hospital = { sprite = 61, color = 2, scale = 0.85 },
    pharmacy = { enabled = false, sprite = 51, color = 2, scale = 0.7 },
}
