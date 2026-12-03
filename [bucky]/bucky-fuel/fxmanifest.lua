fx_version 'cerulean'
game 'gta5'

name 'bucky-fuel'
description 'Fuel Station Business System'
author 'Bucky'
version '1.0.4'

shared_scripts {
    '@qb-core/shared/locale.lua',
    'config.lua'
}

client_scripts {
    'client/exports.lua',
    'client/refuel.lua',
    'client/main.lua',
    'client/blips.lua',
    'client/npc.lua',
    'client/npc_customers.lua'
}

exports {
    'GetFuel',
    'SetFuel'
}


server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/main.lua'
}

ui_page 'html/index.html'

nui_transparent 'yes'

files {
    'html/index.html',
    'html/script.js',
    'html/dashboard.css',
    'html/dashboard.js',
    'html/canfill.js',
    'html/img/stations/*.*'
}

lua54 'yes'

dependencies {
    'qb-core',
    -- bucky-target (or qb-target) is picked at runtime, see client/exports.lua
    'oxmysql',
    'bucky-reserve' -- Central Reserve: station sales, upgrades and taxes are paid into it
}

-- Tebex escrow: keep the config editable for buyers
escrow_ignore {
    'config.lua',
}

dependency '/assetpacks'