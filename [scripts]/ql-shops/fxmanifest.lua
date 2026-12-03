fx_version 'cerulean'
game 'gta5'

name 'ql-ownshops'
description 'Advanced Ownable Shop System with Boss Management, Stock Control, and Dynamic Pricing for ESX, QBCore, QBox & STANDALONE'
author 'QuantumLabs'
version '1.3.0'
url 'https://QuantumLabs.tebex.io'

-- STANDALONE MODE: This script can run without any framework!
-- Set Config.Framework = 'standalone' in config/config.lua

shared_scripts {
    '@ox_lib/init.lua',
    'config/config.lua',
    'config/config-shops.lua',      -- General shops (24/7, liquor, hardware)
    'config/config-ammunitions.lua', -- Weapon shops
    'config/config-armory.lua',      -- Police/EMS/Mechanic armories
    'shared/locale.lua',             -- Locale / language system (_L function)
    'shared/framework.lua',
    'shared/ox_sync.lua',
}

client_scripts {
    'client/main.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/boss.lua',
    'server/main.lua',
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'locales/*.lua',
}



lua54 'yes'

-- ESCROW IGNORE: Files that should remain editable
escrow_ignore {
    'config/*.lua',              -- All config files
    'locales/*.lua',             -- All locale/language files
    'installation/*.sql',        -- SQL installation files
    'installation/*.md',
    'installation/items/*.lua',  -- Installation guides
    '*.md',                      -- All markdown documentation
    'shared/framework.lua',      -- Framework bridge (for custom integrations)
    'shared/ox_sync.lua',        -- OX Inventory sync (optional)
}

-- DEPENDENCIES ARE NOW OPTIONAL IN STANDALONE MODE
-- If Config.Framework = 'standalone', only ox_lib is required
-- oxmysql is optional if you don't use the boss system
dependencies {
    'ox_lib',  -- Required for UI and notifications
}



dependency '/assetpacks'

dependency '/assetpacks'