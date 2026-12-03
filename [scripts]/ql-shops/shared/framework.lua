-----------------------------------------------------------
-- FRAMEWORK BRIDGE (STANDALONE MODE SUPPORTED)
-- Supports: ESX, QBCore, QBox, and STANDALONE
-----------------------------------------------------------

Framework = {}
Framework.Object = nil
Framework.PlayerData = {}

-- Auto-detect framework if set to 'auto' or nil
local cfgFw = Config.Framework or 'auto'
if cfgFw == 'auto' then
    if GetResourceState('qbx_core') == 'started' or GetResourceState('qbx_core') == 'starting' then
        Framework.Type = 'qbox'
    elseif GetResourceState('qb-core') == 'started' or GetResourceState('qb-core') == 'starting' then
        Framework.Type = 'qbcore'
    elseif GetResourceState('es_extended') == 'started' or GetResourceState('es_extended') == 'starting' then
        Framework.Type = 'esx'
    else
        Framework.Type = 'standalone'
    end
    print('^2[ql-shops]^0 Auto-detected framework: ^5' .. Framework.Type .. '^0')
else
    Framework.Type = cfgFw
end

-----------------------------------------------------------
-- CONFLICT DETECTION (Disabled in standalone mode)
-----------------------------------------------------------
function Framework.CheckConflicts()
    if not Config.AutoDisable then
        return false, "Auto-detection disabled (Standalone mode)"
    end

    -- Check for conflicting resources (disabled in standalone mode)
    for _, resourceName in ipairs(Config.ConflictResources or {}) do
        local state = GetResourceState(resourceName)
        if state == 'started' or state == 'starting' then
            return true, string.format("Conflicting resource detected: %s is running", resourceName)
        end
    end

    -- Check ox_inventory shops file (disabled in standalone mode)
    if Config.CheckOxInventoryShops and not Config.SyncOxInventoryShops then
        local oxShopsFile = LoadResourceFile('ox_inventory', 'data/shops.lua')
        if oxShopsFile and oxShopsFile ~= '' then
            local hasActiveShops = string.match(oxShopsFile, '%s*name%s*=%s*["\']') or
                                   string.match(oxShopsFile, '%s*items%s*=%s*{')

            if hasActiveShops then
                local totalLines = 0
                local commentedLines = 0
                for line in oxShopsFile:gmatch("[^\r\n]+") do
                    totalLines = totalLines + 1
                    if line:match("^%s*%-%-") then
                        commentedLines = commentedLines + 1
                    end
                end

                if commentedLines / totalLines < 0.7 then
                    return true, "ox_inventory/data/shops.lua has active shop configuration (sync is disabled)"
                end
            end
        end
    end

    return false, "No conflicts detected"
end

