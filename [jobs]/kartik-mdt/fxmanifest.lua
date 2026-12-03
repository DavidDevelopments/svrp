fx_version 'cerulean'
game 'gta5'

name 'Kartik MDT V2'
version '2.4.2'
lua54 'yes'

ui_page 'build/index.html'

shared_scripts {
    -- '@es_extended/imports.lua', -- Import ESX functions and PlayerData
    -- '@es_extended/locale.lua', -- Import the Locale system
    '@ox_lib/init.lua',
    'shared/config.lua',
    'shared/config_mugshot.lua',
    'shared/cctv_config.lua',
    'shared/config_dispatch.lua',
    'shared/config_speedcams.lua',
    'shared/chat_config.lua',
    'shared/config_vehicles.lua'
}

client_scripts {
    'client/**/*.lua',
    'bridge/**/client.lua',
    'bridge/**/client/*.lua',
    '@qbx_core/modules/playerdata.lua', -- For QBOX
}

server_scripts {
    'shared/server_config.lua',
    '@oxmysql/lib/MySQL.lua',
    'server/hook.lua', -- before glob so callback hook runs first (glob may match this file again; hook.lua guards against re-entry)
    'server/**/*.lua',
    'bridge/**/server.lua',
    'bridge/**/server/*.lua',
    'server/server.js',
    'server/uploader.js'
}


files {
    'locales/*.json',
    'build/index.html',
    'build/**/*',
    'stream/ks-mdt.ydr'
}

dependencies {
    'ox_lib',
    'oxmysql',
    'screenshot-basic'
}

escrow_ignore {
    'shared/*.lua',
    'server/open/*.lua',
    'client/open/*.lua',
    'bridge/**/**/*',
}

data_file 'DLC_ITYP_REQUEST' 'stream/ks-mdt.ytyp'
dependency '/assetpacks'