fx_version 'cerulean'
game 'gta5'

version '1.1.0'

this_is_a_map 'yes'

data_file 'DLC_ITYP_REQUEST' 'stream/props/m25_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/props/rm_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/props/m25_2_prop_m25_2_accs_01.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/props/m25_2_prop_m25_2_crates_01.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/vehicle/def_flatbed3_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/alphamall/reh_dlc_int_03_sum2.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/alphamall/v_int_34.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/alphamall/rm_conveyor.ytyp'
data_file 'DLC_ITYP_REQUEST' 'stream/seluxe/3fe_seluxe_pizza.ytyp'

data_file 'VEHICLE_METADATA_FILE' 'meta/vehicles/vehicles.meta'
data_file 'VEHICLE_VARIATION_FILE' 'meta/vehicles/carvariations.meta'
data_file 'WEAPON_METADATA_FILE' 'meta/weapons/weaponarchetypes.meta'
data_file 'WEAPON_ANIMATIONS_FILE' 'meta/weapons/weaponanimations.meta'
data_file 'WEAPONINFO_FILE' 'meta/weapons/weapons.meta'

data_file 'AUDIO_WAVEPACK'  'dlc_25-2'
data_file 'AUDIO_SOUNDDATA' 'data/dlc25-2_sounds.dat'
data_file 'AUDIO_GAMEDATA'  'data/dlc25-2_game.dat'

files {
    'stream/props/*.ytyp',
    'stream/vehicle/*.ytyp',
    'stream/alphamall/*.ytyp',
    'stream/seluxe/*.ytyp',
    'stream/*.ytyp',
    'stream/anims/*.ycd',
    'meta/vehicles/*.meta',
    'meta/weapons/*.meta',
    'dlc_25-2/*.awc',
    'data/dlc25-2_sounds.dat54.rel',
    'data/dlc25-2_game.dat151.rel',
}

dependency '/assetpacks'