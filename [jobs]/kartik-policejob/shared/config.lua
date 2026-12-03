Config = Config or {}

-- Where this resource's notifications appear. If they overlap the kartik-mdt dispatch HUD
-- (top-right by default), switch to 'center-right'.
-- 'top' | 'top-right' | 'top-left' | 'bottom' | 'bottom-right' | 'bottom-left' | 'center-right' | 'center-left'
Config.NotifyPosition = 'top-right'

Config.Integrations = {
    notify   = 'ox_lib',
    progress = 'ox_lib',
    textui   = 'kartik',
    minigame = 'ox_lib',
    menu     = 'kartik',
    dialog   = 'ox_lib',
}

-- gksphone: open a department in the phone's services app only while an officer is on duty
Config.GksphoneJobStatus = false

Config.TabletItem = 'police_tablet'
Config.TabletCommand = 'policetablet'
Config.TabletKey = false -- e.g. 'F6'
Config.MdtTablet = true

Config.TabletAnim = {
    dict = 'amb@world_human_seat_wall_tablet@female@base',
    name = 'base',
}

Config.CuffItem    = 'handcuffs'
Config.ZiptieItem  = 'police_ziptie'
Config.VisionItem  = 'visiongoggles'
Config.PlacerItem  = 'police_props'
Config.LidarItem   = 'lidar'
Config.TintCheckerItem = 'tint_checker'
Config.TintCheckerCommand = 'checktint'
Config.HelicamItem = 'helicam_remote'
Config.BodycamItem = 'bodycam'
Config.DutyBeltItem = 'duty_belt'
Config.LockpickItem = 'police_lockpick'
Config.TaserCartridgeItem = 'taser_cartridge'
Config.BadgeItem = 'policebadge' -- ox_inventory item used to "carry" a saved design
Config.BadgeShowRadius = 4.0     -- metres; other players within this see your badge too
Config.NotebookItem = 'police_notebook' -- item to open the officer field notebook; set false to disable item use

-- Tracker config lives in shared/config_tracker.lua

Config.Bodycam = {
    Command         = 'bodycam',
    Keybind         = '', -- e.g. 'F6'; blank = unbound by default
    RequireItem     = false,  -- officer must carry the bodycam item
    AccentColor     = '#0ea5e9',
    Department      = 'POLICE DEPARTMENT',
}

Config.Dashcam = {
    -- Activation is fully automatic: dashcam turns ON when an officer enters an
    -- authorized police vehicle and turns OFF when they leave. No command needed.
    AutoOnEnter     = true,  -- auto-start on vehicle entry (set false to disable auto-behaviour)
    RequirePolice   = true,  -- only inside an authorized police vehicle (driver/passenger)
    AccentColor     = '#22d3ee',
    Department      = 'POLICE DEPARTMENT',
    PoliceClasses   = { [18] = true }, -- vehicle class 18 = Emergency. Add others as needed.
    -- spawn codes that also get the dashcam, whatever their class (addon / non-emergency police cars)
    PoliceModels    = {
        -- 'npolvic',
        -- 'npolexp',
    },
}

Config.Helicam = {
    RequireAirborne    = true,
    MinAltitude        = 5.0, -- metres above ground required to open/keep helicam
    CamSpeed           = 8.0,  -- mouse look speed; raise for a faster sweep
    CamSpeedZoomScale  = true, -- slow the camera down as you zoom in
    CamSpeedZoomFloor  = 0.25, -- slowest the zoom scaling may go (fraction of CamSpeed)
    AllowVehicleLock   = true,
    AllowPedLock       = true,
    LockMode           = 'timed', -- 'instant' or 'timed'
    LockDurationMs     = 1500,
    ShowLockProgress   = true,
    MaxLockRange       = 400.0,
    TunnelDetection    = true, -- drop lock if target enters an interior / obstructed area
    PlateScanning      = true,
    OwnerLookup        = true, -- query plate owner once after a vehicle lock
    SpotlightRadius    = 15.0, -- cone radius
    SpotlightDistance  = 300.0,
    SpotlightIntensity = 10.0, -- brightness/falloff
    SpotlightThickness = 0.0,  -- beam hardness: 0.0 soft, 1.0 sharp edge
    SpotlightColor     = { 255, 255, 255 },
    -- Locked-target overrides: tighter, brighter beam while a target is locked.
    SpotlightLockedRadius    = 6.0,
    SpotlightLockedIntensity = 25.0,
    SpotlightLockedThickness = 0.6,
    -- "Suspects ahead": armed peds in the camera's forward cone.
    SuspectScan        = true,
    SuspectScanRange   = 120.0,
    SuspectConeDeg     = 35.0, -- half-angle of the forward cone
    -- Camera damage settings
    AllowShotOut            = true,  -- Helicam gets disabled/destroyed if helicopter takes gunfire or body damage
    MinBodyHealthToOperate  = 600.0, -- Helicopter body health below this disables helicam (1000.0 = full health)
}

