Config = {}

-- Set to true to print verbose step-by-step logs to the server console.
-- Leave this OFF on a live server - it's only useful while troubleshooting.
Config.Debug = false

-- ============================================
-- BANK JOB
-- ============================================
-- Everything about the staff job this script creates lives here. Change
-- Config.Job.name if you already have a job with this name, or if you'd
-- rather call it something else on your server - every other setting in this
-- file, and every check in the script itself, follows this automatically.
Config.Job = {
    name = 'rbi',              -- Internal job name (letters/numbers only, no spaces)
    label = 'Central Reserve', -- Display name shown in-game (job menu, notifications)
    pedModel = `a_m_m_business_01`, -- NPC model used for the bank teller/manager

    -- Job grades, lowest to highest. "isboss" marks the grade treated as the
    -- job's boss for QBCore's own boss-menu/society tools. chairmanGrade
    -- below must match whichever grade number here you want to be able to
    -- delete transaction logs and wipe the ledger.
    grades = {
        [0] = { name = 'Auditor',        payment = 50  },
        [1] = { name = 'Loan Officer',   payment = 75  },
        [2] = { name = 'Senior Officer', payment = 100 },
        [3] = { name = 'Director',       payment = 125 },
        [4] = { name = 'Chairman',       payment = 150, isboss = true },
    },
    chairmanGrade = 4, -- Grade level allowed to delete/clear transaction logs
}

-- Other jobs that should also get RBI staff access, and the minimum grade
-- within that job required. The bank's own job (Config.Job.name) always has
-- access starting at grade 0 - you don't need to list it here.
Config.AllowedJobs = {
    ['government'] = 1, -- 'government' job, grade 1 and above
}
Config.AllowedJobs[Config.Job.name] = 0

-- Quick-access login code for the dashboard's "staff login" screen. Anyone
-- who enters this code is granted the bank's Chairman grade for that dashboard
-- session, without needing to actually hold the job. This is convenient for
-- testing/RP events, but it IS a shared password - set Config.EnableLoginCode
-- to false if you'd rather staff access be based purely on their real job
-- grade (assigned the normal QBCore way, e.g. a boss menu or /setjob).
-- The actual code itself lives in server/config_secrets.lua (server-only,
-- never sent to players) - change it there, not here.
Config.EnableLoginCode = true

Config.DailyLoanLimit = 3 -- Maximum loan applications per player per 24h

-- Location of the bank interior/office and the NPC that opens the dashboard.
Config.TargetLocation = vector3(-72.06, -814.49, 243.39)
Config.TargetHeading = 165.01

-- Optional teleport pair (e.g. street-level entrance <-> the interior above).
-- Leave coords as-is, or point both at the same spot if you don't need a
-- separate entrance teleport at all.
Config.Teleports = {
    enter = {
        coords = vector3(-83.27, -835.42, 40.56),
        label = '[E] Enter Office',
        destination = vector4(-77.65, -829.8, 243.39, 336.87)
    },
    exit = {
        coords = vector3(-77.65, -829.8, 243.39),
        label = '[E] Exit Office',
        destination = vector4(-83.27, -835.42, 40.56, 334.0)
    }
}

-- ============================================
-- RESERVE (CENTRAL BANK VAULT)
-- ============================================
-- Starting balance of the bank's own reserve account, seeded once on first
-- install. Every loan disbursed comes out of this pool, and every loan
-- repayment / tax collected goes back into it. Changing this after install
-- has no effect - use the /rbiadd or /rbiremove admin commands to adjust the
-- live balance instead.
Config.StartingReserve = 500000000

