ServerConfig = ServerConfig or {}

ServerConfig.BodycamUpload = {
    Provider = "discord", -- "discord" | "fivemanage" | "gofile"

    Discord = {
        WebhookURL = "", -- https://discord.com/api/webhooks/...
    },

    FiveManage = {
        Token = "", -- from fivemanage.com dashboard
    },

    GoFile = {
        Token = "", -- from gofile.io/myProfile
    },
}

ServerConfig.MugshotGallery = {
    -- Provider: "discord" | "fivemanage" | "fivemrr" | "gofile"
    Provider = "discord",

    Discord = {
        WebhookURL = "",
    },

    FiveManage = {
        Token = "",
    },

    GoFile = {
        Token = "",
    },

    FiveMRR = {
        WebhookURL = "YOUR_FIVEMRR_WEBHOOK",
    }
}

ServerConfig.K9Voice = {
    DeepgramKey = "",
    Model = "nova-3",
}
