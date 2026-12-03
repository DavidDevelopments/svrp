Config.Shield = {
    enabled     = true,
    item        = 'ballistic_shield',
    model       = 'prop_ballistic_shield',
    bone        = 'IK_L_Hand',
    offset      = vector3(0.0, -0.05, -0.10),
    rot         = vector3(-30.0, 180.0, 40.0),
    speedMul    = 0.85,
    frontArcDeg = 70.0,

    animDict = 'combat@gestures@gang@pistol_1h@beckon',
    animName = '0',
    -- looping + upper body + player control + cancellable, so shooting still works
    animFlags = 1 + 8 + 16 + 32,

    -- Weapon animation set applied while the shield is up. 'Gang1H' poses the
    -- side arm better but makes pistols fire twice per trigger pull, so it is
    -- off by default. false = leave the ped's normal weapon anims alone.
    overrideStyle = false,

    allowedWeapons = {
        `WEAPON_PISTOL`,
        `WEAPON_PISTOL_MK2`,
        `WEAPON_COMBATPISTOL`,
        `WEAPON_PISTOL50`,
        `WEAPON_HEAVYPISTOL`,
        `WEAPON_VINTAGEPISTOL`,
        `WEAPON_APPISTOL`,
        `WEAPON_FLAREGUN`,
        `WEAPON_STUNGUN`,
    },
}
