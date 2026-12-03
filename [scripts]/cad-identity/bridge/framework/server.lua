if Config.Framework == 'qbox' then
    local function getGender(gender)
        return gender == 1 and 'F' or 'M'
    end

    function GetPlayerInfo(src)
        local player = exports.qbx_core:GetPlayer(src)
        local photo = exports['cad-identity']:getPedHeadshot(src)
        local isAmerican = player.PlayerData.charinfo.nationality == 'American' or player.PlayerData.charinfo.nationality == 'United States'
        return player and photo and {
            source = player.PlayerData.source,
            citizenid = player.PlayerData.citizenid,
            firstname = player.PlayerData.charinfo.firstname,
            lastname = player.PlayerData.charinfo.lastname,
            sex = getGender(player.PlayerData.charinfo.gender),
            dob = player.PlayerData.charinfo.birthdate,
            nationality = player.PlayerData.charinfo.nationality,
            residentType = isAmerican and 'Permanent Resident' or 'Temporary Resident',
            visaId = GenerateRandomLicense('VSA') .. player.PlayerData.citizenid,
            height = math.random(5, 6),
            photo = photo,
            driverNo = GenerateRandomLicense('DL') .. player.PlayerData.citizenid,
            pilotNo = GenerateRandomLicense('P') .. player.PlayerData.citizenid,
            businessNo = GenerateRandomLicense('LS') .. player.PlayerData.citizenid,
            issued = os.date("%x", os.time()),
            weaponType = 'Class IV',
            licenseType = 'PPL',
            designation = string.format('%s %s', player.PlayerData.job.label, player.PlayerData.job.grade.name)
        }
    end

    function AddLicense(source, license)
        local player = exports.qbx_core:GetPlayer(source)
        if not player then return false end
        local licences = player.PlayerData.metadata['licences']
        licences[license] = true
        player.Functions.SetMetaData('licences', licences)
        return true
    end

    function RemoveLicense(source, license)
        local player = exports.qbx_core:GetPlayer(source)
        if not player then return false end
        local licences = player.PlayerData.metadata['licences']
        licences[license] = false
        player.Functions.SetMetaData('licences', licences)
        return true
    end

    function RemoveMoney(src, amount)
        local player = exports.qbx_core:GetPlayer(src)
        return player and player.Functions.RemoveMoney('bank', amount) or false
    end
end

if Config.Framework == 'qb' then
    local QBCore = exports['qb-core']:GetCoreObject()

    local function getGender(gender)
        return gender == 1 and 'F' or 'M'
    end

    function GetPlayerInfo(src)
        local player = QBCore.Functions.GetPlayer(src)
        local photo = exports['cad-identity']:getPedHeadshot(src)
        local isAmerican = player.PlayerData.charinfo.nationality == 'American' or player.PlayerData.charinfo.nationality == 'United States'
        return player and photo and {
            source = player.PlayerData.source,
            citizenid = player.PlayerData.citizenid,
            firstname = player.PlayerData.charinfo.firstname,
            lastname = player.PlayerData.charinfo.lastname,
            sex = getGender(player.PlayerData.charinfo.gender),
            dob = player.PlayerData.charinfo.birthdate,
            nationality = player.PlayerData.charinfo.nationality,
            residentType = isAmerican and 'Permanent Resident' or 'Temporary Resident',
            visaId = GenerateRandomLicense('VSA') .. player.PlayerData.citizenid,
            height = math.random(5, 6),
            photo = photo,
            driverNo = GenerateRandomLicense('DL') .. player.PlayerData.citizenid,
            pilotNo = GenerateRandomLicense('P') .. player.PlayerData.citizenid,
            businessNo = GenerateRandomLicense('LS') .. player.PlayerData.citizenid,
            issued = os.date("%x", os.time()),
            weaponType = 'Class IV',
            licenseType = 'PPL',
            designation = string.format('%s %s', player.PlayerData.job.label, player.PlayerData.job.grade.name)
        }
    end

    function AddLicense(source, license)
        local player = QBCore.Functions.GetPlayer(source)
        if not player then return false end
        local licences = player.PlayerData.metadata['licences']
        licences[license] = true
        player.Functions.SetMetaData('licences', licences)
        return true
    end

    function RemoveLicense(source, license)
        local player = QBCore.Functions.GetPlayer(source)
        if not player then return false end
        local licences = player.PlayerData.metadata['licences']
        licences[license] = false
        player.Functions.SetMetaData('licences', licences)
        return true
    end

    function RemoveMoney(src, amount)
        local player = QBCore.Functions.GetPlayer(src)
        return player and player.Functions.RemoveMoney('bank', amount) or false
    end

    if Config.Inventory ~= 'ox_inventory' then
        for name, _ in pairs(Config.Identities) do
            QBCore.Functions.CreateUseableItem(name, function(source, item)
                local metadata = item.info
                metadata.slot = item.slot
                if HasMetadata(metadata) then
                    exports['cad-identity']:showIdentity(source, item.name, metadata)
                    return false
                else
                    exports['cad-identity']:requestIdentity(source, item.name, false)
                    return true
                end
            end)
        end
    end
