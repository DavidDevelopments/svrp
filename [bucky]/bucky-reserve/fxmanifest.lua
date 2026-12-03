fx_version 'cerulean'
game 'gta5'

author 'Bucky'
description 'Bucky Reserve - Central Banking System'
version '2.9.1'

shared_scripts {
    'config.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/config_secrets.lua',
    'server/main.lua',
    'server/mint.lua'
}

client_scripts {
    'client/main.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'html/img/stations/*.webp'
}

lua54 'yes'

-- Tebex escrow: keep the config and secrets file editable for buyers
escrow_ignore {
    'config.lua',
    'server/config_secrets.lua',
}

dependency '/assetpacks'