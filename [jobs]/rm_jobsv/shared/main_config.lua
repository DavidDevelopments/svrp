Config = {}
Config.jobs = {}

Config.framework = {
    name = "auto", -- Only esx or qb or auto. If auto, it will detect the framework automatically.
    targetScript = "ox_target", -- Target script name (default or qtarget or qb-target or ox_target)
    fuel = "default", -- Fuel script name (default | LegacyFuel | ox_fuel | okokgasstation)
    vehicleKeysScript = "default", -- Vehicle keys script name (default | cd_garage | qs-vehiclekeys | qb-vehiclekeys | qbx_vehiclekeys | okokGarage | wasabi_carlock)
    useOxNotify = true, -- Use ox_notify instead of default notify (only for esx and qb)
    debug = false, -- Debug mode (only developers)
}

Config.moneyOptions = {
    moneyName = "money",
    moneyIsItem = false
}

Config.dailyFeaturedJob = {
    enabled = true,
    bonusMultiplier = 1.25,
    rotationHour = 24,  -- UTC, daily rotation hour
}

Config.vehicleCleanup = {
    enabled = false,
    abandonTimeoutMs = 180000,    -- 3 min: time before abandoned vehicle despawns
    distanceThreshold = 100.0,    -- meters: player must be within this range
    checkIntervalMs = 30000,      -- 30 sec: server thread interval
}

Config.general = {
    hudEditKey = "F7", -- Default key to toggle the HUD editor (players can rebind it in FiveM keybind settings)
    nearbyPlayersDistance = 5.0, -- Distance to check for nearby players
    hideDisabledJobs = false, -- When true, disabled jobs are hidden from the job list entirely (otherwise shown as locked)
    itemIconsPath = "ox_inventory/web/images", -- Inventory image folder for completion item icons (e.g. qs-inventory/html/images, qb-inventory/html/images)
    outfitCommand = "jobsvoutfit", -- Admin command to capture the current ped outfit as clothes_config code
    jobsCommand = false, -- Command that opens the job menu from anywhere, e.g. "jobs". false = players must use the job center NPC
    inviteExpireTime = 60, -- Time in seconds for crew invites to expire
    sqlSaveInterval = 10, -- Minutes between automatic player progress saves
    jobCompleteAutoEnd = 30, -- Seconds before job complete modal auto-ends (leader inactive)
    level = {
        perLevelExpAmount = 1000, -- Amount of exp required for each level (level 1 requires 1000 exp, level 2 requires 2000 exp, etc.)
        maxLevel = 30, -- Max level a player can reach
    },
    prestige = {
        enabled = true, -- Allow players to prestige once they reach the max level
        maxPrestige = 5, -- How many times a player can prestige (0 = unlimited)
        bonusPerPrestige = 0.05, -- Money bonus per prestige rank (0.05 = +5% per rank)
    },
    globalJobCooldown = 300, -- (Seconds) before ANY job can be started again after finishing one. 0 = disabled, 300 = 5 minutes, 3600 = 1 hour. Per-job cooldowns are set in each job file as `cooldown`.
    jobLevel = {
        perLevelExpAmount = 1000, -- Per-job exp required for each level (lv1 → 500, lv2 → 1000, etc.)
        maxLevel = 10, -- Max per-job level
        bonusPerLevel = 0.02, -- Money bonus per per-job level (0.02 = +2% per level, lv10 = +18%)
    },
    jobCenter = {
        pedModel = "s_m_y_uscg_01",
        coords = vector4(-268.823, -956.624, 30.223, 204.099),
        blip = {
            enabled = true,
            sprite = 408,
            color = 5,
            scale = 0.8,
            shortRange = true,
        },
    },
}

Config.admins = {
    identifiers = {
        ["license:d83dac3838220f4d3b6b439bd5e5487bcda41615"] = true
        -- ["license:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"] = true,
        -- ["steam:110000100000000"] = true,
    },
}
