if GetResourceState('qb-inventory') ~= 'started' and GetResourceState('ps-inventory') ~= 'started' and GetResourceState('lj-inventory') ~= 'started' then return end
local inventoryName = 'qb-inventory'
if (GetResourceState('ps-inventory') == "started") then inventoryName = 'ps-inventory' end
if (GetResourceState('lj-inventory') == "started") then inventoryName = 'lj-inventory' end

function GetItemImage(name)
     return 'https://cfx-nui-qb-inventory/html/images/'..name..'.png'
end

function GiveItem(source, item, quantity, info)
    return exports[inventoryName]:AddItem(source, item, quantity, false, info)
end

function RemoveItem(source, item, quantity)
    return exports[inventoryName]:RemoveItem(source, item, quantity, false)
end

function HasItem(source, item, quantity)
     return exports[inventoryName]:HasItem(source, item, quantity or 1)
end

function GetInventoryItemsBySource(source)
    local Player = QBCore.Functions.GetPlayer(source)
    if Player and Player.PlayerData.items then
        local items = {}
        for slot, itemData in pairs(Player.PlayerData.items) do
            itemData.count = itemData.amount
            itemData.metadata = itemData.info
            items[slot] = itemData
        end
        return items
    end
    return {}
end

function GetTotalStashItems(stashIds)
    local total = 0
    if type(stashIds) ~= 'table' then stashIds = {stashIds} end
    local processed = {}
    for _, id in ipairs(stashIds) do
        if not processed[id] then
            processed[id] = true
            local stashItems = exports[inventoryName]:GetInventory(id)
            if stashItems and stashItems.items then
                for _, item in pairs(stashItems.items) do
                    total = total + (item.amount or 0)
                end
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
    local stashItems = exports[inventoryName]:GetInventory(stashId)
    return stashItems and stashItems.items or {}
end


function GetStashItems(stashIds)
    local grouped = {}
    if type(stashIds) ~= 'table' then stashIds = {stashIds} end
    
    local processed = {}
    for _, id in ipairs(stashIds) do
        if not processed[id] then
            processed[id] = true
            local stashItems = exports[inventoryName]:GetInventory(id)
            if stashItems and stashItems.items then
                for _, item in pairs(stashItems.items) do
                    if not grouped[item.name] then
                        grouped[item.name] = {
                            id = item.name,
                            label = item.label or item.name,
                            amount = 0,
                            price = 0,
                            image = GetItemImage(item.name)
                        }
                    end
                    grouped[item.name].amount = grouped[item.name].amount + (item.amount or 0)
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
    return QBCore.Shared.Items[item]
end

function CreateUseableItem(item, type, callback, ...)
    local extraArgs = {...}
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
    local data = { label = 'Stash #'..stashId, maxweight = data.maxweight, slots = data.slots }
    exports[inventoryName]:OpenInventory(source, stashId, data)
end)

function AddItemToStash(stashId, item, count)
    return exports[inventoryName]:AddItem(stashId, item, count, false)
end

function RemoveItemFromStash(stashId, item, count)
    return exports[inventoryName]:RemoveItem(stashId, item, count, false)
end

function Search(source, item)
    local Player = QBCore.Functions.GetPlayer(source)
    local count = 0
    if Player and Player.PlayerData.items then
        for _, itemData in pairs(Player.PlayerData.items) do
            if itemData.name == item then
                count = count + (itemData.amount or 0)
            end
        end
    end
    return count
end

function GetSlot(source, item)
    local Player = QBCore.Functions.GetPlayer(source)
    if Player and Player.PlayerData.items then
        if type(item) == 'number' then
            local itemData = Player.PlayerData.items[item]
            if itemData then
                -- Normalize for cross-framework compatibility
                itemData.count = itemData.amount
                itemData.metadata = itemData.info
                return itemData
            end
        else
            for slot, itemData in pairs(Player.PlayerData.items) do
                if itemData.name == item then
                    -- Normalize for cross-framework compatibility
                    itemData.count = itemData.amount
                    itemData.metadata = itemData.info
                    return itemData
                end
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

function RegisterStash()
    return true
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
exports('Search', Search)
exports('GetSlot', GetSlot)
exports('SetMetadata', SetMetadata)

function OpenDutyBelt(source, stashId, label, slots, maxWeight)
    local data = { label = label, maxweight = maxWeight, slots = slots }
    exports[inventoryName]:OpenInventory(source, stashId, data)
end

function SearchPlayer(officer, target)
    if not officer or not target or officer == target then
        return false
    end

    local Officer = QBCore.Functions.GetPlayer(officer)
    local Target = QBCore.Functions.GetPlayer(target)

    if not Officer or not Target then
        return false
    end

    local officerPed = GetPlayerPed(officer)
    local targetPed = GetPlayerPed(target)

    if officerPed <= 0 or targetPed <= 0 then
        return false
    end

    local officerCoords = GetEntityCoords(officerPed)
    local targetCoords = GetEntityCoords(targetPed)

    if #(officerCoords - targetCoords) > 3.0 then
        return false
    end

    exports[inventoryName]:OpenInventoryById(officer, target)
    return true
end

function ClearStash(stashId)
    TriggerEvent('qb-inventory:server:SaveStashItems', stashId, {})
end

function OpenTemporaryStash(source, label, slots, weight)
    local stashId = 'police_trash_' .. math.random(111111, 999999)
    local data = { label = label, maxweight = weight, slots = slots }
    exports[inventoryName]:OpenInventory(source, stashId, data)
    return stashId
end

exports('OpenDutyBelt', OpenDutyBelt)
exports('SearchPlayer', SearchPlayer)
exports('ClearStash', ClearStash)
exports('OpenTemporaryStash', OpenTemporaryStash)

RegisterNetEvent('qb-inventory:server:SaveStashItems', function(stashId, items)
    local src = source
    if items and next(items) ~= nil then
        TriggerEvent('kartik-policejob:server:stashClosed', stashId, src)
    end
end)
