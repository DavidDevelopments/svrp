shared_script '@adminconfig/shared/runtime.lua'
-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Medicpack for Dracula V6'
fx_version 'cerulean'
game 'gta5'
lua54 'yes'

version '1.1.0'

ui_page 'html/index.html'

files {
    'data/**/*.meta',
    'audio/*.dat10.rel',
    'audio/*.dat54.rel',
    'audio/*.dat151.rel',
    'audio/*.nametable',
    'sfx/**/*.awc',
    'html/index.html',
    'layouts/*.meta',
}

data_file 'HANDLING_FILE' 'data/**/handling*.meta'
data_file 'VEHICLE_METADATA_FILE' 'data/**/vehicles*.meta'
data_file 'CARCOLS_FILE' 'data/**/carcols*.meta'
data_file 'VEHICLE_VARIATION_FILE' 'data/**/carvariations*.meta'

-- Only the custom Rhine layout is loaded. Other layouts already exist in current
-- game builds; loading duplicates of them crashes the client.
data_file 'VEHICLE_LAYOUTS_FILE' 'layouts/rhine_vehiclelayouts.meta'

data_file 'AUDIO_SYNTHDATA' 'audio/nexusmed_combined_amp.dat'
data_file 'AUDIO_SOUNDDATA' 'audio/nexusmed_combined_sounds.dat'
data_file 'AUDIO_GAMEDATA' 'audio/nexusmed_combined_game.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_nxsmed'

client_scripts {
    'config.lua',
    'vehicle_names.lua',
    'client/menu.lua',
}

dependency 'adminconfig'

client_script '@adminconfig/client/bridge.lua'
files { 'adminconfig-bridge.js' }
