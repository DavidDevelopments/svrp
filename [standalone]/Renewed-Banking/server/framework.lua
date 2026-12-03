local Framework = GetResourceState('es_extended') == 'started' and 'esx' or GetResourceState('qbx_core') == 'started' and 'qbx' or GetResourceState('qb-core') == 'started' and 'qb' or 'Unknown'
local QBCore, ESX, Jobs, Gangs = nil, nil, nil, nil
local deadPlayers = {}

CreateThread(function()
    if Framework == 'Unknown' then
        StopResource(GetCurrentResourceName())
    end
    if Framework == 'qb' then
        QBCore = exports['qb-core']:GetCoreObject()
        Jobs = QBCore.Shared.Jobs
        Gangs = QBCore.Shared.Gangs

        -- Backwards Compatability
        ExportHandler("qb-management", "GetAccount", GetAccountMoney)
        ExportHandler("qb-management", "GetGangAccount", GetAccountMoney)
        ExportHandler("qb-management", "AddMoney", AddAccountMoney)
        ExportHandler("qb-management", "AddGangMoney", AddAccountMoney)
        ExportHandler("qb-management", "RemoveMoney", RemoveAccountMoney)
        ExportHandler("qb-management", "RemoveGangMoney", RemoveAccountMoney)
    elseif Framework == 'qbx' then
        Jobs = exports.qbx_core:GetJobs()
        Gangs = exports.qbx_core:GetGangs()

        -- Backwards Compatability
        ExportHandler("qb-management", "GetAccount", GetAccountMoney)
        ExportHandler("qb-management", "GetGangAccount", GetAccountMoney)
        ExportHandler("qb-management", "AddMoney", AddAccountMoney)
        ExportHandler("qb-management", "AddGangMoney", AddAccountMoney)
        ExportHandler("qb-management", "RemoveMoney", RemoveAccountMoney)
        ExportHandler("qb-management", "RemoveGangMoney", RemoveAccountMoney)
    elseif Framework == 'esx' then
        ESX = exports['es_extended']:getSharedObject()
        ESX.RefreshJobs()
        Jobs = ESX.GetJobs()
        Gangs = {} -- ESX doesn't have gangs

        -- Backwards Compatability
        ExportHandler("esx_society", "GetSociety", GetAccountMoney)
        RegisterServerEvent('esx_society:getSociety', GetAccountMoney)
        RegisterServerEvent('esx_society:depositMoney', AddAccountMoney)
        RegisterServerEvent('esx_society:withdrawMoney', RemoveAccountMoney)
    end
end)

function GetSocietyLabel(society)
    if Framework == 'qb' then
        return Jobs[society] and Jobs[society].label or QBCore.Shared.Gangs[society] and QBCore.Shared.Gangs[society].label or society
    elseif Framework == 'qbx' then
        return Jobs[society] and Jobs[society].label or Gangs[society] and Gangs[society].label or society
    elseif Framework == 'esx' then
        return Jobs[society] and Jobs[society].label or society
    end
end

function GetPlayerObject(source)
    if Framework == 'qb' then
        return QBCore.Functions.GetPlayer(source)
    elseif Framework == 'qbx' then
        return exports.qbx_core:GetPlayer(source)
    elseif Framework == 'esx' then
        return ESX.GetPlayerFromId(source)
    end
end

function GetPlayerObjectFromID(identifier)
    if Framework == 'qb' then
        identifier = identifier:upper()
        return QBCore.Functions.GetPlayerByCitizenId(identifier)
    elseif Framework == 'qbx' then
        identifier = identifier:upper()
        return exports.qbx_core:GetPlayerByCitizenId(identifier)
    elseif Framework == 'esx' then
        return ESX.GetPlayerFromIdentifier(identifier)
    end
end

function GetCharacterName(Player)
    if Framework == 'qb' or Framework == 'qbx' then
        return ("%s %s"):format(Player.PlayerData.charinfo.firstname, Player.PlayerData.charinfo.lastname)
    elseif Framework == 'esx' then
        return Player.name
    end
end

function GetIdentifier(Player)
    if Framework == 'qb' or Framework == 'qbx' then
        return Player.PlayerData.citizenid
    elseif Framework == 'esx' then
        return Player.identifier
    end
end

function GetFunds(Player)
    if Framework == 'qb' or Framework == 'qbx' then
        local funds = {
            cash = Player.PlayerData.money.cash,
            bank = Player.PlayerData.money.bank
        }
        return funds
    elseif Framework == 'esx' then
        local funds = {
            cash = Player.getAccount('money').money,
            bank = Player.getAccount('bank').money
        }
        return funds
    end
