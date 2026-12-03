--[[ Server only: logs, anti-abuse limits, database, version check ]]
ServerConfig = {}

ServerConfig.Logs = {
    -- 'discord' | 'ox_lib' (logger set in ox_lib convars) | 'both' | false
    service = 'discord',
    name = 'Kartik EMS',
    avatar = '',
    webhooks = {
        default      = '',
        death        = '',
        revive       = '',
        treatment    = '',
        prescription = '',
        records      = '',
        billing      = '',
        admin        = '',
        creator      = '',
        aipatients   = '',
        academy      = '',  -- EMS Academy training runs
        pager        = '',  -- EMS group channel messages
        permadeath   = '',  -- final kill approvals, kills and restores
        management   = '',
    },
}

ServerConfig.Security = {
    maxInteractDistance = 6.0,  -- max distance between medic and patient for any medical action
    treatmentCooldown = 1500,   -- ms between treatments from the same medic
    damageReportsPerSecond = 12,
}

-- days records are kept, false = forever
ServerConfig.RecordRetentionDays = false

ServerConfig.VersionCheck = {
    enabled = true,
    url = 'https://raw.githubusercontent.com/kartik1410/kartik-tebex-version/main/kartik-ambulancejob', -- e.g. 'https://raw.githubusercontent.com/kartik1410/kartik-tebex-version/kartik-ambulancejob'
}
