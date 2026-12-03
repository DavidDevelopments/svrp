-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Dec Pack for Dracula V6'
fx_version 'cerulean'

games { 'rdr3', 'gta5' }

lua54 'yes'

data_file 'DLC_ITYP_REQUEST' 'stream/gcom_decor_pack.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/murm_decor_pack.ytyp'

server_scripts {
    'server.lua'
}

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
}

dependency '/assetpacks'
dependency '/assetpacks-redm'

