fx_version 'cerulean'
game 'gta5'
author 'Prism Scripts'
description 'Prism Multi-Character'
version '1.3.2'

files {
    'web/build/*.*',
    'web/build/**/*.*'
}

ui_page 'web/build/index.html'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/sh_utils.lua',
    'config.lua'
}

client_scripts {
    'client/cl_customize.lua',
    'client/cl_main.lua',
    'client/cl_threads.lua',
    'client/cl_nui.lua',
    'client/cl_events.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/sv_customize.lua',
    'server/sv_main.lua',
    'server/sv_functions.lua',
}

escrow_ignore {
    'config.lua',
    'shared/sh_utils.lua',
    'server/sv_customize.lua',
    'client/cl_customize.lua',
    'client/cl_main.lua',
}

lua54 'yes'
use_experimental_fxv2_oal 'true'

dependencies {
    'ox_lib',
    'oxmysql',
}

dependency '/assetpacks'
dependency '/assetpacks'