if Config.Framework == 'qb' or Config.Framework == 'qbx' then
    QBCore = exports['qb-core']:GetCoreObject()
elseif Config.Framework == 'esx' then
    ESX = exports['es_extended']:getSharedObject()
end

GetPlayer = function(source)
    if Config.Framework == 'qb' or Config.Framework == 'qbx' then
        return QBCore.Functions.GetPlayer(source)
    elseif Config.Framework == 'esx' then
        return ESX.GetPlayerFromId(source)
    end
end

GetIdentifier = function (src)
    local player = GetPlayer(src)
    if not player then return nil end

    if Config.Framework == 'qb' or Config.Framework == 'qbx' then
        return player.PlayerData and player.PlayerData.citizenid
    elseif Config.Framework == 'esx' then
        return player.identifier
    end
end

local function toPos(c)
    if c and c.x and c.y and c.z then
        return { x = c.x, y = c.y, z = c.z }
    end
end

GetProperties = function (src)
    local identifier = GetIdentifier(src)
    local Properties = {}

    if not identifier then
        print('[prism_spawnselector] GetProperties: player/identifier not found for source ' .. tostring(src))
        return Properties
    end

    local script = Config.UseHousing.Housing_script

    if script == 'qbx_properties' then
        -- Read entrance coords straight from the property row instead of
        -- indexing apartmentOptions with the DB id (that was the bug).
        local rows = MySQL.query.await('SELECT * FROM properties WHERE owner = ?', {identifier})

        for _, property in pairs(rows or {}) do
            local coords = property.coords
            if type(coords) == 'string' then coords = json.decode(coords) end
            local pos = toPos(coords)

            if pos then
                Properties[#Properties+1] = {
                    id = tostring(property.id),
                    name = property.property_name or ('property_' .. property.id),
                    label = property.property_name or ('Property ' .. property.id),
                    description = Config.UseHousing.description,
                    icon = Config.UseHousing.icon,
                    position = pos
                }
            else
                print(('[prism_spawnselector] property %s has no usable coords'):format(property.id))
            end
        end

    elseif script == 'qb-apartments' then
        local apartments = MySQL.query.await('SELECT * FROM apartments WHERE citizenid = ?', {identifier})

        for _, v in ipairs(apartments or {}) do
            local loc = Apartments and Apartments.Locations and Apartments.Locations[v.type]
            local pos = loc and toPos(loc.coords and loc.coords.enter)
            if pos then
                Properties[#Properties+1] = {
                    id = tostring(v.id),
                    name = v.name,
                    label = v.label,
                    icon = Config.UseHousing.icon,
                    description = Config.UseHousing.description,
                    position = pos
                }
            end
        end

    elseif script == 'qs-housing' then
        local apartments = MySQL.query.await('SELECT * FROM `player_houses` WHERE `citizenid` = ?', {identifier})
        local housesList = MySQL.query.await('SELECT * FROM houselocations', {})
        local Houses = {}

        for _, v in ipairs(housesList or {}) do
            Houses[v.name] = {
                label = v.label,
                coords = v.coords and json.decode(v.coords),
            }
        end

        for _, v in ipairs(apartments or {}) do
            local house = Houses[v.house]
            local pos = house and toPos(house.coords and house.coords.enter)
            if pos then
                Properties[#Properties+1] = {
                    id = tostring(v.id),
                    name = v.house,
                    label = house.label,
                    icon = Config.UseHousing.icon,
                    description = Config.UseHousing.description,
                    position = pos
                }
            end
        end

    elseif script == '0r-apartments' then
        local apartments = MySQL.query.await('SELECT * FROM `0resmon_apartment_rooms` WHERE `citizenid` = ?', {identifier})

        for _, v in ipairs(apartments or {}) do
            local data = Apartments and Apartments.Locations and Apartments.Locations[v.apartment_id]
            local pos = data and toPos(data.coords and data.coords.enter)
            if pos then
                Properties[#Properties+1] = {
                    id = tostring(v.id),
                    name = tostring(v.id),
                    label = data.label,
                    icon = Config.UseHousing.icon,
                    description = Config.UseHousing.description,
                    position = pos
                }
            end
        end

    elseif script == 'ps-housing' then
        local apartments = MySQL.query.await('SELECT * FROM `properties` WHERE `owner_citizenid` = ?', {identifier})

        for _, v in ipairs(apartments or {}) do
            local pos = toPos(v.door_data and json.decode(v.door_data))
            if pos then
                Properties[#Properties+1] = {
                    id = 'house_' .. v.property_id,
                    name = 'house_' .. v.property_id,
                    label = v.apartment,
                    icon = Config.UseHousing.icon,
                    description = Config.UseHousing.description,
                    position = pos
                }
            end
        end
    end

    return Properties
end