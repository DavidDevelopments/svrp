if GetResourceState('tgiann-inventory') ~= 'started' then return end

local QBCore = exports['qb-core']:GetCoreObject()

function GetItemImage(name)
    return 'https://cfx-nui-inventory_images/images/' .. name .. '.png'
end

function GiveItem(source, item, quantity, info, slot)
    return exports['tgiann-inventory']:AddItem(source, item, quantity or 1, slot or false, info)
end

function RemoveItem(source, item, quantity, metadata, slot)
    return exports['tgiann-inventory']:RemoveItem(source, item, quantity or 1, slot or false)
end

function HasItem(source, item, quantity)
    local qty = quantity or 1
    local items = GetInventoryItemsBySource(source)
    local total = 0
    for _, itemData in pairs(items) do
        if itemData and itemData.name == item then
            total = total + (tonumber(itemData.amount or itemData.count) or 0)
        end
    end
    return total >= qty
end

function GetInventoryItemsBySource(source)
    local success, items = pcall(function()
        return exports['tgiann-inventory']:GetPlayerItems(source)
    end)
    if success and items then
        if type(items) == 'table' then
            if items.items and type(items.items) == 'table' then
                return items.items
            else
                return items
            end
        end
    end
    return {}
end

local function GetSecondaryItems(id)
    local success, stashItems = pcall(function()
        return exports['tgiann-inventory']:GetSecondaryInventoryItems("stash", id)
    end)
    if success and stashItems then
        if type(stashItems) == 'table' then
            if stashItems.items and type(stashItems.items) == 'table' then
                return stashItems.items
            else
                return stashItems
            end
        end
    end
    return {}
end

function GetTotalStashItems(stashIds)
    local total = 0
    if type(stashIds) ~= 'table' then stashIds = { stashIds } end
    local processed = {}
    for _, id in ipairs(stashIds) do
        if not processed[id] then
            processed[id] = true
            local items = GetSecondaryItems(id)
            for _, item in pairs(items) do
                total = total + (item.amount or item.count or 0)
            end
        end
    end
    return total
end

function GetInventoryItemsFromStash(data)
    local stashId = data
    if type(data) == 'table' then
        stashId = data.name or (data.owner and data.id and (data.owner .. '_' .. data.id))
    end
    return GetSecondaryItems(stashId)
end


function GetStashItems(stashIds)
    local grouped = {}
    if type(stashIds) ~= 'table' then stashIds = { stashIds } end
    
    local processed = {}
    for _, id in ipairs(stashIds) do
        if not processed[id] then
            processed[id] = true
            local items = GetSecondaryItems(id)
            for _, item in pairs(items) do
                local name = item.name or item.id
                if name then
                    if not grouped[name] then
                        grouped[name] = {
                            id = name,
                            label = item.label or name,
                            amount = 0,
                            price = 0,
                            image = GetItemImage(name)
                        }
                    end
                    grouped[name].amount = grouped[name].amount + (item.amount or item.count or 0)
                end
            end
        end
    end

    local itemsList = {}
    for _, itemData in pairs(grouped) do
        table.insert(itemsList, itemData)
    end
    return itemsList
end

function GetItemData(item)
    if QBCore and QBCore.Shared and QBCore.Shared.Items then
        return QBCore.Shared.Items[item]
    end
    return nil
end

function CreateUseableItem(item, type, callback, ...)
    local extraArgs = { ... }
    if type == 'client' then
        QBCore.Functions.CreateUseableItem(item, function(source, itemData)
            if #extraArgs > 0 then
                TriggerClientEvent(callback, source, table.unpack(extraArgs))
            else
                TriggerClientEvent(callback, source, itemData)
            end
        end)
    else
        QBCore.Functions.CreateUseableItem(item, callback)
    end
end

RegisterNetEvent('kartik-policejob:server:loadStash', function(stashId, data)
    local src = source
    if not stashId or type(stashId) ~= 'string' or #stashId > 100 then return end
    if not data or type(data) ~= 'table' then data = {} end
    exports['tgiann-inventory']:RegisterStash({
        stashName = stashId,
        label = 'Stash #' .. stashId,
        maxWeight = data.maxweight or 100000,
        slots = data.slots or 50,
    })
    exports['tgiann-inventory']:OpenInventory(src, 'stash', stashId, {
        maxweight = data.maxweight or 100000,
        slots = data.slots or 50,
    })
end)

