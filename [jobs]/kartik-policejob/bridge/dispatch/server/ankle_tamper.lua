-- Return true when your dispatch handled the alert, false to use the built-in blip alert.
function AnkleTamperDispatch(alert)
    local T = Config.AnkleTracker.tamperAlert or {}

    if GetResourceState('kartik-mdt') == 'started' then
        local blip = T.blip or {}
        local ok, callId = pcall(function()
            return exports['kartik-mdt']:CreateCall({
                title       = ('%s - %s'):format(alert.code, alert.title),
                code        = alert.code,
                description = alert.description,
                coords      = alert.coords,
                job         = alert.jobs,
                type        = 'Alert',
                sound       = T.sound ~= false and 'dispatch' or nil,
                blip        = { sprite = blip.sprite or 280, color = blip.color or 1, scale = blip.scale or 1.0, radius = 0, length = 1 },
            })
        end)
        return ok and callId ~= nil
    end

    return false
end
