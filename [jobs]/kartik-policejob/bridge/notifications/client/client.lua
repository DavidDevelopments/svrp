function SendNotification(title, msg, type)
    lib.notify({
        title = title and locale(title) or nil,
        description = msg and locale(msg) or nil,
        type = type or 'inform'
    })
end
