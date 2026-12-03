-- Applies Config.NotifyPosition to every ox_lib notification this resource sends
-- (lib.notify, TriggerEvent / TriggerClientEvent 'ox_lib:notify'), unless a call sets its own.
local position = Config.NotifyPosition

local function withPosition(data)
    if position and type(data) == 'table' and data.position == nil then data.position = position end
    return data
end

if IsDuplicityVersion() then
    local external = (Config.Integrations or {}).notify
    external = external and external ~= 'ox_lib'
    local triggerClient = TriggerClientEvent
    TriggerClientEvent = function(name, target, data, ...)
        if name == 'ox_lib:notify' then
            data = withPosition(data)
            if external then name = 'kartik-policejob:client:notify' end
        end
        return triggerClient(name, target, data, ...)
    end
    return
end

local notify = lib.notify
lib.notify = function(data)
    data = withPosition(data)
    if UI and UI.Notify(data) then return end
    return notify(data)
end

local trigger = TriggerEvent
TriggerEvent = function(name, data, ...)
    if name == 'ox_lib:notify' then return lib.notify(data) end
    return trigger(name, data, ...)
end
