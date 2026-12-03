function SendNotification(title, msg, type)
    lib.notify({
        title = title,
        description = msg,
        type = type or 'inform'
    })
end

RegisterNetEvent('kartik-mdt:client:notify', function(msg, type)
    SendNotification('MDT', msg, type)
end)
