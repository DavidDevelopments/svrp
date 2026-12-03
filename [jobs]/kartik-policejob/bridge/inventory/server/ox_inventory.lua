if GetResourceState('ox_inventory') ~= 'started' then return end

function GetItemImage(name)
    return 'https://cfx-nui-ox_inventory/web/images/'..name..'.png'
end


function GiveItem(source, item, quantity, info, slot)
    return exports.ox_inventory:AddItem(source, item, quantity or 1, info, slot)
end

function RemoveItem(source, item, quantity, metadata, slot)
    return exports.ox_inventory:RemoveItem(source, item, quantity or 1, metadata, slot)
end

function HasItem(source, item, quantity)
    return exports.ox_inventory:GetItemCount(source, item) >= (quantity or 1)
end

function GetInventoryItemsBySource(source)
    return exports.ox_inventory:GetInventoryItems(source)
end

function GetInventoryItemsFromStash(data)
    local id = data
    if type(data) == 'table' then
        id = data.name or (data.owner and data.id and (data.owner .. '_' .. data.id))
    end
    return exports.ox_inventory:GetInventoryItems(id)
end


function GetItemData(item)
    return exports.ox_inventory:Items(item)
end

function RegisterStash(id, label, slots, weight, owner)
    exports.ox_inventory:RegisterStash(id, label, slots, weight, owner)
end

local function qbUseable(item, fn)
    QBCore.Functions.CreateUseableItem(item, fn)
end

function GetTotalStashItems(stashIds)
    local total = 0
    if type(stashIds) ~= 'table' then stashIds = {stashIds} end
    local processed = {}
    for _, id in ipairs(stashIds) do
        if not processed[id] then
            processed[id] = true
            local items = exports.ox_inventory:GetInventoryItems(id)
            if items then
                for _, item in pairs(items) do
                    total = total + (item.count or 0)
                end
            end
        end
    end
    return total
end

function GetStashItems(stashIds)
    local grouped = {}
    if type(stashIds) ~= 'table' then stashIds = {stashIds} end
    
    local processed = {}
    for _, id in ipairs(stashIds) do
        if not processed[id] then
            processed[id] = true
            local items = exports.ox_inventory:GetInventoryItems(id)
            if items then
                for _, item in pairs(items) do
                    if not grouped[item.name] then
                        grouped[item.name] = {
                            id = item.name,
                            label = item.label,
                            amount = 0,
                            price = 0,
                            image = GetItemImage(item.name)
                        }
                    end
                    grouped[item.name].amount = grouped[item.name].amount + (item.count or 0)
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

-- Ox and Qbox (usually via qbx_core) use items slightly differently, 
-- but we can use this wrapper for cross-framework compatibility.
function CreateUseableItem(item, type, callback, ...)
    local extraArgs = {...}
    if type == 'client' then
        if GetResourceState('qbx_core') == 'started' then
            exports.qbx_core:CreateUseableItem(item, function(source, itemData)
                if #extraArgs > 0 then
                    TriggerClientEvent(callback, source, table.unpack(extraArgs))
                else
                    TriggerClientEvent(callback, source, itemData)
                end
            end)
        elseif GetResourceState('qb-core') == 'started' then
            qbUseable(item, function(source, itemData)
                if #extraArgs > 0 then
                    TriggerClientEvent(callback, source, table.unpack(extraArgs))
                else
                    TriggerClientEvent(callback, source, itemData)
                end
            end)
        elseif GetResourceState('es_extended') == 'started' then
            ESX.RegisterUsableItem(item, function(source, itemName, item)
                if #extraArgs > 0 then
                    TriggerClientEvent(callback, source, table.unpack(extraArgs))
                else
                    TriggerClientEvent(callback, source, item)
                end
            end)
        end
    else
        if GetResourceState('qbx_core') == 'started' then
            exports.qbx_core:CreateUseableItem(item, callback)
        elseif GetResourceState('qb-core') == 'started' then
            qbUseable(item, callback)
        elseif GetResourceState('es_extended') == 'started' then
            ESX.RegisterUsableItem(item, callback)
        end
    end
end

RegisterNetEvent('kartik-policejob:server:loadStash', function(stashId, data)
	exports.ox_inventory:RegisterStash(stashId, stashId, data.slots or 50, data.maxWeight or 100000, false, false)
end)

function AddItemToStash(stashId, item, count)
    return exports.ox_inventory:AddItem(stashId, item, count)
end

function RemoveItemFromStash(stashId, item, count)
    return exports.ox_inventory:RemoveItem(stashId, item, count)
end

function Search(source, item)
    return exports.ox_inventory:Search(source, 'count', item)
end

function GetSlot(source, item)
    local slotData = exports.ox_inventory:GetSlot(source, item)
    if slotData then
        -- Normalize for cross-framework compatibility
        slotData.amount = slotData.count
        slotData.info = slotData.metadata
    end
    return slotData
end

function SetMetadata(source, slot, metadata)
    return exports.ox_inventory:SetMetadata(source, slot, metadata)
end

local cachedItems = nil

function GetItemLabel(name)
    if not cachedItems then
        cachedItems = exports.ox_inventory:Items()
    end

    if cachedItems and cachedItems[name] then
        return cachedItems[name].label
    end
    return name
end

exports('GetItemLabel', GetItemLabel)
exports('GetItemImage', GetItemImage)
exports('GiveItem', GiveItem)
exports('HasItem', HasItem)
exports('RemoveItem', RemoveItem)
exports('GetInventoryItemsBySource', GetInventoryItemsBySource)
exports('GetInventoryItemsFromStash', GetInventoryItemsFromStash)
exports('GetItemData', GetItemData)
exports('RegisterStash', RegisterStash)
exports('GetTotalStashItems', GetTotalStashItems)
exports('GetStashItems', GetStashItems)
exports('CreateUseableItem', CreateUseableItem)
exports('AddItemToStash', AddItemToStash)
exports('RemoveItemFromStash', RemoveItemFromStash)
exports('Search', Search)
exports('GetSlot', GetSlot)
exports('SetMetadata', SetMetadata)

function OpenDutyBelt(source, stashId, label, slots, maxWeight)
    exports.ox_inventory:RegisterStash(stashId, label, slots, maxWeight, false)
    TriggerClientEvent('ox_inventory:openInventory', source, 'stash', stashId)
end

function SearchPlayer(officer, target)
    if exports.ox_inventory and exports.ox_inventory.forceOpenInventory then
        exports.ox_inventory:forceOpenInventory(officer, 'player', target)
    else
        TriggerClientEvent('ox_inventory:client:openInventory', officer, 'player', target)
    end
end

function ClearStash(stashId)
    exports.ox_inventory:ClearStash(stashId)
end

function OpenTemporaryStash(source, label, slots, weight)
    local stashId = exports.ox_inventory:CreateTemporaryStash({
        label = label,
        slots = slots,
        maxWeight = weight,
    })
    if stashId then
        TriggerClientEvent('ox_inventory:openInventory', source, 'stash', stashId)
        return stashId
    end
    return nil
end

exports('OpenDutyBelt', OpenDutyBelt)
exports('SearchPlayer', SearchPlayer)
exports('ClearStash', ClearStash)
exports('OpenTemporaryStash', OpenTemporaryStash)