-----------------------------------------------------------
-- FRAMEWORK INITIALIZATION
-----------------------------------------------------------
if IsDuplicityVersion() then
    -----------------------------------------------------------
    -- SERVER-SIDE FRAMEWORK INITIALIZATION
    -----------------------------------------------------------
    CreateThread(function()
        if Framework.Type == 'standalone' then
            print('^2[ql-shops]^0 Running in STANDALONE mode (no framework required)')
            print('^2[ql-shops]^0 Compatible with any other shop scripts running simultaneously')
        elseif Framework.Type == 'esx' then
            Framework.Object = exports['es_extended']:getSharedObject()
            if Framework.Object then
                print('^2[ql-shops]^0 ESX Framework detected and loaded')
            else
                print('^3[ql-shops]^0 Warning: ESX not found, falling back to standalone mode')
                Framework.Type = 'standalone'
            end
        elseif Framework.Type == 'qbcore' then
            Framework.Object = exports['qb-core']:GetCoreObject()
            if Framework.Object then
                print('^2[ql-shops]^0 QBCore Framework detected and loaded')
            else
                print('^3[ql-shops]^0 Warning: QBCore not found, falling back to standalone mode')
                Framework.Type = 'standalone'
            end
        elseif Framework.Type == 'qbox' then
            Framework.Object = exports.qbx_core
            if Framework.Object then
                print('^2[ql-shops]^0 QBox Framework detected and loaded')
            else
                print('^3[ql-shops]^0 Warning: QBox not found, falling back to standalone mode')
                Framework.Type = 'standalone'
            end
        end
    end)

    -----------------------------------------------------------
    -- SERVER FUNCTIONS
    -----------------------------------------------------------
    function Framework.GetPlayer(source)
        if Framework.Type == 'standalone' then
            -- Return a simple player object for standalone mode
            return {
                source = source,
                identifier = GetPlayerIdentifierByType(source, 'license') or ('char' .. source),
                name = GetPlayerName(source) or 'Unknown',
            }
        elseif Framework.Type == 'esx' then
            return Framework.Object.GetPlayerFromId(source)
        elseif Framework.Type == 'qbcore' then
            return Framework.Object.Functions.GetPlayer(source)
        elseif Framework.Type == 'qbox' then
            return exports.qbx_core:GetPlayer(source)
        end
        return nil
    end

    function Framework.GetIdentifier(source)
        if Framework.Type == 'standalone' then
            return GetPlayerIdentifierByType(source, 'license') or ('char' .. source)
        end

        local player = Framework.GetPlayer(source)
        if not player then return nil end

        if Framework.Type == 'esx' then
            return player.identifier
        elseif Framework.Type == 'qbcore' or Framework.Type == 'qbox' then
            return player.PlayerData.citizenid
        end
        return nil
    end

    function Framework.GetPlayerName(source)
        if Framework.Type == 'standalone' then
            return GetPlayerName(source) or 'Unknown'
        end

        local player = Framework.GetPlayer(source)
        if not player then return 'Unknown' end

        if Framework.Type == 'esx' then
            return player.getName()
        elseif Framework.Type == 'qbcore' or Framework.Type == 'qbox' then
            return player.PlayerData.charinfo.firstname .. ' ' .. player.PlayerData.charinfo.lastname
        end
        return 'Unknown'
    end

    -- Alias for GetIdentifier
    function Framework.GetPlayerIdentifier(source)
        return Framework.GetIdentifier(source)
    end

    function Framework.GetMoney(source, moneyType)
        if Framework.Type == 'standalone' then
            -- Use statebags for standalone money tracking
            local stateBagKey = 'ql-shops:money:' .. moneyType
            return Entity(GetPlayerPed(source)).state[stateBagKey] or 50000 -- Default starting money
        end

        local player = Framework.GetPlayer(source)
        if not player then return 0 end

        if Framework.Type == 'esx' then
            local account = player.getAccount(moneyType == 'cash' and 'money' or 'bank')
            return account and account.money or 0
        elseif Framework.Type == 'qbcore' or Framework.Type == 'qbox' then
            return player.PlayerData.money[moneyType] or 0
        end
        return 0
    end

    function Framework.RemoveMoney(source, moneyType, amount)
        if Framework.Type == 'standalone' then
            -- Use statebags for standalone money tracking
            local stateBagKey = 'ql-shops:money:' .. moneyType
            local currentMoney = Framework.GetMoney(source, moneyType)

            if currentMoney >= amount then
                Entity(GetPlayerPed(source)).state:set(stateBagKey, currentMoney - amount, true)
                return true
            end
            return false
        end

        local player = Framework.GetPlayer(source)
        if not player then return false end

        if Framework.Type == 'esx' then
            local accountType = moneyType == 'cash' and 'money' or 'bank'
            if player.getAccount(accountType).money >= amount then
                player.removeAccountMoney(accountType, amount)
                return true
            end
            return false
        elseif Framework.Type == 'qbcore' or Framework.Type == 'qbox' then
            if player.PlayerData.money[moneyType] >= amount then
                if Framework.Type == 'qbcore' then
                    player.Functions.RemoveMoney(moneyType, amount)
                else
                    exports.qbx_core:RemoveMoney(source, moneyType, amount)
                end
                return true
            end
            return false
        end
        return false
    end

    function Framework.AddMoney(source, moneyType, amount)
        if Framework.Type == 'standalone' then
            -- Use statebags for standalone money tracking
            local stateBagKey = 'ql-shops:money:' .. moneyType
            local currentMoney = Framework.GetMoney(source, moneyType)
            Entity(GetPlayerPed(source)).state:set(stateBagKey, currentMoney + amount, true)
            return true
        end

        local player = Framework.GetPlayer(source)
        if not player then return false end

        if Framework.Type == 'esx' then
            local accountType = moneyType == 'cash' and 'money' or 'bank'
            player.addAccountMoney(accountType, amount)
            return true
        elseif Framework.Type == 'qbcore' or Framework.Type == 'qbox' then
            if Framework.Type == 'qbcore' then
                player.Functions.AddMoney(moneyType, amount)
            else
                exports.qbx_core:AddMoney(source, moneyType, amount)
            end
            return true
        end
        return false
    end

    -----------------------------------------------------------
    -- INVENTORY RESOLVER (community_bridge compatible)
    -- Supports 9 inventory systems + standalone fallback
    -----------------------------------------------------------
    local _cachedInventory = nil
    local function ResolveInventory()
        if _cachedInventory then return _cachedInventory end
        local inv = Config.Inventory or 'auto'
        if inv ~= 'auto' then
            _cachedInventory = inv
            return inv
        end
        local systems = {
            'ox_inventory', 'qb-inventory', 'qs-inventory', 'ps-inventory',
            'codem-inventory', 'core_inventory', 'jpr-inventory',
            'origen_inventory', 'tgiann-inventory',
        }
        for _, res in ipairs(systems) do
            if GetResourceState(res) == 'started' then
                _cachedInventory = res
                print('^2[ql-shops]^0 Auto-detected inventory: ' .. res)
                return res
            end
        end
        _cachedInventory = 'standalone'
        return 'standalone'
    end

    function Framework.AddItem(source, item, count, metadata)
        local isWeapon = string.match(item, '^weapon_') or string.match(item, '^WEAPON_')
        local inv = ResolveInventory()

        -- External inventory systems (work with ANY framework)
        local success, result
        if inv == 'ox_inventory' then
            success, result = pcall(function() return exports.ox_inventory:AddItem(source, item, count, metadata) end)
            if success then return result end
        elseif inv == 'qb-inventory' then
            success, result = pcall(function() return exports['qb-inventory']:AddItem(source, item, count, false, metadata) end)
            if success then return result end
        elseif inv == 'qs-inventory' then
            success, result = pcall(function() return exports['qs-inventory']:AddItem(source, item, count, false, metadata) end)
            if success then return result end
        elseif inv == 'ps-inventory' then
            success, result = pcall(function() return exports['ps-inventory']:AddItem(source, item, count, false, metadata) end)
            if success then return result end
        elseif inv == 'codem-inventory' then
            success, result = pcall(function() return exports['codem-inventory']:AddItem(source, item, count, false, metadata) end)
            if success then return result end
        elseif inv == 'core_inventory' then
            success, result = pcall(function() return exports['core_inventory']:addItem(source, item, count, metadata) end)
            if success then return result end
        elseif inv == 'jpr-inventory' then
            success, result = pcall(function() return exports['jpr-inventory']:AddItem(source, item, count, false, metadata) end)
            if success then return result end
        elseif inv == 'origen_inventory' then
            success, result = pcall(function() return exports['origen_inventory']:addItem(source, item, count, metadata) end)
            if success then return result end
        elseif inv == 'tgiann-inventory' then
            success, result = pcall(function() return exports['tgiann-inventory']:AddItem(source, item, count, false, metadata) end)
            if success then return result end
        end

        -- Framework-native fallback (ESX built-in / QBCore built-in)
        if inv == 'standalone' then
            local player = Framework.GetPlayer(source)
            if player then
                if Framework.Type == 'esx' then
                    player.addInventoryItem(item, count, metadata)
                    return true
                elseif Framework.Type == 'qbcore' or Framework.Type == 'qbox' then
                    return player.Functions.AddItem(item, count, false, metadata)
                end
            end
        end

        -- Standalone weapon fallback (give via native)
        if isWeapon then
            local weaponHash = GetHashKey(item:upper())
            TriggerClientEvent('ql-shops:client:giveWeapon', source, weaponHash, count or 100)
            return true
        end

        print(string.format('^2[ql-shops]^0 Standalone: Player %s received %dx %s', source, count, item))
        TriggerClientEvent('ql-shops:client:notify', source, string.format('You received %dx %s', count, item), 'success')
        return true
    end

    function Framework.CanCarryItem(source, item, count)
        local inv = ResolveInventory()

        -- External inventory systems (work with ANY framework)
        local success, result
        if inv == 'ox_inventory' then
            success, result = pcall(function() return exports.ox_inventory:CanCarryItem(source, item, count) end)
            if success then return result end
        elseif inv == 'qb-inventory' then
            success, result = pcall(function() return exports['qb-inventory']:CanAddItem(source, item, count) end)
            if success then return result end
        elseif inv == 'qs-inventory' then
            success, result = pcall(function() return exports['qs-inventory']:CanCarryItem(source, item, count) end)
            if success then return result end
        elseif inv == 'core_inventory' then
            success, result = pcall(function() return exports['core_inventory']:canCarryItem(source, item, count) end)
            if success then return result end
        elseif inv == 'origen_inventory' then
            success, result = pcall(function() return exports['origen_inventory']:canCarryItem(source, item, count) end)
            if success then return result end
        elseif inv == 'tgiann-inventory' then
            success, result = pcall(function() return exports['tgiann-inventory']:CanCarryItem(source, item, count) end)
            if success then return result end
        end
        -- ps-inventory, codem-inventory, jpr-inventory don't have CanCarryItem — allow by default

        -- Framework-native fallback
        if inv == 'standalone' then
            if Framework.Type == 'esx' then
                local player = Framework.GetPlayer(source)
                return player and player.canCarryItem(item, count) or false
            end
        end

        return true
    end

    function Framework.GetPlayers()
        if Framework.Type == 'standalone' then
            local players = {}
            for _, playerId in ipairs(GetPlayers()) do
                local id = tonumber(playerId)
                players[id] = Framework.GetPlayer(id)
            end
            return players
        elseif Framework.Type == 'esx' then
            return Framework.Object.GetExtendedPlayers()
        elseif Framework.Type == 'qbcore' then
            return Framework.Object.Functions.GetPlayers()
        elseif Framework.Type == 'qbox' then
            local players = {}
            for _, playerId in ipairs(GetPlayers()) do
                local player = Framework.GetPlayer(tonumber(playerId))
                if player then
                    players[tonumber(playerId)] = player
                end
            end
            return players
        end
        return {}
    end

    function Framework.GetPlayerFromIdentifier(identifier)
        if Framework.Type == 'standalone' then
            for _, playerId in ipairs(GetPlayers()) do
                local id = tonumber(playerId)
                local playerIdentifier = Framework.GetIdentifier(id)
                if playerIdentifier == identifier then
                    return Framework.GetPlayer(id)
                end
            end
            return nil
        elseif Framework.Type == 'esx' then
            return Framework.Object.GetPlayerFromIdentifier(identifier)
        elseif Framework.Type == 'qbcore' then
            return Framework.Object.Functions.GetPlayerByCitizenId(identifier)
        elseif Framework.Type == 'qbox' then
            for _, playerId in ipairs(GetPlayers()) do
                local player = Framework.GetPlayer(tonumber(playerId))
                if player and player.PlayerData and player.PlayerData.citizenid == identifier then
                    return player
                end
            end
            return nil
        end
        return nil
    end

