if GetResourceState('tgiann-inventory') ~= 'started' then return end

function HasItem(item, count)
    return exports['tgiann-inventory']:HasItem(item, count or 1)
end

exports('HasItem', HasItem)

function GetItemImage(name)
    return 'https://cfx-nui-inventory_images/images/' .. name .. '.png'
end

function GetItemLabel(name)
    local success, result = pcall(function()
        return exports['tgiann-inventory']:GetItemLabel(name)
    end)
    if success and result then
        return result
    end

    if QBCore and QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[name] then
        return QBCore.Shared.Items[name].label
    end

    return name
end

exports('GetItemLabel', GetItemLabel)

function GetItemCount(item)
    local success, result = pcall(function()
        return exports['tgiann-inventory']:GetItemCount(item)
    end)
    if success and result then
        return result
    end
    if exports['tgiann-inventory']:HasItem(item, 1) then
        return 1
    end
    return 0
end

function Search(item)
    return GetItemCount(item)
end

function GetSlot(item)
    local success, result = pcall(function()
        return exports['tgiann-inventory']:GetItemByName(item)
    end)
    if success and result then
        result.count = result.amount
        result.metadata = result.info
        return result
    end

    local p = QBCore.Functions.GetPlayerData()
    if p and p.items then
        if type(item) == 'number' then
            local itemData = p.items[item]
            if itemData then
                itemData.count = itemData.amount
                itemData.metadata = itemData.info
                return itemData
            end
        else
            for slot, itemData in pairs(p.items) do
                if itemData.name == item then
                    itemData.count = itemData.amount
                    itemData.metadata = itemData.info
                    return itemData
                end
            end
        end
    end
    return nil
end

function SetMetadata(slot, metadata)
    TriggerServerEvent('kartik-policejob:server:setMetadata', slot, metadata)
end

function GetInventoryItems()
    local player = QBCore.Functions.GetPlayerData()
    return player.items
end

exports('GetInventoryItems', GetInventoryItems)
exports('GetItemCount', GetItemCount)
exports('Search', Search)
exports('GetSlot', GetSlot)
exports('SetMetadata', SetMetadata)

function GetInventoryImagePrefix()
    return 'https://cfx-nui-inventory_images/images/'
end
exports('GetInventoryImagePrefix', GetInventoryImagePrefix)

RegisterNetEvent('kartik-policejob:client:openStash', function(stashId, data)
    TriggerServerEvent('kartik-policejob:server:loadStash', stashId, data)
end)

function OpenStash(stashId)
    TriggerServerEvent('kartik-policejob:server:loadStash', stashId, {})
end
exports('OpenStash', OpenStash)

-- Holster the equipped weapon and clear the inventory's own weapon state.
function HolsterWeapon()
    SetCurrentPedWeapon(PlayerPedId(), `WEAPON_UNARMED`, true)
end
exports('HolsterWeapon', HolsterWeapon)
