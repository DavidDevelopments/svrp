function Notify(src, msg, type)
    if Config.Notify == 'ox' then
        if type == nil then type = 'inform' end
        TriggerClientEvent('ox_lib:notify', src, { description = msg, type = type })
    elseif Config.Notify == 'qb' then
        TriggerClientEvent('QBCore:Notify', src, msg, type)
    end
end

function Logger(source, name, message, data)
    local webhook = ""
    local title = ('[%d] - %s - %s'):format(source, GetPlayerName(source), name)
    local headers = { ['Content-Type'] = 'application/json' }
    local _data = json.encode({
        username = "Cad Identity",
        embeds = {
            {
                title = title,
                color = 10650848,
                author = {
                    name = "cadburry",
                },
                description = "\n** Message :** "..message.." \n **Data : ** "..json.encode(data).." ",
                footer = {
                    text = os.date('%c'),
                },
            }
        }
    })
    PerformHttpRequest(webhook, function() end, 'POST', _data, headers)
    lib.logger(source, name, message, data)
end

function GenerateRandomLicense(preffix)
    local suffix = math.random(11, 99)
    local number = preffix..'-'..suffix
    return number
end

function HasMetadata(metadata)
    for meta in pairs(metadata) do
        if MetadataList[meta] then
            return true
        end
    end
    return false
end

lib.addCommand('show_identity', {
    help = 'Show ID (Admin only)',
    params = {
        {
            name = 'target',
            type = 'playerId',
            help = 'Target player\'s server id',
        },
        {
            name = 'identity',
            type = 'string',
            help = 'Identity item name, for example idcard or visa',
            optional = true
        },
    },
    restricted = 'group.admin'
}, function(source, args, raw)
    args.identity = args.identity or 'customidcard'

    exports['cad-identity']:showIdentity(args.target, args.identity)
end)

lib.addCommand('create_identity', {
    help = 'Create an identity item for a player (Admin only)',
    params = {
        {
            name = 'target',
            type = 'playerId',
            help = 'Target player\'s server id',
        },
        {
            name = 'identity',
            type = 'string',
            help = 'Identity item name (optional - leave blank to choose from a menu)',
            optional = true
        },
    },
    restricted = 'group.admin'
}, function(source, args, raw)
    local data = lib.callback.await('cad-identity:requestDetails', source, args.identity)
    if not data then return end

    local identityType = data.identityType or args.identity
    data.identityType = nil
    exports['cad-identity']:requestIdentity(args.target, identityType, data)
    Notify(source, ('Created %s for player %s'):format(data.itemLabel or identityType, args.target), 'success')
end)