if Bridge.DetectInventory() ~= 'tgiann-inventory' then return end
Bridge = Bridge or {}
if Bridge.Inventory then return end

local tg = exports['tgiann-inventory']
local Inventory = { name = 'tgiann-inventory' }
Bridge.Inventory = Inventory

function Inventory.AddItem(src, item, count, metadata)
    return tg:AddItem(src, item, count or 1, nil, metadata) ~= false
end

function Inventory.RemoveItem(src, item, count, metadata, slot)
    return tg:RemoveItem(src, item, count or 1, slot, metadata) ~= false
end

function Inventory.GetItems(src, item)
    local list = {}
    for _, data in pairs(tg:GetPlayerItems(src) or {}) do
        if data and data.name == item then
            list[#list + 1] = { slot = data.slot, count = data.amount or data.count or 1, metadata = data.info or data.metadata or {} }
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
    tg:UpdateItemMetadata(src, nil, slot, metadata)
end

function Inventory.CanCarry(src, item, count)
    return tg:CanCarryItem(src, item, count or 1) ~= false
end

function Inventory.RegisterUsableItem(item, cb)
    Bridge.Framework.CreateUsableItem(item, cb)
end

function Inventory.RegisterStash() end

function Inventory.OpenStash(src, id, label, slots, weight)
    tg:ForceOpenInventory(src, 'stash', id, { maxweight = weight, slots = slots, label = label })
end

function Inventory.GetStashItemCount(id, item)
    local ok, items = pcall(function() return tg:GetSecondaryInventoryItems('stash', id) end)
    if not ok or not items then return 0 end
    local total = 0
    for _, data in pairs(items) do
        if data.name == item then total = total + (data.amount or data.count or 1) end
    end
    return total
end

function Inventory.RemoveStashItem(id, item, count)
    local ok = pcall(function() tg:RemoveItemFromSecondaryInventory('stash', id, item, count or 1) end)
    return ok
end

function Inventory.AddStashItem(id, item, count)
    local ok, result = pcall(function() return tg:AddItemToSecondaryInventory('stash', id, item, count or 1) end)
    return ok and result ~= false
end

function Inventory.ClearInventory(src, keep)
    tg:ClearInventory(src, keep)
end

function Inventory.GetItemLabel(item)
    local data = tg:Items(item)
    return data and data.label or item
end

function Inventory.ItemExists(item)
    return tg:Items(item) ~= nil
end
