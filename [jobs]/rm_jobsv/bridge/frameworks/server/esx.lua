if string.upper(Config.framework.name) == "AUTO" then
    if GetResourceState("es_extended") == "missing" then
        return
    end
elseif string.upper(Config.framework.name) ~= "ESX" then
    return
end

local ESX = nil

CreateThread(function()
    pcall(function() 
        ESX = exports["es_extended"]:getSharedObject() 
    end)

    if not ESX then
        TriggerEvent("esx:getSharedObject", function(library)
            ESX = library
        end)
    end

    while not madCore do
        Wait(100)
    end

    madCore.selectedFramework = ESX

    madCore.usableItem = ESX.RegisterUsableItem
    madCore.registerCallback = lib.callback.register

    madCore.getPlayerFromIdentifier = function(identifier)
        return ESX.GetPlayerFromIdentifier(identifier)
    end

    madCore.getPlayer = function(playerId)
        local Player = ESX.GetPlayerFromId(playerId)

        if not Player then
            madCore.debug("Player not found.")
            return 
        end

        local self = {}

        self.source = playerId
        self.identifier = Player.getIdentifier()
        self.name = Player.getName()

        self.notification = function(message)
            TriggerClientEvent(("%s:client:showNotification"):format(madCore.scriptName), playerId, message)
        end

        self.getMugshot = function()
            return madCore.fetchMugshot(playerId)
        end

        self.getJob = function()
            return Player.getJob().name
        end

        self.getItem = function(itemName)
            if madCore.inventory == "ox_inventory" then
                return exports.ox_inventory:GetItem(playerId, itemName, nil, false)
            elseif madCore.inventory == "qs-inventory" then
                return exports["qs-inventory"]:GetItem(playerId, itemName)
            elseif madCore.inventory == "origen_inventory" then
                return exports["origen_inventory"]:GetItem(playerId, itemName)
            else
                return Player.getInventoryItem(itemName)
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
                return Player.getInventoryItem(itemName).count
            end
        end

        self.hasItem = function(itemName, amount)
            if madCore.inventory == "ox_inventory" then
                local itemAmount = exports.ox_inventory:GetItem(playerId, itemName, nil, true)
                return itemAmount and itemAmount >= (amount or 1) or nil
            elseif madCore.inventory == "qs-inventory" then
                local item = Player.getInventoryItem(itemName) or nil
                return item and item.amount >= (amount or 1) or nil
            elseif madCore.inventory == "origen_inventory" then
                local itemAmount = exports["origen_inventory"]:GetItem(playerId, itemName, false, true)
                return itemAmount and itemAmount >= (amount or 1) or nil
            else
                local item = Player.getInventoryItem(itemName) or nil
                return item and item.count >= (amount or 1) or nil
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
                return Player.addInventoryItem(itemName, amount)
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
                return Player.removeInventoryItem(itemName, amount)
            end
        end

        self.getMoney = function(moneyType)
            if Config.moneyOptions.moneyIsItem then
                return self.getItemAmount(Config.moneyOptions.moneyName)
            end
            return Player.getAccount(Config.moneyOptions.moneyName).money
        end

        self.addMoney = function(amount, moneyType)
            if Config.moneyOptions.moneyIsItem then
                return self.addItem(Config.moneyOptions.moneyName, amount)
            end
            return Player.addAccountMoney(Config.moneyOptions.moneyName, amount)
        end

        self.removeMoney = function(amount, moneyType)
            if Config.moneyOptions.moneyIsItem then
                return self.removeItem(Config.moneyOptions.moneyName, amount)
            end
            return Player.removeAccountMoney(Config.moneyOptions.moneyName, amount)
        end

        return self
    end
end)
