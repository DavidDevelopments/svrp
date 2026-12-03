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
        Wait(10)
    end

    while madCore.playerData.citizenid == nil do
        madCore.playerData = QBCore.Functions.GetPlayerData()
        Wait(100)
    end

    madCore.identifier = madCore.playerData.citizenid

    madCore.showNotify = function(msg, typ)
        if Config.framework.useOxNotify then
            return lib.notify({
                description = msg,
                type = typ
            })
        end
        QBCore.Functions.Notify(msg)
    end
end)

RegisterNetEvent('QBCore:Client:OnJobUpdate', function(job)
    madCore.playerData.job = job
end)