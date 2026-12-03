-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Gang for Dracula V6'
fx_version 'cerulean'
version '1.0.0'
name 'dr-gang'

games { 'gta5' }

lua54 'yes'

files {

	'data/**/handling.meta',
	'data/**/vehicles.meta',
	'data/**/carcols.meta',
	'data/**/carvariations.meta',
	'data/**/vehiclelayouts.meta',

	"audioconfig/*.dat151.rel",
	"audioconfig/*.dat54.rel",
	"audioconfig/*.dat10.rel",
	"sfx/**/*.awc"
	
}

data_file 'HANDLING_FILE'			'data/**/handling.meta'
data_file 'VEHICLE_METADATA_FILE'	'data/**/vehicles.meta'
data_file 'CARCOLS_FILE'			'data/**/carcols.meta'
data_file 'VEHICLE_VARIATION_FILE'	'data/**/carvariations.meta'
data_file 'VEHICLE_LAYOUTS_FILE'	'data/**/vehiclelayouts.meta'


data_file "AUDIO_GAMEDATA" "audioconfig/w211_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/w211_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_w211"

data_file "AUDIO_SYNTHDATA" "audioconfig/mbnzc63eng_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/mbnzc63eng_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/mbnzc63eng_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_mbnzc63eng"

data_file "AUDIO_GAMEDATA" "audioconfig/lg81hcredeye_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg81hcredeye_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg81hcredeye"

data_file 'AUDIO_GAMEDATA' 'audioconfig/m5cracklemod_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/m5cracklemod_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_m5cracklemod'

data_file "AUDIO_SYNTHDATA" "audioconfig/bmws1krreng_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/bmws1krreng_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/bmws1krreng_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_bmws1krreng"

data_file "AUDIO_GAMEDATA" "audioconfig/lg125mnsrybently_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg125mnsrybently_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg125mnsrybently"

data_file "AUDIO_GAMEDATA" "audioconfig/kc98gmls6_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/kc98gmls6_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_kc98gmls6"

data_file 'AUDIO_GAMEDATA' 'audioconfig/str18char70_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/str18char70_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_str18char70'

data_file 'AUDIO_GAMEDATA' 'audioconfig/str026vq35_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/str026vq35_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_str026vq35'
dependency '/assetpacks'
-- BEGIN OPTIONAL Dracula MENU (remove this block for vehicles only)
dependency 'menuv'
client_scripts { '@menuv/menuv.lua', 'menu/config.lua', 'menu/client.lua' }
-- END OPTIONAL Dracula MENU
