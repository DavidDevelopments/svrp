-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Prison Study for Dracula V6'
fx_version('cerulean')
game('gta5')

lua54('yes')

version('1.0.0')

this_is_a_map('yes')

-- Gym scripts for animations and entity set management
shared_script('@ox_lib/init.lua')
client_script('client.lua')
server_script('server.lua')
file('config.lua')

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
    'config.lua',
}

data_file('DLC_ITYP_REQUEST')('stream/i45pt_prison_study_int.ytyp')
data_file('DLC_ITYP_REQUEST')('stream/[gym_props]/i45pt_prison_study_gym_props.ytyp')

dependency('/assetpacks')