else
    -----------------------------------------------------------
    -- CLIENT-SIDE FRAMEWORK INITIALIZATION
    -----------------------------------------------------------
    CreateThread(function()
        if Framework.Type == 'standalone' then
            -- Initialize standalone mode on client
            print('^2[ql-shops]^0 Client running in STANDALONE mode')

            -- Initialize player money in statebags (if not already set)
            local playerPed = PlayerPedId()
            Wait(1000)

            if not Entity(playerPed).state['ql-shops:money:cash'] then
                Entity(playerPed).state:set('ql-shops:money:cash', 5000, false) -- Starting cash
            end

            if not Entity(playerPed).state['ql-shops:money:bank'] then
                Entity(playerPed).state:set('ql-shops:money:bank', 50000, false) -- Starting bank
            end

        elseif Framework.Type == 'esx' then
            Framework.Object = exports['es_extended']:getSharedObject()

            RegisterNetEvent('esx:playerLoaded')
            AddEventHandler('esx:playerLoaded', function(xPlayer)
                Framework.PlayerData = xPlayer
            end)

            RegisterNetEvent('esx:onPlayerLogout')
            AddEventHandler('esx:onPlayerLogout', function()
                Framework.PlayerData = {}
            end)

            if Framework.Object and Framework.Object.IsPlayerLoaded() then
                Framework.PlayerData = Framework.Object.GetPlayerData()
            end

        elseif Framework.Type == 'qbcore' then
            Framework.Object = exports['qb-core']:GetCoreObject()

            RegisterNetEvent('QBCore:Client:OnPlayerLoaded')
            AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
                Framework.PlayerData = Framework.Object.Functions.GetPlayerData()
            end)

            RegisterNetEvent('QBCore:Client:OnPlayerUnload')
            AddEventHandler('QBCore:Client:OnPlayerUnload', function()
                Framework.PlayerData = {}
            end)

            RegisterNetEvent('QBCore:Player:SetPlayerData')
            AddEventHandler('QBCore:Player:SetPlayerData', function(val)
                Framework.PlayerData = val
            end)

            if Framework.Object and Framework.Object.Functions.GetPlayerData() then
                Framework.PlayerData = Framework.Object.Functions.GetPlayerData()
            end

        elseif Framework.Type == 'qbox' then
            Framework.Object = exports.qbx_core

            RegisterNetEvent('QBCore:Client:OnPlayerLoaded')
            AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
                Framework.PlayerData = Framework.Object:GetPlayerData()
            end)

            RegisterNetEvent('QBCore:Client:OnPlayerUnload')
            AddEventHandler('QBCore:Client:OnPlayerUnload', function()
                Framework.PlayerData = {}
            end)

            RegisterNetEvent('QBCore:Player:SetPlayerData')
            AddEventHandler('QBCore:Player:SetPlayerData', function(val)
                Framework.PlayerData = val
            end)

            if Framework.Object then
                Framework.PlayerData = Framework.Object:GetPlayerData() or {}
            end
        end
    end)

    -----------------------------------------------------------
    -- CLIENT FUNCTIONS
    -----------------------------------------------------------
    function Framework.GetPlayerMoney()
        if Framework.Type == 'standalone' then
            -- Use statebags for standalone money tracking
            local playerPed = PlayerPedId()
            local cash = Entity(playerPed).state['ql-shops:money:cash'] or 5000
            local bank = Entity(playerPed).state['ql-shops:money:bank'] or 50000
            return cash, bank
        elseif Framework.Type == 'esx' then
            if Framework.PlayerData.accounts then
                local cash = 0
                local bank = 0
                for _, account in ipairs(Framework.PlayerData.accounts) do
                    if account.name == 'money' then cash = account.money end
                    if account.name == 'bank' then bank = account.money end
                end
                return cash, bank
            end
        elseif Framework.Type == 'qbcore' or Framework.Type == 'qbox' then
            if Framework.PlayerData.money then
                return Framework.PlayerData.money.cash or 0, Framework.PlayerData.money.bank or 0
            end
        end
        return 0, 0
    end

    function Framework.ShowNotification(message, type)
        if Framework.Type == 'standalone' then
            -- Use ox_lib if available, otherwise fallback to native
            if GetResourceState('ox_lib') == 'started' then
                lib.notify({
                    description = message,
                    type = type or 'inform',
                })
            else
                -- Native notification fallback
                SetNotificationTextEntry('STRING')
                AddTextComponentString(message)
                DrawNotification(false, false)
            end
        elseif Framework.Type == 'esx' then
            if Framework.Object then
                Framework.Object.ShowNotification(message)
            end
        elseif Framework.Type == 'qbcore' then
            if Framework.Object then
                Framework.Object.Functions.Notify(message, type or 'primary', 5000)
            end
        elseif Framework.Type == 'qbox' then
            lib.notify({
                description = message,
                type = type or 'inform',
            })
        end
    end

    -----------------------------------------------------------
    -- CLIENT EVENT HANDLERS (Standalone mode support)
    -----------------------------------------------------------
    RegisterNetEvent('ql-shops:client:giveWeapon')
    AddEventHandler('ql-shops:client:giveWeapon', function(weaponHash, ammo)
        local playerPed = PlayerPedId()
        GiveWeaponToPed(playerPed, weaponHash, ammo or 100, false, true)
        SetPedAmmo(playerPed, weaponHash, ammo or 100)
    end)

    RegisterNetEvent('ql-shops:client:notify')
    AddEventHandler('ql-shops:client:notify', function(message, type)
        Framework.ShowNotification(message, type)
    end)
end
