local function extractCallMessage(raw, cmdName)
    if not raw or raw == "" then return "" end
    local stripped = raw:sub(1, 1) == '/' and raw:sub(2) or raw
    local spacePos = stripped:find(' ')
    if not spacePos then return "" end
    return stripped:sub(spacePos + 1):match('^%s*(.-)%s*$') or ""
end

lib.addCommand('911', {
    help = 'Send a message to 911',
    params = {{
        name = 'message',
        type = 'string',
        help = '911 Message'
    }}
}, function(source, args, raw)
    local fullMessage = extractCallMessage(raw, '911')
    if fullMessage == "" then fullMessage = args.message or "" end
    local jobs = {
        police = true
    }
    TriggerClientEvent('kartik-mdt:client:sendCall', source, fullMessage, false, jobs, "911")
end)

lib.addCommand('911a', {
    help = 'Send an anonymous message to 911',
    params = {{
        name = 'message',
        type = 'string',
        help = '911 Message'
    }}
}, function(source, args, raw)
    local fullMessage = extractCallMessage(raw, '911a')
    if fullMessage == "" then fullMessage = args.message or "" end
    local jobs = {
        police = true
    }
    TriggerClientEvent('kartik-mdt:client:sendCall', source, fullMessage, true, jobs, "911")
end)

lib.addCommand('311', {
    help = 'Send a message to 311',
    params = {{
        name = 'message',
        type = 'string',
        help = '311 Message'
    }}
}, function(source, args, raw)
    local fullMessage = extractCallMessage(raw, '311')
    if fullMessage == "" then fullMessage = args.message or "" end
    local jobs = {
        ambulance = true
    }
    TriggerClientEvent('kartik-mdt:client:sendCall', source, fullMessage, false, jobs, "311")
end)

lib.addCommand('311a', {
    help = 'Send an anonymous message to 311',
    params = {{
        name = 'message',
        type = 'string',
        help = '311 Message'
    }}
}, function(source, args, raw)
    local fullMessage = extractCallMessage(raw, '311a')
    if fullMessage == "" then fullMessage = args.message or "" end
    local jobs = {
        ambulance = true
    }
    TriggerClientEvent('kartik-mdt:client:sendCall', source, fullMessage, true, jobs, "311")
end)

lib.addCommand('311r', {
    help = 'Send a reply message to 311',
    params = {
        {
            name = 'id',
            type = 'number',
            help = 'Incident Id',
        },
        {
            name = 'message',
            type = 'string',
            help = '311 Message'
        },
    }
}, function(source, args, raw)
    local offset = raw:sub(1, 1) == '/' and (#'311r' + 3) or (#'311r' + 2)
    local trimmedRaw = raw:sub(offset)
    local spacePos = trimmedRaw:find(' ')
    if not spacePos then return end
    local message = trimmedRaw:sub(spacePos + 1)
    ReplyToIncident(source, args.id, message)
end)

lib.addCommand('911r', {
    help = 'Send a reply message to 911',
    params = {
        {
            name = 'id',
            type = 'number',
            help = 'Incident Id',
        },
        {
            name = 'message',
            type = 'string',
            help = '911 Message'
        },
    }
}, function(source, args, raw)
    local offset = raw:sub(1, 1) == '/' and (#'911r' + 3) or (#'911r' + 2)
    local trimmedRaw = raw:sub(offset)
    local spacePos = trimmedRaw:find(' ')
    if not spacePos then return end
    local message = trimmedRaw:sub(spacePos + 1)
    ReplyToIncident(source, args.id, message)
end)
