-- ============================================
-- SERVER-ONLY SECRETS
-- ============================================
-- This file is a server_script (see fxmanifest.lua), never a shared_script,
-- so nothing in here is ever sent to connecting clients. Config.lua itself
-- IS a shared_script (clients need the fuel station list, credit tiers, etc.
-- for the UI), so anything sensitive belongs here instead.
--
-- This file must load AFTER config.lua so that `Config` and `Config.WealthTax`
-- already exist (fxmanifest.lua handles the ordering).
--
-- Fill the values in below, OR keep them out of the resource folder entirely by
-- adding these lines to server.cfg (they win over this file when set):
--   set bucky_reserve_login_code "your-code"
--   set bucky_reserve_tax_webhook "https://discord.com/api/webhooks/..."
--   set bucky_reserve_mint_webhook "https://discord.com/api/webhooks/..."
-- Use `set`, not `setr` or `sets`: those send the value to players.

-- Staff access code for the RBI dashboard login screen. Entering it grants the
-- bank's Chairman grade, so treat it like a password shared only with trusted
-- staff. While it is blank (or shorter than 6 characters) the login is locked.
Config.LoginCode = ""

-- Discord Webhook URL used to post tax receipts (and Reserve alerts).
-- Leave blank to disable.
Config.WealthTax.DiscordWebhook = ""

-- Discord Webhook URL for Mint register alerts (admin money commands).
-- Use a private staff/owner channel. Leave blank to disable.
if Config.MintAudit then Config.MintAudit.DiscordWebhook = "" end

-- server.cfg overrides
local function FromConvar(name, current)
    local value = GetConvar(name, "")
    if value ~= "" then return value end
    return current
end
Config.LoginCode = FromConvar("bucky_reserve_login_code", Config.LoginCode)
Config.WealthTax.DiscordWebhook = FromConvar("bucky_reserve_tax_webhook", Config.WealthTax.DiscordWebhook)
if Config.MintAudit then
    Config.MintAudit.DiscordWebhook = FromConvar("bucky_reserve_mint_webhook", Config.MintAudit.DiscordWebhook)
end
