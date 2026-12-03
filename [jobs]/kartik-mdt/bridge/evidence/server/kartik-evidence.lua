if (GetResourceState('kartik-evidence') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Evidence: ^5kartik-evidence^7")

function GetEvidenceStashId(identifier)
    -- Kartik evidence uses 'kartik_evidence_[ID]' as stash IDs
    -- If the identifier is a number, we prepend the prefix.
    -- If it's already got the prefix, we return as is.
    if type(identifier) == "number" or not identifier:find("kartik_evidence_") then
        return "kartik_evidence_" .. identifier
    end
    return identifier
end

---@param data table { lockerNumber: string/number }
function fetchLockerItems(data)
    local caseId = data.lockerNumber
    if not caseId then return {} end

    local fullData = exports['kartik-evidence']:GetCaseFullDetails(caseId)
    if not fullData then return {} end

    local mdtItems = {}

    if fullData.items and #fullData.items > 0 then
        for i, item in ipairs(fullData.items) do
            local metadata = formatMetadata(item.metadata or {})
            local descParts = {}
            for k, v in pairs(metadata) do
                table.insert(descParts, k .. ": " .. tostring(v))
            end
            
            table.insert(mdtItems, {
                id = i,
                name = item.label or item.name,
                amount = item.count or 1,
                imageUrl = item.image,
                description = table.concat(descParts, " | ")
            })
        end
    end

    return mdtItems
end

local function formatKey(key)
    if not key then return "" end
    -- Remove leading underscore
    key = key:gsub("^_", "")
    -- Special case common evidence keys
    local overrides = {
        ["ammoType"] = "Ammo Type",
        ["weaponSerial"] = "Serial",
        ["weaponLabel"] = "Weapon",
    }
    if overrides[key] then return overrides[key] end
    
    key = key:gsub("(%l)(%u)", "%1 %2")
    key = key:gsub("_", " ")
    key = key:gsub("(%a)([%w]*)", function(first, rest)
        return first:upper() .. rest:lower()
    end)
    return key
end

local function sanitizeMetadataValue(v)
    if type(v) == "table" then
        if v.x and v.y and v.z then 
            return nil
        end
        if v[1] and v[1].key and v[1].value then
            return nil
        end
        return json.encode(v)
    elseif type(v) == "userdata" then
        return nil
    end
    return v
end

function formatMetadata(metadata)
    if type(metadata) ~= "table" then return {} end
    local sanitized = {}
    
    local hiddenKeys = {
        ["_location"] = true,
        ["_origin"] = true,
        ["_coords"] = true,
        ["_type"] = true -- Usually redundant (e.g. "blood" for blood sample)
    }

    for k, v in pairs(metadata) do
        local key = tostring(k)
        
        -- 1. Flatten the "information" array from kartik-evidence
        if key == "information" and type(v) == "table" then
            for _, info in ipairs(v) do
                if info.key and info.value then
                    sanitized[formatKey(info.key)] = sanitizeMetadataValue(info.value)
                end
            end
        -- 2. Skip hidden keys
        elseif not hiddenKeys[key] then
            local val = sanitizeMetadataValue(v)
            if val ~= nil then
                sanitized[formatKey(key)] = val
            end
        end
    end
    return sanitized
end
