author 'Dracula'
description 'Housing Addons for Dracula V6'
fx_version 'cerulean'

games { 'gta5' }

files {
    'stream/**'
}

data_file 'DLC_ITYP_REQUEST' 'stream/*.ytyp'

dependency '/assetpacks'

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
}
