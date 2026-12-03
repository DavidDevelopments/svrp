shared_script '@adminconfig/shared/runtime.lua'
-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Vision'
description 'Drivingschool for Vision'
fx_version 'cerulean'
game 'gta5'
lua54 "yes"

version '1.0.3'

ui_page "web/index.html"

files {
    'web/**'
}

shared_scripts {
    'locales/*.lua',
    '@ox_lib/init.lua',
    'config/config.lua',
    'config/civic.lua',
    'shared/init.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*.lua',
    'version.lua'
}


client_scripts {
    'client/target.lua',
    'client/terminal.lua',
    'client/camera.lua',
    'client/main.lua',
    'client/practical.lua'
}

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
    'client/target.lua',
    'config/civic.lua',
    'config/config.lua',
    'locales/ar.lua',
    'locales/de.lua',
    'locales/en.lua',
    'locales/es.lua',
    'locales/fi.lua',
    'locales/fr.lua',
    'locales/he.lua',
    'locales/it.lua',
    'locales/jp.lua',
    'locales/nl.lua',
    'locales/pl.lua',
    'locales/pt.lua',
    'locales/sv.lua',
    'locales/zh.lua',
}

dependencies {
    'oxmysql',
    'ox_lib'
    -- 'interact' is optional: used for the terminal if started, otherwise ox_target is used
}
dependency '/assetpacks'
dependency 'adminconfig'

client_script '@adminconfig/client/bridge.lua'
files { 'adminconfig-bridge.js' }

dependency '/assetpacks'