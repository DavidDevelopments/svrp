ServerConfig = {}

-- Discord Bot Token for sending PDF files directly to players' Discord DMs
ServerConfig.DiscordBotToken = "YOUR_TOKEN"

-- Sensitive Server-Side Configuration
ServerConfig.Gallery = {
    -- Choose your provider: "discord", "fivemanage", "fivemrr", or "gofile"
    -- Used for gallery screenshots, CCTV captures, mugshots, etc.
    Provider = "discord",

    -- Separate provider specifically for PDF document exports (citizen/incident/report dossiers)
    -- Can be the same as Provider or different. Options: "discord", "fivemanage", "fivemrr", "gofile"
    PdfProvider = "discord",

    -- 1. Discord Webhook Settings
    Discord = {
        -- Default webhook. Used for anything that doesn't have its own channel set below.
        WebhookURL = "YOUR_WEBHOOK_TEST",

        -- Optional per-type webhooks so each kind of upload goes to its own channel.
        -- Leave any of these empty ("") to fall back to WebhookURL above.
        Webhooks = {
            mugshot    = "", -- Mugshot photos + the mugshot session log embed
            gallery    = "", -- In-game camera / evidence photos
            cctv       = "", -- CCTV recordings
            bodycam    = "", -- Bodycam recordings
            pdf        = "", -- PDF document exports (only used when PdfProvider = "discord")
            attachment = "", -- Files attached to report / FTO / interview forms
            export     = "", -- Excel exports
        },
    },

    -- 2. FiveManage Settings (Optimized for screenshot-basic)
    FiveManage = {
        -- Get your token from the Media section of your FiveManage dashboard
        Token = "",
    },

    -- 3. GoFile Settings (free, no file size limit, public download pages)
    GoFile = {
        -- Get your token from https://gofile.io/myProfile
        Token = "",
    },

    -- 4. FiveMRR Settings (FiveM Reports & Records)
    FiveMRR = {
        -- Get this from your FiveMRR configuration
        WebhookURL = "YOUR_FIVEMRR_WEBHOOK",
    }
}

ServerConfig.ElevenLabs = {
    enabled = false,
    apiKey = "",
    voiceId = "",
    modelId = "",
    stability = 0.5,
    similarityBoost = 0.5
}

-- Live Collaboration WebSocket Server
-- This is server-side only and never exposed to shared/config.lua
ServerConfig.WebSocket = {
    Enabled = false, -- Set to false to completely disable the WebSocket Collaboration Server
    -- Used when TunnelURL is empty. ws:// only works if the game client is on the same machine.
    IP = "26.236.80.157",
    Port = 3002,

    -- Cloudflare Tunnel URL (required for remote/multi-player setups to bypass HTTPS block)
    -- 1. Install cloudflared: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/
    -- 2. Run on your server machine: cloudflared tunnel --url localhost:3002
    -- 3. Copy the wss:// URL printed in the terminal and paste it below`
    -- Example: TunnelURL = "wss://random-name.trycloudflare.com"
    TunnelURL = "wss://vanilla-limits-shorts-mature.trycloudflare.com"
}

-- Link Proxy for the MDT's "Live Site" view (custom link pages, SOP, roster)
-- Websites that refuse to be embedded in the MDT are loaded through this server instead.
-- Leave BaseUrl empty to use your server's cfx.re address automatically
-- (e.g. https://yourname-abc123.users.cfx.re). Only set it if players reach this server's
-- HTTP endpoint through a different domain. It must be https or the game blocks it.
ServerConfig.LinkProxy = {
    BaseUrl = ""
}

-- Discord OAuth2 Settings for Web MDT Portal
ServerConfig.DiscordOAuth = {
    Enabled = true,
    ClientId = "", -- REPLACE with your Discord Client ID
    ClientSecret = "", -- REPLACE with your Discord Client Secret
    RedirectUri = "YOUR_CFX_URL/kartik-mdt/auth/callback" -- Add your cfx url which comes when the server starts like this - http://kartik-69-8gyrx3.users.cfx.re/kartik-mdt/auth/callback and add this same in oauth redirects in developer portal
}
