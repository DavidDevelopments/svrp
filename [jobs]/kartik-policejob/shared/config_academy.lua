Config = Config or {}

Config.Academy = {
    enabled       = true,
    passThreshold = 60,
    leaderboardSize = 10,

    startFinishModel = "prop_beachflag_le",
    checkpointProps = {
        "prop_offroad_tyres02",
        "prop_offroad_tyres01_tu",
        "prop_beachflag_01",
        "prop_beachflag_02",
        "prop_golfflag"
    },
    minTireDistance = 2.0,
    maxTireDistance = 30.0,
    maxStartDistance = 30.0,


    -- Academy fixed zones. Instructor must be inside the relevant zone to start a course.
    zones = {
        range = {
            label  = 'Shooting Range',
            coords = vec3(15.0, -1100.0, 29.8),
            pedCoords = vec4(18.1289, -1100.6713, 29.7970, 66.1975),
            radius = 35.0,
            -- Target spawn points (peds dressed as cardboard cutouts).
            targets = {
                vec4(20.0, -1090.0, 29.8, 180.0),
                vec4(22.0, -1085.0, 29.8, 180.0),
                vec4(18.0, -1080.0, 29.8, 180.0),
                vec4(24.0, -1078.0, 29.8, 180.0),
                vec4(20.0, -1075.0, 29.8, 180.0),
            },
            targetModel = 'a_m_y_business_03',
        },
        track = {
            label  = 'Driving Track',
            coords = vec3(-1370.0, -1500.0, 4.4),
            pedCoords = vec4(-1370.0, -1500.0, 4.4, 0.0),
            radius = 8.0, -- per-checkpoint trigger radius
            -- Checkpoint route (cadet must hit these in order).
            checkpoints = {
                vec3(-1370.0, -1500.0, 4.4),
                vec3(-1280.0, -1530.0, 4.0),
                vec3(-1200.0, -1490.0, 4.0),
                vec3(-1150.0, -1400.0, 4.0),
                vec3(-1230.0, -1340.0, 4.0),
                vec3(-1370.0, -1500.0, 4.4),
            },
        },
        classroom = {
            label  = 'Classroom',
            coords = vec3(449.0, -1000.0, 30.7),
            radius = 12.0,
        },
    },

    -- Courses available to the instructor.
    courses = {
        {
            id = 'shooting_basic',
            label = 'Basic Marksmanship',
            type = 'shooting',
            cert = 'cert_firearms',
            durationSec = 90,
            -- score = hits, fail if accuracy < 50% or hits < 5
            minHits = 5,
            minAccuracy = 0.5,
        },
        {
            id = 'shooting_advanced',
            label = 'Reflex Marksmanship Drill',
            type = 'shooting',
            cert = 'cert_firearms',
            durationSec = 60,
            minHits = 8,
            minAccuracy = 0.6,
            randomSpawns = true,
            maxReflexTargets = 12,
            targetDisplayTime = 3000, -- milliseconds a target stays active
        },
        {
            id = 'driving_basic',
            label = 'Pursuit Driving',
            type = 'driving',
            cert = 'cert_driving',
            durationSec = 180,
            -- score = checkpointsHit / total * 100, minus collision penalty
            collisionPenalty = 10,
        },
        {
            id = 'law_basic',
            label = 'Penal Code Exam',
            type = 'classroom',
            cert = 'cert_law',
            durationSec = 300,
            questions = {
                { q = 'What is the maximum hold time without charge?',
                  options = { '2 hours', '12 hours', '24 hours', '72 hours' }, answer = 3 },
                { q = 'Which warrant is required to search a residence?',
                  options = { 'Arrest', 'Search', 'Bench', 'No warrant needed' }, answer = 2 },
                { q = 'Use-of-force escalation starts with:',
                  options = { 'Firearm', 'Taser', 'Verbal command', 'Baton' }, answer = 3 },
                { q = 'A Miranda warning must be given:',
                  options = { 'On sight', 'Before custodial interrogation', 'Never', 'Only for felonies' }, answer = 2 },
                { q = 'Reasonable suspicion is required for:',
                  options = { 'Arrest', 'Search warrant', 'Investigative stop', 'Conviction' }, answer = 3 },
            },
        },
    },

    -- Certifications. `grantsPerm` is optional; if set, holding the cert is required
    -- by other modules (e.g. armoury can check cert.firearms before issuing rifles).
    certifications = {
        cert_firearms = { label = 'Firearms Qualified',  grantsPerm = nil, expiresDays = 180 },
        cert_driving  = { label = 'Pursuit Certified',   grantsPerm = nil, expiresDays = 365 },
        cert_law      = { label = 'Penal Code Certified', grantsPerm = nil, expiresDays = 365 },
    },
}
