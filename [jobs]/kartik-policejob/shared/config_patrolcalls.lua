-- Patrol Calls: NPC side jobs (shoplifters, drunks, shots fired, stolen vehicles) that are
-- offered to available officers only while the department is quiet.
-- Officers go available, accept and abandon calls from the tablet (Patrol Calls app).
Config.PatrolCalls = {
    enabled = true,
    disableWithERS = 'kartik-ers',     -- no patrol calls while this resource runs (it has its own callouts); false = keep them
    perm    = 'patrol_calls',          -- permission key required to receive calls (set per rank in Access)

    testCommand = 'patroltest',        -- admin only: /patroltest [type] sends you a call at the nearest location now (false to disable)

    Scheduler = {
        interval         = 60,         -- seconds between spawn checks
        quietTime        = 300,        -- seconds without a real dispatch call before NPC calls start
        chance           = 50,         -- % chance to create a call on each check once quiet
        minAvailable     = 1,          -- officers opted in and free before calls spawn
        maxActive        = 2,          -- NPC calls running server-wide at once
        officerCooldown  = 180,        -- seconds before an officer is offered another call
        maxOfferDistance = 3000.0,     -- only pick locations within this range of an available officer (0 = anywhere)
    },

    offerTimeout    = 90,              -- seconds an offer stays open in the tablet before it expires
    arriveTimeout   = 600,             -- seconds to reach the scene after accepting before the call expires
    maxCallDuration = 900,             -- seconds before an accepted call auto-fails
    lostTimeout     = 20,              -- seconds the suspect can be missing (despawned) before the call ends as lost
    vehicleCleanup  = 120,             -- seconds after a call ends before an unused stolen vehicle is deleted
    spawnDistance   = 150.0,           -- scene spawns when the assigned officer gets this close
    triggerDistance = 30.0,            -- suspect reacts when an on-duty officer gets this close (checked server-side)
    escapeDistance  = 450.0,           -- a fleeing suspect escapes when this far from every on-duty officer
    actionDistance  = 4.0,             -- max distance for cuff / search / cite interactions
    maxResponders   = 3,               -- backup officers who can join a call from the tablet (0 = no backup)
    processDeceased = true,            -- a killed suspect stays on scene until an officer processes the body
                                       -- (pays Payout.outcomes.neutralized); false ends the call on death

    -- Arrow over the suspect (or the stolen car they're driving) for assigned officers. false to disable.
    suspectMarker = {
        distance = 150.0,
        color    = { 230, 40, 40, 200 },
    },

    Dispatch = {
        enabled = true,                -- post the call to kartik-mdt (v1 or v2) as a normal dispatch
        sound   = 'dispatch',
    },

    -- How an arrest completes:
    --   'cuff'      = cuffing the suspect finishes the call on the spot
    --   'transport' = cuff, place in a vehicle, then drive to a drop-off and book them
    Booking = {
        mode          = 'transport',
        dropoffRadius = 8.0,
        dropoffs = {
            { label = 'Mission Row PD',  coords = vec3(407.3, -997.6, 29.3) },
            { label = 'Vespucci PD',     coords = vec3(-1108.5, -845.0, 19.3) },
            { label = 'Sandy Shores SO', coords = vec3(1855.4, 3683.4, 34.3) },
            { label = 'Paleto Bay SO',   coords = vec3(-448.4, 6012.8, 31.7) },
        },
    },

    Payout = {
        -- 'server'  = money is created and paid to the officer
        -- 'society' = paid out of the department's bank account (job account)
        -- 'none'    = no money, calls are for RP / logs only
        mode   = 'server',
        reason = 'Patrol call',

        -- Multiplier of each call type's basePay per outcome.
        outcomes = {
            arrest      = 1.0,             -- cuffed on the spot (Booking.mode = 'cuff')
            booked      = 1.25,            -- transported and booked (Booking.mode = 'transport')
            citation    = 0.6,             -- cited and released
            warning     = 0.3,
            neutralized = 0.4,             -- suspect killed and the body processed
        },
        searchBonus = 50,                  -- flat bonus when the suspect was searched before resolving

        -- Killing a suspect who had surrendered pays nothing and flags the call for supervisors.
        flagKilledCompliant = true,

        backup = {
            enabled = true,
            share   = 0.5,                 -- backup officers get this fraction of the primary payout
            radius  = 40.0,                -- on-duty officers this close to the suspect count as backup
        },
    },

    -- Per type:
    --   basePay   = 250 or { 200, 350 } (a range is rolled once when the call is created, the tablet shows the rolled value)
    --   health    = suspect health (GTA peds die at 100, so 200 is a normal ped); armor = 0-100
    --   idle      = what the suspect is doing before officers arrive, one entry picked at random:
    --               { scenario = 'WORLD_HUMAN_SMOKING' } | { dict = '...', clip = '...', flag = 1 } | { wander = 8.0 }
    --   reactions = weighted pick of how the suspect behaves, rolled when the call is accepted.
    -- Mistakes in this table are printed to the server console on resource start.
    Types = {
        shoplifter = {
            enabled       = true,
            weight        = 35,
            minGrade      = 0,
            label         = 'Shoplifting In Progress',
            code          = '10-31',
            description   = 'Store clerk reports a suspect leaving with unpaid goods.',
            blip          = { sprite = 52, color = 5, scale = 1.0 },
            basePay       = { 200, 325 },
            allowCitation = true,
            health        = 175,
            idle          = {
                { scenario = 'WORLD_HUMAN_STAND_MOBILE' },
                { scenario = 'WORLD_HUMAN_SMOKING' },
                { scenario = 'WORLD_HUMAN_HANG_OUT_STREET' },
            },
            peds          = { 'a_m_y_skater_01', 'a_m_y_stwhi_01', 'a_f_y_hipster_02', 'a_m_y_genstreet_01' },
            reactions     = { comply = 35, flee = 60, fight = 5 },
            searchFinds   = { 'Stolen snacks', 'A handful of scratch cards', 'Energy drinks with tags still on' },
            locations = {
                vec4(26.7654, -1351.0762, 29.3324, 99.8937),
            },
        },

        drunk = {
            enabled       = true,
            weight        = 30,
            minGrade      = 0,
            label         = 'Public Intoxication',
            code          = '10-56',
            description   = 'Caller reports an intoxicated person stumbling into traffic.',
            blip          = { sprite = 93, color = 47, scale = 1.0 },
            basePay       = { 150, 250 },
            allowCitation = true,
            health        = 150,
            idle          = {
                { wander = 8.0 },
                { scenario = 'WORLD_HUMAN_DRINKING' },
                { scenario = 'WORLD_HUMAN_BUM_STANDING' },
            },
            peds          = { 'a_m_m_tramp_01', 'a_m_y_beach_01', 'a_m_m_hillbilly_01', 'a_f_m_trampbeac_01' },
            reactions     = { comply = 55, fight = 25, flee = 20 },
            searchFinds   = { 'An empty beer bottle', 'A crumpled bar tab', 'Nothing of note' },
            locations = {
                vec4(128.2, -1298.0, 29.2, 210.0),
                vec4(-1388.5, -586.6, 30.2, 30.0),
                vec4(-564.6, 276.5, 83.1, 175.0),
                vec4(1986.2, 3054.0, 47.2, 240.0),
                vec4(195.2, -933.8, 30.7, 145.0),
            },
        },

        shots_fired = {
            enabled       = true,
            weight        = 20,
            minGrade      = 0,
            label         = 'Shots Fired',
            code          = '10-71',
            description   = 'Multiple callers report gunshots in the area. Suspect may still be armed.',
            blip          = { sprite = 110, color = 1, scale = 1.1 },
            basePay       = { 400, 600 },
            allowCitation = false,
            health        = 250,
            armor         = 25,
            idle          = {
                { wander = 15.0 },
                { scenario = 'WORLD_HUMAN_STAND_IMPATIENT' },
            },
            peds          = { 'g_m_y_ballaeast_01', 'g_m_y_famca_01', 'g_m_y_mexgoon_02', 'g_m_y_lost_01' },
            weapons       = { 'WEAPON_PISTOL', 'WEAPON_SNSPISTOL', 'WEAPON_PISTOL50' },
            reactions     = { surrender = 35, flee = 20, shoot = 45 },
            searchFinds   = { 'Spent pistol casings', 'A spare magazine', 'A small bag of cash' },
            locations = {
                vec4(105.0, -1940.0, 20.8, 45.0),
                vec4(360.0, -2040.0, 22.0, 320.0),
                vec4(-58.0, -1780.0, 28.0, 140.0),
                vec4(1244.5386, -1579.4806, 54.5517, 227.4974),
                vec4(1394.2267, 3605.0554, 34.9809, 117.3013),
            },
        },

        stolen_vehicle = {
            enabled       = true,
            weight        = 15,
            minGrade      = 0,
            label         = 'Stolen Vehicle',
            code          = '10-60',
            description   = 'ALPR hit on a reported stolen vehicle. Approach with caution.',
            blip          = { sprite = 225, color = 1, scale = 1.0 },
            basePay       = { 350, 500 },
            allowCitation = false,
            health        = 200,
            peds          = { 'a_m_y_stbla_02', 'a_m_y_mexthug_01', 'g_m_y_salvagoon_01' },
            vehicles      = { 'sultan', 'buffalo', 'oracle', 'felon', 'tailgater' },
            -- In the car: pull over or run. Once stopped, the driver bails and uses footReactions.
            reactions     = { pullover = 45, flee = 55 },
            footReactions = { comply = 60, flee = 40 },
            stopTime      = 4,             -- seconds stopped before the driver bails out
            triggerDistance = 60.0,        -- overrides the global triggerDistance (cars close in faster)
            searchFinds   = { 'A slim jim', 'Someone else\'s registration papers', 'A screwdriver' },
            locations = {
                vec4(215.0, -800.0, 30.0, 160.0),
                vec4(-340.0, -900.0, 31.0, 90.0),
                vec4(1150.0, -800.0, 57.0, 180.0),
                vec4(-700.0, -1300.0, 5.0, 230.0),
                vec4(800.0, -1700.0, 29.0, 85.0),
            },
        },

        traffic_stop = {
            enabled       = true,
            manual        = true,
            minGrade      = 0,
            label         = 'Traffic Stop',
            code          = '10-38',
            description   = 'Officer initiated traffic stop.',
            blip          = { sprite = 225, color = 3, scale = 0.9 },
            basePay       = { 120, 220 },
            allowCitation = true,
            health        = 200,
            key           = '',
            requireSiren  = true,
            maxDistance   = 40.0,
            bacLimit      = 0.08,
            reactions     = { pullover = 92, flee = 8 },
            guiltyReactions = { pullover = 65, flee = 35 },
            footReactions = { comply = 92, flee = 6, fight = 2 },
            guiltyFootReactions = { comply = 60, flee = 30, fight = 10 },
            stopTime      = 4,
            triggerDistance = 80.0,
            checks = {
                noLicence        = 8,
                suspendedLicence = 6,
                noInsurance      = 10,
                drunk            = 8,
                wanted           = 4,
                stolen           = 3,
            },
            searchFinds   = { 'Nothing of note', 'An open beer can', 'A bag of weed', 'Unpaid parking tickets' },
            guiltyFinds   = { 'A loaded pistol under the seat', 'A slim jim', 'Several bags of cocaine', 'A stack of cash' },
            locations     = {},
        },
    },
}