-- ============================================
-- GOVERNMENT PAYROLL
-- ============================================
-- Pays the configured jobs' salaries directly out of the Reserve instead of
-- letting QBCore print them from nowhere. To do this WITHOUT editing any
-- qb-core files, this resource patches QBCore.Shared.Jobs in memory only, on
-- startup - the exact same safe technique already used to register the
-- bank's own job. It sets those jobs' per-grade payment to 0, so QBCore's own
-- paycheck timer pays them nothing, while this script pays the real amount
-- from the Reserve on its own schedule below. Nothing on disk in qb-core is
-- ever touched, and this works the same regardless of which QBCore fork or
-- version you're running.
Config.GovernmentPayroll = {
    Enabled = true,

    -- How often payroll runs, in milliseconds. Default matches QBCore's own
    -- default paycheck timing (10 minutes) so pay day feels the same as
    -- before, just funded from the Reserve now instead of printed from
    -- nothing.
    Interval = 10 * 60 * 1000,

    -- Job names paid from the Reserve. Add or remove to match your own
    -- server's public-sector jobs (e.g. 'government', 'judge', 'lawyer').
    -- A job that doesn't exist on your server is just skipped with a console
    -- warning - it won't break anything.
    Jobs = { 'police', 'ambulance', 'mechanic' },

    -- Payroll always pays everyone in FULL, even if it pushes the Reserve
    -- negative - nobody gets shorted. Instead, online RBI staff get an
    -- in-game alert (and a Discord alert, if DiscordWebhook is set in
    -- server/config_secrets.lua) whenever the balance after payroll is at or
    -- below this number. 0 means "alert once the Reserve actually hits zero
    -- or goes negative" - raise it if you want an earlier warning.
    AlertThreshold = 0,
}

-- ============================================
-- DYNAMIC CREDIT SYSTEM
-- ============================================

-- Credit score tiers. Each player's score (300-850) falls into exactly one
-- of these bands, which sets their loan interest rate and max loan amount.
Config.CreditTiers = {
    { minScore = 300, maxScore = 499, rating = "Poor",       interestRate = 0.12, loanLimit = 500000 },
    { minScore = 500, maxScore = 599, rating = "Fair",       interestRate = 0.08, loanLimit = 1500000 },
    { minScore = 600, maxScore = 699, rating = "Good",       interestRate = 0.05, loanLimit = 3000000 },
    { minScore = 700, maxScore = 799, rating = "Very Good",  interestRate = 0.03, loanLimit = 6000000 },
    { minScore = 800, maxScore = 850, rating = "Excellent",  interestRate = 0.02, loanLimit = 10000000 },
}

-- After a player reaches 850 score and fully repays a loan, their limit gets
-- a permanent bonus (see Config.RevisionBonus), capped at this amount.
Config.MaxLoanLimitAfterRevision = 15000000

Config.MinLoanAmount = 5000 -- Minimum loan amount (prevents farming tiny loans for credit score)
Config.RevisionBonus = 0.05 -- +5% loan limit per 850-score revision, up to a max of +50%

-- Loan billing: each credit tier's interestRate above is a WEEKLY rate. The
-- dashboard offers 3-day and weekly billing; every cycle the loan is charged
-- interestRate scaled to the cycle length (3-day = 3/7 of the weekly rate),
-- plus a 5% penalty and -5 credit score if no payment was made that cycle.

-- ============================================
-- PROGRESSIVE WEALTH TAX SYSTEM
-- ============================================
Config.WealthTax = {
    Enabled = true, -- false = no consent popups and no automatic collection
    CheckInterval = 7 * 24 * 60 * 60, -- How often tax is collected from a consenting player, in seconds (default: weekly)

    -- Tax brackets. A player's TOTAL wealth (bank balance + savings accounts,
    -- if Config.UseSavingsAccounts is on) is matched against these, lowest to
    -- highest, and taxed at that bracket's rate. The lowest bracket's
    -- minBalance also becomes the threshold for "does this player even see
    -- the wealth tax popup at all" (see Config.WealthTax.MinTaxableBalance
    -- below, which is derived from this automatically - just edit the
    -- brackets, you don't need to change anything else).
    Brackets = {
        { minBalance = 50000000,   maxBalance = 100000000,  rate = 0.05 },  -- 5% for $50M-$100M
        { minBalance = 100000000,  maxBalance = 250000000,  rate = 0.10 },  -- 10% for $100M-$250M
        { minBalance = 250000000,  maxBalance = 1000000000, rate = 0.15 },  -- 15% for $250M-$1B
        { minBalance = 1000000000, maxBalance = math.huge,  rate = 0.30 },  -- 30% for $1B+
    },

    -- Discord Webhook for Tax Receipts: lives in server/config_secrets.lua
    -- (server-only, never sent to clients). Leave it blank there to disable
    -- Discord receipts entirely - everything else keeps working.
    -- Logo URL (must be a public URL for Discord to display)
    LogoURL = "https://media.discordapp.net/attachments/1405444336610705538/1433786697115504732/LOGO-trans.png?ex=696a276b&is=6968d5eb&hm=e0ca820e63b2de5daf2bea147a7dce4007c3b2843dc5b369dc83537ec0650425&=&format=webp&quality=lossless&width=760&height=760",
}

