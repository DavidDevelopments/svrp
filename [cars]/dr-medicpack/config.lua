Config = {}

Config.Command = 'nexusveh'
Config.CommandHelp = 'Open medic liveries, extras, and equipment menu'

Config.LiveryCommand = 'livery'   
Config.ExtraCommand = 'extra'     

Config.Restricted = false

-- Display names for department liveries (mod slot 48).
Config.LiveryNames = {
    MZ = 'Mount Zonah',
    SSMED = 'Sandy Shores Medical',
    VMC = 'Vinewood Medical Center',
    SAFR = 'San Andreas Fire Rescue',
    PILLBOX = 'Pillbox Hill Medical',
    FIACRE = 'Fiacre Medical',
    Fiacre = 'Fiacre Medical',
}

-- Livery order matches carcols.meta for each spawn name.
Config.VehicleLiveries = {
    nexus_medaleutian   = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medballer8    = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medbuffalo4   = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medcaracara2  = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medcastigator = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_meddominator9 = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_meddoradostx  = { 'Fiacre', 'MZ', 'PILLBOX', 'SAFR', 'SSMED', 'VMC' },
    nexus_medgranger2   = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medmav        = { 'FIACRE', 'MZ', 'PILLBOX', 'SAFR', 'SSMED', 'VMC' },
    nexus_medniobe      = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medomnisegt   = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medraiden     = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medrhine      = { 'FIACRE', 'MZ', 'PILLBOX', 'SAFR', 'SSMED', 'VMC' },
    nexus_medrhinehart  = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medrocotosb   = { 'FIACRE', 'MZ', 'PILLBOX', 'SAFR', 'SSMED', 'VMC' },
    nexus_medsentinel5  = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medtailgater2 = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
    nexus_medvigero2    = { 'MZ', 'SSMED', 'VMC', 'SAFR', 'PILLBOX', 'FIACRE' },
}

Config.ModTypes = {
    { id = 0,  label = 'Spoiler' },
    { id = 1,  label = 'Front Bumper' },
    { id = 2,  label = 'Rear Bumper' },
    { id = 3,  label = 'Side Skirt' },
    { id = 4,  label = 'Exhaust' },
    { id = 5,  label = 'Frame' },
    { id = 6,  label = 'Grille' },
    { id = 7,  label = 'Hood' },
    { id = 10, label = 'Roof / Antenna' },
    { id = 31, label = 'Console' },
    { id = 34, label = 'Shifter' },
    { id = 25, label = 'Plate Holder' },
    { id = 27, label = 'Trim' },
    { id = 32, label = 'Seats' },
    { id = 33, label = 'Steering Wheel' },
    { id = 37, label = 'Trunk Equipment' },
    { id = 42, label = 'Arch Cover' },
    { id = 43, label = 'Aerials' },
    { id = 44, label = 'Trim 2' },
    { id = 48, label = 'Livery' },
}