end

if Config.Framework == 'esx' then
    local ESX = exports.es_extended:getSharedObject()

    function GetPlayerInfo(src)
        local xPlayer = ESX.GetPlayerFromId(src)
        local photo = exports['cad-identity']:getPedHeadshot(src)
        return xPlayer and photo and {
            source = xPlayer.source,
            citizenid = xPlayer.identifier,
            firstname = xPlayer.firstname,
            lastname = xPlayer.lastname,
            sex = xPlayer.sex,
            dob = xPlayer.dateofbirth,
            nationality = 'Los Santos',
            residentType = 'Permanent Resident',
            visaId = GenerateRandomLicense('VSA') .. xPlayer.identifier,
            height = math.random(5, 6),
            photo = photo,
            driverNo = GenerateRandomLicense('DL') .. xPlayer.identifier,
            pilotNo = GenerateRandomLicense('P') .. xPlayer.identifier,
            businessNo = GenerateRandomLicense('LS') .. xPlayer.identifier,
            issued = os.date("%x", os.time()),
            weaponType = 'Class IV',
            licenseType = 'PPL',
            designation = string.format('%s %s', xPlayer.job.label, xPlayer.job.grade_label)
        }
    end

    function AddLicense(source, license)
        TriggerEvent('esx_license:addLicense', source, license)
        return true
    end

    function RemoveLicense(source, license)
        TriggerEvent('esx_license:removeLicense', source, license)
        return true
    end

    function RemoveMoney(src, amount)
        local xPlayer = ESX.GetPlayerFromId(src)
        local bank = xPlayer.getAccount('bank')
        if bank and bank.money >= amount then
            xPlayer.removeAccountMoney('bank', amount)
            return true
        end
        return false
    end
end

if Config.Inventory == 'ox_inventory' then
    function AddItem(src, item, amount, info)
        if info?.itemLabel and info?.itemImage then
            info.label = info?.itemLabel
            info.imageurl = info?.itemImage
            info.itemLabel = nil
            info.itemImage = nil
        end

        return exports.ox_inventory:AddItem(src, item, amount, info)
    end

    exports('useCards', function(event, item, inv, slot, _)
        local playerId = inv.id
        if event == 'usingItem' then
            if Config.Identities[item.name] then
                local data = exports.ox_inventory:GetSlot(playerId, slot)
                if HasMetadata(data.metadata) then
                    exports['cad-identity']:showIdentity(playerId, item.name, data.metadata)
                    return false
                else
                    exports['cad-identity']:requestIdentity(playerId, item.name, false)
                    return true
                end
            end
            return
        end
    end)
else
    function AddItem(src, item, amount, info)
        local success = exports[Config.Inventory]:AddItem(src, item, amount, nil, info)

        if success then
            if info?.itemLabel then
                exports[Config.Inventory]:SetItemData(src, item, 'label', info?.itemLabel)
                info.itemLabel = nil
            end
            if info?.itemImage then
                exports[Config.Inventory]:SetItemData(src, item, 'image', info?.itemImage)
                info.itemImage = nil
            end
            if GetResourceState('qb-core') == 'started' then
                local items = exports['qb-core']:GetSharedItems()
                TriggerClientEvent('qb-inventory:client:ItemBox', src, items[item], 'add')
            end
        end

        return success
    end
end

exports('addLicense', AddLicense)
exports('removeLicense', RemoveLicense)

lib.addCommand('provide_license', {
    help = 'Provide license',
    params = {
        {
            name = 'target',
            type = 'playerId',
            help = 'Target player\'s server id',
        },
        {
            name = 'license',
            type = 'string',
            help = 'license type',
            optional = true
        },
    },
    restricted = 'group.admin'
}, function(source, args, raw)
    AddLicense(args.target, args.license)
end)

lib.addCommand('revoke_license', {
    help = 'Revoke license',
    params = {
        {
            name = 'target',
            type = 'playerId',
            help = 'Target player\'s server id',
        },
        {
            name = 'license',
            type = 'string',
            help = 'license type',
            optional = true
        },
    },
    restricted = 'group.admin'
}, function(source, args, raw)
    RemoveLicense(args.target, args.license)
end)