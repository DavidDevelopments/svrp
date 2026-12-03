local PrismUtils = {}

function PrismUtils.ValidatePosition(position)
    if not position then
        return false
    end

    return position.x and position.y and position.z and type(position.x) == 'number'
end

function PrismUtils.ConvertPosition(position)
    if not position then
        return Config.DefaultSpawn
    end

    local parsed = position
    if type(position) == 'string' then
        parsed = json.decode(position) or position
    end

    if not PrismUtils.ValidatePosition(parsed) then
        return Config.DefaultSpawn
    end

    return vec4(parsed.x, parsed.y, parsed.z, parsed.w or Config.DefaultSpawn.w)
end

function PrismUtils.NormalizeGender(value)
    if value == nil then
        return 0
    end

    if type(value) == 'boolean' then
        return value and 1 or 0
    end

    if type(value) == 'number' then
        return value == 0 and 0 or 1
    end

    if type(value) == 'string' then
        local normalized = value:lower():gsub('^%s+', ''):gsub('%s+$', '')
        if normalized == '0' or normalized == 'm' or normalized == 'male' then
            return 0
        end
        if normalized == '1' or normalized == 'f' or normalized == 'female' then
            return 1
        end

        local asNumber = tonumber(normalized)
        if asNumber ~= nil then
            return asNumber == 0 and 0 or 1
        end
    end

    return 0
end

function PrismUtils.IsMaleModel(model)
    if model == nil then
        return nil
    end

    if type(model) == 'string' then
        local lower = model:lower()
        if lower == 'mp_f_freemode_01' or lower:find('mp_f_', 1, true) then
            return false
        end
        if lower == 'mp_m_freemode_01' or lower:find('mp_m_', 1, true) then
            return true
        end
        model = joaat(model)
    end

    if model == joaat('mp_f_freemode_01') then
        return false
    end
    if model == joaat('mp_m_freemode_01') then
        return true
    end

    return nil
end

--- Decode appearance/skin payloads that may already be tables (oxmysql JSON columns).
function PrismUtils.DecodeAppearance(raw)
    if raw == nil or raw == '' then
        return nil
    end

    if type(raw) == 'table' then
        return raw
    end

    if type(raw) ~= 'string' then
        return nil
    end

    local ok, decoded = pcall(json.decode, raw)
    if ok and type(decoded) == 'table' then
        return decoded
    end

    return nil
end

function PrismUtils.IsIlleniumAppearance(skin)
    return type(skin) == 'table' and (skin.components ~= nil or skin.headBlend ~= nil or skin.hair ~= nil)
end

function PrismUtils.IsOldSkinchangerFormat(skin)
    return type(skin) == 'table' and skin.hair_1 ~= nil and skin.components == nil
end

function PrismUtils.SafeJsonDecode(data, fallback)
    if data == nil or data == '' then
        return fallback or {}
    end

    -- oxmysql often auto-decodes JSON columns into tables already
    if type(data) == 'table' then
        return data
    end

    local ok, result = pcall(json.decode, data)
    if ok then
        return result
    end

    print('[WARNING] Failed to decode JSON data: ' .. tostring(data))
    return fallback or {}
end

function PrismUtils.IsMaleFromSkinOrGender(skin, gender)
    if type(skin) == 'table' then
        local fromModel = PrismUtils.IsMaleModel(skin.model)
        if fromModel ~= nil then
            return fromModel
        end
    end

    return PrismUtils.NormalizeGender(gender) == 0
end

function PrismUtils.SafeJsonEncode(data)
    if not data then
        return '{}'
    end

    local ok, result = pcall(json.encode, data)
    if ok then
        return result
    end

    print('[WARNING] Failed to encode JSON data')
    return '{}'
end

function PrismUtils.IsValidIdentifier(value)
    return value and type(value) == 'string'
end

function PrismUtils.GenerateUniqueId()
    return string.format('id_%d_%d', os.time(), math.random(10000, 99999))
end

function PrismUtils.Clamp(value, min, max)
    return math.max(min, math.min(max, value))
end

function PrismUtils.Round(value, decimals)
    local precision = 10 ^ (decimals or 0)
    return math.floor(value * precision + 0.5) / precision
end

function PrismUtils.TableDeepCopy(value)
    if type(value) ~= 'table' then
        return value
    end

    local copy = {}
    for key, entry in pairs(value) do
        copy[PrismUtils.TableDeepCopy(key)] = PrismUtils.TableDeepCopy(entry)
    end

    return copy
end

function PrismUtils.TableIsEmpty(value)
    return next(value) == nil
end

_G.PrismUtils = PrismUtils
return PrismUtils
