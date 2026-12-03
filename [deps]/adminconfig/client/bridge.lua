-- Each resource uses the startup settings snapshot; saving pending settings emits no live update.
local function settings()
    local currency=GetConvar('adminconfig:currencySymbol','$')
    return {accent='#'..GetConvar('adminconfig:accent','00F8B9'),secondary='#'..GetConvar('adminconfig:secondary','3FE5FC'),
        language=GetConvar('adminconfig:language','en'),currency=currency,
        currencyCode=GetConvar('adminconfig:currency','USD'),numberLocale=GetConvar('adminconfig:numberLocale','en-US'),
        serverName=GetConvar('adminconfig:serverName','Dracula V7')}
end
RegisterNUICallback('adminconfig:ready',function(_,cb)
    local value=settings()
    SendNUIMessage({action='adminconfig:theme',accent=value.accent,secondary=value.secondary,
        language=value.language,currency=value.currency,currencyCode=value.currencyCode,
        numberLocale=value.numberLocale,serverName=value.serverName})
    cb({ok=true,settings=value})
end)
