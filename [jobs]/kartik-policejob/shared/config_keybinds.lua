Config = Config or {}

-- Default keybind mappings. Players can remap these in ESC -> Settings -> Key Bindings -> FiveM.
Config.Keybinds = {
    -- Radar System
    radar = {
        toggleRadar = 'I',         -- Toggle Vehicle Radar System command
        clearFastLock = 'NUMPAD9', -- Clear Fast Lock Reading key
        toggleAntennas = 'NUMPAD2',-- Cycle Antenna Mode key
        lockFront = 'NUMPAD5',     -- Lock Front Antenna Speed key
        lockRear = 'NUMPAD8',      -- Lock Rear Antenna Speed key
    },

    -- Drone Controls
    drone = {
        cycleSpeed = 'G',          -- Cycle Flight Speed key
        descend = 'E',             -- Descend key
        spotlight = 'L',           -- Toggle Spotlight key
    },

    -- Suspect Restraints / Escorting
    restraints = {
        cuff = '',                 -- Cuff / uncuff nearest Suspect (command default)
        escort = '',               -- Escort Suspect (command default)
        unescort = 'G',            -- Unescort Suspect key
    },

    -- Megaphone
    megaphone = {
        key = '',                  -- Megaphone Push-to-Talk (command default)
    },

    -- GPS Tracker Terminal
    gps = {
        key = '',                  -- Open GPS terminal key
    },

    -- Object Placer
    objectPlacer = {
        key = '',                  -- Open Object Placer key
    },

    -- Officer Notebook
    notebook = {
        key = 'F6',                -- Open Officer Notebook key
    },

    -- Vision Modes (Night & Thermal)
    vision = {
        night = '',                -- Toggle Night Vision key
        thermal = '',              -- Toggle Thermal Vision key
    },

    -- Helicopter Camera
    helicam = {
        key = '',                  -- Toggle Helicopter Camera key
    },

    -- Emergency Panic Button
    panic = {
        key = '',                  -- Trigger Emergency Panic Button key
    },

    taser = {
        reload = 'R',
        cycle = 'E',
        removeProbes = 'Y',
    }
}
