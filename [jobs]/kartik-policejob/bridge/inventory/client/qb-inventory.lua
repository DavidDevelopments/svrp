if GetResourceState('qb-inventory') ~= 'started' and GetResourceState('ps-inventory') ~= 'started' and GetResourceState('lj-inventory') ~= 'started' then return end
local inventoryName = 'qb-inventory'
if (GetResourceState('ps-inventory') == "started") then inventoryName = 'ps-inventory' end
if (GetResourceState('lj-inventory') == "started") then inventoryName = 'lj-inventory' end

function HasItem(item, count)
    return exports[inventoryName]:HasItem(item, count or 1)
end

exports('HasItem', HasItem)

function GetItemImage(name)
     return 'https://cfx-nui-qb-inventory/html/images/'..name..'.png'
end

function GetItemLabel(name)
    local items = nil

    local success, result = pcall(function()
        return exports[inventoryName]:Items()
    end)

    if success and result and result[name] then
        return result[name].label or name
    end

    if QBCore and QBCore.Shared and QBCore.Shared.Items and QBCore.Shared.Items[name] then
        return QBCore.Shared.Items[name].label
    end

    return name
end
exports('GetItemLabel', GetItemLabel)

function GetItemCount(item)
    if exports[inventoryName]:HasItem(item, 1) then
        return 1 
    end
    return 0
end

function Search(item)
    return GetItemCount(item)
end

function GetSlot(item)
    local p = QBCore.Functions.GetPlayerData()
    if p and p.items then
        if type(item) == 'number' then
            local itemData = p.items[item]
            if itemData then
                -- Normalize for cross-framework compatibility
                itemData.count = itemData.amount
                itemData.metadata = itemData.info
                return itemData
            end
        else
            for slot, itemData in pairs(p.items) do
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
    return 'https://cfx-nui-' .. inventoryName .. '/html/images/'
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
    TriggerEvent('qb-weapons:client:SetCurrentWeapon', nil, false)
    SetCurrentPedWeapon(PlayerPedId(), `WEAPON_UNARMED`, true)
end
exports('HolsterWeapon', HolsterWeapon)
