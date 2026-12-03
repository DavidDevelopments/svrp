--[[ Reputation and XP progression ]]
Config = Config or {}

Config.Reputation = {
    enabled = true,
    gains = { revive = 2, discharge = 1, aiPatient = 1, transport = 1, surgery = 2, rating5 = 3, rating4 = 1 },
    losses = { calloutDied = -3, calloutCancelled = -1, rating1 = -3, rating2 = -1 },
    ratings = true,          -- ask discharged patients to rate their care
    ranks = {
        { min = -1000, label = 'Under Review' },
        { min = 0,     label = 'Trainee' },
        { min = 25,    label = 'Trusted' },
        { min = 75,    label = 'Respected' },
        { min = 150,   label = 'Renowned' },
        { min = 300,   label = 'Legendary' },
    },
    payBonusPerRank = 3,     -- % extra AI callout reward per rank above Trainee
}

Config.Progression = {
    enabled = true,
    levels = { 0, 250, 700, 1500, 3000, 5500, 9000, 14000, 21000, 30000 }, -- xp required per level
    xp = {
        treatment = 3, medication = 2, diagnosis = 2, revive = 25, defibSuccess = 30, cpr = 5,
        hospitalTest = 8, surgery = 35, prescription = 6, aiPatient = 40, transport = 15, bloodDonation = 10, waste = 1,
    },
    payBonusPerLevel = 2, -- % extra AI patient reward per level
}
