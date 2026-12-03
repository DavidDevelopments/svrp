madCore = {}
madCore.selectedFramework = nil
madCore.scriptName = GetCurrentResourceName()
madCore.inventory = nil

if GetResourceState('ox_inventory'):find('start') then
    madCore.inventory = "ox_inventory"
end

if GetResourceState('qs-inventory'):find('start') then
    madCore.inventory = "qs-inventory"
end

if GetResourceState('qb-inventory'):find('start') then
    madCore.inventory = "qb-inventory"
end

if GetResourceState('origen_inventory'):find('start') then
    madCore.inventory = "origen_inventory"
end

madCore.getItemLabel = function(itemName)
    if madCore.inventory == 'ox_inventory' then
        local items = exports.ox_inventory:Items()
        return items[itemName] and items[itemName].label or itemName
    elseif madCore.inventory == 'qs-inventory' then
        return exports["qs-inventory"]:GetItemLabel(itemName) or itemName
    elseif madCore.inventory == 'qb-inventory' then
        return madCore.selectedFramework .Shared.Items[itemName] and madCore.selectedFramework .Shared.Items[itemName].label or itemName
    end

    return itemName
end

madCore.debug = function(msg)
    if Config.framework.debug then
        print(("^1[%s]^0 --> %s"):format(madCore.scriptName, msg))
    end
end

madCore.getPhrase = function(str)
    return Strings[str] or ('locale not found: %s'):format(str)
end

local mugshotCache = {}

-- lib.callback.await raises when the client never answers or already dropped, which would abort
-- whichever handler asked for the picture. A mugshot is cosmetic, so failures degrade to nil.
madCore.fetchMugshot = function(playerId)
    if mugshotCache[playerId] then return mugshotCache[playerId] end

    local ok, mugshot = pcall(lib.callback.await, "jobsv:client:getMugshot", playerId)
    if not ok or type(mugshot) ~= "string" or mugshot == "" then return nil end

    mugshotCache[playerId] = mugshot
    return mugshot
end

AddEventHandler("playerDropped", function()
    mugshotCache[source] = nil
end)