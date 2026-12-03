Bridge = Bridge or {}

local colors = { default = 1752220, death = 15158332, revive = 3066993, treatment = 3447003, prescription = 10181046, records = 9807270, billing = 15844367, admin = 15105570, creator = 1146986, aipatients = 2067276, academy = 5793266 }

local function discord(category, title, lines)
    local cfg = ServerConfig.Logs
    local url = (cfg.webhooks[category] and cfg.webhooks[category] ~= '') and cfg.webhooks[category] or cfg.webhooks.default
    if not url or url == '' then return end
    PerformHttpRequest(url, function() end, 'POST', json.encode({
        username = cfg.name,
        avatar_url = cfg.avatar ~= '' and cfg.avatar or nil,
        embeds = { {
            title = title,
            description = table.concat(lines, '\n'),
            color = colors[category] or colors.default,
            footer = { text = os.date('%Y-%m-%d %H:%M:%S') },
        } },
    }), { ['Content-Type'] = 'application/json' })
end

function Bridge.Log(category, title, fields, src)
    local cfg = ServerConfig.Logs
    if not cfg.service then return end
    local lines = {}
    if src and src > 0 then
        lines[#lines + 1] = ('**Player:** %s (ID %s)'):format(GetPlayerName(src) or '?', src)
        local identifier = Bridge.Framework and Bridge.Framework.GetIdentifier(src)
        if identifier then lines[#lines + 1] = ('**Character:** %s'):format(identifier) end
    end
    for key, value in pairs(fields or {}) do
        lines[#lines + 1] = ('**%s:** %s'):format(key, tostring(value))
    end
    if cfg.service == 'discord' or cfg.service == 'both' then discord(category, title, lines) end
    if cfg.service == 'ox_lib' or cfg.service == 'both' then
        local text = table.concat(lines, ' | '):gsub('%*', '')
        lib.logger(src or 0, category, ('%s | %s'):format(title, text))
    end
end
