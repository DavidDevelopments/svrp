if (GetResourceState('qs-inventory') ~= "started") then
    return
end
print("^2[MDT Bridge]^7 Detected Inventory: ^5qs-inventory^7")

function HasItem(source, item)
    return exports['qs-inventory']:GetItemTotalAmount(source, item) > 0
end

function getStashItems(stashId)
    if not stashId or stashId == "" then return {} end
    local stashItems = exports['qs-inventory']:GetStashItems(stashId)
    if not stashItems or (type(stashItems) == "table" and next(stashItems) == nil) then
        stashItems = exports['qs-inventory']:GetStashItems("Stash_" .. stashId)
    end
    return stashItems or {}
end

RegisterNetEvent('kartik-mdt:server:loadEvidenceStashes', function(stashId, owner)
    local src = source
    exports['qs-inventory']:RegisterStash(src, stashId, 50, 10000)
    exports['qs-inventory']:OpenInventory('stash', stashId, {
        maxWeight = 10000,
        maxSlots = 50
    }, src)
end)

if Config.Utils.mdt.itemRequired then
    exports['qs-inventory']:CreateUsableItem(Config.Utils.mdt.item, function(source)
        TriggerClientEvent('kartik-mdt:client:openMDT', source)
    end)
end

if Config.Utils.dispatch.itemRequired then
    exports['qs-inventory']:CreateUsableItem(Config.Utils.dispatch.item, function(source)
        TriggerClientEvent('kartik-mdt:client:openDispatch', source)
    end)
end

exports['qs-inventory']:CreateUsableItem(Config.Utils.tracker.item, function(source, item)
    local source = source
    local PlayerData = GetPlayerData(source)
    if not PlayerData or not PlayerData.citizenId then
        print("Error: PlayerData is nil or citizenId is missing for source: " .. tostring(source))
        return
    end

    local label = PlayerData.name
    local job = PlayerData.jobData.name
    TogglePlayer(source, label, job, PlayerData.citizenId)
end)

AddEventHandler('qb-inventory:client:itemRemoved', function(source, item, amount, totalAmount)
    if item == Config.Utils.tracker.item then
        TriggerServerEvent('kartik-mdt:server:removePlayerBlip')
    end
end) 

function GetItemImage(name)
    return 'https://cfx-nui-qs-inventory/html/images/'..name..'.png'
end