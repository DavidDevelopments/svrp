lib.locale()
Config = {
    -- Framework automatically detected
    -- QB, QBX, and ESX preconfigured edit the framework.lua to add functionality to other frameworks
    renewedMultiJob = false, -- QBCORE ONLY! https://github.com/Renewed-Scripts/qb-phone  
    progressbar = 'circle', -- circle or rectangle (Anything other than circle will default to rectangle)
    currency = 'USD', -- USD, EUR, GBP ect.....
    atms = {
        `prop_atm_01`,
        `prop_atm_02`,
        `prop_atm_03`,
        `prop_fleeca_atm`
    },
    peds = {
        [1] = { -- Pacific Standard
            model = 'u_m_m_bankman',
            coords = vector4(241.44, 227.19, 106.29, 170.43),
            createAccounts = true
        },
        [2] = {
            model = 'ig_barry',
            coords = vector4(313.84, -280.58, 54.16, 338.31)
        },
        [3] = {
            model = 'ig_barry',
            coords = vector4(149.46, -1042.09, 29.37, 335.43)
        },
        [4] = {
            model = 'ig_barry',
            coords = vector4(-351.23, -51.28, 49.04, 341.73)
        },
        [5] = {
            model = 'ig_barry',
            coords = vector4(-1211.9, -331.9, 37.78, 20.07)
        },
        [6] = {
            model = 'ig_barry',
            coords = vector4(-2961.14, 483.09, 15.7, 83.84)
        },
        [7] = {
            model = 'ig_barry',
            coords = vector4(1174.8, 2708.2, 38.09, 178.52)
        },
        [8] = { -- paleto
            model = 'u_m_m_bankman',
            coords = vector4(-112.22, 6471.01, 31.63, 134.18),
            createAccounts = true
        }
    }
}

-----------------------------------------------------------------------
-- Credit, loans and cards
-- All money values are whole dollars. All times are real-world time.
-----------------------------------------------------------------------

Config.credit = {
    start = 600,            -- every character starts here
    min = 300,
    max = 850,
    -- permanent changes recorded in the credit history
    events = {
        loanOnTime   = 6,   -- a loan installment paid on time
        loanPaidOff  = 25,  -- a loan fully repaid
        loanMissed   = -45, -- an installment not paid within the grace period
        loanDefault  = -120,-- loan written off after too many missed payments
        cardOnTime   = 4,   -- credit card minimum paid before the due date
        cardLate     = -35, -- credit card minimum not paid by the due date
        inquiry      = -5,  -- applying for a loan or a credit card
    },
    -- live modifiers (recalculated every time, not stored)
    agePerWeek = 1,         -- +1 per week since the credit file was opened...
    ageMax = 30,            -- ...up to +30
    utilization = {         -- credit card balance / total limit
        { below = 0.10, impact = 15 },
        { below = 0.30, impact = 5 },
        { below = 0.50, impact = 0 },
        { below = 0.75, impact = -20 },
        { below = 1.01, impact = -40 },
    },
    bands = {               -- labels shown in the UI, highest first
        { score = 800, label = 'Exceptional' },
        { score = 740, label = 'Very good' },
        { score = 670, label = 'Good' },
        { score = 580, label = 'Fair' },
        { score = 0,   label = 'Poor' },
    },
}

Config.loans = {
    enabled = true,
    minScore = 550,
    maxActive = 1,              -- active loans per character
    intervalHours = 168,        -- one installment every 7 days
    graceHours = 48,            -- late after this many hours past the due date
    lateFee = 250,              -- added to the loan when an installment is missed
    defaultAfterMissed = 3,     -- missed installments before the loan defaults
    originationFee = 0.02,      -- 2% taken from the payout
    terms = { 4, 8, 12 },       -- number of installments offered
    -- the highest tier the score reaches decides the limit and rate (yearly)
    tiers = {
        { score = 800, max = 250000, rate = 0.06 },
        { score = 740, max = 150000, rate = 0.09 },
        { score = 670, max = 75000,  rate = 0.13 },
        { score = 600, max = 30000,  rate = 0.18 },
        { score = 550, max = 10000,  rate = 0.24 },
    },
}

Config.cards = {
    inventory = 'auto',         -- auto | ox | qb | esx
    debitItem = 'debit_card',
    creditItem = 'credit_card',
    atmRequiresCard = true,     -- ATMs ask for a card + PIN
    pinAttempts = 3,            -- wrong PINs before the card locks
    debitFee = 50,              -- charged when a debit card is issued
    reissueFee = 150,           -- charged to replace a lost or stolen card
    maxDebitCards = 3,          -- per character
    cashAdvanceFee = 0.05,      -- 5% fee on credit card ATM withdrawals
    credit = {
        minScore = 580,
        statementDays = 7,      -- a statement closes every 7 days
        paymentDays = 3,        -- days after the statement to pay the minimum
        minPaymentPct = 0.10,
        minPayment = 100,
        lateFee = 75,
        tiers = {
            { score = 800, limit = 50000, apr = 0.12 },
            { score = 740, limit = 25000, apr = 0.16 },
            { score = 670, limit = 10000, apr = 0.20 },
            { score = 580, limit = 2500,  apr = 0.27 },
        },
    },
}
