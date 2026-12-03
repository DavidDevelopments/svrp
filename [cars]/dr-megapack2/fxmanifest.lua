-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Megapack2 for Dracula V6'
lua54 "yes" -- needed for Reaper

-- Resource Metadata
fx_version 'adamant'
game 'gta5'
lua54 'on'
version '4.0.0'
files {
    'data/**/*.meta',
  'audioconfig/*.dat151.rel',
  'audioconfig/*.dat54.rel',
  'audioconfig/*.dat10.rel',
  'sfx/**/*.awc'
}
data_file 'HANDLING_FILE'                   'data/**/handling*.meta'
data_file 'VEHICLE_LAYOUTS_FILE'            'data/**/vehiclelayouts*.meta'
data_file 'VEHICLE_METADATA_FILE'           'data/**/vehicles*.meta'
data_file 'CARCOLS_FILE'                    'data/**/carcols*.meta'
data_file 'VEHICLE_VARIATION_FILE'          'data/**/carvariations*.meta'
data_file 'CONTENT_UNLOCKING_META_FILE'     'data/**/*unlocks.meta'
data_file 'PTFXASSETINFO_FILE'              'data/**/ptfxassetinfo.meta'
data_file 'AUDIO_GAMEDATA' 'audioconfig/chevydmaxeng_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/chevydmaxeng_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_chevydmaxeng'
data_file 'AUDIO_GAMEDATA' 'audioconfig/kc29hondak24z7_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/kc29hondak24z7_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_kc29hondak24z7'
data_file 'AUDIO_GAMEDATA' 'audioconfig/lg123murcisp_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/lg123murcisp_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_lg123murcisp'
data_file 'AUDIO_GAMEDATA' 'audioconfig/kc68chevy350l48_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/kc68chevy350l48_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_kc68chevy350l48'
data_file 'AUDIO_SYNTHDATA' 'audioconfig/nisgtr35_amp.dat'
data_file 'AUDIO_GAMEDATA' 'audioconfig/nisgtr35_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/nisgtr35_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_nisgtr35'
data_file 'AUDIO_GAMEDATA' 'audioconfig/ta178amgb_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/ta178amgb_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_ta178amgb'
data_file "AUDIO_SYNTHDATA" "audioconfig/audr8tteng_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/audr8tteng_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/audr8tteng_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_audr8tteng"
data_file 'AUDIO_GAMEDATA' 'audioconfig/lg54evoxtun_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/lg54evoxtun_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_lg54evoxtun'
data_file 'AUDIO_SYNTHDATA' 'audioconfig/lg18bmwm4_amp.dat'
data_file 'AUDIO_GAMEDATA' 'audioconfig/lg18bmwm4_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/lg18bmwm4_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_lg18bmwm4'
data_file 'AUDIO_SYNTHDATA' 'audioconfig/lamavgineng_amp.dat'
data_file 'AUDIO_GAMEDATA' 'audioconfig/lamavgineng_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/lamavgineng_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_lamavgineng'
data_file 'AUDIO_SYNTHDATA' 'audioconfig/wrxrllyeng_amp.dat'
data_file 'AUDIO_GAMEDATA' 'audioconfig/wrxrllyeng_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/wrxrllyeng_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_wrxrllyeng'
data_file 'AUDIO_GAMEDATA' 'audioconfig/camls3v8_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/camls3v8_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_camls3v8'
-- client_scripts {
--     'vehicle_names.lua',
-- }
-- server_script 'server.lua'
dependency '/assetpacks'

-- This engine bank is included locally and used by this pack's vehicles.
data_file 'AUDIO_GAMEDATA' 'audioconfig/lg81hcredeye_game.dat'
data_file 'AUDIO_SOUNDDATA' 'audioconfig/lg81hcredeye_sounds.dat'
data_file 'AUDIO_WAVEPACK' 'sfx/dlc_lg81hcredeye'
