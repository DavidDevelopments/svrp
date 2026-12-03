--[[ Debug, integrations, compatibility, duty & police jobs, admin ace ]]
Config = Config or {}

Config.Debug = false          -- prints extra information in F8 / server console

Config.CheckConflicts = true  -- warns in console when another ambulance/medical resource is running

-- framework, multicharacter, inventory, target, dispatch, banking, billing, keys, fuel, clothing, MDT & boss menu are detected automatically
Config.Integrations = {
    notify   = 'kartik', -- kartik (built-in NUI toasts) | ox_lib | lation_ui | okokNotify | framework
    progress = 'kartik', -- kartik (built-in NUI progress bar) | ox_lib | ox_lib_circle | lation_ui | framework
    textui   = 'kartik', -- kartik (built-in keybinds bar) | ox_lib | lation_ui | framework
    minigame = 'ox_lib', -- ox_lib | lation_ui
    menu     = 'kartik', -- kartik (built-in pick menu) | ox_lib
    dialog   = 'kartik', -- kartik (built-in confirm / text prompt) | ox_lib
}

Config.Compat = {
    legacyReviveEvents = true, -- accept 'qbx_medical:client:playerRevived', 'hospital:client:Revive', 'esx_ambulancejob:revive'
    legacyExports = true,      -- provide qbx_medical / qb-ambulancejob / esx_ambulancejob style exports when those resources are not running
    -- false = legacy client revive events only work with an admin within 10m (anti-cheat)
    trustClientReviveEvents = false,
    txAdminHeal = true,        -- txAdmin "Heal" (menu / heal all) fully revives & heals through this resource
    enviMedic = true,          -- Envi-Medic (AI medic) support: see README "Envi-Medic". Disables our AI medic while envi-medic runs
}

-- medical jobs, manager ranks and grade permissions are set in-game: /emsadmin -> Staff
Config.RequireDuty = true          -- medical actions require being on duty

Config.PoliceJobs = { 'police', 'sheriff', 'bcso', 'sasp' } -- used for escort / body bag / unit blips sharing

-- admin panel & admin commands: framework admin OR this ace
Config.AdminAce = 'command'
