-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Gallery for Dracula V6'
fx_version 'cerulean'
game 'gta5'

version '1.0.0'
lua54 'yes'
this_is_a_map 'yes'

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
}

files {
    '3dp_gallery_timecycles.xml'
}

data_file 'TIMECYCLEMOD_FILE' '3dp_gallery_timecycles.xml'
dependency '/assetpacks'

