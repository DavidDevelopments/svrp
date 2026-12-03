local resource = Bridge.DetectInventory()
if resource ~= 'qb-inventory' and resource ~= 'ps-inventory' and resource ~= 'lj-inventory' then return end
Bridge = Bridge or {}
if Bridge.Inventory then return end

local QBCore = GetResourceState('qb-core') == 'started' and exports['qb-core']:GetCoreObject() or nil
local Inventory = { name = resource }
Bridge.Inventory = Inventory

local function getPlayer(src)
    return QBCore and QBCore.Functions.GetPlayer(src)
end

function Inventory.AddItem(src, item, count, metadata)
    if resource == 'qb-inventory' then
        local ok = exports['qb-inventory']:AddItem(src, item, count or 1, false, metadata, 'kartik-ambulancejob')
        if ok then TriggerClientEvent('qb-inventory:client:ItemBox', src, QBCore and QBCore.Shared.Items[item], 'add', count or 1) end
        return ok == true
    end
    local player = getPlayer(src)
    return player and player.Functions.AddItem(item, count or 1, false, metadata) or false
end

function Inventory.RemoveItem(src, item, count, metadata, slot)
    if resource == 'qb-inventory' then
        return exports['qb-inventory']:RemoveItem(src, item, count or 1, slot or false, 'kartik-ambulancejob') == true
    end
    local player = getPlayer(src)
    return player and player.Functions.RemoveItem(item, count or 1, slot) or false
end

function Inventory.GetItems(src, item)
    local list = {}
    local player = getPlayer(src)
    if not player then return list end
    for _, data in pairs(player.PlayerData.items or {}) do
        if data and data.name == item then
            list[#list + 1] = { slot = data.slot, count = data.amount or data.count or 1, metadata = data.info or {} }
        end
    end
    return list
end

function Inventory.GetItemCount(src, item)
    local total = 0
    for _, data in ipairs(Inventory.GetItems(src, item)) do total = total + data.count end
    return total
end

function Inventory.SetMetadata(src, slot, metadata)
    local player = getPlayer(src)
    if not player then return end
    local items = player.PlayerData.items
    if items[slot] then
        items[slot].info = metadata
        player.Functions.SetInventory(items)
    end
end

function Inventory.CanCarry(src, item, count)
    if resource == 'qb-inventory' then
        local ok = exports['qb-inventory']:CanAddItem(src, item, count or 1)
        return ok ~= false
    end
    return true
end

function Inventory.RegisterUsableItem(item, cb)
    Bridge.Framework.CreateUsableItem(item, cb)
end

function Inventory.RegisterStash() end

function Inventory.OpenStash(src, id, label, slots, weight)
    if resource == 'qb-inventory' then
        exports['qb-inventory']:OpenInventory(src, id, { maxweight = weight, slots = slots, label = label })
    else
        TriggerClientEvent('kartik-ambulancejob:bridge:openStash', src, id, label, slots, weight)
    end
end

function Inventory.GetStashItemCount(id, item)
    local ok, inv = pcall(function() return exports[resource]:GetInventory(id) end)
    if not ok or not inv then return 0 end
    local total = 0
    for _, data in pairs(inv.items or {}) do
        if data.name == item then total = total + (data.amount or 1) end
    end
    return total
end

function Inventory.RemoveStashItem(id, item, count)
    local ok, result = pcall(function() return exports[resource]:RemoveItem(id, item, count or 1, false, 'kartik-ambulancejob') end)
    return ok and result == true
end

--- qb-inventory 2.x only: ps / lj keep stashes in their own tables with no export to add to them
function Inventory.AddStashItem(id, item, count, slots, weight)
    if resource ~= 'qb-inventory' then return false end
    local ok, result = pcall(function()
        local qb = exports['qb-inventory']
        if not qb:GetInventory(id) then qb:CreateInventory(id, { label = id, maxweight = weight, slots = slots }) end
        return qb:AddItem(id, item, count or 1, false, false, 'kartik-ambulancejob')
    end)
    return ok and result == true
end

function Inventory.ClearInventory(src, keep)
    local player = getPlayer(src)
    if not player then return end
    local keepSet = {}
    for _, name in ipairs(keep or {}) do keepSet[name] = true end
    local kept = {}
    for slot, data in pairs(player.PlayerData.items or {}) do
        if data and keepSet[data.name] then kept[slot] = data end
    end
    player.Functions.SetInventory(kept)
end

function Inventory.GetItemLabel(item)
    local data = QBCore and QBCore.Shared.Items[item]
    return data and data.label or item
end

function Inventory.ItemExists(item)
    return QBCore and QBCore.Shared.Items[item] ~= nil or false
end
