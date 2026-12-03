if GetResourceState('ox_inventory') ~= 'started' then return end

function HasItem(item, count)
    return exports.ox_inventory:GetItemCount(item) >= (count or 1)
end

exports('HasItem', HasItem)

function GetItemImage(name)
    return 'https://cfx-nui-ox_inventory/web/images/'..name..'.png'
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

function GetItemCount(item, metadata)
    return exports.ox_inventory:GetItemCount(item, metadata or nil) or 0
end

exports('GetItemCount', GetItemCount)

function GetInventoryItems()
    return exports.ox_inventory:GetPlayerItems()
end

function GetSlot(item)
    local items = exports.ox_inventory:GetPlayerItems()
    local slotData = nil
    
    if type(item) == 'number' then
        slotData = items[item]
    else
        for _, v in pairs(items) do
            if v.name == item then
                slotData = v
                break
            end
        end
    end

    if slotData then
        -- Normalize for cross-framework compatibility
        slotData.amount = slotData.count
        slotData.info = slotData.metadata
    end
    return slotData
end

function SetMetadata(slot, metadata)
    TriggerServerEvent('kartik-policejob:server:setMetadata', slot, metadata)
end

function Search(item)
    return exports.ox_inventory:Search('count', item)
end

exports('GetInventoryItems', GetInventoryItems)
exports('Search', Search)
exports('GetSlot', GetSlot)
exports('SetMetadata', SetMetadata)

RegisterNetEvent('kartik-policejob:client:openStash', function(stashId, data)
    if not exports.ox_inventory:openInventory('stash', stashId) then
        TriggerServerEvent('kartik-policejob:server:loadStash', stashId, data)
        exports.ox_inventory:openInventory('stash', stashId)
    end
end)

function OpenStash(stashId)
    exports.ox_inventory:openInventory('stash', stashId)
end

function GetInventoryImagePrefix()
    return 'https://cfx-nui-ox_inventory/web/images/'
end

exports('OpenStash', OpenStash)
exports('GetInventoryImagePrefix', GetInventoryImagePrefix)

-- Holster the equipped weapon and clear the inventory's own weapon state.
function HolsterWeapon()
    TriggerEvent('ox_inventory:disarm', true)
    SetCurrentPedWeapon(PlayerPedId(), `WEAPON_UNARMED`, true)
end
exports('HolsterWeapon', HolsterWeapon)
