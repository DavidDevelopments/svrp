if Bridge.DetectInventory() ~= 'qs-inventory' then return end
Bridge = Bridge or {}
if Bridge.Inventory then return end

local qs = exports['qs-inventory']
local Inventory = { name = 'qs-inventory' }
Bridge.Inventory = Inventory

function Inventory.AddItem(src, item, count, metadata)
    return qs:AddItem(src, item, count or 1, nil, metadata) ~= false
end

function Inventory.RemoveItem(src, item, count, metadata, slot)
    return qs:RemoveItem(src, item, count or 1, slot, metadata) ~= false
end

function Inventory.GetItems(src, item)
    local list = {}
    for _, data in pairs(qs:GetInventory(src) or {}) do
        if data and data.name == item then
            list[#list + 1] = { slot = data.slot, count = data.amount or 1, metadata = data.info or {} }
        end
    end
    return list
end

function Inventory.GetItemCount(src, item)
    return qs:GetItemTotalAmount(src, item) or 0
end

function Inventory.SetMetadata(src, slot, metadata)
    qs:SetItemMetadata(src, slot, metadata)
end

function Inventory.CanCarry(src, item, count)
    return qs:CanCarryItem(src, item, count or 1) ~= false
end

function Inventory.RegisterUsableItem(item, cb)
    qs:CreateUsableItem(item, function(src, data)
        cb(src, data and data.slot, data and data.info)
    end)
end

function Inventory.RegisterStash() end

function Inventory.OpenStash(src, id, label, slots, weight)
    TriggerClientEvent('kartik-ambulancejob:bridge:openStash', src, id, label, slots, weight)
end

function Inventory.GetStashItemCount(id, item)
    local ok, items = pcall(function() return qs:GetStashItems(id) end)
    if not ok or not items then return 0 end
    local total = 0
    for _, data in pairs(items) do
        if data.name == item then total = total + (data.amount or 1) end
    end
    return total
end

function Inventory.RemoveStashItem(id, item, count)
    local ok = pcall(function() qs:RemoveItemIntoStash(id, item, count or 1) end)
    return ok
end

function Inventory.AddStashItem(id, item, count, slots, weight)
    local ok, result = pcall(function() return qs:AddItemIntoStash(id, item, count or 1, nil, nil, slots, weight) end)
    return ok and result ~= false
end

function Inventory.ClearInventory(src, keep)
    qs:ClearInventory(src, keep)
end

function Inventory.GetItemLabel(item)
    local items = qs:GetItemList()
    return items and items[item] and items[item].label or item
end

function Inventory.ItemExists(item)
    local items = qs:GetItemList()
    return items and items[item] ~= nil
end
