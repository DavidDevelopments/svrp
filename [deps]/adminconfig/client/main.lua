local open = false
local restoreHud = false

local function hud(opening)
    if GetResourceState('dr-hud-v') ~= 'started' then return end
    if opening then
        local ok, visible = pcall(function() return exports['dr-hud-v']:IsVisible() end)
        restoreHud = ok and visible == true
        if restoreHud then pcall(function() exports['dr-hud-v']:hideHUD() end) end
    elseif restoreHud then
        restoreHud = false
        pcall(function() exports['dr-hud-v']:showHUD() end)
    end
end

local function setFocus(state)
    open = state
    SetNuiFocus(state, state)
    SetNuiFocusKeepInput(false)
    hud(state)
end

RegisterCommand('adminconfig', function()
    if open then return end
    TriggerServerEvent('adminconfig:request')
end, false)

RegisterNetEvent('adminconfig:denied', function()
    if GetResourceState('dr-notify') == 'started' then
        exports['dr-notify']:Notify('You cannot open the city config.', 'error', 4000)
    end
end)

RegisterNetEvent('adminconfig:open', function(payload)
    if type(payload) ~= 'table' then return end
    setFocus(true)
    SendNUIMessage({ action = 'open', settings = payload.settings, languages = payload.languages, currencies = payload.currencies, pendingRestart = payload.pendingRestart })
end)

RegisterNetEvent('adminconfig:result', function(ok, message)
    if GetResourceState('dr-notify') == 'started' then
        exports['dr-notify']:Notify(message, ok and 'success' or 'error', 6000)
    end
    SendNUIMessage({ action = 'result', ok = ok == true, message = message })
end)

RegisterNUICallback('close', function(_, cb)
    setFocus(false)
    SendNUIMessage({ action = 'close' })
    cb({ ok = true })
end)

RegisterNUICallback('save', function(data, cb)
    TriggerServerEvent('adminconfig:save', data)
    cb({ ok = true })
end)

exports('text', function(key)
    return Phrase(key)
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() and open then
        setFocus(false)
    end
end)
