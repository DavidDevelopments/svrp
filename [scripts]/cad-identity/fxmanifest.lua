fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Rishit & Cadburry'
description 'Identity System'
version '0.9'

shared_scripts {
    '@ox_lib/init.lua',
    'shared.lua'
}

client_scripts {
    'bridge/**/client.lua',
    'module/client.lua'
}

server_scripts {
    'bridge/**/server.lua',
    'module/server.lua'
}

ui_page 'web/index.html'
files {
    'web/index.html',
    'web/**/*',
}

dependencies {
    '/onesync',
    'ox_lib'
}

escrow_ignore {
    'bridge/**/*',
    'shared.lua'
}
dependency '/assetpacks'