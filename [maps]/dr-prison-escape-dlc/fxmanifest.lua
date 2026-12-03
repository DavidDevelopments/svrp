-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Prison Escape Dlc for Dracula V6'
lua54('yes')
fx_version('cerulean')
game('gta5')

version('1.0.0')

this_is_a_map('yes')

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
}

--#client_scripts {
--#	'client.lua'
--#}
dependency('/assetpacks')
