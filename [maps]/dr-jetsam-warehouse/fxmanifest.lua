-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Jetsam Warehouse for Dracula V6'
fx_version 'cerulean'
game 'gta5'

version '1.0.3'
this_is_map 'yes'
lua54 'yes'

dependency 'ox_lib'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
}

client_scripts {
    'platforms/utils.lua',
    
}

server_script 'platforms/server.lua'


data_file 'DLC_ITYP_REQUEST' 'stream/wh1/ytyp/prompt_jetsamwh1_dock.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/wh2/ytyp/prompt_jetsamwh2_dock.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/props/ytyp/prompt_jetsamwh_props_all.ytyp'

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
    'config.lua',
}
dependency '/assetpacks'
