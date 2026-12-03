Config = {}

Config.Framework = 'qbx' -- 'qb', 'qbx', 'esx'
Config.UseOnlyLastLocation = false -- Set to true to skip spawn selector and spawn at last location directly
Config.LogoUrl = 'https://ik.imagekit.io/boqjrvwdo/Group_1317.png?updatedAt=1755702205908'

Config.UseHousing = {
    enable = true,
    icon = 'mdi-light:home',
    description = 'Spawn at your property',
    Housing_script = 'qbx_properties' -- qbx_properties or qb-apartments or qs-housing or 0r-apartments or ps-housing 
}

Config.LastLocationConfig = {
    name = 'last location',
    label = 'Last Location',
    description = 'Spawn at the last location',
    icon = 'mdi-light:home'
}

Config.SpawnLocations = {
    {
        id = 'main_garage',
        name = 'Main Garage',
        label = 'City Main Garage',
        description = 'Spawn at the main garage',
        position = vector3(-284.1161, -894.7496, 31.0806),
        icon = 'mdi-light:home',
    },
    {
        id = 'police_garage',
        name = 'Police Garage',
        label = 'Police Garage (Spawn)',
        description = 'Spawn at the police garage',
        position = vector3(408.1850, -1016.9625, 29.3727),
        icon = 'mdi-light:home',
    },
    {
        id = 'ems_garage',
        name = 'EMS Garage',
        label = 'EMS Garage (Spawn)',
        description = 'Spawn at the EMS garage',
        position = vector3(270.7485, -600.4368, 42.8879),
        icon = 'mdi-light:home',
    }
}

Config.Customization = {
    theme = {
        primaryColor = '#9911ee',
    }
}