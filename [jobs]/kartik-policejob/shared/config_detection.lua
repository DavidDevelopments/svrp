Config = Config or {}

Config.Search = {
    -- Frisk settings
    FriskDuration = 3000, -- milliseconds
    FriskCommand = 'frisk',
    FriskKey = '', -- e.g. 'F7'; blank = unbound by default
    ContrabandNotification = true, -- Notify the officer if contraband items are found
    FriskRevealItems = false, -- true = frisk names what was felt; false = generic "something suspicious"

    -- Frisk flags an item once the suspect's total carried quantity reaches this
    -- number, summed across all slots. 0 = never flag. Listing an item here is
    -- enough to make it friskable. Case-insensitive.
    ContrabandThresholds = {
        ['weed_bud']    = 10,
        ['weed_joint']  = 10,
        ['cocaine_bag'] = 5,
        ['meth_bag']    = 5,
        ['markedbills'] = 20,
        ['lockpick']    = 5,
    },

    -- Used for contraband/weapons with no entry above. 1 = original behaviour.
    DefaultContrabandThreshold = 1,
    DefaultWeaponThreshold = 1,

    -- Never flagged by a frisk, whatever the quantity
    ContrabandIgnore = {
        'weapon_flare',
        'weapon_petrolcan',
        'weapon_fireextinguisher',
        'weapon_snowball',
        'weapon_ball',
    },

    -- Search settings
    SearchDuration = 5000, -- milliseconds
    SearchCommand = 'searchperson',
    SearchKey = '',
    RequireRestrainedOrHandsUp = true, -- Suspect must be cuffed/ziptied or hands up to search
}

Config.MetalDetector = {
    -- Handheld Detector settings
    HandheldItem = 'handheld_detector',
    HandheldDuration = 3500, -- milliseconds
    HandheldCooldown = 2000, -- milliseconds
    
    -- Checkpoint Detector settings
    CheckpointProp = 'ch_prop_ch_metal_detector_01a', -- Metal detector frame prop (set to false or nil to disable globally)
    Checkpoints = {
        {
            coords = vec3(443.12, -974.34, 30.69), -- Example coordinate at Mission Row police station entry
            size = vec3(1.5, 2.5, 3.0),
            heading = 90.0,
            label = "Mission Row Front Entry Checkpoint",
            alertPolice = true, -- Sends alert to on-duty police if triggered
            spawnProp = true, -- Set to false if you only want the detection zone without a physical prop
        }
    },

    -- What triggers the metal detectors (both handheld and checkpoint)
    -- This table lists the weapon types or item names that will trigger the alarm.
    Weapons = {
        'weapon_pistol', 'weapon_combatpistol', 'weapon_appistol', 'weapon_pistol50',
        'weapon_revolver', 'weapon_heavypistol', 'weapon_vintagepistol', 'weapon_marksmanpistol',
        'weapon_microsmg', 'weapon_smg', 'weapon_assaultsmg', 'weapon_combatpdw', 'weapon_machinepistol',
        'weapon_pumpshotgun', 'weapon_sawnoffshotgun', 'weapon_assaultshotgun', 'weapon_bullpupshotgun',
        'weapon_assaultrifle', 'weapon_carbinerifle', 'weapon_advancedrifle', 'weapon_specialcarbine',
        'weapon_bullpuprifle', 'weapon_compactrifle', 'weapon_mg', 'weapon_combatmg', 'weapon_gusenberg',
        'weapon_sniperrifle', 'weapon_heavysniper', 'weapon_marksmanrifle',
        'weapon_rpg', 'weapon_grenadelauncher', 'weapon_minigun', 'weapon_firework', 'weapon_railgun',
        'weapon_knife', 'weapon_switchblade', 'weapon_machete', 'weapon_hatchet', 'weapon_battleaxe'
    },
    BypassJobs = {
        ['police'] = true,
        ['ambulance'] = true,
        ['government'] = true,
    },

    -- Sound settings
    -- HOW TO ADD EXTERNAL SOUND FILES:
    --
    -- For 'interact-sound':
    --   1. Place your custom audio files (usually in .ogg format) inside the `interact-sound/client/html/sounds/` directory.
    --   2. Ensure the files are registered under the `files` section of `interact-sound/fxmanifest.lua`.
    --   3. Set `UseExternalSound = true` and set the filenames (without extensions) in the settings below.
    --
    -- For 'xsound':
    --   1. Place your custom audio files (e.g., .ogg or .mp3) inside the `xsound/html/sounds/` directory.
    --   2. Set `UseExternalSound = true` and set the filenames (without extensions) in the settings below.
    Sound = {
        UseGTASound = true,                   -- Enable/Disable the default GTA frontend sound effects
        GTASoundAlarm = 'CHECKPOINT_MISSED',  -- GTA frontend sound name for metal alarm
        GTASoundClean = 'CHECKPOINT_PERFECT', -- GTA frontend sound name for clean pass (no metal)
        GTASoundSet = 'HUD_MINI_GAME_SOUNDSET', -- GTA sound dict/set

        UseExternalSound = false,             -- Enable/Disable playing custom sound files via bridge/sound folder (interact-sound or xsound)
        ExternalSoundAlarm = 'metal_alarm',   -- Custom sound file name (e.g. metal_alarm.ogg) in interact-sound/client/html/sounds/
        ExternalSoundClean = 'metal_clean',   -- Custom sound file name (e.g. metal_clean.ogg)
        ExternalSoundVolume = 0.25,           -- Volume level for external sounds (0.0 to 1.0)
    }
}
