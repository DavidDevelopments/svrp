-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Megapack for Dracula V6'
lua54 "yes" -- needed for Reaper

-- Resource Metadata
fx_version "adamant"
game "gta5"
lua54 "on"
-- Dracula
files {
    "data/**/*.meta",
	"audioconfig/*.dat151.rel",
	"audioconfig/*.dat54.rel",
	"audioconfig/*.dat10.rel",
	"sfx/**/*.awc"
}
data_file "HANDLING_FILE"                   "data/**/handling*.meta"
data_file "VEHICLE_LAYOUTS_FILE"            "data/**/vehiclelayouts*.meta"
data_file "VEHICLE_METADATA_FILE"           "data/**/vehicles*.meta"
data_file "CARCOLS_FILE"                    "data/**/carcols*.meta"
data_file "VEHICLE_VARIATION_FILE"          "data/**/carvariations*.meta"
data_file "CONTENT_UNLOCKING_META_FILE"     "data/**/*unlocks.meta"
data_file "PTFXASSETINFO_FILE"              "data/**/ptfxassetinfo.meta"
data_file "AUDIO_GAMEDATA" "audioconfig/lg187clkgtr_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg187clkgtr_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg187clkgtr"
data_file "AUDIO_GAMEDATA" "audioconfig/lg81hcredeye_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg81hcredeye_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg81hcredeye"
data_file "AUDIO_SYNTHDATA" "audioconfig/czr1eng_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/czr1eng_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/czr1eng_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_czr1eng"
data_file "AUDIO_SYNTHDATA" "audioconfig/lg36r32skyid_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/lg36r32skyid_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg36r32skyid_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg36r32skyid"
data_file "AUDIO_SYNTHDATA" "audioconfig/kc302jzstock_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/kc302jzstock_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/kc302jzstock_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_kc302jzstock"
data_file "AUDIO_GAMEDATA" "audioconfig/lg157por911_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg157por911_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg157por911"
data_file "AUDIO_SYNTHDATA" "audioconfig/nisgtr35_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/nisgtr35_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/nisgtr35_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_nisgtr35"
data_file "AUDIO_SYNTHDATA" "audioconfig/lg41ttviperv10_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/lg41ttviperv10_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg41ttviperv10_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg41ttviperv10"
data_file "AUDIO_SYNTHDATA" "audioconfig/lg42naviperv10_amp.dat"
data_file "AUDIO_GAMEDATA" "audioconfig/lg42naviperv10_game.dat"
data_file "AUDIO_SOUNDDATA" "audioconfig/lg42naviperv10_sounds.dat"
data_file "AUDIO_WAVEPACK" "sfx/dlc_lg42naviperv10"
-- client_scripts {
--     "vehicle_names.lua",
-- }
-- server_script "server.lua"
dependency '/assetpacks'
