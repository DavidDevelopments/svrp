Bridge = Bridge or {}
local Radial = {}
Bridge.Radial = Radial

local function provider()
    if not Config.Radial.enabled then return nil end
    if GetResourceState('qb-radialmenu') == 'started' then return 'qb' end

    return 'ox'
end

local added = {}
local handlers = {}

-- qb-radialmenu triggers a client event with the option data
AddEventHandler('kartik-ambulancejob:radial:run', function(data)
    local fn = type(data) == 'table' and handlers[data.id]
    if fn then fn() end
end)

-- sub menus must not carry shouldClose (qb closes the radial on click); 'action' is called as a function by qb
local function qbItem(item)
    local entry = { id = item.id, title = item.label, icon = item.icon }
    if item.items then
        entry.items = {}
        for _, child in ipairs(item.items) do entry.items[#entry.items + 1] = qbItem(child) end
    else
        handlers[item.id] = item.onSelect
        entry.type = 'client'
        entry.event = 'kartik-ambulancejob:radial:run'
        entry.shouldClose = not item.keepOpen
    end
    return entry
end

function Radial.Add(item)
    local p = provider()
    if not p then return end
    -- ox replaces an item with the same id in place (keeps its slot and an open sub menu)
    if added[item.id] ~= 'ox' or p ~= 'ox' then Radial.Remove(item.id) end
    if p == 'ox' then
        if item.items then
            local menuId = item.id .. '_menu'
            local children = {}
            for _, child in ipairs(item.items) do
                children[#children + 1] = { label = child.label, icon = child.icon, onSelect = child.onSelect, keepOpen = child.keepOpen }
            end
            lib.registerRadial({ id = menuId, items = children })
            lib.addRadialItem({ id = item.id, label = item.label, icon = item.icon, menu = menuId })
        else
            lib.addRadialItem({ id = item.id, label = item.label, icon = item.icon, onSelect = item.onSelect })
        end
    elseif not pcall(function() exports['qb-radialmenu']:AddOption(qbItem(item), item.id) end) then
        return
    end
    added[item.id] = p
end

function Radial.Remove(id)
    local p = added[id]
    if not p then return end
    if p == 'ox' then
        lib.removeRadialItem(id)
    else
        pcall(function() exports['qb-radialmenu']:RemoveOption(id) end)
    end
    added[id] = nil
end

function Radial.RemoveAll()
    for id in pairs(added) do Radial.Remove(id) end
end