-- Citation paper item handed to the cited citizen after /fine. Set to false to disable.
Config.CitationItem = 'citation'

Config.CitationPad = {
    Anim = { dict = 'amb@medic@standing@timeofdeath@base', clip = 'base' },
    Props = {
        { model = 'prop_notepad_01', bone = 18905, offset = vector3(0.1, 0.02, 0.05), rot = vector3(10.0, 0.0, 0.0) },
        { model = 'prop_pencil_01', bone = 58866, offset = vector3(0.11, -0.02, 0.001), rot = vector3(-120.0, 0.0, 0.0) },
    },
    HandOver = { dict = 'mp_common', clip = 'givetake1_a', ms = 1500 },
    VehicleRange = 15.0,
}

Config.RadarFastLimit    = 80
Config.RadarScanDistance = 120.0
Config.SpeedUnit         = 'mph' -- 'mph' or 'kmh'
Config.RadarAntennaNotify = false
Config.RadarShowHelpKeybind = true -- Set to false to hide the help keybind hints TextUI when vehicle radar is active
Config.LidarShowHelpKeybind = true -- Set to false to hide the help keybind hints TextUI when handheld LIDAR is active
Config.EnableVehicleRadar = true -- Set to false to disable the in-vehicle dashboard radar system
Config.EnableLidar        = true -- Set to false to disable the handheld LIDAR speed gun
Config.LidarForceUnarmed  = true -- LIDAR holsters any weapon and blocks drawing one while it's out
Config.LidarHeld = {
    Prop = 'kpj_lidar',
    PropBone = 57005,
    PropOffset = vector3(0.14, 0.04, 0.0),
    PropRot = vector3(-100.0, -110.0, -15.0),
    Screen = { Txd = 'kpj_lidar', Txn = 'kpj_lidar_screen' },
    Fallback = {
        Prop = 'prop_cs_hand_radio',
        PropBone = 57005,
        PropOffset = vector3(0.14, 0.02, -0.02),
        PropRot = vector3(-80.0, 0.0, -10.0),
    },
}


