RegisterNuiCallback('hideFrame', function(data, cb)
    ShowNUI(data.name, false)
    if Config.useTabletAnimation then cancelTabletAnim() end
    cb(true)
end)

ShowNUI = function(action, shouldShow)
    SetNuiFocus(shouldShow, shouldShow)
    SendNUIMessage({ action = action, data = shouldShow })
    if not shouldShow and Config.useTabletAnimation then cancelTabletAnim() end
end

SendNUI = function(action, data)
    SendNUIMessage({ action = action, data = data })
end