-- The wealth tax threshold is always taken from the lowest bracket above, so
-- there's only one number to edit if you want to change who gets taxed.
Config.WealthTax.MinTaxableBalance = Config.WealthTax.Brackets[1].minBalance

-- ============================================
-- MINT REGISTER (admin money audit)
-- ============================================
-- Every time staff create money out of thin air (or delete it) with an admin
-- command, it's written to the rbi_mint_log table: who ran it, on whom, which
-- account, how much, and the balance before and after. RBI staff can read it
-- in the dashboard's "Mint register" tab. Nothing in-game can edit or delete
-- an entry.
Config.MintAudit = {
    Enabled = true,

    -- QBCore commands to watch. target/moneyType are the argument positions
    -- of the player ID and the account type (cash, bank, crypto). Add your
    -- own admin commands here if they're registered with QBCore.Commands.Add.
    Commands = {
        givemoney   = { target = 1, moneyType = 2 }, -- qb-core
        setmoney    = { target = 1, moneyType = 2 }, -- qb-core
        removemoney = { target = 1, moneyType = 2 }, -- this resource
    },

    -- Money changes whose reason contains any of these words are logged too,
    -- even when they didn't come from a watched command (e.g. an admin menu
    -- that calls AddMoney directly). The issuer shows as "Unattributed".
    -- Case-insensitive. Set to {} to turn this off.
    FlagReasons = { 'admin' },

    -- Entries at or above this amount are tagged "Large" in the register.
    LargeAmount = 1000000,

    -- Discord alert for every entry at or above MinAmount. The webhook URL
    -- lives in server/config_secrets.lua (Config.MintAudit.DiscordWebhook);
    -- leave it blank there to turn alerts off.
    DiscordAlerts = { Enabled = true, MinAmount = 0 },
}

-- ============================================
-- OPTIONAL INTEGRATIONS
-- ============================================

-- Savings accounts (qb-banking). When enabled, a player's savings account
-- balances count toward their total wealth for tax purposes and show up in
-- the staff player-accounts view. Turn this OFF if you don't run qb-banking,
-- or run a banking resource with a differently-shaped bank_accounts table -
-- everything else in this script works fine without it, players just won't
-- have savings factored in (only their main bank balance is used).
Config.UseSavingsAccounts = true

