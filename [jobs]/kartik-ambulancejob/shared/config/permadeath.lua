--[[ Permadeath: admin-approved final character kills ]]
Config = Config or {}

Config.Permadeath = {
    enabled = true,
    grantHours = 24,            -- an approval expires after this long unless used
    requireKiller = false,      -- false = any approved grant lets the killer finish the victim (does not require strict hit tracking)
    killerWindow = 600,         -- seconds after the victim went down that the final kill stays available
    victimStates = { dead = true, laststand = true },
    distance = 2.0,
    holdToConfirm = 3,          -- seconds the killer holds to confirm
    farewellSeconds = 8,        -- final screen shown to the victim before leaving
    afterKill = 'logout',       -- logout = back to character select (falls back to kick) | kick
    notifyVictim = false,       -- tell the victim a kill was approved against them
    causes = {
        { id = 'gunshot', label = 'Gunshot wounds' },
        { id = 'stab', label = 'Stab wounds' },
        { id = 'blunt', label = 'Blunt force trauma' },
        { id = 'strangled', label = 'Strangulation' },
        { id = 'overdose', label = 'Overdose' },
        { id = 'burns', label = 'Burns' },
        { id = 'drowned', label = 'Drowning' },
        { id = 'fall', label = 'Fall from height' },
        { id = 'unknown', label = 'Unknown' },
    },
    -- the body left in the world
    body = {
        streamDistance = 80.0,      -- players closer than this see the body
        maxBodies = 10,             -- the oldest body goes to the morgue when there are more
        unclaimedHours = 72,        -- nobody delivered it: moved to the morgue as unidentified (false = stays)
        -- seconds after death each stage starts
        stages = {
            { id = 'fresh', after = 0 },
            { id = 'early', after = 1800 },     -- pale skin, blood stains
            { id = 'flies', after = 7200 },     -- flies, smell
            { id = 'skeleton', after = 21600 }, -- 6 hours: bones only
        },
        -- skeleton stage: kartik_skeleton prop from kartik-ambulancejob-props
        skeletonModel = 'kartik_skeleton',
        skeletonIsProp = true,
        flies = { asset = 'core', effect = 'ent_amb_fly_swarm', scale = 1.0 },
        smell = { radius = 25.0, cooldown = 600 },
    },
    forensics = {
        policeCanUse = true,        -- police may examine bodies and take DNA too
        swabItem = 'dna_swab',
        sampleItem = 'dna_sample',  -- must match Config.HospitalTests.dna.sampleItem
        examineDuration = 5000,
        swabDuration = 6000,
        autopsyDuration = 20000,
    },
    -- permanently delete dead characters from the framework (false = only the admin Archive button)
    archiveAfterDays = false,
    -- how the body is left
    poses = {
        { id = 'back', label = 'On the back', dict = 'dead', clip = 'dead_a' },
        { id = 'front', label = 'Face down', dict = 'dead', clip = 'dead_d' },
        { id = 'side', label = 'On the side', dict = 'dead', clip = 'dead_e' },
        { id = 'curled', label = 'Curled up', dict = 'dead', clip = 'dead_f' },
        { id = 'slumped', label = 'Slumped sitting', dict = 'amb@world_human_stupor@male@base', clip = 'base' },
    },
}
