fx_version 'cerulean'
game 'gta5'

name 'LegacyFuel'
description 'Compatibility shim: forwards LegacyFuel exports (GetFuel / SetFuel) to bucky-fuel'
author 'Bucky'
version '1.0.0'

client_script 'client.lua'

lua54 'yes'

-- Open source compatibility bridge: nothing to encrypt
escrow_ignore {
    'client.lua',
}

dependency '/assetpacks'