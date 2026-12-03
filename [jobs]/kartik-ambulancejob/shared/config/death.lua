--[[ Last stand, death, respawn, AI medic, CPR & revive ]]
Config = Config or {}

Config.Death = {
    -- respawning yourself is first aid, not treatment: bleeding is stopped and blood is topped up,
    -- but wounds, fractures, burns and illnesses stay until a medic treats them. false = fully healed.
    keepInjuriesOnRespawn = false,
    lastStand = {
        enabled  = true,
        duration = 240,    -- seconds before a downed player dies (blood loss can make it sooner)
        crawl    = true,   -- allow crawling while downed
        finishOnDamage = true, -- taking more damage while downed kills the player
    },

    forceDeathOnHeadshot = false, -- skip last stand when killed by a head shot
    forceDeathOnExplosion = false,

    respawnTimer = 300,         -- seconds dead before respawn is available
    forceRespawnAfter = 0,      -- seconds dead before the player is respawned automatically (0 = never; waits while a medic responds)
    holdToRespawn = 3,          -- seconds to hold the respawn key
    respawnFee = 1500,          -- 0 = free
    feeAccount = 'bank',
    respawnMode = 'nearest',    -- nearest | choose (A/D on the death screen picks the hospital, nearest first); jobRules can force a hospital per job
    respawnInBed = true,        -- respawn lying in a hospital bed with a short recovery cinematic
    bedRecoveryTime = 12,       -- seconds in bed after respawn

    wipeInventory = false,      -- remove items on respawn
    keepItemsIfNoMedics = true, -- no wipe when no medic was on duty to save the player
    keepItems = { 'phone', 'id_card', 'driver_license', 'money', 'black_money' },

    -- per job: wipeInventory, keepItems, fee, hospital, coords (vec4), bodyBag = { same } for body bag deliveries
    jobRules = {
        police = { wipeInventory = false, fee = 0 },
        ambulance = { wipeInventory = false, fee = 0 },
        -- sheriff = { coords = vec4(1853.4, 3689.9, 34.27, 210.0), bodyBag = { wipeInventory = true, keepItems = { 'phone' } } },
    },

    -- Prison infirmary: switch on "Prison infirmary" for a facility in /emsadmin > Hospitals > Settings.
    -- Jailed players respawn there (in its beds) instead of being sent out of prison, and nobody else
    -- respawns there, even when they die right next to the prison.
    prison = {
        enabled = true,
        fee = 0,             -- respawn fee for jailed players (replaces respawnFee / job rules)
        wipeInventory = false,
        -- A player counts as jailed when any of these is set:
        metadata  = { 'injail', 'jailtime' },          -- framework metadata (qb / qbx jail scripts use injail = months left)
        stateBags = { 'injail', 'jailed', 'isJailed' }, -- player state bags
        exports   = {
            -- ['your_jail_resource'] = 'IsPlayerJailed', -- server export called with the player's source, returns true when jailed
        },
        insideZone = false,  -- also count anyone inside a prison facility's area as jailed (jail scripts that set none of the above)
    },

    muteVoice = { laststand = false, dead = true }, -- voice chat (proximity, radio, calls) muted in these states

    distressCooldown = 60,     -- seconds between distress signals
    showMedicsOnDuty = true,    -- show on-duty medic count on the death screen

    -- Right after being revived the player cannot sprint / jump for a while.
    recovery = { enabled = true, duration = 60 },

    -- AI medic (only when few real medics are on duty)
    aiMedic = {
        enabled = true,
        maxMedicsOnDuty = 0,    -- AI medic is available only if on-duty medics <= this value
        availableAfter = 60,    -- seconds after death before the AI medic can be called
        fee = 2500,
        ped = 's_m_m_paramedic_01',
        timeout = 40,           -- seconds before the AI medic (on foot) is teleported next to you if stuck
        arrival = 'vehicle',    -- 'vehicle' = ambulance drives in with lights & siren and parks on the nearest road | 'foot' = walks in
        vehicle = 'ambulance',  -- vehicle model used when arrival = 'vehicle'
        siren = true,           -- false = lights only
        spawnDistance = 120.0,  -- metres away the ambulance starts (snapped to the nearest road)
        driveSpeed = 22.0,      -- metres per second
        drivingStyle = 787004,  -- GTA driving style flags
        driveTimeout = 60,      -- seconds; if stuck in traffic the ambulance is placed on the road next to you
        reviveTime = 10,        -- seconds of treatment animation
    },

    -- modern | minimal | critical | cinematic | monitor | 'custom:<file>' (JSON in web/themes)
    screenTheme = 'modern',

    -- Controls that stay enabled while downed/dead (camera, chat, push-to-talk, pause menu, etc.)
    enabledControls = { 1, 2, 245, 246, 249, 200, 199, 322, 177, 47, 38, 288, 289, 170, 166, 167 },

    animations = {
        laststand = { dict = 'combat@damage@writhe', clip = 'writhe_loop', flag = 1 },
        dead      = { dict = 'dead', clip = 'dead_a', flag = 1 },
        vehicle   = { dict = 'veh@low@front_ps@idle_duck', clip = 'sit', flag = 1 },
        -- dead in a vehicle, per seat: first clip that exists is used (low = sports / super cars only), none = `vehicle`. false = off
        -- hold = the clip is a one-time slump that freezes on its last pose; without it the clip loops
        vehicleDead = {
            driver = {
                { dict = 'random@crash_rescue@car_death@low_car', clip = 'loop', low = true },
                { dict = 'random@crash_rescue@car_death@std_car', clip = 'loop' },
                { dict = 'veh@low@front_ds@base', clip = 'die', hold = true, low = true },
                { dict = 'veh@std@ds@base', clip = 'die', hold = true },
            },
            passenger = {
                { dict = 'veh@low@front_ps@base', clip = 'die', hold = true, low = true },
                { dict = 'veh@std@ps@base', clip = 'die', hold = true },
            },
            rearLeft  = { { dict = 'veh@std@rds@base', clip = 'die', hold = true } },
            rearRight = { { dict = 'veh@std@rps@base', clip = 'die', hold = true } },
            horn = 0, -- seconds the horn sounds when the driver hits the wheel (0 = off)
        },
        crawl     = { dict = 'move_crawl', forward = 'onfront_fwd', backward = 'onfront_bwd' },
        bed       = { dict = 'anim@gangops@morgue@table@', clip = 'body_search', flag = 1 },
        getUp     = { dict = 'get_up@directional@movement@from_knees@action', clip = 'getup_r_0', flag = 0 },

        -- heading is added to the bed heading so the get-up starts in the lying pose (tune in game with /bedexit), duration in ms
        bedExit   = { dict = 'switch@franklin@bed', clip = 'sleep_getup_rubeyes', flag = 0, heading = 270.0, duration = 4000 },
    },

    -- animation while down per animal model, animals without an entry ragdoll
    animalAnimations = {
        a_c_husky      = { dict = 'creatures@rottweiler@amb@sleep_in_kennel@', clip = 'sleep_in_kennel' },
        a_c_rottweiler = { dict = 'creatures@rottweiler@amb@sleep_in_kennel@', clip = 'sleep_in_kennel' },
        a_c_retriever  = { dict = 'creatures@rottweiler@amb@sleep_in_kennel@', clip = 'sleep_in_kennel' },
        a_c_shepherd   = { dict = 'creatures@rottweiler@amb@sleep_in_kennel@', clip = 'sleep_in_kennel' },
        a_c_chop       = { dict = 'creatures@rottweiler@amb@sleep_in_kennel@', clip = 'sleep_in_kennel' },
        a_c_cat_01     = { dict = 'creatures@cat@amb@world_cat_sleeping_ground@base', clip = 'base' },
        a_c_pug        = { dict = 'creatures@pug@amb@world_dog_sitting@idle_a', clip = 'idle_c' },
        a_c_poodle     = { dict = 'creatures@pug@amb@world_dog_sitting@idle_a', clip = 'idle_c' },
        a_c_westy      = { dict = 'creatures@pug@amb@world_dog_sitting@idle_a', clip = 'idle_c' },
    },
}

