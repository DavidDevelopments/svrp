if Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
    QBCore = exports['qb-core']:GetCoreObject()
elseif Config.FrameWork == 'esx' then
    ESX = exports['es_extended']:getSharedObject()
end

function IsAllowedtoLogout(src)
    return true
end

RegisterServerCallback = function (name, cb)
    if GetResourceState('ox_lib') == 'started' then
        lib.callback.register(name, function(source, ...)
            local promise = promise.new()

            cb(source, function(result)
                promise:resolve(result)
            end, ...)

            return Citizen.Await(promise)
        end)
    elseif Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
        QBCore.Functions.CreateCallback(name, cb)
    elseif Config.FrameWork == 'esx' then
        ESX.RegisterServerCallback(name, cb)
    end
end

function IsAllowedtoSetslot(src)
    return true
end

local function convertPosition(position)
    return PrismUtils.ConvertPosition(position)
end

local function GetRandomApartment(table)
    local index = math.random(1, #table)
    return table[index], index
end

local GetRandomKey = function(tbl)
    local keys = {}
    for key in pairs(tbl) do
        table.insert(keys, key)
    end
    return keys[math.random(1, #keys)]
end

local function CreateApartmentId(type)
    local UniqueFound = false
    local AparmentId = nil

    while not UniqueFound do
        AparmentId = tostring(math.random(1, 9999))
        local result = MySQL.query.await('SELECT COUNT(*) as count FROM apartments WHERE name = ?', { tostring(type .. AparmentId) })
        if result[1].count == 0 then
            UniqueFound = true
        end
    end
    return AparmentId
end

local function GetPhoneNumber(src, identifier)
    if Config.UsePhoneNumber.enable then
        if Config.UsePhoneNumber.phone_resource == 'gks' then
            return exports["gksphone"]:GetPhoneBySource(src)
        elseif Config.UsePhoneNumber.phone_resource == 'qs' then
            return  exports['qs-smartphone-pro']:GetPhoneNumberFromIdentifier(identifier, true)
        elseif Config.UsePhoneNumber.phone_resource == 'lb' then
            return exports["lb-phone"]:GetEquippedPhoneNumber(src)
        elseif Config.UsePhoneNumber.phone_resource == 'yseries' then
            return exports.yseries:GetPhoneNumberBySourceId(src)
        end
    end
    return nil
end

local function Additem(player, item, count, metadata)
    if Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
        return player.Functions.AddItem(item, count, false, metadata)
    elseif Config.FrameWork == 'esx' then
        return player.addInventoryItem(item, count)
    end
end

function GetPlayerSlots(source)
    local Slots = Config.FreeSlots
    local identifier = GetPlayerIdentifierByType(source, Config.IdentifierType)

    local result = MySQL.prepare.await('SELECT * FROM prism_multicharacter WHERE identifier = ?', {identifier})

    if not result or not result.amount then
        MySQL.insert.await('INSERT INTO prism_multicharacter (identifier, amount) VALUES (?, ?)', {
            identifier,
            Config.FreeSlots,
        })
        return Slots
    end

    return result.amount
end

function SaveNationality(identifier, nationality)
    if not identifier or not nationality then return end
    MySQL.query.await('UPDATE `users` SET `nationality` = ? WHERE `identifier` = ?', {nationality, identifier})
end

function GetNationality(identifier)
    if not identifier then return nil end
    if Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
        local result = MySQL.prepare.await('SELECT `charinfo` FROM `players` WHERE `citizenid` = ?', {identifier})
        if result then
            local charinfo = json.decode(result)
            return charinfo and charinfo.nationality
        end
        return nil
    else
        local result = MySQL.prepare.await('SELECT `nationality` FROM `users` WHERE `identifier` = ?', {identifier})
        return result
    end
end

exports('GetNationality', GetNationality)

function CreateCharacter(src, data)
    if Config.FrameWork == 'esx' then
        local charIdentifier = Config.Prefix..''..data.cid
        TriggerEvent('esx:onPlayerJoined', src, charIdentifier, {
            firstname = data.firstname,
            lastname = data.lastname,
            sex = data.gender == 0 and 'm' or 'f',
            height = 190,
            dateofbirth = data.birthdate,
            nationality = data.nationality
        })

        return true
    elseif Config.FrameWork == 'qbx' or Config.FrameWork == 'qb' then
        local newData = {}

        newData.charinfo = data
        newData.charinfo.height = 190

        if Config.FrameWork == 'qb' then
            newData.cid = data.cid
        end

        local success = Config.FrameWork == 'qbx' and exports.qbx_core:Login(src, nil, newData) or QBCore.Player.Login(src, false, newData)

        return success
    end
end

function GetPlayer(src)
    if Config.FrameWork == 'esx' then
        return ESX.GetPlayerFromId(src)
    elseif Config.FrameWork == 'qbx' or Config.FrameWork == 'qb' then
        return QBCore.Functions.GetPlayer(src)
    end
end

local CharacterCache = {}

function GetPlayerCharacters(src)
    local Characters = {}
    
    if Config.FrameWork == 'esx' then
        local fullIdentifier = GetPlayerIdentifierByType(src, Config.IdentifierType)
        if not fullIdentifier then
            print('[ERROR] Failed to get player identifier for source: ' .. src)
            return Characters
        end
        
        local identifierHash = fullIdentifier:match(":(%w+)$")
        if not identifierHash then
            print('[ERROR] Failed to extract identifier hash from: ' .. fullIdentifier)
            return Characters
        end
        
        local result = MySQL.query.await('SELECT * FROM users WHERE identifier LIKE ?', { '%:' .. identifierHash })

        local identifiers = {}
        for i = 1, #result do
            identifiers[i] = result[i].identifier
        end
        local allSkins = GrabAllSkins(identifiers)

        for i = 1, #result do
            local char = result[i]
            Characters[i] = {
                firstname = char.firstname,
                lastname = char.lastname,
                gender = PrismUtils.NormalizeGender(char.sex),
                job = GetJobLabel(char.job),
                position = convertPosition(char.position),
                identifier = char.identifier,
                number = GetPhoneNumber(src, char.identifier),
                accounts = char.accounts,
                dateofbirth = char.dateofbirth,
                nationality = char.nationality,
                skin = allSkins[char.identifier]
            }
        end
    elseif Config.FrameWork == 'qbx' or Config.FrameWork == 'qb' then
        local result = {}
        if Config.FrameWork == 'qbx' then
            local license2, license = GetPlayerIdentifierByType(src, 'license2'), GetPlayerIdentifierByType(src, 'license')
            
            if not license and not license2 then
                print('[ERROR] Failed to get license identifiers for source: ' .. src)
                return Characters
            end
            
            result = MySQL.query.await('SELECT citizenid, cid, charinfo, money, job, gang, position, metadata FROM players WHERE license = ? OR license = ? ORDER BY cid', {license, license2})
        else
            local license = QBCore.Functions.GetIdentifier(src, 'license')

            if not license then
                print('[ERROR] Failed to get license identifier for source: ' .. src)
                return Characters
            end
            
            result = MySQL.query.await('SELECT citizenid, cid, charinfo, money, job, gang, position, metadata FROM players WHERE license = ? ORDER BY cid', {license})
        end

        local citizenids = {}
        for i = 1, #result do
            citizenids[i] = result[i].citizenid
        end
        local allSkins = GrabAllSkins(citizenids)

        for i = 1, #result do
            local char = result[i]
            local charinfo = PrismUtils.SafeJsonDecode(char.charinfo, {})
            local jobData = PrismUtils.SafeJsonDecode(char.job, {})
            Characters[i] = {
                charinfo = charinfo,
                job = GetJobLabel(jobData) or (type(jobData) == 'table' and (jobData.label or jobData.name)) or 'Unemployed',
                position = convertPosition(char.position),
                cid = char.cid,
                citizenid = char.citizenid,
                number = GetPhoneNumber(src, char.citizenid),
                money = char.money,
                gang = char.gang,
                metadata = char.metadata,
                skin = allSkins[char.citizenid]
            }
        end
    end
    return Characters
end

function GiveStarterItems(src)
    local Player = GetPlayer(src)
    CreateThread(function ()
        if not Player then
            print('[ERROR] Failed to get player data for source: ' .. src)
            return 
        end

        if Config.StarterItems then
            for _, item in pairs(Config.StarterItems) do
                local info = {}
                if Config.FrameWork ~= 'esx' then
                    if item.name == "id_card" then
                        info.citizenid = Player.PlayerData.citizenid
                        info.firstname = Player.PlayerData.charinfo.firstname
                        info.lastname = Player.PlayerData.charinfo.lastname
                        info.birthdate = Player.PlayerData.charinfo.birthdate
                        info.gender = Player.PlayerData.charinfo.gender
                        info.nationality = Player.PlayerData.charinfo.nationality
                    elseif item.name == "driver_license" then
                        info.firstname = Player.PlayerData.charinfo.firstname
                        info.lastname = Player.PlayerData.charinfo.lastname
                        info.birthdate = Player.PlayerData.charinfo.birthdate
                        info.type = "Class C Driver License"
                    end
                end
                Additem(Player, item.name, item.amount, info)
            end
        end
        if Config.FrameWork == 'qbx' and GetResourceState('qbx_properties') == 'started' then
            local PropertiesConfig = require '@qbx_properties.config.shared'
            local apartConfig = require '@qbx_properties.config.server'
            local ApartmentsData = PropertiesConfig.apartmentOptions
            local ApartmentData, index = GetRandomApartment(ApartmentsData)
            local interior = ApartmentsData[index].interior
            local interactData = {
                {
                    type = 'logout',
                    coords = PropertiesConfig.interiors[interior].logout
                },
                {
                    type = 'clothing',
                    coords = PropertiesConfig.interiors[interior].clothing
                },
                {
                    type = 'exit',
                    coords = PropertiesConfig.interiors[interior].exit
                }
            }

            local stashData = {
                {
                    coords = PropertiesConfig.interiors[interior].stash,
                    slots = apartConfig.apartmentStash.slots,
                    maxWeight = apartConfig.apartmentStash.maxWeight,
                }
            }

            local result = MySQL.single.await('SELECT id FROM properties ORDER BY id DESC')
            local apartmentNumber = result?.id or 0
        
            ::again::
        
            apartmentNumber += 1
            local numberExists = MySQL.single.await('SELECT * FROM properties WHERE property_name = ?', {string.format('%s %s', PropertiesConfig.apartmentOptions[index].label, apartmentNumber)})
            if numberExists then goto again end

            local id = MySQL.insert.await('INSERT INTO `properties` (`coords`, `property_name`, `owner`, `interior`, `interact_options`, `stash_options`) VALUES (?, ?, ?, ?, ?, ?)', {
                json.encode(PropertiesConfig.apartmentOptions[index].enter),
                string.format('%s %s', PropertiesConfig.apartmentOptions[index].label, apartmentNumber),
                Player.PlayerData.citizenid,
                interior,
                json.encode(interactData),
                json.encode(stashData),
            })

            TriggerClientEvent('qbx_properties:client:addProperty', -1, PropertiesConfig.apartmentOptions[index].enter)
        end

        if Config.FrameWork == 'qb'  and GetResourceState('qb-apartments') == 'started' then
            local ApartmentsData = Apartments.Locations
            local randomApartment = ApartmentsData[GetRandomKey(ApartmentsData)]
            local num = CreateApartmentId(randomApartment.name)
            local apartmentId = tostring(randomApartment.name .. num)
            local label = tostring(randomApartment.label .. " " .. num)
            MySQL.insert('INSERT INTO apartments (name, type, label, citizenid) VALUES (?, ?, ?, ?)', {
                apartmentId,
                randomApartment.name,
                label,
                Player.PlayerData.citizenid
            })
            TriggerClientEvent("apartments:client:SetHomeBlip", src, randomApartment.name)
        end
    end)
end

local function mergeTables(...)
    local mergedTable = {}
    for _, tbl in ipairs({...}) do
        if type(tbl) == "table" then
            for index, value in pairs(tbl) do
                mergedTable[index] = value
            end
        end
    end
    return mergedTable
end

local batchableAppearances = {
    ['skinchanger'] = true,
    ['fivem-appearance'] = true,
    ['illenium-appearance'] = true,
    ['qb-clothing'] = true,
    ['crm-appearance'] = true,
}

local function tofloat(num)
    return (num or 0) + 0.0
end

local function ConvertOldSkinchangerToIllenium(oldSkin, sex)
    local gender = PrismUtils.NormalizeGender(sex)
    local isMale = gender == 0

    return {
        model = isMale and 'mp_m_freemode_01' or 'mp_f_freemode_01',
        components = {
            { component_id = 0, drawable = 0, texture = 0 },
            { component_id = 1, drawable = oldSkin.mask_1 or 0, texture = oldSkin.mask_2 or 0 },
            { component_id = 2, drawable = 0, texture = 0 },
            { component_id = 3, drawable = oldSkin.arms or 0, texture = oldSkin.arms_2 or 0 },
            { component_id = 4, drawable = oldSkin.pants_1 or 0, texture = oldSkin.pants_2 or 0 },
            { component_id = 5, drawable = oldSkin.bags_1 or 0, texture = oldSkin.bags_2 or 0 },
            { component_id = 6, drawable = oldSkin.shoes_1 or 0, texture = oldSkin.shoes_2 or 0 },
            { component_id = 7, drawable = oldSkin.chain_1 or 0, texture = oldSkin.chain_2 or 0 },
            { component_id = 8, drawable = oldSkin.tshirt_1 or 0, texture = oldSkin.tshirt_2 or 0 },
            { component_id = 9, drawable = oldSkin.bproof_1 or 0, texture = oldSkin.bproof_2 or 0 },
            { component_id = 10, drawable = oldSkin.decals_1 or 0, texture = oldSkin.decals_2 or 0 },
            { component_id = 11, drawable = oldSkin.torso_1 or 0, texture = oldSkin.torso_2 or 0 },
        },
        props = {
            { prop_id = 0, drawable = oldSkin.helmet_1 or -1, texture = oldSkin.helmet_2 or -1 },
            { prop_id = 1, drawable = oldSkin.glasses_1 or -1, texture = oldSkin.glasses_2 or -1 },
            { prop_id = 2, drawable = oldSkin.ears_1 or -1, texture = oldSkin.ears_2 or -1 },
            { prop_id = 6, drawable = oldSkin.watches_1 or -1, texture = oldSkin.watches_2 or -1 },
            { prop_id = 7, drawable = oldSkin.bracelets_1 or -1, texture = oldSkin.bracelets_2 or -1 },
        },
        hair = {
            style = oldSkin.hair_1 or 0,
            texture = oldSkin.hair_2 or 0,
            color = oldSkin.hair_color_1 or 0,
            highlight = oldSkin.hair_color_2 or 0,
        },
        headBlend = {
            shapeFirst = oldSkin.mom or 0,
            shapeSecond = oldSkin.dad or 0,
            shapeThird = 0,
            skinFirst = oldSkin.mom or 0,
            skinSecond = oldSkin.dad or 0,
            skinThird = 0,
            shapeMix = tofloat((oldSkin.face_md_weight or 0) / 100),
            skinMix = tofloat((oldSkin.skin_md_weight or 0) / 100),
            thirdMix = 0,
        },
        headOverlays = {
            blemishes = { style = oldSkin.blemishes_1 or 0, opacity = tofloat((oldSkin.blemishes_2 or 0) / 10), color = 0, secondColor = 0 },
            beard = { style = oldSkin.beard_1 or 0, opacity = tofloat((oldSkin.beard_2 or 0) / 10), color = oldSkin.beard_3 or 0, secondColor = oldSkin.beard_4 or 0 },
            eyebrows = { style = oldSkin.eyebrows_1 or 0, opacity = tofloat((oldSkin.eyebrows_2 or 0) / 10), color = oldSkin.eyebrows_3 or 0, secondColor = oldSkin.eyebrows_4 or 0 },
            ageing = { style = oldSkin.age_1 or 0, opacity = tofloat((oldSkin.age_2 or 0) / 10), color = 0, secondColor = 0 },
            makeUp = { style = oldSkin.makeup_1 or 0, opacity = tofloat((oldSkin.makeup_2 or 0) / 10), color = oldSkin.makeup_3 or 0, secondColor = oldSkin.makeup_4 or 0 },
            blush = { style = oldSkin.blush_1 or 0, opacity = tofloat((oldSkin.blush_2 or 0) / 10), color = oldSkin.blush_3 or 0, secondColor = oldSkin.blush_4 or 0 },
            complexion = { style = oldSkin.complexion_1 or 0, opacity = tofloat((oldSkin.complexion_2 or 0) / 10), color = 0, secondColor = 0 },
            sunDamage = { style = oldSkin.sun_1 or 0, opacity = tofloat((oldSkin.sun_2 or 0) / 10), color = 0, secondColor = 0 },
            lipstick = { style = oldSkin.lipstick_1 or 0, opacity = tofloat((oldSkin.lipstick_2 or 0) / 10), color = oldSkin.lipstick_3 or 0, secondColor = oldSkin.lipstick_4 or 0 },
            moleAndFreckles = { style = oldSkin.moles_1 or 0, opacity = tofloat((oldSkin.moles_2 or 0) / 10), color = 0, secondColor = 0 },
            chestHair = { style = oldSkin.chest_1 or 0, opacity = tofloat((oldSkin.chest_2 or 0) / 10), color = oldSkin.chest_3 or 0, secondColor = 0 },
            bodyBlemishes = { style = oldSkin.bodyb_1 or 0, opacity = tofloat((oldSkin.bodyb_2 or 0) / 10), color = oldSkin.bodyb_3 or 0, secondColor = oldSkin.bodyb_4 or 0 },
        },
        faceFeatures = {
            noseWidth = tofloat((oldSkin.nose_1 or 0) / 10),
            nosePeakHigh = tofloat((oldSkin.nose_2 or 0) / 10),
            nosePeakSize = tofloat((oldSkin.nose_3 or 0) / 10),
            noseBoneHigh = tofloat((oldSkin.nose_4 or 0) / 10),
            nosePeakLowering = tofloat((oldSkin.nose_5 or 0) / 10),
            noseBoneTwist = tofloat((oldSkin.nose_6 or 0) / 10),
            eyeBrownHigh = tofloat((oldSkin.eyebrows_5 or 0) / 10),
            eyeBrownForward = tofloat((oldSkin.eyebrows_6 or 0) / 10),
            cheeksBoneHigh = tofloat((oldSkin.cheeks_1 or 0) / 10),
            cheeksBoneWidth = tofloat((oldSkin.cheeks_2 or 0) / 10),
            cheeksWidth = tofloat((oldSkin.cheeks_3 or 0) / 10),
            eyesOpening = tofloat((oldSkin.eye_squint or 0) / 10),
            lipsThickness = tofloat((oldSkin.lip_thickness or 0) / 10),
            jawBoneWidth = tofloat((oldSkin.jaw_1 or 0) / 10),
            jawBoneBackSize = tofloat((oldSkin.jaw_2 or 0) / 10),
            chinBoneLowering = tofloat((oldSkin.chin_1 or 0) / 10),
            chinBoneLenght = tofloat((oldSkin.chin_2 or 0) / 10),
            chinBoneSize = tofloat((oldSkin.chin_3 or 0) / 10),
            chinHole = tofloat((oldSkin.chin_4 or 0) / 10),
            neckThickness = tofloat((oldSkin.neck_thickness or 0) / 10),
        },
        eyeColor = oldSkin.eye_color or 0,
        tattoos = {},
    }
end

local function NormalizeFetchedSkin(raw, sex)
    local skin = PrismUtils.DecodeAppearance(raw)
    if not skin then
        return nil
    end

    if PrismUtils.IsOldSkinchangerFormat(skin) then
        return ConvertOldSkinchangerToIllenium(skin, sex or skin.sex)
    end

    if not skin.model then
        local gender = PrismUtils.NormalizeGender(sex or skin.sex)
        skin.model = gender == 0 and 'mp_m_freemode_01' or 'mp_f_freemode_01'
    end

    return skin
end

local function FetchUsersSkin(identifier)
    local result = MySQL.single.await('SELECT `skin`, `sex` FROM `users` WHERE `identifier` = ? LIMIT 1', { identifier })
    if not result then
        return nil
    end
    return NormalizeFetchedSkin(result.skin, result.sex)
end

local function FetchPlayerskinsSkin(identifier)
    local result = MySQL.single.await('SELECT `skin`, `model` FROM `playerskins` WHERE `citizenid` = ? AND active = 1 LIMIT 1', { identifier })
    if not result then
        result = MySQL.single.await('SELECT `skin`, `model` FROM `playerskins` WHERE `citizenid` = ? ORDER BY id DESC LIMIT 1', { identifier })
    end
    if not result then
        return nil
    end

    local skin = NormalizeFetchedSkin(result.skin)
    if skin and not skin.model and result.model then
        skin.model = result.model
    end
    return skin
end

function GrabAllSkins(identifiers)
    local skins = {}
    if not identifiers or #identifiers == 0 then return skins end

    local placeholders = {}
    for i = 1, #identifiers do
        placeholders[i] = '?'
    end
    local inClause = table.concat(placeholders, ',')

    if (Config.FrameWork == 'qb' or Config.FrameWork == 'qbx') and batchableAppearances[Config.Appearance] then
        local query = 'SELECT `citizenid`, `skin`, `model` FROM `playerskins` WHERE `citizenid` IN (' .. inClause .. ') AND active = 1'
        local success, result = pcall(MySQL.query.await, query, identifiers)

        if success and result then
            for _, row in ipairs(result) do
                local decoded = NormalizeFetchedSkin(row.skin)
                if decoded then
                    if not decoded.model and row.model then
                        decoded.model = row.model
                    end
                    skins[row.citizenid] = decoded
                end
            end
        end

        -- Fill characters missing an active skin (inactive rows / legacy qb-clothing leftovers)
        local missing = {}
        for _, id in ipairs(identifiers) do
            if not skins[id] then
                missing[#missing + 1] = id
            end
        end

        if #missing > 0 then
            local missPlaceholders = {}
            for i = 1, #missing do
                missPlaceholders[i] = '?'
            end
            local psQuery = 'SELECT `citizenid`, `skin`, `model` FROM `playerskins` WHERE `citizenid` IN (' .. table.concat(missPlaceholders, ',') .. ') ORDER BY id DESC'
            local psOk, psResult = pcall(MySQL.query.await, psQuery, missing)
            if psOk and psResult then
                for _, row in ipairs(psResult) do
                    if not skins[row.citizenid] then
                        local decoded = NormalizeFetchedSkin(row.skin)
                        if decoded then
                            if not decoded.model and row.model then
                                decoded.model = row.model
                            end
                            skins[row.citizenid] = decoded
                        end
                    end
                end
            end

            -- Last resort: per-citizenid GrabSkin (handles other appearance resources)
            for _, id in ipairs(missing) do
                if not skins[id] then
                    skins[id] = GrabSkin(id)
                end
            end
        end

        return skins
    elseif Config.FrameWork == 'esx' and batchableAppearances[Config.Appearance] then
        local query = 'SELECT `identifier`, `skin`, `sex` FROM `users` WHERE `identifier` IN (' .. inClause .. ')'
        local success, result = pcall(MySQL.query.await, query, identifiers)

        if success and result then
            for _, row in ipairs(result) do
                local decoded = NormalizeFetchedSkin(row.skin, row.sex)
                if decoded then
                    skins[row.identifier] = decoded
                end
            end

            local missing = {}
            for _, id in ipairs(identifiers) do
                if not skins[id] then
                    missing[#missing + 1] = id
                end
            end

            if #missing > 0 then
                local missPlaceholders = {}
                for i = 1, #missing do
                    missPlaceholders[i] = '?'
                end
                local psQuery = 'SELECT `citizenid`, `skin`, `model` FROM `playerskins` WHERE `citizenid` IN (' .. table.concat(missPlaceholders, ',') .. ')'
                local psOk, psResult = pcall(MySQL.query.await, psQuery, missing)
                if psOk and psResult then
                    for _, row in ipairs(psResult) do
                        if not skins[row.citizenid] then
                            local decoded = NormalizeFetchedSkin(row.skin)
                            if decoded then
                                if not decoded.model and row.model then
                                    decoded.model = row.model
                                end
                                skins[row.citizenid] = decoded
                            end
                        end
                    end
                end
            end

            return skins
        end
    end

    for _, id in ipairs(identifiers) do
        skins[id] = GrabSkin(id)
    end

    return skins
end

function GrabSkin(identifier)
    if not identifier then
        return nil
    end

    local skin = nil

    if Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
        if Config.Appearance == 'bl_appearance' then
            local result = MySQL.query.await('SELECT * FROM `appearance` WHERE `id` = ?', { identifier })
            if result and result[1] and result[1].skin then
                skin = mergeTables(
                    PrismUtils.DecodeAppearance(result[1].skin) or {},
                    PrismUtils.DecodeAppearance(result[1].clothes) or {},
                    PrismUtils.DecodeAppearance(result[1].tattoos) or {}
                )
            end
        elseif Config.Appearance == 'tgiann-clothing' then
            local result = MySQL.query.await('SELECT * FROM tgiann_skin WHERE citizenid = ?', { identifier })
            if result and result[1] and result[1].skin then
                skin = {
                    skin = PrismUtils.DecodeAppearance(result[1].skin),
                    model = tonumber(result[1].model)
                }
            end
        elseif Config.Appearance == 'rcore_clothing' then
            local rcoreSkin = exports['rcore_clothing']:getSkinByIdentifier(identifier)
            skin = {
                skin = rcoreSkin.skin,
                model = rcoreSkin.ped_model,
            }
        elseif Config.Appearance == 'dx_clothing' then
            skin = {
                skin = false,
                tattoos = false
            }
            local decoded = FetchPlayerskinsSkin(identifier)
            if decoded then
                skin.skin = decoded
            end
            skin.tattoos = exports['dx_clothing']:getTattoosByIdentifier(identifier)
        elseif Config.Appearance == 'karma_clothing' then
            local result = MySQL.query.await('SELECT * FROM `playerskins` WHERE `citizenid` = ? AND active = 1', { identifier })
            if result and result[1] and result[1].skin then
                skin = {
                    skin = {
                        newSkin = PrismUtils.DecodeAppearance(result[1].skin),
                        newHead = {
                            headblend = {},
                            features = {},
                            overlays = {},
                            eyeColor = 0,
                            fade = 0,
                            tattoos = {}
                        }
                    }
                }
                local headDataQuery = MySQL.single.await('SELECT citizenid, model, head_blend, head_features, head_overlays, fade, tattoos, eye_color FROM karma_head_clothing WHERE citizenid = ? LIMIT 1', { identifier })
                if headDataQuery then
                    skin.skin.newHead = {
                        headblend = PrismUtils.SafeJsonDecode(headDataQuery.head_blend, {}),
                        features = PrismUtils.SafeJsonDecode(headDataQuery.head_features, {}),
                        overlays = PrismUtils.SafeJsonDecode(headDataQuery.head_overlays, {}),
                        eyeColor = headDataQuery.eye_color,
                        fade = headDataQuery.fade,
                        tattoos = PrismUtils.SafeJsonDecode(headDataQuery.tattoos, {})
                    }
                end
            end
        else
            skin = FetchPlayerskinsSkin(identifier)
        end
    elseif Config.FrameWork == 'esx' then
        if Config.Appearance == 'qb-clothing' then
            return nil
        elseif Config.Appearance == 'bl_appearance' then
            local result = MySQL.query.await('SELECT * FROM `appearance` WHERE `id` = ?', { identifier })
            if result and result[1] and result[1].skin then
                skin = mergeTables(
                    PrismUtils.DecodeAppearance(result[1].skin) or {},
                    PrismUtils.DecodeAppearance(result[1].clothes) or {},
                    PrismUtils.DecodeAppearance(result[1].tattoos) or {}
                )
            end
        elseif Config.Appearance == 'tgiann-clothing' then
            local result = MySQL.query.await('SELECT * FROM tgiann_skin WHERE citizenid = ?', { identifier })
            if result and result[1] and result[1].skin then
                skin = {
                    skin = PrismUtils.DecodeAppearance(result[1].skin),
                    model = tonumber(result[1].model)
                }
            end
        elseif Config.Appearance == 'rcore_clothing' then
            local rcoreSkin = exports['rcore_clothing']:getSkinByIdentifier(identifier)
            skin = {
                skin = rcoreSkin.skin,
                model = rcoreSkin.ped_model,
            }
        elseif Config.Appearance == 'dx_clothing' then
            skin = {
                skin = false,
                tattoos = false
            }
            local decoded = FetchUsersSkin(identifier)
            if decoded then
                skin.skin = decoded
            end
            skin.tattoos = exports['dx_clothing']:getTattoosByIdentifier(identifier)
        elseif Config.Appearance == 'karma_clothing' then
            skin = FetchPlayerskinsSkin(identifier)
        else
            -- illenium-appearance / fivem-appearance / skinchanger / crm on ESX
            skin = FetchUsersSkin(identifier)
            if not skin then
                skin = FetchPlayerskinsSkin(identifier)
            end
        end
    end

    return skin
end
