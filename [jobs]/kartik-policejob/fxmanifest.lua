fx_version 'cerulean'
game 'gta5'
lua54 'yes'
fxv2_oal 'yes'

author 'Kartik'
description 'Kartik PoliceJob System'
version '1.7.0'

shared_scripts {
    -- '@es_extended/imports.lua', -- Import ESX functions and PlayerData
    -- '@es_extended/locale.lua', -- Import the Locale system
    '@ox_lib/init.lua',
    'shared/init.lua',
    'shared/config.lua',
    'shared/notify.lua',
    'shared/config_keybinds.lua',
    'shared/animations.lua',
    'shared/config_pursuit.lua',
    'shared/config_detection.lua',
    'shared/platereader.lua',
    'shared/incidents.lua',
    'shared/lockers.lua',
    'shared/config_trashbin.lua',
    'shared/config_mugshot.lua',
    'shared/config_vehshop.lua',
    'shared/config_academy.lua',
    'shared/config_tracker.lua',
    'shared/config_ankle.lua',
    'shared/config_patrolcalls.lua',
    'shared/config_gunrack.lua',
    'shared/config_licenses.lua',
    'shared/tackle.lua',
    'shared/taser.lua',
    'shared/pepperspray.lua',
    'shared/doorram.lua',
    'shared/wheelboot.lua',
    'shared/speedcam.lua',
    'shared/supply.lua',
    'shared/vehbuilder.lua',
    'shared/heartbeat.lua',
    'shared/bodyscanner.lua',
    'shared/calltrace.lua',
    'shared/whiteboard.lua',
    'shared/megaphone.lua',
    'shared/compliance.lua',
    'shared/shield.lua',
    'shared/cuffs.lua',
    'shared/gps_dart.lua',
    'shared/drone.lua',
    'shared/k9.lua',
    'shared/k9voice.lua',
    'shared/grapple.lua',
    'shared/fastrope.lua',
    'shared/perms.lua',
}

client_scripts {
    'bridge/**/client/*.lua',
    'client/**/*.lua',
    '@qbx_core/modules/playerdata.lua', -- For QBOX
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'bridge/**/server/*.lua',
    'shared/server_config.lua',
    'server/*.js',
    'server/**/*.lua',
}

ui_page 'web/index.html'

files {
    'web/index.html',
    'web/assets/*',
    'web/images/*',
    'web/dui/*',
    'locales/*.json',
    'stream/grappler_props.ytyp',
    'stream/kpj_props.ytyp',
    'stream/kpj_patrol_props.ytyp',
    'stream/kpj_grapple_props.ytyp',
    'stream/kpj_cuff_props.ytyp',
    'sounds/*.ogg',
}

data_file 'DLC_ITYP_REQUEST' 'stream/grappler_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/kpj_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/kpj_patrol_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/kpj_grapple_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/kpj_cuff_props.ytyp'

dependencies {
    'ox_lib',
    'oxmysql',
}

escrow_ignore {
    'shared/**/*',
    'bridge/**/**/*',
    'server/open/*.lua',
    'client/open/*.lua',
}
dependency '/assetpacks'