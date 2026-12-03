if Bridge.DetectInventory() ~= 'origen_inventory' then return end
Bridge = Bridge or {}
if Bridge.Inventory then return end

local origen = exports.origen_inventory
local Inventory = { name = 'origen_inventory' }
Bridge.Inventory = Inventory

function Inventory.AddItem(src, item, count, metadata)
    return origen:addItem(src, item, count or 1, metadata) ~= false
end

function Inventory.RemoveItem(src, item, count, metadata, slot)
    return origen:removeItem(src, item, count or 1, metadata, slot) ~= false
end

function Inventory.GetItems(src, item)
    local list = {}
    for _, data in pairs(origen:getItems(src) or {}) do
        if data and data.name == item then
            list[#list + 1] = { slot = data.slot, count = data.count or data.amount or 1, metadata = data.metadata or data.info or {} }
        end
    end
    return list
end

function Inventory.GetItemCount(src, item)
    return origen:getItemCount(src, item) or 0
end

function Inventory.SetMetadata(src, slot, metadata)
    origen:setMetadata(src, slot, metadata)
end

function Inventory.CanCarry(src, item, count)
    return origen:canCarryItem(src, item, count or 1) ~= false
end

function Inventory.RegisterUsableItem(item, cb)
    Bridge.Framework.CreateUsableItem(item, cb)
end

function Inventory.RegisterStash(id, label, slots, weight)
    origen:registerStash(id, label, slots, weight)
end

function Inventory.OpenStash(src, id, label, slots, weight)
    origen:registerStash(id, label, slots, weight)
    TriggerClientEvent('kartik-ambulancejob:bridge:openStash', src, id, label, slots, weight)
end

function Inventory.GetStashItemCount(id, item)
    return origen:getItemCount(id, item) or 0
end

function Inventory.RemoveStashItem(id, item, count)
    return origen:removeItem(id, item, count or 1) ~= false
end

function Inventory.AddStashItem(id, item, count)
    local ok, result = pcall(function() return origen:addItem(id, item, count or 1) end)
    return ok and result ~= false
end

function Inventory.ClearInventory(src, keep)
    origen:clearInventory(src, keep)
end

function Inventory.GetItemLabel(item)
    local data = origen:getItemData(item)
    return data and data.label or item
end

function Inventory.ItemExists(item)
    return origen:getItemData(item) ~= nil
end
