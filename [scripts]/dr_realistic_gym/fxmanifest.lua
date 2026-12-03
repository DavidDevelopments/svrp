shared_script '@adminconfig/shared/runtime.lua'
-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Realistic Gym for Dracula V6'
--       _                           _   _             _                   _             _                
--   ___| | ___  __ _ _ __   ___  __| | | |__  _   _  | |__  _ __ __ _  __| |_   _   ___| |_ ___ _ __     
--  / __| |/ _ \/ _` | '_ \ / _ \/ _` | | '_ \| | | | | '_ \| '__/ _` |/ _` | | | | / __| __/ _ \ '_ \    
-- | (__| |  __/ (_| | | | |  __/ (_| | | |_) | |_| | | |_) | | | (_| | (_| | |_| | \__ \ ||  __/ | | |   
--  \___|_|\___|\__,_|_| |_|\___|\__,_| |_.__/ \__, | |_.__/|_|  \__,_|\__,_|\__, | |___/\__\___|_| |_|   
--  / _(_)_  _____  __| | | |__  _   _  | |__  |___/ ___(_)_ __ ___   | |__  |___/_ __ _ __ ___ _ __ __ _ 
-- | |_| \ \/ / _ \/ _` | | '_ \| | | | | '_ \ / _` |_  / | '_ ` _ \  | '_ \ / _ \ '__| '__/ _ \ '__/ _` |
-- |  _| |>  <  __/ (_| | | |_) | |_| | | | | | (_| |/ /| | | | | | | | | | |  __/ |  | | |  __/ | | (_| |
-- |_| |_/_/\_\___|\__,_| |_.__/ \__, | |_| |_|\__,_/___|_|_| |_| |_| |_| |_|\___|_|  |_|  \___|_|  \__,_|
--                               |___/
--   

fx_version 'cerulean'
game 'gta5'
lua54 'yes'
version '2.5'
dependency 'dr-realistic-gym-objects'
dependency 'oxmysql'
dependency 'qb-core'
dependency 'ox_inventory'
dependency 'interact'
dependency 'dr-notify'

shared_scripts {
	'config.lua',
	'configs/*.lua',
	'language/*.lua',
	'shared/main.lua'
}

server_scripts {
	--'@mysql-async/lib/MySQL.lua',  -- enable this and remove the oxmysql line below if you use mysql-async
	'@oxmysql/lib/MySQL.lua', -- enable this and remove the mysql-async line above if you use oxmysql
	'server/other.lua',
	'server/main.lua'
}

client_scripts {
	'client/gym-hud.lua',
	'client/karma.lua',
	'client/other.lua',
	'client/main.lua'
}

files {
	'html/ui.html',
	'html/styles.css',
	'html/karma.css',
	'html/karma.js',
	'html/market/index.html',
	'html/market/style.css',
	'html/market/app.js',
	'html/market/assets/*.ttf',
	'html/fonts/*.ttf',
	'html/vendor/jquery.min.js',
	'html/vendor/fontawesome/css/*.css',
	'html/vendor/fontawesome/webfonts/*',
	'html/language.js',
	'html/languages/*.json',
	'html/scripts.js',
	'html/notify.js',
	'html/progress.js',
	'html/entry.js',
	'html/shop.js',
	'html/managment.js',
	'html/creator.js',
	'html/keymap.js',
	'html/place.js',
	'html/gizmoapi.js',
	'html/stats.js',
	'html/exercise.js',
	'html/img/supplements/*.webp',
	'html/img/machines/*.webp',
	'html/BebasNeueBold.ttf'
}

exports {
	-- Reading a player's gym stats and energy from another resource, client side.
	'GetGymStat',
	'GetGymStatPercent',
	'GetGymStatProgress',
	'GetGymStats',
	'GetGymStatsPercent',
	'GetGymStatsFull',
	'GetGymEnergy',
	'CanPlayerTrainGym',
	'IsGymStatSystemEnabled',

	-- Where the player is and what he is doing.
	'IsPlayerTraining',
	'GetNearestGym',

	-- The notification and help prompt this resource draws, in case you want to reuse them.
	'ShowNotify',
	'HideNotify',
	'HideAllNotify',
	'ShowHelpNotify',
	'HideHelpNotify',

	-- Integration. See Config.Integration in config.lua for the events that go with these.
	'OpenGymStats',
	'CloseGymInterfaces',
	'IsGymBusy'
}

server_exports {
	-- Server side reads the same things and is the only side that may change them.
	'GetGymStat',
	'GetGymStatPercent',
	'GetGymStatProgress',
	'GetGymStatXp',
	'GetGymStats',
	'GetGymStatsPercent',
	'GetGymStatsFull',
	'AddGymStat',
	'RemoveGymStat',
	'SetGymStat',
	'AddGymStatXp',
	'ResetGymStat',
	'ResetGymStats',
	'GetGymEnergy',
	'SetGymEnergy',
	'AddGymEnergy',
	'RemoveGymEnergy',
	'ResetGymEnergy',
	'CanPlayerTrainGym',
	'IsGymStatSystemEnabled',
	'UseGymItem',

	-- Supplements. GiveGymSupplement is how anything that is not sold over a counter gets into the
	-- game -- a dealer, a heist, an admin command.
	'GiveGymSupplement',
	'UseGymSupplement',
	'GetGymSupplements',
	'HasGymSupplement',
	'ClearGymSupplements',
	'IsGymSupplementSold',

	-- The gyms themselves: what exists, who owns it, whether it is open.
	'GetGyms',
	'GetGym',
	'IsGymOpen',
	'GetGymOwner',

	-- Who is allowed in, and handing out passes from another resource.
	'CanPlayerUseGym',
	'GetPlayerGymAccess',
	'GiveGymPass',
	'RemoveGymPass',

	-- And interrupting somebody politely.
	'IsPlayerTraining',
	'StopPlayerTraining'
}

ui_page 'html/ui.html'



-- Startup requirements for folder-based server.cfg.
dependencies { 'dr-realistic-gym-mlos' }

dependency 'adminconfig'

client_script '@adminconfig/client/bridge.lua'
files { 'adminconfig-bridge.js' }

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
    'client/karma.lua',
    'client/other.lua',
    'config.lua',
    'configs/cameras.lua',
    'configs/defaultgyms.lua',
    'configs/exercises.lua',
    'configs/gyms.lua',
    'configs/integration.lua',
    'configs/machines.lua',
    'configs/stats.lua',
    'configs/supplements.lua',
    'html/languages/ar.json',
    'html/languages/cs.json',
    'html/languages/de.json',
    'html/languages/en.json',
    'html/languages/es.json',
    'html/languages/fr.json',
    'html/languages/hu.json',
    'html/languages/it.json',
    'html/languages/ja.json',
    'html/languages/ko.json',
    'html/languages/nl.json',
    'html/languages/pl.json',
    'html/languages/pt.json',
    'html/languages/ro.json',
    'html/languages/ru.json',
    'html/languages/th.json',
    'html/languages/tr.json',
    'html/languages/zh.json',
    'language/ar.lua',
    'language/cs.lua',
    'language/de.lua',
    'language/en.lua',
    'language/es.lua',
    'language/fr.lua',
    'language/hu.lua',
    'language/it.lua',
    'language/ja.lua',
    'language/ko.lua',
    'language/main.lua',
    'language/nl.lua',
    'language/pl.lua',
    'language/pt.lua',
    'language/ro.lua',
    'language/ru.lua',
    'language/th.lua',
    'language/tr.lua',
    'language/zh.lua',
    'server/other.lua',
}

dependency '/assetpacks'