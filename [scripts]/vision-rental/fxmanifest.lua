fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'vision-rental'
author 'Vision Development'
description 'Capsule vehicle rental with in-world DUI tablet and in-game admin creator'
version '2.0.0'

shared_scripts {
    'config.lua',
    'shared/layout.lua',
}

client_scripts {
    'client/utils.lua',
    'client/capsule.lua',
    'client/tablet.lua',
    'client/main.lua',
    'client/creator.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/bridge.lua',
    'server/main.lua',
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/app.js',
    'html/tablet.html',
    'html/tablet.css',
    'html/tablet.js',
    'html/sign.html',
    'html/map.webp',
    'stream/*.ytyp',
}

-- capsule + kiosk models (stream/ folder)
data_file 'DLC_ITYP_REQUEST' 'stream/vision_capsule_left.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/vision_capsule_right.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/vision_capsule_collision.ytyp'

dependency 'oxmysql'