end

function AddMoney(Player, Amount, Type, comment)
    if Framework == 'qb' or Framework == 'qbx' then
        Player.Functions.AddMoney(Type, Amount, comment)
    elseif Framework == 'esx' then
        if Type == 'cash' then
            Player.addAccountMoney('money', Amount, comment)
        elseif Type == 'bank' then
            Player.addAccountMoney('bank', Amount, comment)
        end
    end
end

function RemoveMoney(Player, Amount, Type, comment)
    if Framework == 'qb' or Framework == 'qbx' then
        local currentAmount = Player.Functions.GetMoney(Type)
        if currentAmount >= Amount then
            Player.Functions.RemoveMoney(Type, Amount, comment)
            return true
        end
    elseif Framework == 'esx' then
        if Type == 'cash' then
            local currentAmount = Player.getAccount('money').money
            if currentAmount >= Amount then
                Player.removeAccountMoney('money', Amount, comment)
                return true
            end
        elseif Type == 'bank' then
            local currentAmount = Player.getAccount('bank').money
            if currentAmount >= Amount then
                Player.removeAccountMoney('bank', Amount, comment)
                return true
            end
        end
    end
    return false
end

function GetJobs(Player)
    if Framework == 'qb' or Framework == 'qbx' then
        if Config.renewedMultiJob then
            local jobs = exports['qb-phone']:getJobs(Player.PlayerData.citizenid)
            local temp = {}
            for k,v in pairs(jobs) do
                temp[#temp+1] = {
                    name = k,
                    grade = tostring(v.grade)
                }
            end
            return temp
        else
            return {
                name = Player.PlayerData.job.name,
                grade = tostring(Player.PlayerData.job.grade.level)
            }
        end
    elseif Framework == 'esx' then
        return {
            name = Player.job.name,
            grade = tostring(Player.job.grade)
        }
    end
end

function GetGang(Player)
    if Framework == 'qb' or Framework == 'qbx' then
        return Player.PlayerData.gang.name
    elseif Framework == 'esx' then
        return false
    end
end

function IsJobAuth(job, grade)
    local numGrade = tonumber(grade)
    if Framework == 'qb' or Framework == 'qbx' then
        return Jobs[job].grades[grade] and Jobs[job].grades[grade].bankAuth or Jobs[job].grades[numGrade] and Jobs[job].grades[numGrade].bankAuth
    elseif Framework == 'esx' then
        return Jobs[job].grades[grade] and Jobs[job].grades[grade].name == 'boss' or Jobs[job].grades[numGrade] and Jobs[job].grades[numGrade].name == 'boss'
    end
end

function IsGangAuth(Player, gang)
    if Framework == 'qb' or Framework == 'qbx' then
        local grade = tostring(Player.PlayerData.gang.grade.level)
        local gradeNum = tonumber(grade)
        return Gangs[gang].grades[grade] and Gangs[gang].grades[grade].bankAuth or Gangs[gang].grades[gradeNum] and Gangs[gang].grades[gradeNum].bankAuth
    elseif Framework == 'esx' then
        return false
    end
end

function Notify(src, settings)
    TriggerClientEvent("ox_lib:notify", src, settings)
end

function IsDead(Player)
    if Framework == 'qb' or Framework == 'qbx' then
        return Player.PlayerData.metadata.isdead
    elseif Framework == 'esx' then
        return deadPlayers[Player.source]
    end
end

function GetFrameworkGroups()
    return Jobs, Gangs
end

--Misc Framework Events

AddEventHandler('QBCore:Server:PlayerLoaded', function(Player)
    local cid = Player.PlayerData.citizenid
    UpdatePlayerAccount(cid)
end)

RegisterNetEvent('esx:onPlayerDeath', function()
	deadPlayers[source] = true
end)

RegisterNetEvent('esx:onPlayerSpawn', function()
    local Player = GetPlayerObject(source)
    local cid = GetIdentifier(Player)
	if deadPlayers[source] then
		deadPlayers[source] = nil
	end
    UpdatePlayerAccount(cid)
end)

AddEventHandler('esx:playerDropped', function(playerId, reason)
	if deadPlayers[playerId] then
		deadPlayers[playerId] = nil
	end
end)


AddEventHandler('onResourceStart', function(resourceName)
    Wait(250)
    if resourceName == GetCurrentResourceName() then
        for _, v in ipairs(GetPlayers()) do
            local Player = GetPlayerObject(v)
            if Player then
                local cid = GetIdentifier(Player)
                UpdatePlayerAccount(cid)
            end
        end
    end
end)

