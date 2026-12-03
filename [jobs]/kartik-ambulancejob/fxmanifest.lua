fx_version 'cerulean'
game 'gta5'
lua54 'yes'
use_experimental_fxv2_oal 'yes'

author 'Kartik'
description 'Kartik Ambulance Job - Advanced EMS, Medical & Hospital System'
version '1.1.0'

ui_page 'web/index.html'

shared_scripts {
    -- '@es_extended/imports.lua', -- Import ESX functions and PlayerData
    -- '@es_extended/locale.lua', -- Import the Locale system
    '@ox_lib/init.lua',
    'shared/config/*.lua',
    'bridge/shared/*.lua'
}

client_scripts {
    'bridge/**/client/*.lua',
    'client/*.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'shared/server/*.lua',
    'bridge/**/server/*.lua',
    'server/*.lua'
}

files {
    'web/**',
    'images/vehicles/*.webp',
    'locales/*.json'
}

dependencies {
    'ox_lib',
    'oxmysql'
}

escrow_ignore {
    'shared/**',
    'bridge/**',
}

dependency '/assetpacks'