Config = Config or {}

Config.WalkIn = {
    enabled = true,
    model = 'kartik_amb_interior',
    ivHook = 'kartik_iv_ceiling_hook',
    vehicles = {
        ambulance = { exit = { 0.0, -4.3, 0.0 } },
    },
    origin = { 1600.0, 2700.0, -80.0 },   -- underground below the Grand Senora Desert, away from sea and lake water
    spacing = 15.0,
    slots = 32,
    maxOccupants = 4,
    enterDistance = 4.0,
    maxSpeed = 2.0,
    anyone = true,
    reach = 0.9,
    supplies = { slots = 30, weight = 60000 },
    ride = { sway = 0.4, fullSpeed = 30.0, jolt = 0.5, joltDrop = 4.0, siren = true, sirenAt = { 0.0, 3.2, 3.5 } },
    points = {
        stretcher = { -0.85, 0.75, 0.0, 90.0 },
        seats = {
            { 1.17, -2.05, 0.465, 90.0 },
            { 1.17, -1.45, 0.465, 90.0 },
            { 1.17, -0.85, 0.465, 90.0 },
            { -0.85, 2.24, 0.465, 180.0 },
        },
        cabinet = { -1.05, -0.6, 1.775, 90.0 },
        ivHook = { -0.85, 1.15, 2.30, 90.0 },
        exit = { 0.0, -2.30, 0.0, 180.0 },
        spawn = { 0.2, -1.80, 0.0, 0.0 },
    },
}
