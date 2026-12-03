if string.upper(Config.framework.name) == "AUTO" then
    if GetResourceState("qb-core") == "missing" and GetResourceState("qbx_core") == "missing" then
        return
    end
elseif string.upper(Config.framework.name) ~= "QB" then
    return
end

local QBCore = nil

CreateThread(function()
    pcall(function() 
        QBCore = exports["qb-core"]:GetCoreObject() 
    end)

    if not QBCore then
        pcall(function() 
            QBCore = exports["qb-core"]:GetSharedObject() 
        end)
    end

    if not QBCore then
        TriggerEvent("QBCore:GetObject", function(obj) 
            QBCore = obj 
        end)
    end

    while not madCore do
        Wait(100)
    end

    madCore.selectedFramework = QBCore

    madCore.usableItem = QBCore.Functions.CreateUseableItem
    madCore.registerCallback = lib.callback.register

    madCore.getPlayerFromIdentifier = function(identifier)
        return QBCore.Functions.GetPlayerByCitizenId(identifier)
    end

    madCore.getPlayer = function(playerId)
        local Player = QBCore.Functions.GetPlayer(tonumber(playerId))

        if not Player then
            madCore.debug("Player not found.")
            return 
        end

        local self = {}

        self.source = playerId
        self.identifier = Player.PlayerData.citizenid
        self.name = ("%s %s"):format(Player.PlayerData.charinfo.firstname, Player.PlayerData.charinfo.lastname)

        self.notification = function(message)
            TriggerClientEvent(("%s:client:showNotification"):format(madCore.scriptName), playerId, message)
        end

        self.getMugshot = function()
            return madCore.fetchMugshot(playerId)
        end

        self.getJob = function()
            return Player.PlayerData.job.name
        end

        self.getItem = function(itemName)
            if madCore.inventory == "ox_inventory" then
                return exports.ox_inventory:GetItem(playerId, itemName, nil, false)
            elseif madCore.inventory == "qs-inventory" then
                return exports["qs-inventory"]:GetItem(playerId, itemName)
            elseif madCore.inventory == "origen_inventory" then
                return exports["origen_inventory"]:GetItem(playerId, itemName)
            else
                return Player.Functions.GetItemByName(itemName)
            end
        end

        self.getItemAmount = function(itemName)
            if madCore.inventory == "ox_inventory" then
                return exports.ox_inventory:GetItemCount(playerId, itemName)
            elseif madCore.inventory == "qs-inventory" then
                return exports["qs-inventory"]:GetItemTotalAmount(playerId, itemName)
            elseif madCore.inventory == "origen_inventory" then
                return exports["origen_inventory"]:GetItem(playerId, itemName, false, true)
            else
                return Player.Functions.GetItemByName(itemName).amount or 0
            end
        end

        self.hasItem = function(itemName, amount)
            if madCore.inventory == "ox_inventory" then
                local itemAmount = exports.ox_inventory:GetItem(playerId, itemName, nil, true)
                return itemAmount and itemAmount >= (amount or 1) or nil
            elseif madCore.inventory == "origen_inventory" then
                local itemAmount = exports["origen_inventory"]:GetItem(playerId, itemName, false, true)
                return itemAmount and itemAmount >= (amount or 1) or nil
            else
                local item = Player.Functions.GetItemByName(itemName) or nil
                if item then
                    return item.amount >= (amount or 1)
                end
            end
        end

        self.addItem = function(itemName, amount)
            if madCore.inventory == "ox_inventory" then
                return exports.ox_inventory:AddItem(playerId, itemName, amount)
            elseif madCore.inventory == "qs-inventory" then
                return exports['qs-inventory']:AddItem(playerId, itemName, amount)
            elseif madCore.inventory == "origen_inventory" then
                return exports.origen_inventory:addItem(playerId, itemName, amount)
            else
                return Player.Functions.AddItem(itemName, amount)
            end
        end

        self.removeItem = function(itemName, amount)
            if madCore.inventory == "ox_inventory" then
                return exports.ox_inventory:RemoveItem(playerId, itemName, amount)
            elseif madCore.inventory == "qs-inventory" then
                return exports['qs-inventory']:RemoveItem(playerId, itemName, amount)
            elseif madCore.inventory == "origen_inventory" then
                return exports.origen_inventory:removeItem(playerId , itemName, amount)
            else
                return Player.Functions.RemoveItem(itemName, amount)
            end
        end

        self.getMoney = function(moneyType)
            return Player.PlayerData.money[moneyType or 'cash']
        end

        self.addMoney = function(amount, moneyType)
            return Player.Functions.AddMoney((moneyType or 'cash'), amount)
        end

        self.removeMoney = function(amount, moneyType)
            return Player.Functions.RemoveMoney((moneyType or 'cash'), amount)
        end

        return self
    end
end)
