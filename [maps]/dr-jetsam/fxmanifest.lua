-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Jetsam for Dracula V6'
fx_version('cerulean')
game('gta5')

version '1.0.3'
lua54 'yes'

dependency 'ox_lib'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_scripts {
    'elevator/utils.lua',
    'elevator/client.lua',
}

server_script 'elevator/server.lua'

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
    'config.lua',
}

dependency '/assetpacks'