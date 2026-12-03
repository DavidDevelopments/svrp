Config = {}

-- ==================== FRAMEWORK ==================== --
-- 'auto' picks whichever is running: 'qb' (qb-core, and qbx_core through its qb-core bridge),
-- 'esx' (es_extended) or 'standalone' (no framework: no money or job, the HUD comes up on spawn).
Config.Framework = 'auto'

-- ESX only
Config.ESX = {
    -- esx_status: hunger and thirst come from its 'hunger' and 'thirst' statuses. If you also
    -- registered a 'stress' status, set this true and stress is kept there; otherwise stress is
    -- saved in the player's metadata (ESX 1.9+), or only for the session on older ESX.
    StressStatus = false,
}

-- ==================== PLAYER SETTINGS ==================== --
-- Every player can change these in the HUD menu (/hud or the key below). They are saved on
-- the player's own PC (resource KVP), so these are only the starting values.
Config.MenuKey = 'I'

Config.Defaults = {
    -- General
    -- The look: 'street' (round white-ring icons, capsule notifications and objective pill, key-badge
    -- prompts, the round Street speedometer) or 'bucky' (the classic Bucky panels). Picking one in the
    -- menu also sets the styles that go with it; the values below are the Street ones.
    theme = 'street',
    accent = '#ff4f9a',     -- highlight colour (redlines, active lights, GPS route); players pick from swatches
    scale = 100,            -- HUD size in percent (80 - 130)
    units = 'mph',          -- 'mph' (mph, miles, feet) or 'kmh' (km/h, km, metres) for speeds and distances (boats use knots, aircraft knots and feet)
    money = 'change',       -- cash and bank: 'always', 'change' (a few seconds after it changes) or 'off'
    blackMoney = 'auto',    -- black money row with the cash: 'always', 'auto' (only when you carry some) or 'off'
    moneyStyle = 'minimal', -- cash & bank look: 'pills', 'panel', 'classic', 'compact', 'card', 'minimal', 'ledger' or 'inline'
    job = 'money',          -- job, grade and duty under the cash: 'always', 'money' (along with the cash) or 'off'
    location = 'vehicle',   -- street card above the map: 'always', 'vehicle' or 'off'
    serverId = 'always',    -- the player's server ID, top right: 'always' or 'off'
    players = 'always',     -- players online / server slots next to the ID: 'always' or 'off'
    logo = true,            -- the server logo (Config.Logo)
    weapon = 'always',      -- weapon card (name and ammo) while holding a weapon: 'always' or 'off'
    weaponStyle = 'minimal', -- weapon look: 'minimal', 'magazine', 'bold', 'compact' or 'card'
    pidStyle = 'minimal',   -- player ID and count look: 'chips' or 'minimal'
    crosshair = 'original', -- 'original' (GTA's own), 'dot', 'cross', 'tcross', 'plus', 'circle', 'chevron' or 'off'
    crossColor = 'white',   -- 'white', 'accent', 'green', 'yellow', 'cyan' or 'red'
    crossSize = 100,        -- crosshair size in percent (60 - 160)
    crossShow = 'aim',      -- custom crosshair: 'aim' (while aiming) or 'armed' (whenever a gun is out)
    crossOutline = true,    -- thin dark outline so it reads on bright scenes
    cinematic = false,      -- letterbox bars, hides the HUD
    -- Map
    mapView = 'flat',       -- minimap: 'flat' (the game's own radar) or 'race' (Bucky's 3D map, tilted like a racing game; Config.Map.Race)
    mapTone = 'dark',       -- 3D map colours: 'dark' or 'atlas' (the colour atlas)
    mapShape = 'rounded',   -- radar corners: 'rounded' or 'classic' (square, like the game's own)
    mapTint = false,        -- tint the radar for day and night
    mapOnFoot = false,      -- show the minimap while on foot
    speedLimit = 'us',      -- speed limit sign on the map: 'us', 'eu' or 'off'
    limitFlash = true,      -- flash the sign when speeding
    nav = true,             -- turn-by-turn banner over the street card while a waypoint is set (Config.Nav)
    navIndicators = true,   -- the indicator comes on by itself before a GPS turn, and goes off after it
    -- Status
    statusStyle = 'disc',   -- 'disc', 'ring', 'percent', 'fill', 'bars', 'line', 'numeric' or 'pips'
    statusShape = 'circle', -- 'circle' or 'square'
    health = 'always',      -- each icon: 'always', 'auto' (only when it needs attention) or 'off'
    armor = 'always',
    hunger = 'always',
    thirst = 'always',
    stress = 'auto',
    stamina = 'auto',
    voice = 'always',
    -- Vehicles
    roadStyle = 'auto',     -- speedometer: 'auto' (Street look: the Street dial; Bucky look: by vehicle class, Config.AutoStyle), 'pro', 'modern', 'bold', 'digital', 'analogue', 'classic', 'minimal', 'street', 'race' (racing rev dial: glow sweep, shaking needle on the limiter and at top speed)
    airStyle = 'auto',      -- aircraft: 'auto', 'analogue', 'digital' or 'display'
    indicators = true,      -- indicator and warning light bar under the speedometer
    dashCase = true,        -- housing around the Analogue and Classic gauges
    dashBg = true,          -- dark backing panel behind the other speedometers
    -- Sound
    tickSound = true,       -- indicator ticking
    beltSound = true,       -- seatbelt chime when driving unbuckled
    needAlerts = true,      -- hunger and thirst warnings (Config.NeedsAlert)
    growlSound = true,      -- stomach growl with the hunger warning
    volume = 60,
    -- Chat
    chatStyle = 'glass',    -- 'glass', 'bubbles', 'stripe', 'minimal', 'terminal' or 'capsule' (a dark pill per message, older lines dimmed)
    chatShow = 'fade',      -- messages: 'fade' (show for a while), 'always' or 'hidden' (only while typing)
    chatFade = 10,          -- seconds a message stays up with 'fade' (4 - 30)
    chatTime = false,       -- a time next to each message (Terminal always has one)
    -- 3D prompts (bucky-target's buttons on car doors, shops, ATMs): menu page Prompts
    promptStyle = 'bucky',  -- 'bucky' (rounded, in promptColor), 'street' (white pill) or 'auto' (follows the look above)
    promptColor = '#f2b23a', -- the button the key acts on (Bucky amber)
    -- Where players dragged each part of the HUD (set in the menu's layout editor)
    layout = {},
}

-- Players can save their whole setup (these settings and their layout) as named profiles in the
-- menu and switch between them there or with /hudprofile <name>. Kept on their PC like the settings.
Config.Profiles = {
    Max = 8,                    -- most profiles a player can keep
}

-- ==================== SERVER SETTINGS (/hudsettings) ==================== --
-- Admins can change some of this file in game for the whole server: stress on or off, which HUD parts
-- exist, the look new players start with, and Bucky Vehicle Control's settings. A change made there is
-- kept and wins over this file; the window's 'Back to config.lua' button undoes it.
-- Who counts as an admin: this ace (add_ace group.admin bucky.hudsettings allow), anyone with the
-- 'command' ace (txAdmin / qb admins have it), QBCore permissions below, or an ESX admin group.
Config.Admin = {
    Command = 'hudsettings',
    Ace = 'bucky.hudsettings',
    QBPermissions = { 'admin', 'god' },
}

-- ==================== LOGO ==================== --
-- Your server logo on the HUD. Players can hide it (HUD menu) and move or resize it (Edit layout).
Config.Logo = {
    Enabled = true,
    -- A file in html/img/ (png, webp, svg, gif) or a full https:// link
    Image = 'img/logo.svg',
    Width = 150,                -- px at 1080p and 100% HUD size (the height follows the image)
    Opacity = 0.9,              -- 0.1 - 1
    Position = 'top-right',     -- default spot: 'top-left', 'top-center' or 'top-right'
}

-- ==================== BLACK MONEY ==================== --
Config.BlackMoney = {
    Enabled = true,
    -- The money account: ESX uses 'black_money'. On QBCore it's used if you added one to
    -- QBConfig.Money.MoneyTypes; otherwise the item below is counted.
    Account = 'black_money',
    -- QBCore item counted when there's no account: its worth (info.worth) or else its amount
    Item = 'markedbills',
}

-- ==================== PLAYERS ONLINE ==================== --
-- Shown next to the player's ID as online / slots
Config.PlayerCount = {
    Enabled = true,
    Max = nil,                  -- slots to show; nil reads sv_maxclients
}

-- ==================== HIDE HUD (PHOTOS) ==================== --
-- /togglehud hides the whole HUD, the radar, the chat and the game's own HUD, for screenshots.
-- Players can bind it in GTA's key settings; this is the default key ('' for none).
Config.ToggleHudKey = ''

-- ==================== HUNGER & THIRST ALERTS ==================== --
-- A notification when hunger or thirst drops below Warn and again below Critical; while
-- critical, a reminder every Repeat seconds. The hunger one plays a stomach growl.
Config.NeedsAlert = {
    Enabled = true,
    Hunger = { Warn = 25, Critical = 10 },
    Thirst = { Warn = 25, Critical = 10 },
    Repeat = 120,
    Text = {
        hungerWarn = "You're getting hungry",
        hungerCritical = "You're starving. Eat something soon",
        thirstWarn = "You're getting thirsty",
        thirstCritical = "You're dehydrated. Drink something soon",
    },
}

-- ==================== WEAPON ==================== --
-- Weapon card with the weapon's name, ammo in the clip and spare ammo. Names come from the
-- framework (QBCore shared weapons / ESX weapon list); add or rename any here.
Config.Weapon = {
    Enabled = true,
    HideMelee = false,          -- no card for fists-free melee weapons (bat, knife...)
    Names = {
        -- [`weapon_pistol`] = 'Glock 17',
    },
    -- The silhouette comes from the weapon's group; give a weapon another one here. Silhouettes:
    -- 'pistol', 'smg', 'rifle', 'shotgun', 'sniper', 'mg', 'heavy', 'thrown', 'melee', 'bat',
    -- 'stungun', 'petrolcan'
    Icons = {
        -- [`weapon_machete`] = 'melee',
    },
}

-- ==================== CHAT ==================== --
-- Bucky chat replaces the default chat resource: same events and exports (chat:addMessage,
-- chatMessage, suggestions, templates, modes), drawn in the HUD's style. In server.cfg remove
-- `ensure chat` and set `resources_useSystemChat false`; while the default chat runs, this one stays off.
Config.Chat = {
    Enabled = true,
    StopDefault = true,         -- stop FiveM's built-in chat if it starts anyway (resources_useSystemChat true starts it on its own)
    OpenKey = 'T',              -- default key to type (players can rebind it in GTA's key settings)
    ToggleKey = '',             -- optional key for /toggleChat (fade / always / hidden), e.g. 'L'
    Cursor = false,             -- show the mouse while typing (to scroll and click suggestions)
    MaxMessages = 100,          -- messages kept in the feed
    MaxLength = 256,            -- longest message a player can send
    History = 50,               -- sent messages kept for the up arrow
    ShowJoins = true,           -- "* name joined." (the chat_showJoins convar also works)
    ShowQuits = true,           -- "* name left (reason)"
}

-- ==================== MINIMAP ==================== --
-- GTA's own radar. Players can round its corners and move and resize it (layout editor).
Config.Map = {
    DayStart = 7,               -- in-game hour the day look starts
    DayEnd = 19,                -- in-game hour the night look starts
    RouteColor = 'accent',      -- waypoint and GPS route colour: 'accent' (the player's colour), { r, g, b }, or false for the game's purple
    Radius = 20,                -- corner radius of the rounded radar, in px at 1080p
    -- px (at 1080p) of map shown past the game's own frame on each side, so blips the game pins to
    -- the edge sit inside the map (0 - 22). The game pins bottom blips lowest, so that side needs
    -- most; past 16 the bottom shows the line where the game stops drawing the radar.
    EdgeRoom = { top = 8, bottom = 16, left = 10, right = 10 },
    -- Area ring blips (like the pulsing ring qb-policejob puts around a call) are drawn over the
    -- radar's mask, so they always spill over its edge. 'map': only on the pause map (the call's own
    -- blip stays on the radar), 'near': on the radar only while their spot is on it, false: untouched.
    RingMode = 'map',
    RingSprites = { 161 },      -- which blip sprites count as rings
    HideBars = true,            -- hide the game's health and armour bars under the radar (/hudbars toggles it in game)
    StreetLift = 72,            -- Street look: px (at 1080p) the radar sits above the game's own spot, so the status icons fit under it (0 = no lift)
    -- Fine-tune where the frame sits over the radar, in px at 1080p (/hudmapdebug shows it)
    Nudge = { x = 0, y = 0, w = 0, h = 0 },
    -- The 3D map (players pick it in the HUD menu, Map > View > 3D; admins can make it the default
    -- in /hudsettings). Bucky's own minimap in the radar's frame, tilted back like a racing game.
    -- It draws the standard GTA V map, so custom map packs (lsminimap...) only show on the flat radar.
    -- The GPS route is drawn in the accent colour; the waypoint sits on the map's edge, pointing
    -- the way, while it is off the map.
    Race = {
        Tilt = 55,              -- degrees the map leans back (30 - 70)
        Ahead = 0.70,           -- where the player sits, from the top of the frame (0.5 = middle)
        Near = 170,             -- metres from the player to the frame's side when standing still
        Far = 420,              -- ... and at full speed
        FarSpeed = 45,          -- speed in m/s that counts as full speed (45 m/s = 100 mph)
        Perspective = 2.2,      -- depth: lower = stronger perspective (1.5 - 4)
        BlipRange = 1500,       -- metres: blips further away aren't sent to the map
        Rate = 100,             -- ms between position updates (the map moves smoothly in between)
        Route = true,           -- draw the GPS route (the waypoint's, or a mission blip's)
        RouteLength = 1500,     -- metres of route drawn ahead
        RouteStep = 25,         -- metres between route points
        GameMapIndoors = true,  -- switch to the game's own radar inside interiors (it shows their floor plans)
    },
    -- Satellite / custom minimap packs (lsminimap, atlas or satellite maps) stream only the zoomed-out
    -- tiles and blank the detailed ones, so the radar must stay zoomed out or it shows an empty map.
    -- 'auto' turns it on while one of Resources is started; true = always on; false = off.
    -- Remove any SetRadarZoom loop from the map pack itself (Bucky HUD holds the zoom).
    Satellite = {
        Enabled = 'auto',
        Resources = { 'lsminimap' },    -- map pack resource names that switch 'auto' on
        RadarZoom = 1100,       -- radar zoom kept every frame (0 = game default, higher = further out)
        -- pause map zoom levels: { zoomScale, zoomSpeed, scrollSpeed, tilesX, tilesY }
        Levels = {
            [0] = { 0.96, 0.9, 0.08, 0.0, 0.0 },
            [1] = { 1.6, 0.9, 0.08, 0.0, 0.0 },
            [2] = { 8.6, 0.9, 0.08, 0.0, 0.0 },
            [3] = { 12.3, 0.9, 0.08, 0.0, 0.0 },
            [4] = { 22.3, 0.9, 0.08, 0.0, 0.0 },
        },
    },
    -- The game's own radar layout (frontend.xml): { x, y, width, height } from the bottom-left of
    -- the safe zone. Moving and resizing starts from these; only change them if a game update
    -- moves the radar.
    Components = {
        minimap      = { -0.0045, 0.002, 0.150, 0.188888 },
        minimap_mask = { 0.020, 0.032, 0.111, 0.159 },
        minimap_blur = { -0.03, 0.022, 0.266, 0.237 },
    },
}

-- ==================== TURN BY TURN ==================== --
-- With a waypoint set, a banner over the street card says what's next ("Turn right, 300 ft"),
-- read from the game's own GPS. Players can turn it and the auto indicators off in the menu (Map).
Config.Nav = {
    Enabled = true,
    Tick = 300,                 -- ms between GPS reads while driving to a waypoint
    AutoIndicator = true,       -- the driver's indicator comes on before a turn and cancels after it
    IndicatorDistance = 45,     -- metres before the turn it comes on
    IndicatorTimeout = 20000,   -- ms: switched off after this even if the turn never came
    ArriveDistance = 50,        -- metres of route left that count as arriving
    -- The GPS junction distance comes back in metres or tenths of a metre depending on the game
    -- build. 'auto' works it out while driving; or set 1 or 0.1.
    DistScale = 'auto',
    -- The game's direction codes (GenerateDirectionsToCoord). /hudnav prints the code it gives now,
    -- if a game build ever numbers them differently. 'left', 'right', 'sharpleft', 'sharpright',
    -- 'straight', 'follow' or 'recalc'; 0 is ignored (the game sends it at random).
    Directions = {
        [1] = 'recalc', [2] = 'follow', [3] = 'left', [4] = 'right', [5] = 'straight',
        [6] = 'sharpleft', [7] = 'sharpright', [8] = 'recalc',
    },
}

-- ==================== STATUS ==================== --
-- 'auto' icons appear when the value crosses these lines
Config.Auto = {
    health = 100,       -- show below this
    hunger = 40,
    thirst = 40,
    stress = 15,        -- show above this
    stamina = 95,       -- show below this (only while it is being used)
}

-- Speed limit sign. GTA has no speed limits, so they come from the street name.
Config.SpeedLimits = {
    City = 35,          -- mph on city streets that match nothing below
    Country = 50,       -- mph out in the county
    Tolerance = 3,      -- mph over the limit before the sign flashes
    -- Checked in order against the street name
    Patterns = {
        { 'Fwy', 65 }, { 'Freeway', 65 },
        { 'Hwy', 55 }, { 'Highway', 55 }, { 'Route', 55 },
        { 'Blvd', 40 }, { 'Boulevard', 40 },
    },
    -- Exact street names, checked first
    Streets = {
        -- ['Vespucci Blvd'] = 35,
    },
}

Config.Currency = '$'

-- ==================== DASHBOARDS ==================== --
-- Which dashboard each vehicle class gets. Anything not listed is a car.
-- Classes: https://docs.fivem.net/natives/?_0x29439776AAA00A62
Config.ClassDash = {
    [8] = 'bike',       -- Motorcycles
    [13] = 'cycle',     -- Cycles (speed only)
    [14] = 'boat',      -- Boats
    [15] = 'heli',      -- Helicopters
    [16] = 'plane',     -- Planes
    [10] = 'truck',     -- Industrial
    [20] = 'truck',     -- Commercial
    [21] = 'truck',     -- Trains
}

-- Speedometer picked by 'auto', by vehicle class. Styles: 'pro', 'modern', 'bold', 'digital',
-- 'analogue', 'classic', 'minimal'. Classes not listed get 'pro'.
Config.AutoStyle = {
    [0] = 'modern',     -- Compacts
    [1] = 'modern',     -- Sedans
    [2] = 'modern',     -- SUVs
    [3] = 'pro',        -- Coupes
    [4] = 'classic',    -- Muscle
    [5] = 'classic',    -- Sports Classics
    [6] = 'pro',        -- Sports
    [7] = 'bold',       -- Super
    [8] = 'bold',       -- Motorcycles
    [9] = 'analogue',   -- Off-road
    [10] = 'analogue',  -- Industrial
    [11] = 'analogue',  -- Utility
    [12] = 'minimal',   -- Vans
    [17] = 'modern',    -- Service
    [19] = 'analogue',  -- Military
    [20] = 'analogue',  -- Commercial
    [21] = 'analogue',  -- Trains
    [22] = 'bold',      -- Open wheel
}
Config.AutoStyleEV = 'pro'                                  -- electric vehicles
Config.AutoAirStyle = { plane = 'analogue', heli = 'display' }

-- Per-model speedometer for 'auto', e.g. [`voltic`] = 'digital'
Config.ModelStyle = {
}

-- Per-model overrides: 'car', 'ev', 'bike', 'truck', 'boat', 'plane', 'heli', 'cycle'
Config.ModelDash = {
    -- [`phantom`] = 'truck',
}

-- Electric vehicles show battery, power and regen instead of fuel and RPM
Config.ElectricModels = {
    'voltic', 'voltic2', 'raiden', 'cyclone', 'cyclone2', 'tezeract', 'neon', 'imorgon',
    'dilettante', 'dilettante2', 'khamelion', 'surge', 'omnisegt', 'iwagen', 'virtue',
    'buffalo5', 'powersurge', 'inductor', 'inductor2', 'caddy', 'caddy2', 'caddy3', 'airtug',
}

-- ==================== STRESS ==================== --
-- Same rules and events as qb-hud, so other scripts that add or relieve stress keep working.
Config.Stress = {
    Enabled = true,
    Chance = 0.1,               -- chance per shot fired to gain stress
    SpeedBuckled = 100,         -- mph over which driving adds stress with a seatbelt on
    SpeedUnbuckled = 50,        -- mph over which driving adds stress without one
    MinimumForEffects = 50,     -- stress at which the screen starts to blur
    WhitelistedJobs = { leo = true, ambulance = true },     -- job names or job types that never gain stress
    WhitelistedWeapons = { `weapon_petrolcan`, `weapon_hazardcan`, `weapon_fireextinguisher` },
    NoStressClasses = { [13] = true, [14] = true, [15] = true, [16] = true, [18] = true, [19] = true, [20] = true, [21] = true },
    -- Blur length (ms) and how often it happens (ms) by stress level
    Effects = {
        { min = 50, max = 60, blur = 1500, every = { 50000, 60000 } },
        { min = 60, max = 70, blur = 2000, every = { 40000, 50000 } },
        { min = 70, max = 80, blur = 2500, every = { 30000, 40000 } },
        { min = 80, max = 90, blur = 2700, every = { 20000, 30000 } },
        { min = 90, max = 100, blur = 3000, every = { 15000, 20000 } },
    },
}

-- ==================== NOTIFICATIONS ==================== --
-- An E prompt sent with a place (ShowPrompt(text, pos, coords or entity)) shows in 3D at that spot
-- through bucky-target's buttons when bucky-target runs. false: always the box on the left.
Config.Prompts3D = true

Config.Notify = {
    Position = 'right',         -- 'right' or 'left'
    Length = 5000,              -- default time on screen (ms)
    Max = 4,                    -- most notifications on screen at once
}

-- ==================== PERFORMANCE ==================== --
-- Update rates in ms. The NUI only hears about values that changed.
Config.Tick = {
    Status = 250,               -- health, armour, needs, voice
    Vehicle = 80,               -- car, bike, truck, boat dashboards
    Air = 50,                   -- aircraft (attitude needs to be smooth)
    World = 1000,               -- street names, waypoint distance, time of day
}

-- ==================== PROGRESS BAR ==================== --
-- Bucky HUD's bar takes the place of the 'progressbar' resource: QBCore.Functions.Progressbar and
-- exports['progressbar']:Progress(...) show it. Keep the old 'progressbar' resource stopped.
Config.Progress = {
    Enabled = true,
    CancelKey = 'X',            -- the key shown on the bar (X cancels; Esc / Backspace too, like the old bar)
}
