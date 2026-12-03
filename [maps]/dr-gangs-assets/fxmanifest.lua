shared_script '@adminconfig/shared/runtime.lua'
-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'
shared_script 'dr_quiet_runtime.js'

author 'Dracula'
description 'Gangs Assets for Dracula V6'
fx_version 'cerulean'
game 'gta5'
lua54 'yes'
version '1.0.1'


client_scripts {
    'client.lua',
}

-- MINIMAP_LOADER.gfx must sit in THIS resource's root and be declared here.
-- AddMinimapOverlay (called from client.lua) loads the gfx from this resource's
-- own files{}, so the gfx and the AddMinimapOverlay call live together.
files {
    'MINIMAP_LOADER.gfx',
    'zonehtml/zone.html',
    'zonehtml/zone.js',
}

dependency '/assetpacks'

dependency 'adminconfig'

client_script '@adminconfig/client/bridge.lua'
files { 'adminconfig-bridge.js' }

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
}
