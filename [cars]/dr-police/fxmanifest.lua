-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Police for Dracula V6'
fx_version 'cerulean'
version '1.0.0'
name 'dr-police'

games { 'gta5' }

lua54 'yes'

files {

	'data/**/handling.meta',
	'data/**/vehicles.meta',
	'data/**/carcols.meta',
	'data/**/carvariations.meta',
	'data/**/vehiclelayouts.meta',
	'data/**/weapon_.50.meta',
}

data_file 'HANDLING_FILE'			'data/**/handling.meta'
data_file 'VEHICLE_METADATA_FILE'	'data/**/vehicles.meta'
data_file 'CARCOLS_FILE'			'data/**/carcols.meta'
data_file 'VEHICLE_VARIATION_FILE'	'data/**/carvariations.meta'
data_file 'VEHICLE_LAYOUTS_FILE'	'data/**/vehiclelayouts.meta'
data_file 'WEAPONINFO_FILE'         'data/**/weapon_.50.meta'




dependency '/assetpacks'
-- BEGIN OPTIONAL Dracula MENU (remove this block for vehicles only)
dependency 'menuv'
client_scripts { '@menuv/menuv.lua', 'menu/config.lua', 'menu/client.lua' }
-- END OPTIONAL Dracula MENU
