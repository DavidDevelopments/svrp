fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'bucky-hud'
description 'Bucky HUD: status, minimap, cash & job, chat, prompts, notifications and vehicle dashboards'
author 'Bucky'
version '1.2.9'

shared_script 'config.lua'

client_scripts {
    'client/main.lua',
    'client/minimap.lua',
    'client/map3d.lua',
    'client/nav.lua',
    'client/vehicle.lua',
    'client/stress.lua',
    'client/prompts.lua',
    'client/chat.lua',
    'client/admin.lua',
    'client/progress.lua',
}

server_scripts {
    'server/main.lua',
    'server/chat.lua',
    'server/admin.lua',
}

-- The progress bar replaces the standalone 'progressbar' resource (client/progress.lua): disable that one
provide 'progressbar'

ui_page 'html/index.html'
-- Only the HUD's own page may call its NUI callbacks (the chat runs commands)
nui_callback_strict_mode 'true'

files {
    'html/index.html',
    'html/css/*.css',
    'html/js/*.js',
    'html/img/*',
    'html/img/map/dark/*.webp',
    'html/img/map/atlas/*.webp',
}

-- Optional dependencies: qb-core or es_extended (auto-detected)

-- Tebex escrow: keep the config editable for buyers
escrow_ignore {
    'config.lua',
}

dependency '/assetpacks'