-----------------------------------------------------------------------
-- Player lookup + inventory layer for bank cards
-----------------------------------------------------------------------

function GetPlayerSource(Player)
    if not Player then return nil end
    if Framework == 'qb' or Framework == 'qbx' then
        return Player.PlayerData.source
    elseif Framework == 'esx' then
        return Player.source
    end
end

local function inventoryKind()
    local wanted = Config.cards and Config.cards.inventory or 'auto'
    if wanted ~= 'auto' then return wanted end
    if GetResourceState('ox_inventory') == 'started' then return 'ox' end
    if Framework == 'esx' then return 'esx' end
    return 'qb'
end

--- Gives a card item. meta = { number, last4, holder, type, account }
function GiveCardItem(source, itemName, meta)
    local kind = inventoryKind()
    local label = meta.type == 'credit' and 'Credit card' or 'Debit card'
    local description = ('%s  ••••  %s\n%s'):format(label, meta.last4, meta.holder)
    if kind == 'ox' then
        local ok = exports.ox_inventory:AddItem(source, itemName, 1, {
            number = meta.number, last4 = meta.last4, holder = meta.holder,
            cardType = meta.type, account = meta.account,
            label = ('%s •••• %s'):format(label, meta.last4),
            description = description,
        })
        return ok and true or false
    elseif kind == 'qb' then
        local Player = GetPlayerObject(source)
        if not Player then return false end
        local info = { number = meta.number, last4 = meta.last4, holder = meta.holder, cardType = meta.type, account = meta.account }
        local ok
        if GetResourceState('qb-inventory') == 'started' then
            ok = exports['qb-inventory']:AddItem(source, itemName, 1, false, info, 'renewed-banking')
        else
            ok = Player.Functions.AddItem(itemName, 1, false, info)
        end
        return ok and true or false
    elseif kind == 'esx' then
        local Player = GetPlayerObject(source)
        if not Player then return false end
        Player.addInventoryItem(itemName, 1)
        return true
    end
    return false
end

--- Removes the item that carries this card number (or one of that item on ESX).
function RemoveCardItem(source, itemName, number)
    local kind = inventoryKind()
    if kind == 'ox' then
        local slots = exports.ox_inventory:Search(source, 'slots', itemName) or {}
        for _, slot in pairs(slots) do
            if slot.metadata and slot.metadata.number == number then
                return exports.ox_inventory:RemoveItem(source, itemName, 1, nil, slot.slot)
            end
        end
    elseif kind == 'qb' then
        local Player = GetPlayerObject(source)
        if not Player then return false end
        local items = Player.Functions.GetItemsByName(itemName) or {}
        for _, item in pairs(items) do
            if item.info and item.info.number == number then
                if GetResourceState('qb-inventory') == 'started' then
                    return exports['qb-inventory']:RemoveItem(source, itemName, 1, item.slot, 'renewed-banking')
                end
                return Player.Functions.RemoveItem(itemName, 1, item.slot)
            end
        end
    elseif kind == 'esx' then
        local Player = GetPlayerObject(source)
        if Player and Player.getInventoryItem(itemName).count > 0 then
            Player.removeInventoryItem(itemName, 1)
            return true
        end
    end
    return false
end

--- Returns the card numbers the player is carrying.
--- On ESX (no item metadata) it returns true per item type, and the caller
--- falls back to the cards on file.
function GetHeldCardNumbers(source)
    local kind = inventoryKind()
    local held = {}
    local names = { Config.cards.debitItem, Config.cards.creditItem }
    if kind == 'ox' then
        for _, name in ipairs(names) do
            local slots = exports.ox_inventory:Search(source, 'slots', name) or {}
            for _, slot in pairs(slots) do
                if slot.metadata and slot.metadata.number then held[slot.metadata.number] = true end
            end
        end
    elseif kind == 'qb' then
        local Player = GetPlayerObject(source)
        if not Player then return held end
        for _, name in ipairs(names) do
            for _, item in pairs(Player.Functions.GetItemsByName(name) or {}) do
                if item.info and item.info.number then held[item.info.number] = true end
            end
        end
    elseif kind == 'esx' then
        local Player = GetPlayerObject(source)
        if not Player then return held end
        held.__esx = {
            debit = Player.getInventoryItem(Config.cards.debitItem).count > 0,
            credit = Player.getInventoryItem(Config.cards.creditItem).count > 0,
        }
    end
    return held
end
