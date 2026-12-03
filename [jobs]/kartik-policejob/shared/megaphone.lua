Config.Megaphone = {
    enabled      = true,
    item         = 'megaphone',
    command      = 'pa',
    range        = 35.0,
    vehicleRange = 65.0,
    cooldownMs   = 1500,

    animDict   = 'molly@megaphone',
    animName   = 'megaphone_clip',
    propOffset = vector3(0.05, 0.054, -0.006),
    propRot    = vector3(-71.8855, -13.0889, -16.0242),

    presets = {
        'Pull over to the right side of the road, now!',
        'Step out of the vehicle with your hands visible.',
        'Get on the ground! Hands behind your head!',
        'Disperse immediately. This is your final warning.',
        'You are under arrest. Do not resist.',
    },
}
