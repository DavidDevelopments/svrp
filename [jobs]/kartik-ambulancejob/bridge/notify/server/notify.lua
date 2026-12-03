Bridge = Bridge or {}

function Bridge.Notify(src, message, kind, title, duration)
    TriggerClientEvent('kartik-ambulancejob:bridge:notify', src, message, kind, title, duration)
end
