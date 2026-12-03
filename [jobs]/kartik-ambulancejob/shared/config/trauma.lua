--[[ Life-threatening trauma: pneumothorax, cardiac tamponade, airway obstruction, pelvic fractures ]]
Config = Config or {}

-- times in seconds, vitals effects are added to the patient's targets
Config.Trauma = {
    enabled = true,

    -- chest: 1 = pneumothorax (collapsed lung), 2 = tension pneumothorax (pressure on the heart, kills)
    pneumo = {
        tensionOpen = 240,       -- an unsealed open chest wound turns a pneumothorax into tension this fast
        tensionClosed = 900,     -- a sealed / closed one this fast
        decompressionLasts = 600, -- a needle decompression holds this long before the tension builds again
        drainRemove = 600,       -- a chest drain stays in (and keeps the lung up) this long
        collapseAfter = 150,     -- an alive patient with tension goes down after this
        deathAfter = 120,        -- a downed patient with tension dies after this
        effects = {
            [1] = { spo2 = -6, rr = 6, hr = 10 },
            [2] = { spo2 = -22, rr = 12, hr = 35, sys = -35 },
        },
    },

    -- chest: blood around the heart. Builds up over `buildUp`, then the patient goes down and dies
    tamponade = {
        buildUp = 300,
        collapseAfter = 60,      -- after it has fully built up
        deathAfter = 120,
        effects = { hr = 30, sys = -40 }, -- at full build-up
    },

    -- neck: 1 = partial (gurgling / snoring), 2 = obstructed. causes: fluid (drowning), swelling (inhalation burn), trauma (neck wound)
    airway = {
        fluidClears = 300,       -- fluid clears one level this often once the patient breathes on their own
        swellingWorsens = 600,   -- an unsecured swollen airway closes (level 2) after this
        swellingHeals = 1200,    -- a swollen airway heals this long after it was secured with a tube
        collapseAfter = 120,     -- an alive patient with an obstructed airway goes down after this
        deathAfter = 150,
        effects = {
            [1] = { spo2 = -10, rr = 4 },
            [2] = { spo2 = -35, rr = -6 },
        },
    },

    -- abdomen fractures are pelvic fractures: an unstable pelvis bleeds inside until a binder holds it
    pelvis = {
        bleed = { [1] = 4, [2] = 8 }, -- ml per vitals tick by fracture level
        binderReduces = 0.75,    -- share of that bleeding a pelvic binder stops
    },

    -- what each damage class causes (chance %, zones it can happen on)
    causes = {
        gunshot   = { pneumo = 35, tamponade = 12, airway = 30 },
        blade     = { pneumo = 30, tamponade = 15, airway = 25 },
        vehicle   = { pneumo = 15 },
        explosion = { pneumo = 30, airway = 20 },
        burn      = { airway = 35 }, -- head burns from fire: inhalation injury
        blunt     = { pneumo = 6 },
        fall      = { pneumo = 10 },
    },
    ribFracturePneumo = 30,      -- extra % chance a broken rib punctures the lung
    drowningAirway = true,       -- drowning leaves fluid in the airway
}
