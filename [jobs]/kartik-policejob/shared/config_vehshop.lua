Config = Config or {}

Config.VehicleShop = {
    -- Permission key required to open and purchase from the shop.
    Perm = 'garage',
    RequireDuty = true,

    -- Radial menu entry (opens the nearest placed shop).
    Radial = {
        Enabled = true,
        Label = 'Vehicle Shop',
        Icon = 'car',
    },

    -- Garage name written into player_vehicles.garage when a purchase is saved,
    -- so the player can later retrieve their owned police vehicle from a garage.
    DefaultGarage = 'pillboxgarage',

    PlatePrefix = 'POL',

    -- Live in-world preview: the buyer is moved to an isolated location (routing bucket)
    -- where the chosen vehicle spawns and an orbit camera shows it off.
    Preview = {
        -- PDM showroom interior (display turntable). Indoor lighting, looks great.
        Coord       = vec3(-43.49, -1101.96, 26.42),
        Heading     = 340.0,
        CamDistance = 5.0,
        CamHeight   = 1.5,
        CamMinDist  = 3.0,
        CamMaxDist  = 10.0,
        RotateSpeed = 1.5,
        ZoomSpeed   = 0.5,
    },
}
