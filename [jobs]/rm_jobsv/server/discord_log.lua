local discord = {
    webhook = "",
    name = 'rm_jobsv',
    image = 'https://cdn.discordapp.com/avatars/869260464775921675/dff6a13a5361bc520ef126991405caae.png?size=1024',
}

function discordLog(message, action)
    local embeds = {{
        color = '3553600',
        title = ("**%s**"):format(action or ""),
        description = message,
    }}
    PerformHttpRequest(discord.webhook, function() end, 'POST', json.encode({
        username = discord.name,
        embeds = embeds,
        avatar_url = discord.image,
    }), { ['Content-Type'] = 'application/json' })
end