Config.Revive = {
    minBlood = 3000,          -- blood (ml) needed so a revived patient does not immediately go down again
    reviveHealth = 0.6,       -- health % after a medical revive (admin revive always full)
    helpUpHealth = 0.35,      -- health % when helped up from last stand
    minNeeds = 25,            -- hunger / thirst % a field revive tops a downed player up to (0 = off)

    cpr = {
        enabled = true,
        civilians = true,     -- non-medics can do CPR
        duration = 12000,     -- ms per CPR cycle (skill check during)
        extendsTimer = 45,    -- seconds added to the bleed-out/brain timer per successful cycle (max once per 60s)
        convertChance = 35,   -- % chance a successful cycle converts asystole into a shockable rhythm
        civilianReviveChance = 8, -- % chance a civilian revives a DEAD patient to last stand with CPR alone
    },

    defibrillator = {
        item = 'defibrillator',
        baseChance = 55,      -- % success on a shockable rhythm
        epinephrineBonus = 25,
        joulesBonus = { [150] = 0, [200] = 8, [360] = 15 },
        cooldown = 8,         -- seconds between shocks
        harmConscious = true, -- shocking a conscious patient hurts them
    },

    -- civilian first aid kit: helps a downed (last stand) player up once bleeding is controlled
    firstAidKit = { enabled = true, item = 'first_aid_kit', duration = 10000, civilians = true },

    -- instant revive kit (disabled by default, enable for low-pop servers)
    reviveKit = { enabled = false, item = 'revive_kit', medicsOnly = true, duration = 15000 },

    -- shockable window: after dying the heart stays in the arrest rhythm this long, then asystole
    shockableWindow = 150,

    -- vfib / pvt / torsades are shockable, pea / asystole need CPR & epinephrine; first rhythm is rolled from the cause of death
    rhythms = {
        shockable = { 'vfib', 'pvt', 'torsades' },
        weights = {
            default   = { vfib = 60, pvt = 25, torsades = 15 },
            bloodloss = { pea = 65, vfib = 25, asystole = 10 },
            drowning  = { pea = 45, asystole = 25, vfib = 30 },
            taser     = { vfib = 80, torsades = 20 },
            burn      = { vfib = 70, pvt = 30 },
            overdose  = { pea = 50, asystole = 30, vfib = 20 },
            cardiac   = { vfib = 70, pvt = 20, asystole = 10 },
            tension   = { pea = 80, asystole = 10, vfib = 10 }, -- Config.Trauma: no pulse comes back until the cause is treated
            tamponade = { pea = 85, asystole = 15 },
            airway    = { pea = 55, asystole = 35, vfib = 10 },
        },
        shockBonus = { vfib = 0, pvt = 8, torsades = -30 }, -- added to the defibrillator chance
        magnesiumFixesTorsades = true,  -- magnesium removes the torsades penalty
        amiodaroneBonus = 15,           -- extra defib chance while amiodarone is active
        peaWindowMultiplier = 1.5,      -- PEA lasts longer than shockable rhythms before asystole
        peaRoscChance = 40,             -- % per successful CPR cycle with epinephrine & enough blood to regain a pulse
    },
}