RegisterNetEvent('kartik-policejob:server:setMetadata', function(slot, metadata)
    local src = source
    if not slot or type(slot) ~= 'number' then return end
    if not metadata or type(metadata) ~= 'table' then return end
    SetMetadata(src, slot, metadata)
end)

function AddItemToStash(stashId, item, count)
    return exports['tgiann-inventory']:AddItemToSecondaryInventory("stash", stashId, item, count or 1)
end

function RemoveItemFromStash(stashId, item, count)
    return exports['tgiann-inventory']:RemoveItemFromSecondaryInventory("stash", stashId, item, count or 1)
end

function Search(source, item)
    local items = GetInventoryItemsBySource(source)
    local count = 0
    for _, itemData in pairs(items) do
        if itemData and itemData.name == item then
            count = count + (tonumber(itemData.amount or itemData.count) or 0)
        end
    end
    return count
end

function GetSlot(source, item)
    local items = GetInventoryItemsBySource(source)
    if type(item) == 'number' then
        local itemData = items[item] or items[tostring(item)]
        if itemData then
            itemData.count = itemData.amount or itemData.count
            itemData.metadata = itemData.info or itemData.metadata
            return itemData
        end
    else
        for slot, itemData in pairs(items) do
            if itemData.name == item then
                itemData.count = itemData.amount or itemData.count
                itemData.metadata = itemData.info or itemData.metadata
                return itemData
            end
        end
    end
    return nil
end

function SetMetadata(source, slot, metadata)
    local Player = QBCore.Functions.GetPlayer(source)
    if Player and Player.PlayerData.items and Player.PlayerData.items[slot] then
        Player.PlayerData.items[slot].info = metadata
        Player.Functions.SetInventory(Player.PlayerData.items)
        return true
    end
    return false
end

function RegisterStash(id, label, slots, weight, owner)
    exports['tgiann-inventory']:RegisterStash({
        stashName = id,
        label = label or id,
        maxWeight = weight or 100000,
        slots = slots or 50,
    })
end

exports('GetItemImage', GetItemImage)
exports('GiveItem', GiveItem)
exports('HasItem', HasItem)
exports('RemoveItem', RemoveItem)
exports('GetInventoryItemsBySource', GetInventoryItemsBySource)
exports('GetItemData', GetItemData)
exports('GetInventoryItemsFromStash', GetInventoryItemsFromStash)
exports('GetTotalStashItems', GetTotalStashItems)
exports('GetStashItems', GetStashItems)
exports('AddItemToStash', AddItemToStash)
exports('RemoveItemFromStash', RemoveItemFromStash)
exports('CreateUseableItem', CreateUseableItem)
exports('RegisterStash', RegisterStash)
exports('Search', Search)
exports('GetSlot', GetSlot)
exports('SetMetadata', SetMetadata)

function OpenDutyBelt(source, stashId, label, slots, maxWeight)
    exports['tgiann-inventory']:RegisterStash({
        stashName = stashId,
        label = label,
        maxWeight = maxWeight,
        slots = slots,
    })
    exports['tgiann-inventory']:OpenInventory(source, 'stash', stashId, {
        maxweight = maxWeight,
        slots = slots,
    })
end

function SearchPlayer(officer, target)
    exports['tgiann-inventory']:OpenInventory(officer, 'player', target)
end

function ClearStash(stashId)
    -- Stub for tgiann-inventory
end

function OpenTemporaryStash(source, label, slots, weight)
    local stashId = 'police_trash_' .. math.random(111111, 999999)
    exports['tgiann-inventory']:RegisterStash({
        stashName = stashId,
        label = label,
        maxWeight = weight,
        slots = slots,
    })
    exports['tgiann-inventory']:OpenInventory(source, 'stash', stashId, {
        maxweight = weight,
        slots = slots,
    })
    return stashId
end

exports('OpenDutyBelt', OpenDutyBelt)
exports('SearchPlayer', SearchPlayer)
exports('ClearStash', ClearStash)
exports('OpenTemporaryStash', OpenTemporaryStash)