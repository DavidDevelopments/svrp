function SendNotification(target, title, message, msgType)
    if not target or target == -1 then return end
    
    TriggerClientEvent('ox_lib:notify', target, { title = title, description = message, type = msgType })
end
