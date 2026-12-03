local resource = Bridge.DetectInventory()
if resource ~= 'codem-inventory' and resource ~= 'codem-inventoryv2' then return end
Bridge = Bridge or {}
if Bridge.Inventory then return end

local codem = exports[resource]
local Inventory = { name = resource }
Bridge.Inventory = Inventory

function Inventory.AddItem(src, item, count, metadata)
    return codem:AddItem(src, item, count or 1, nil, metadata) ~= false
end

function Inventory.RemoveItem(src, item, count, metadata, slot)
    return codem:RemoveItem(src, item, count or 1, slot) ~= false
end

function Inventory.GetItems(src, item)
    local list = {}
    for _, data in pairs(codem:GetInventory(nil, src) or {}) do
        if data and data.name == item then
            list[#list + 1] = { slot = data.slot, count = data.amount or 1, metadata = data.info or {} }
        end
    end
    return list
end

function Inventory.GetItemCount(src, item)
    return codem:GetItemsTotalAmount(src, item) or 0
end

function Inventory.SetMetadata(src, slot, metadata)
    codem:SetItemMetadata(src, slot, metadata)
end

function Inventory.CanCarry() return true end

function Inventory.RegisterUsableItem(item, cb)
    Bridge.Framework.CreateUsableItem(item, cb)
end

function Inventory.RegisterStash() end

function Inventory.OpenStash(src, id, label, slots, weight)
    TriggerClientEvent('kartik-ambulancejob:bridge:openStash', src, id, label, slots, weight)
end

local function stashItems(id)
    local ok, items = pcall(function() return codem:GetStashItems(id) end)
    return ok and type(items) == 'table' and items or nil
end

function Inventory.GetStashItemCount(id, item)
    local total = 0
    for _, data in pairs(stashItems(id) or {}) do
        if type(data) == 'table' and data.name == item then total = total + (data.amount or data.count or 1) end
    end
    return total
end

function Inventory.RemoveStashItem(id, item, count)
    local items = stashItems(id)
    if not items then return false end
    local left = count or 1
    for key, data in pairs(items) do
        if left <= 0 then break end
        if type(data) == 'table' and data.name == item then
            local amount = data.amount or data.count or 1
            local take = math.min(amount, left)
            left = left - take
            if amount - take <= 0 then
                items[key] = nil
            elseif data.amount then
                data.amount = amount - take
            else
                data.count = amount - take
            end
        end
    end
    if left > 0 then return false end
    local ok = pcall(function() codem:UpdateStash(id, items) end)
    return ok
end

--- codem has no stash add export: the item goes into the first free slot and the stash is saved back
function Inventory.AddStashItem(id, item, count, slots)
    local items = stashItems(id) or {}
    for slot = 1, slots or 50 do
        if not items[slot] and not items[tostring(slot)] then
            items[tostring(slot)] = { name = item, amount = count or 1, info = {}, slot = slot, label = Inventory.GetItemLabel(item) }
            return pcall(function() codem:UpdateStash(id, items) end)
        end
    end
    return false
end

--- codem's ClearInventory has no keep list: remember the kept items, clear, then give them back
function Inventory.ClearInventory(src, keep)
    local keepSet, kept = {}, {}
    for _, name in ipairs(keep or {}) do keepSet[name] = true end
    if next(keepSet) then
        for _, data in pairs(codem:GetInventory(nil, src) or {}) do
            if data and keepSet[data.name] then kept[#kept + 1] = data end
        end
    end
    codem:ClearInventory(src)
    for _, data in ipairs(kept) do
        codem:AddItem(src, data.name, data.amount or 1, data.slot, data.info)
    end
end

function Inventory.GetItemLabel(item)
    local items = codem:GetItemList()
    return items and items[item] and items[item].label or item
end

function Inventory.ItemExists(item)
    local items = codem:GetItemList()
    return items and items[item] ~= nil
end
