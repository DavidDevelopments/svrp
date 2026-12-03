Config.TrackerItem            = 'gps_tracker'
Config.TrackerUpdateInterval  = 2000  -- ms between live position broadcasts
Config.TrackerBlipColor       = 38    -- fallback colour when a department isn't listed below

-- Tracker blip sprites by vehicle classification or model types.
Config.TrackerBlipSprites = {
    ['on_foot'] = 1,           -- Sprite when on foot (default 1 - destination point)
    ['automobile'] = 225,      -- Fallback/default sprite for cars / patrol cruisers
    ['bike'] = 348,            -- Motorcycles / Bicycles
    ['heli'] = 422,            -- Helicopters
    ['plane'] = 423,           -- Airplanes
    ['boat'] = 427,            -- Boats
}

-- Per-department blip colour. Key = QBCore/QBX job name, value = GTA blip colour ID.
-- Colour reference: https://docs.fivem.net/docs/game-references/blips/#blip-colors
Config.TrackerBlipColors = {
    police    = 38, -- light blue (LSPD)
    sheriff   = 5,  -- yellow     (BCSO)
    sahp      = 3,  -- blue       (State Highway Patrol)
    ambulance = 1,  -- red        (EMS)
}

-- Departments that see each other's blips. Each inner list is a "share pool":
-- members of any job in the list receive every listed job's broadcasts (each blip
-- still rendered in its own department colour). Leave empty for full isolation.
Config.TrackerShareGroups = {
    -- { 'police', 'sheriff', 'sahp' },
}

Config.TrackerUnits = {
    'A · ADAM', 'B · BOY', 'C · CHARLIE', 'D · DAVID', 'E · EDWARD',
    'F · FRANK', 'M · MARY', 'X · XRAY',
}
