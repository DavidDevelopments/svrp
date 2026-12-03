if Config.Framework == 'qbox' then
    local PlayerData = exports.qbx_core:GetPlayerData()

    function GetJob()
        return PlayerData.job.name
    end

    function HasLicense(name)
        return PlayerData.metadata.licences[name]
    end

    RegisterNetEvent('QBCore:Player:SetPlayerData', function(val)
        PlayerData = val
        if PlayerData.metadata and (PlayerData.metadata.inlaststand or PlayerData.metadata.isdead) then
            exports['cad-identity']:closeIdentity()
        end
    end)
end

if Config.Framework == 'qb' then
    local QBCore = exports['qb-core']:GetCoreObject()
    local PlayerData = QBCore.Functions.GetPlayerData()

    function GetJob()
        return PlayerData.job.name
    end

    function HasLicense(name)
        return PlayerData.metadata.licences[name]
    end

    RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
        PlayerData = QBCore.Functions.GetPlayerData()
    end)

    RegisterNetEvent('QBCore:Player:SetPlayerData', function(val)
        PlayerData = val
        if PlayerData.metadata and (PlayerData.metadata.inlaststand or PlayerData.metadata.isdead) then
            exports['cad-identity']:closeIdentity()
        end
    end)
end

if Config.Framework == 'esx' then
    local ESX = exports.es_extended:getSharedObject()

    function GetJob()
        local data = ESX.GetPlayerData()
        return data.job.name
    end

    function HasLicense(name)
        ESX.TriggerServerCallback('esx_license:getLicense', function(data)
            return data
        end, name)
    end
end

AddStateBagChangeHandler('invOpen', nil, function(_, _, value)
    if value then exports['cad-identity']:closeIdentity() end
end)

AddStateBagChangeHandler('inv_busy', ('player:%s'):format(cache.serverId), function(_, _, value)
    if value then exports['cad-identity']:closeIdentity() end
end)