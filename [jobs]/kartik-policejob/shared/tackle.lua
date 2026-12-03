Config.Tackle = {
    enabled         = true,
    command         = 'tackle',
    key             = 'X',
    range           = 2.2,
    cooldownMs      = 4000,
    stunMs          = 2500,
    failIfSprinting = 0.35,
    AllowDiveWhiff  = false,  -- If true, you can dive/tackle on your own (whiff/dive without target)
    DynamicCollision = true, -- If true, detects and tackles any suspect you collide with during the dive
}
