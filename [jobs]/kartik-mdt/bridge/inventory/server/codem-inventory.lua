if GetResourceState('codem-inventory') ~= "started" then return end
print("^2[MDT Bridge]^7 Detected Inventory: ^5codem-inventory^7")

local QBCore = exports['qb-core']:GetCoreObject()

if Config.Utils.mdt.itemRequired then
    QBCore.Functions.CreateUseableItem(Config.Utils.mdt.item, function(source, item)
        local Player = QBCore.Functions.GetPlayer(source)
        if not Player.Functions.GetItemByName(item.name) then return end
        TriggerClientEvent('kartik-mdt:client:openMDT', source)
    end)
end

if Config.Utils.dispatch.itemRequired then
    QBCore.Functions.CreateUseableItem(Config.Utils.dispatch.item, function(source, item)
        local Player = QBCore.Functions.GetPlayer(source)
        if not Player.Functions.GetItemByName(item.name) then return end
        TriggerClientEvent('kartik-mdt:client:openDispatch', source)
    end)
end

if Config.Utils.bodycam.itemRequired then
    QBCore.Functions.CreateUseableItem(Config.Utils.bodycam.item, function(source, item)
        local Player = QBCore.Functions.GetPlayer(source)
        if not Player.Functions.GetItemByName(item.name) then return end
        TriggerClientEvent('kartik-mdt:client:ToggleBodycam', source)
    end)
end

QBCore.Functions.CreateUseableItem(Config.Utils.tracker.item, function(source, item)
    local PlayerData = GetPlayerData(source)
    local label = PlayerData.name
    local job = PlayerData.jobData.name
        local citizenId = PlayerData.citizenId
        TogglePlayer(source, label, job, citizenId)
end)

function HasItem(source, item)
    local Player = QBCore.Functions.GetPlayer(source)
    if not Player then return false end
    local itemData = Player.Functions.GetItemByName(item)
    return itemData ~= nil
end

function getStashItems(stashId)
    return exports['codem-inventory']:GetStashItems(stashId)
end

function GetItemImage(name)
     return 'https://cfx-nui-codem-inventory/html/itemimages/'..name..'.png'
end