if string.upper(Config.framework.name) == "AUTO" then
    if GetResourceState("es_extended") == "missing" then
        return
    end
elseif string.upper(Config.framework.name) ~= "ESX" then
    return
end

local ESX = nil

CreateThread(function()
    while not ESX do
        pcall(function() 
            ESX = exports["es_extended"]:getSharedObject() 
        end)
    
        if not ESX then
            TriggerEvent("esx:getSharedObject", function(library)
                ESX = library
            end)
        end
        Wait(1)
    end

    while not madCore do
        Wait(10)
    end

    while madCore.playerData.identifier == nil do
        madCore.playerData = ESX.GetPlayerData()
        Wait(100)
    end

    madCore.identifier = madCore.playerData.identifier

    madCore.showNotify = function(msg, typ)
        if Config.framework.useOxNotify then
            return lib.notify({
                description = msg,
                type = typ
            })
        end
        ESX.ShowNotification(msg)
    end
end)

RegisterNetEvent('esx:setJob', function(job)
    madCore.playerData.job = job
end)