-- Fuel station dashboard tab (integrates with a companion fuel-stations
-- resource, e.g. bucky-fuel). This is entirely optional - if you don't run a
-- matching resource, set Enabled = false and the dashboard simply won't show
-- a fuel tab. If you do run one, set TableName to whatever table it stores
-- its stations in (it needs station_id, owner_name, owner_citizenid,
-- for_sale, sale_price, current_fuel columns), and edit Stations below to
-- match your own map's station locations.
Config.FuelIntegration = {
    Enabled = true,
    TableName = 'bucky_fuel_stations',
    Categories = {
        { id = 'blaine', name = 'Blaine County & Countryside',     icon = 'fas fa-mountain-sun', count = 11 },
        { id = 'hills',  name = 'Western Coast & Hills',           icon = 'fas fa-water',        count = 4 },
        { id = 'city',   name = 'Los Santos City Central & South', icon = 'fas fa-city',         count = 11 }
    },
    Stations = {
        -- Blaine County & Countryside (Stations 1 - 11)
        { id = 1,  name = "Sandy Shores North",    price = 7000000,  coords = vector4(47.83, 2787.93, 57.88, 134.21),    category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_1.webp" },
        { id = 2,  name = "Harmony",               price = 6200000,  coords = vector4(267.55, 2598.53, 44.82, 19.42),    category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_2.webp" },
        { id = 3,  name = "Grand Senora East",     price = 4000000,  coords = vector4(1041.52, 2664.12, 39.55, 2.85),    category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_3.webp" },
        { id = 4,  name = "Grand Senora West",     price = 3800000,  coords = vector4(1201.51, 2654.91, 37.85, 316.74),  category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_4.webp" },
        { id = 5,  name = "Senora Freeway",        price = 18500000, coords = vector4(2545.3, 2592.05, 37.96, 115.07),  category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_5.webp" },
        { id = 6,  name = "Grapeseed",             price = 6500000,  coords = vector4(2673.8, 3266.93, 55.24, 242.87),  category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_6.webp" },
        { id = 7,  name = "Sandy Shores South",    price = 3600000,  coords = vector4(2004.96, 3781.95, 32.18, 218.77),  category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_7.webp" },
        { id = 8,  name = "Paleto Bay North",      price = 5500000,  coords = vector4(1694.79, 4923.89, 42.23, 57.03),   category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_8.webp" },
        { id = 9,  name = "Paleto Bay",            price = 7500000,  coords = vector4(1705.18, 6426.19, 32.77, 161.98),  category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_9.webp" },
        { id = 10, name = "Paleto South",          price = 4400000,  coords = vector4(168.1, 6632.33, 31.53, 221.29),   category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_10.webp" },
        { id = 11, name = "Cassidy Trail",         price = 3500000,  coords = vector4(-88.22, 6415.52, 31.64, 43.63),   category = "blaine", category_name = "Blaine County & Countryside",     image = "img/stations/station_11.webp" },

        -- Western Coast & Hills (Stations 12 - 15)
        { id = 12, name = "Chumash",               price = 15500000, coords = vector4(-2555.37, 2315.16, 33.22, 6.65),  category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_12.webp" },
        { id = 13, name = "Banham Canyon",         price = 4800000,  coords = vector4(-1816.91, 792.54, 138.08, 227.46), category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_13.webp" },
        { id = 14, name = "Richman Glen",          price = 9000000,  coords = vector4(-1423.22, -274.03, 46.26, 124.02), category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_14.webp" },
        { id = 15, name = "Pacific Bluffs",        price = 14500000, coords = vector4(-2072.2, -316.0, 13.32, 77.05),   category = "hills",  category_name = "Western Coast & Hills",           image = "img/stations/station_15.webp" },

        -- Los Santos City Central & South (Stations 16 - 26)
        { id = 16, name = "Little Seoul",          price = 26500000, coords = vector4(-716.23, -917.07, 19.21, 174.85), category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_16.webp" },
        { id = 17, name = "La Puerta",             price = 11500000, coords = vector4(-525.52, -1223.75, 18.45, 338.58),category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_17.webp" },
        { id = 18, name = "Davis",                 price = 10500000, coords = vector4(-58.04, -1753.09, 29.44, 139.64), category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_18.webp" },
        { id = 19, name = "Strawberry",            price = 22500000, coords = vector4(289.17, -1255.69, 29.44, 99.51),  category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_19.webp" },
        { id = 20, name = "La Mesa",               price = 12500000, coords = vector4(816.37, -1040.87, 26.75, 1.52),   category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_20.webp" },
        { id = 21, name = "Murrieta Heights",      price = 9500000,  coords = vector4(1213.08, -1388.96, 35.38, 181.29), category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_21.webp" },
        { id = 22, name = "Mirror Park",           price = 10000000, coords = vector4(1167.16, -323.95, 69.26, 283.5),  category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_22.webp" },
        { id = 23, name = "Downtown Vinewood",     price = 24000000, coords = vector4(644.45, 263.88, 103.3, 60.88),   category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_23.webp" },
        { id = 24, name = "Tataviam Mountains",    price = 17000000, coords = vector4(2559.03, 368.65, 108.62, 267.61), category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_24.webp" },
        { id = 25, name = "Pillbox Hill",          price = 28000000, coords = vector4(163.46, -1556.69, 29.26, 225.88), category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_25.webp" },
        { id = 26, name = "South Los Santos",      price = 5800000,  coords = vector4(-342.18, -1480.06, 30.75, 265.51), category = "city",   category_name = "Los Santos City Central & South", image = "img/stations/station_26.webp" },
    }
}
