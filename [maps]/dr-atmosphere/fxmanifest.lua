shared_script '@adminconfig/shared/runtime.lua'
-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Atmosphere for Dracula V6'

fx_version 'cerulean'
game 'gta5'
lua54 'yes'
this_is_a_map 'yes'
ui_page 'nui/elevator/index.html'
data_file 'DLC_ITYP_REQUEST' 'stream/dui-panel/atmosphere_dui_panel.ytyp'

version '1.3.1'

files {
    'nui/elevator/index.html',
    'nui/elevator/focus.html',
    'nui/elevator/focus.js',
    'nui/elevator/style.css',
    'nui/elevator/app.js',
    'data/alta.ymt',
    'data/gtxd.meta',
    'data/timecycle/subham_atmosphere_sauna_tc.xml',
    'audio/subham_atmosphere_door_audio_game.dat151.rel',
    'interiorproxies.meta',
    'audio/atmosphere_reception_a_game.dat151.rel',
    'audio/atmosphere_reception_b_game.dat151.rel',
    'client/config.lua',
    'client/elevator.lua',
    'locales/*.json'
}

data_file 'SCENARIO_POINTS_OVERRIDE_FILE' 'data/alta.ymt'
data_file 'GTXD_PARENTING_DATA' 'data/gtxd.meta'
data_file 'TIMECYCLEMOD_FILE' 'data/timecycle/subham_atmosphere_sauna_tc.xml'
data_file 'AUDIO_GAMEDATA' 'audio/subham_atmosphere_door_audio_game.dat'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_ext.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_terrace_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_reception_int.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_corridor01_int.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_corridor02_int.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_regular_int.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_luxury_int.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_luxury_int02.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_int_floor11_b.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/**/subham_atmosphere_dog_prop.ytyp'
data_file 'INTERIOR_PROXY_ORDER_FILE' 'interiorproxies.meta'
data_file 'AUDIO_GAMEDATA' 'audio/atmosphere_reception_a_game.dat151'
data_file 'AUDIO_GAMEDATA' 'audio/atmosphere_reception_b_game.dat151'

client_scripts {
    'client/dryvolume.lua',
    'client/corridor_entitysets.lua',
    'client/room_entitysets.lua',
    'client/ipl_loader.lua',
    'client/panel_placements.lua',
    'client/panel_math.lua',
    'client/elevator_panel.lua'
}

shared_scripts {
    '@ox_lib/init.lua',
    'physical/config.lua',
    'client/config.lua'
}

dependencies {
    'ox_lib'
}

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
    'client/config.lua',
    'client/panel_placements.lua',
    'locales/al.json',
    'locales/ar.json',
    'locales/cs.json',
    'locales/da.json',
    'locales/de.json',
    'locales/el.json',
    'locales/en.json',
    'locales/es.json',
    'locales/et.json',
    'locales/fi.json',
    'locales/fr.json',
    'locales/he.json',
    'locales/hr.json',
    'locales/hu.json',
    'locales/id.json',
    'locales/it.json',
    'locales/ja.json',
    'locales/ka.json',
    'locales/lt.json',
    'locales/nl.json',
    'locales/no.json',
    'locales/pl.json',
    'locales/pt-br.json',
    'locales/pt.json',
    'locales/ro.json',
    'locales/ru.json',
    'locales/sk.json',
    'locales/sl.json',
    'locales/sv.json',
    'locales/th.json',
    'locales/tr.json',
    'locales/zh-cn.json',
    'locales/zh-tw.json',
    'panel-source/placements.json',
    'physical/config.lua',
}
dependency '/assetpacks'

dependency 'adminconfig'

client_script '@adminconfig/client/bridge.lua'
files { 'adminconfig-bridge.js' }
