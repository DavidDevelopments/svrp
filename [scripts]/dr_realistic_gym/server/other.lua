--       _                           _   _             _                   _             _                
--   ___| | ___  __ _ _ __   ___  __| | | |__  _   _  | |__  _ __ __ _  __| |_   _   ___| |_ ___ _ __     
--  / __| |/ _ \/ _` | '_ \ / _ \/ _` | | '_ \| | | | | '_ \| '__/ _` |/ _` | | | | / __| __/ _ \ '_ \    
-- | (__| |  __/ (_| | | | |  __/ (_| | | |_) | |_| | | |_) | | | (_| | (_| | |_| | \__ \ ||  __/ | | |   
--  \___|_|\___|\__,_|_| |_|\___|\__,_| |_.__/ \__, | |_.__/|_|  \__,_|\__,_|\__, | |___/\__\___|_| |_|   
--  / _(_)_  _____  __| | | |__  _   _  | |__  |___/ ___(_)_ __ ___   | |__  |___/_ __ _ __ ___ _ __ __ _ 
-- | |_| \ \/ / _ \/ _` | | '_ \| | | | | '_ \ / _` |_  / | '_ ` _ \  | '_ \ / _ \ '__| '__/ _ \ '__/ _` |
-- |  _| |>  <  __/ (_| | | |_) | |_| | | | | | (_| |/ /| | | | | | | | | | |  __/ |  | | |  __/ | | (_| |
-- |_| |_/_/\_\___|\__,_| |_.__/ \__, | |_| |_|\__,_/___|_|_| |_| |_| |_| |_|\___|_|  |_|  \___|_|  \__,_|
--                               |___/
--   

ESX = nil

if Config.Framework == "esx" then
	local frameworkdata = Config.Frameworks.esx

	if frameworkdata.newversion then
		ESX = exports[frameworkdata.resource]:getSharedObject()
	else
		TriggerEvent(frameworkdata.getsharedobject, function(objdata) ESX = objdata end)
	end
end

local QBCore

local function GetQbPlayerRTX(playersource)
	if Config.Framework ~= "qbcore" then return nil end
	local sourcenumdata = tonumber(playersource)
	if sourcenumdata == nil or sourcenumdata <= 0 then return nil end

	if GetResourceState("qbx_core") == "started" then
		return exports.qbx_core:GetPlayer(sourcenumdata)
	end

	QBCore = QBCore or exports[Config.Frameworks.qbcore.resource]:GetCoreObject()
	return QBCore.Functions.GetPlayer(sourcenumdata)
end

function GetPlayerIdentifierRTX(playersource)

	local sourcenumdata = tonumber(playersource)
	local xplayerdata = ESX and sourcenumdata ~= nil and ESX.GetPlayerFromId(sourcenumdata)

	if xplayerdata ~= nil then
		return xplayerdata.identifier
	end

	for _, iddata in ipairs(GetPlayerIdentifiers(tostring(playersource)) or {}) do
		if string.find(iddata, "license:") == 1 then
			return iddata
		end
	end

	return nil
end

function GetPlayerNameRTX(playersource)
	local qbplayerdata = GetQbPlayerRTX(playersource)
	if qbplayerdata ~= nil then
		local charinfodata = qbplayerdata.PlayerData.charinfo or {}
		local namedata = ((charinfodata.firstname or "") .. " " .. (charinfodata.lastname or "")):match("^%s*(.-)%s*$")
		if namedata ~= "" then return namedata end
	end

	local sourcenumdata = tonumber(playersource)
	local xplayerdata = ESX and sourcenumdata ~= nil and ESX.GetPlayerFromId(sourcenumdata)

	if xplayerdata ~= nil and xplayerdata.getName ~= nil then
		return xplayerdata.getName()
	end

	return GetPlayerName(tostring(playersource)) or "?"
end

function GetPlayerJobRTX(playersource)
	local qbplayerdata = GetQbPlayerRTX(playersource)
	if qbplayerdata ~= nil then
		local jobdata = qbplayerdata.PlayerData.job
		return jobdata and jobdata.name or nil
	end

	local xplayerdata = ESX and ESX.GetPlayerFromId(tonumber(playersource))

	if xplayerdata == nil or xplayerdata.job == nil then
		return nil
	end

	return xplayerdata.job.name
end

local MoneyAccount = "money"

function GetPlayerMoneyRTX(playersource)
	local qbplayerdata = GetQbPlayerRTX(playersource)
	if qbplayerdata ~= nil then
		return tonumber(qbplayerdata.Functions.GetMoney("cash")) or 0
	end

	local xplayerdata = ESX and ESX.GetPlayerFromId(tonumber(playersource))

	if xplayerdata == nil then
		return 0
	end

	local accountdata = xplayerdata.getAccount(MoneyAccount)

	return accountdata and accountdata.money or 0
end

function RemovePlayerMoneyRTX(playersource, amountdata, reasondata)
	amountdata = tonumber(amountdata)
	if amountdata == nil or amountdata ~= amountdata or amountdata < 0 or amountdata == math.huge then return false end

	local qbplayerdata = GetQbPlayerRTX(playersource)
	if qbplayerdata ~= nil then
		if GetPlayerMoneyRTX(playersource) < amountdata then return false end
		return qbplayerdata.Functions.RemoveMoney("cash", amountdata, reasondata or "rtx_gym") == true
	end

	local xplayerdata = ESX and ESX.GetPlayerFromId(tonumber(playersource))

	if xplayerdata == nil then
		return false
	end

	if GetPlayerMoneyRTX(playersource) < amountdata then
		return false
	end

	xplayerdata.removeAccountMoney(MoneyAccount, amountdata, reasondata or "rtx_gym")

	return true
end

function AddPlayerMoneyRTX(playersource, amountdata, reasondata)
	amountdata = tonumber(amountdata)
	if amountdata == nil or amountdata ~= amountdata or amountdata < 0 or amountdata == math.huge then return false end

	local qbplayerdata = GetQbPlayerRTX(playersource)
	if qbplayerdata ~= nil then
		return qbplayerdata.Functions.AddMoney("cash", amountdata, reasondata or "rtx_gym") == true
	end

	local xplayerdata = ESX and ESX.GetPlayerFromId(tonumber(playersource))

	if xplayerdata == nil then
		return false
	end

	xplayerdata.addAccountMoney(MoneyAccount, amountdata, reasondata or "rtx_gym")

	return true
end

function HasItemRTX(playersource, itemname, countdata)
	countdata = tonumber(countdata) or 1
	return countdata > 0 and countdata == math.floor(countdata) and GetItemCountRTX(playersource, itemname) >= countdata
end

function GetItemCountRTX(playersource, itemname)
	playersource = tonumber(playersource)
	if playersource == nil or playersource <= 0 then return 0 end
	if Config.Inventory.system == "ox" then
		return tonumber(exports['ox_inventory']:Search(playersource, "count", itemname)) or 0
	end
	local player = GetQbPlayerRTX(playersource)
	if player then
		local total = 0
		for _, item in pairs(player.PlayerData.items or {}) do
			if item.name == itemname then total = total + (tonumber(item.amount) or 0) end
		end
		return total
	end
	local xplayer = ESX and ESX.GetPlayerFromId(playersource)
	local item = xplayer and xplayer.getInventoryItem(itemname)
	return item and tonumber(item.count) or 0
end

function AddItemRTX(playersource, itemname, countdata, metadata)
	playersource, countdata = tonumber(playersource), tonumber(countdata or 1)
	if playersource == nil or playersource <= 0 or countdata == nil or countdata <= 0 or countdata % 1 ~= 0 then return false end
	if Config.Inventory.system == "ox" then
		return exports['ox_inventory']:AddItem(playersource, itemname, countdata, metadata) == true
	end
	local player = GetQbPlayerRTX(playersource)
	if player then
		if Config.Inventory.qbnewversion then
			return exports['qb-inventory']:AddItem(playersource, itemname, countdata, nil, metadata, 'rtx_gym') == true
		end
		return player.Functions.AddItem(itemname, countdata, nil, metadata, 'rtx_gym') == true
	end
	local xplayer = ESX and ESX.GetPlayerFromId(playersource)
	if not xplayer then return false end
	if xplayer.canCarryItem and not xplayer.canCarryItem(itemname, countdata) then return false end
	xplayer.addInventoryItem(itemname, countdata)
	return true
end

function RemoveItemRTX(playersource, itemname, countdata, metadata, slot)
	playersource, countdata = tonumber(playersource), tonumber(countdata or 1)
	if playersource == nil or playersource <= 0 or countdata == nil or countdata <= 0 or countdata % 1 ~= 0 then return false end
	if Config.Inventory.system == "ox" then
		return exports['ox_inventory']:RemoveItem(playersource, itemname, countdata, metadata, slot) == true
	end
	local player = GetQbPlayerRTX(playersource)
	if player then
		if Config.Inventory.qbnewversion then
			return exports['qb-inventory']:RemoveItem(playersource, itemname, countdata, slot, 'rtx_gym') == true
		end
		return player.Functions.RemoveItem(itemname, countdata, slot, 'rtx_gym') == true
	end
	local xplayer = ESX and ESX.GetPlayerFromId(playersource)
	if not xplayer or GetItemCountRTX(playersource, itemname) < countdata then return false end
	xplayer.removeInventoryItem(itemname, countdata)
	return true
end

function RegisterGymUsableItemsRTX(callback)
	if Config.Inventory.system == "ox" then return end -- OX uses the item server export instead.
	local names = {}
	for name in pairs(Config.Supplements or {}) do names[name] = true end
	if Config.GymPassItem then names[Config.GymPassItem.defaultname] = true end
	if Config.Energy and Config.Energy.item ~= "" then names[Config.Energy.item] = true end
	for name in pairs(names) do
		local itemname = name
		local function use(player, item)
			callback(player, itemname, type(item) == 'table' and (item.info or item.metadata) or nil,
				type(item) == 'table' and item.slot or nil)
		end
		if Config.Framework == "qbcore" then
			QBCore = QBCore or exports[Config.Frameworks.qbcore.resource]:GetCoreObject()
			QBCore.Functions.CreateUseableItem(itemname, use)
		elseif ESX then
			ESX.RegisterUsableItem(itemname, use)
		end
	end
end

function CanUseGymCreatorRTX(playersource, actiondata)
	local permsdata = Config.GymCreatorPermissions

	if permsdata == nil then
		return false
	end

	if permsdata.ace ~= nil and permsdata.ace.enabled == true then
		if IsPlayerAceAllowed(tostring(playersource), permsdata.ace.permission) == true then
			if permsdata.ace.actions[actiondata] == true then
				return true
			end
		end
	end

	if permsdata.job ~= nil and permsdata.job.enabled == true then
		if GetPlayerJobRTX(playersource) == permsdata.job.name then
			if permsdata.job.actions[actiondata] == true then
				return true
			end
		end
	end

	if permsdata.identifiers ~= nil and permsdata.identifiers.enabled == true then
		local identifiersdata = GetPlayerIdentifiers(tostring(playersource)) or {}

		for _, entrydata in ipairs(permsdata.identifiers.list) do
			for _, iddata in ipairs(identifiersdata) do
				if iddata == entrydata.value then
					if entrydata.actions[actiondata] == true then
						return true
					end
				end
			end
		end
	end

	return false
end

function IsPlayerWhitelistedForGymRTX(playersource, gymdata)
	if Config.GymWhitelist == nil or Config.GymWhitelist.enabled ~= true then
		return true
	end

	if gymdata == nil then
		return true
	end

	local whitelistdata = gymdata.whitelist

	if type(whitelistdata) == "table" and whitelistdata.mode ~= nil and whitelistdata.mode ~= "all" then
		local jobdata = GetPlayerJobRTX(playersource)

		if jobdata == nil then
			return false
		end

		for namedata in string.gmatch(tostring(whitelistdata.names or ""), "[^,%s]+") do
			if namedata:lower() == tostring(jobdata):lower() then
				return true
			end
		end

		return false
	end

	if gymdata.whitelistjob ~= nil and gymdata.whitelistjob ~= "" then
		return GetPlayerJobRTX(playersource) == gymdata.whitelistjob
	end

	return true
end