-- stopTraffic = { radius = metres, speed = m/s } makes AI traffic within `radius`
-- of the placed prop slow to `speed` (0.0 = full stop). Omit it for no effect.
--
-- Spike strips: any entry with a `spike` field is a spike strip, so you can add your own.
--   spike = true          old behaviour: tyres burst within 1.5 m of the strip's centre.
--   spike = { ... }       the strip's real footprint, turned to the heading it was placed at:
--     length   metres along the strip (the model's local X axis), width metres across it.
--     carry    optional model held in the hand while walking out to deploy (e.g. a folded case).
--     carryOffset / carryRot optional vector3 hand attachment for the carry model.
--   A custom strip or carry model must be streamed by your server (like kpj_spikestrip here).
Config.Placeables = {
    { label = 'Traffic Cone',   model = 'prop_roadcone02a',    item = 'traffic_cone', stopTraffic = { radius = 6.0,  speed = 0.0 } },
    { label = 'Road Barrier',   model = 'prop_barrier_work05', item = 'road_barrier', stopTraffic = { radius = 10.0, speed = 0.0 } },
    { label = 'Spike Strip',    model = 'kpj_spikestrip',      item = 'spikestrip',
      spike = { length = 4.5, width = 0.35, carry = 'kpj_spikestrip_case' } },
    { label = 'Road Flare',     model = 'prop_flare_01b',      item = 'road_flare', flare = true },
    { label = 'Warning Sign',   model = 'prop_consign_02a',    item = 'warning_sign', stopTraffic = { radius = 20.0, speed = 5.0 } },
    { label = 'Scene Light',    model = 'prop_worklight_03b',  item = 'scene_light', light = { r = 255, g = 255, b = 200, range = 8.0 } },
}

Config.CuffKeyItem = 'handcuff_key'

-- Can be a single item name (string) e.g., 'scissors' or a table of items e.g., { 'scissors', 'knife' }
Config.ScissorsItem = 'scissors'

Config.StationBlips = {
    {
        coords = vec3(441.8, -982.0, 30.7), -- Mission Row PD
        sprite = 60,
        color = 38,
        scale = 1.0,
        label = "Mission Row Police Station",
        enabled = true,
    }
}

-- Interactive World Object Stashes configuration (weights in grams, e.g., 500000 = 500kg)
Config.StashConfig = {
    personal = { slots = 100, weight = 500000 },  -- Personal stashes
    common   = { slots = 100, weight = 1000000 }, -- Shared/common stashes
    evidence = { slots = 150, weight = 1500000 }, -- Evidence stashes
}

Config.EnableImpound = true -- Set to false to disable police impound/seize entirely (use your garage script's impound instead)

-- kartik-garages integration: the impound lot (garage_id) that seized / impounded
-- vehicles are sent to so they appear in the garages impound UI. Must match a
-- garage of type "impound" in kartik-garages (its default seeded lot is "impound").
Config.GaragesImpoundLot = 'impound'

-- jg-advancedgarages: impound name from /garageadmin that police impounds go to (nil = first impound found)
Config.JGImpoundLot = nil

Config.PublicFrontDesk = true -- Set to true to allow any player (including civilians) to call service and file complaints from the front desk

Config.Debug = false

Config.AdminSettings = {
    { key = 'dutyForArmoury', label = 'Require Duty for Armoury', type = 'bool',   default = true,
      desc = 'Officers must be on duty to use the armoury.' },
    { key = 'impoundFee',     label = 'Public Impound Fee',       type = 'number', default = 500,
      desc = 'Default fee a citizen pays to recover an impounded vehicle.' },
    { key = 'restraintCommand', label = 'Restraint: Commands',  type = 'bool',   default = true,
      desc = 'Allow /cuff /ziptie /escort etc.' },
    { key = 'restraintTarget',  label = 'Restraint: Target',    type = 'bool',   default = true,
      desc = 'Show cuff/escort options when targeting a person.' },
    { key = 'restraintRadial',  label = 'Restraint: Radial',    type = 'bool',   default = false,
      desc = 'Add cuff/escort entries to the radial menu.' },
    { key = 'requireGearItems', label = 'Require Gear Items',    type = 'bool',   default = true,
      desc = 'Officers must carry the item to use gear. Off = permission only.' },
    { key = 'requirePlacerItems', label = 'Require Placer Items',  type = 'bool',   default = false,
      desc = 'Officers must carry the item to place objects. Off = permission only.' },
    { key = 'gearActivation',   label = 'Gear Activation',       type = 'select', default = 'both',
      options = { 'both', 'items', 'commands' },
      desc = 'How field gear is triggered: items only, commands/radial only, or both.' },
    { key = 'payFromSociety',   label = 'Pay From Society Account', type = 'bool',   default = false,
      desc = 'If enabled, charges officer purchases (armoury, vehicles, loadouts, garage) to the department society fund instead of their personal bank.' },
    { key = 'personalStashSlots', label = 'Personal Stash Slots', type = 'number', default = 100,
      desc = 'Number of item slots in a personal stash.' },
    { key = 'personalStashWeight', label = 'Personal Stash Weight (g)', type = 'number', default = 500000,
      desc = 'Max weight capacity (in grams) for personal stashes.' },
    { key = 'commonStashSlots', label = 'Common Stash Slots', type = 'number', default = 100,
      desc = 'Number of item slots in a shared/common stash.' },
    { key = 'commonStashWeight', label = 'Common Stash Weight (g)', type = 'number', default = 1000000,
      desc = 'Max weight capacity (in grams) for shared/common stashes.' },
    { key = 'evidenceStashSlots', label = 'Evidence Stash Slots', type = 'number', default = 150,
      desc = 'Number of item slots in an evidence locker stash.' },
    { key = 'evidenceStashWeight', label = 'Evidence Stash Weight (g)', type = 'number', default = 1500000,
      desc = 'Max weight capacity (in grams) for evidence locker stashes.' },
}
