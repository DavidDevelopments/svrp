-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Killstore Props for Dracula V6'
fx_version 'bodacious'

games { 'rdr3', 'gta5' }

lua54 'yes'

data_file 'DLC_ITYP_REQUEST' 'stream/ks_furniture.ytyp'

server_scripts {
    'server.lua'
}

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
}

dependency '/assetpacks'
dependency '/assetpacks-redm'

