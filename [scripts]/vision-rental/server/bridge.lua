Bridge = {}

local function detect()
    if Config.Framework ~= 'auto' then return Config.Framework end
    if GetResourceState('qbx_core') ~= 'missing' then return 'qbx' end
    if GetResourceState('qb-core') ~= 'missing' then return 'qb' end
    if GetResourceState('es_extended') ~= 'missing' then return 'esx' end
    return 'standalone'
end

Bridge.Framework = detect()
local Core

if Bridge.Framework == 'qb' then
    Core = exports['qb-core']:GetCoreObject()
elseif Bridge.Framework == 'esx' then
    Core = exports['es_extended']:getSharedObject()
end

print(('^2[vision-rental]^7 framework: ^3%s^7'):format(Bridge.Framework))

local function getQBPlayer(src)
    if Bridge.Framework == 'qbx' then return exports.qbx_core:GetPlayer(src) end
    return Core and Core.Functions.GetPlayer(src)
end

local function esxAccount(account)
    return account == 'cash' and 'money' or 'bank'
end

function Bridge.GetMoney(src, account)
    if Bridge.Framework == 'qb' or Bridge.Framework == 'qbx' then
        local p = getQBPlayer(src)
        return p and p.PlayerData.money[account] or 0
    elseif Bridge.Framework == 'esx' then
        local x = Core.GetPlayerFromId(src)
        if not x then return 0 end
        local acc = x.getAccount(esxAccount(account))
        return acc and acc.money or 0
    end
    return 0
end

function Bridge.RemoveMoney(src, account, amount, reason)
    if amount <= 0 then return true end
    if Bridge.Framework == 'qb' or Bridge.Framework == 'qbx' then
        local p = getQBPlayer(src)
        if not p or (p.PlayerData.money[account] or 0) < amount then return false end
        return p.Functions.RemoveMoney(account, amount, reason) ~= false
    elseif Bridge.Framework == 'esx' then
        local x = Core.GetPlayerFromId(src)
        if not x then return false end
        local name = esxAccount(account)
        local acc = x.getAccount(name)
        if not acc or acc.money < amount then return false end
        x.removeAccountMoney(name, amount, reason)
        return true
    end
    return true -- standalone: free
end

function Bridge.AddMoney(src, account, amount, reason)
    if amount <= 0 then return end
    if Bridge.Framework == 'qb' or Bridge.Framework == 'qbx' then
        local p = getQBPlayer(src)
        if p then p.Functions.AddMoney(account, amount, reason) end
    elseif Bridge.Framework == 'esx' then
        local x = Core.GetPlayerFromId(src)
        if x then x.addAccountMoney(esxAccount(account), amount, reason) end
    end
end

function Bridge.IsAdmin(src)
    if src == 0 then return true end
    if IsPlayerAceAllowed(src, Config.AdminAce) or IsPlayerAceAllowed(src, 'command') then return true end
    if Bridge.Framework == 'qb' and Core then
        return Core.Functions.HasPermission(src, 'admin') or Core.Functions.HasPermission(src, 'god')
    elseif Bridge.Framework == 'qbx' then
        return IsPlayerAceAllowed(src, 'group.admin')
    elseif Bridge.Framework == 'esx' and Core then
        local x = Core.GetPlayerFromId(src)
        if x then
            local g = x.getGroup()
            for _, allowed in ipairs(Config.ESXAdminGroups) do
                if g == allowed then return true end
            end
        end
    end
    return false
end

function Bridge.GetIdentifier(src)
    if Bridge.Framework == 'qb' or Bridge.Framework == 'qbx' then
        local p = getQBPlayer(src)
        return p and p.PlayerData.citizenid or nil
    elseif Bridge.Framework == 'esx' then
        local x = Core.GetPlayerFromId(src)
        return x and x.identifier or nil
    end
    return GetPlayerIdentifierByType(src, 'license')
end

function Bridge.Notify(src, msg, kind)
    TriggerClientEvent('vision-rental:client:notify', src, msg, kind or 'info')
end
