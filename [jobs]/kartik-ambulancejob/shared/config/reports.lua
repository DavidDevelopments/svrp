--[[ Medical report templates ]]
Config = Config or {}

-- templates are made in-game: EMS tablet -> Report templates
Config.Reports = {
    enabled = true,
    paperItem = 'medical_report',   -- item handed over as a paper copy (metadata holds the report id), false = no paper copies
    starterTemplates = true,        -- first start with an empty template table: add a starter set (treatment report, certificates, death certificate…)
    maxFields = 30,                 -- per template
    maxTextLength = 2000,           -- per field
}
