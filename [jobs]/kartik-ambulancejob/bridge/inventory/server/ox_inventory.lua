if Bridge.DetectInventory() ~= 'ox_inventory' then return end
Bridge = Bridge or {}
if Bridge.Inventory then return end

local ox = exports.ox_inventory
local Inventory = { name = 'ox_inventory' }
Bridge.Inventory = Inventory

function Inventory.AddItem(src, item, count, metadata)
    return ox:AddItem(src, item, count or 1, metadata) == true
end

function Inventory.RemoveItem(src, item, count, metadata, slot)
    return ox:RemoveItem(src, item, count or 1, metadata, slot) == true
end

function Inventory.GetItemCount(src, item)
    return ox:GetItemCount(src, item) or 0
end

function Inventory.GetItems(src, item)
    local list = {}
    for _, slot in pairs(ox:Search(src, 'slots', item) or {}) do
        list[#list + 1] = { slot = slot.slot, count = slot.count, metadata = slot.metadata or {} }
    end
    return list
end

function Inventory.SetMetadata(src, slot, metadata)
    ox:SetMetadata(src, slot, metadata)
end

function Inventory.CanCarry(src, item, count)
    return ox:CanCarryItem(src, item, count or 1) == true
end

function Inventory.RegisterUsableItem(item, cb)
    Bridge.Framework.CreateUsableItem(item, cb)
end

function Inventory.RegisterStash(id, label, slots, weight, owner)
    ox:RegisterStash(id, label, slots, weight, owner)
end

function Inventory.OpenStash(src, id, label, slots, weight, owner)
    ox:RegisterStash(id, label, slots, weight, owner)
    ox:forceOpenInventory(src, 'stash', owner and { id = id, owner = owner } or id)
end

function Inventory.GetStashItemCount(id, item)
    return ox:GetItemCount(id, item) or 0
end

function Inventory.RemoveStashItem(id, item, count)
    return ox:RemoveItem(id, item, count or 1) == true
end

function Inventory.AddStashItem(id, item, count)
    return ox:AddItem(id, item, count or 1) == true
end

function Inventory.ClearInventory(src, keep)
    ox:ClearInventory(src, keep)
end

function Inventory.GetItemLabel(item)
    local data = ox:Items(item)
    return data and data.label or item
end

function Inventory.ItemExists(item)
    return ox:Items(item) ~= nil
end
