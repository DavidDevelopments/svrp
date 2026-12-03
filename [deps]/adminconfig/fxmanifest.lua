-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'adminconfig'
author 'Dracula'
description 'adminconfig for Dracula Version 7'
version '1.1.0'

ui_page 'web/index.html'

shared_scripts {
    'shared/runtime.lua',
    'shared/config.lua',
    'shared/phrases.lua',
}

client_script 'client/main.lua'
server_script 'server/main.lua'

files {
    'web/index.html',
    'web/style.css',
    'web/app.js',
    'web/bridge.js',
    'web/runtime.json',
    'web/phrases/*.json',
}
client_script 'client/bridge.lua'

files { 'adminconfig-bridge.js' }

escrow_ignore { 'shared/config.lua', 'shared/phrases.lua', 'web/phrases/*.json', 'settings.cfg' }
