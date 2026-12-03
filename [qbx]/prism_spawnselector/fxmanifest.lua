fx_version 'cerulean'
game 'gta5'
version '1.1.0'
author 'Hydra ( Prism Spwanselector )'
description 'Prism Spawnselector'

ui_page 'web/build/index.html'

files {
    'web/build/*.*',
    'web/build/**/*.*',
}

shared_scripts {
    --'@qb-apartments/config.lua',
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    '@qbx_properties/config/shared.lua',
    'server/*.lua'
}

escrow_ignore {
    'config.lua',
    'client/cl_customize.lua',
    'server/sv_customize.lua',
}

lua54 'yes'
use_experimental_fxv2_oal 'true'
dependency '/assetpacks'
dependency '/assetpacks'