-----------------------------------------------------------
-- OX_INVENTORY SYNC SYSTEM
-- Automatically syncs shop locations from ox_inventory/data/shops.lua
-----------------------------------------------------------

OxSync = {}

-- Mapping ox_inventory shop types to ql-shops categories
local OX_TO_QL_CATEGORIES = {
    ['General'] = { 'food_drinks', 'snacks' },
    ['Liquor'] = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
    ['YouTool'] = { 'tools', 'electronics' },
    ['Ammunation'] = { 'tools' },  -- Skip weapons, just tools
    ['247supermarket'] = { 'food_drinks', 'snacks' },
    ['ltdgasoline'] = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
    ['robsliquor'] = { 'food_drinks', 'snacks', 'alcohol', 'tobacco' },
    ['pharmacy'] = { 'medical' },
}

-- Mapping ox_inventory shop types to ql-shops labels
local OX_TO_QL_LABELS = {
    ['General'] = '24/7 Market',
    ['Liquor'] = "Rob's Liquor",
    ['YouTool'] = 'YouTool Hardware',
    ['Ammunation'] = 'Hardware Store',
    ['247supermarket'] = '24/7 Market',
    ['ltdgasoline'] = 'LTD Gasoline',
    ['robsliquor'] = "Rob's Liquor",
    ['pharmacy'] = 'Pharmacy',
}

-- Mapping ox_inventory blips to ql-shops blips
local OX_BLIP_MAP = {
    [59] = { sprite = 59, color = 17, scale = 0.7 },   -- 24/7
    [93] = { sprite = 93, color = 1, scale = 0.7 },    -- Liquor
    [402] = { sprite = 402, color = 17, scale = 0.7 }, -- Hardware
    [403] = { sprite = 403, color = 2, scale = 0.7 },  -- Pharmacy
}

-----------------------------------------------------------
-- PARSE OX_INVENTORY SHOPS FILE
-----------------------------------------------------------
function OxSync.ParseOxShops()
    -- Try to load ox_inventory shops file
    local oxShopsFile = LoadResourceFile('ox_inventory', 'data/shops.lua')
    if not oxShopsFile or oxShopsFile == '' then
        return nil, "ox_inventory shops file not found"
    end

    -- Check if file is mostly commented
    local totalLines = 0
    local commentedLines = 0
    for line in oxShopsFile:gmatch("[^\r\n]+") do
        totalLines = totalLines + 1
        if line:match("^%s*%-%-") or line:match("^%s*$") then
            commentedLines = commentedLines + 1
        end
    end

    -- If more than 80% is commented/empty, consider it disabled
    if commentedLines / totalLines > 0.8 then
        return nil, "ox_inventory shops file is commented out"
    end

    -- Load ox_inventory's shared data (items, etc.)
    local oxShared = {}
    local itemsFile = LoadResourceFile('ox_inventory', 'data/items.lua')
    if itemsFile and itemsFile ~= '' then
        local loadItems = load(itemsFile, "ox_inventory_items", "t", {})
        if loadItems then
            local success, items = pcall(loadItems)
            if success and type(items) == 'table' then
                oxShared.items = items
            end
        end
    end

    -- Create an environment for the loaded code with necessary functions
    local env = {
        vector3 = vector3,
        vector4 = vector4,
        vec3 = vec3,
        vec = vec,
        shared = oxShared,  -- ox_inventory's shared data
        -- Add other global functions that might be used
        pairs = pairs,
        ipairs = ipairs,
        next = next,
        tonumber = tonumber,
        tostring = tostring,
        type = type,
        math = math,
        table = table,
        string = string,
    }

    -- Try to load and execute the shops file to get the data
    local oxShops, loadErr = load(oxShopsFile, "ox_inventory_shops", "t", env)
    if not oxShops then
        return nil, "Failed to parse ox_inventory shops: " .. tostring(loadErr)
    end

    local success, shopsData = pcall(oxShops)
    if not success then
        return nil, "Failed to execute ox_inventory shops file: " .. tostring(shopsData)
    end

    if type(shopsData) ~= 'table' then
        return nil, "ox_inventory shops file did not return a table"
    end

    return shopsData, nil
end

-----------------------------------------------------------
-- CONVERT OX SHOPS TO QL SHOPS
-----------------------------------------------------------
function OxSync.ConvertToApexShops(oxShopsData)
    if not oxShopsData then return {} end

    local apexShops = {}
    local shopCounter = {}

    for shopType, shopData in pairs(oxShopsData) do
        -- Get mapping for this shop type
        local categories = OX_TO_QL_CATEGORIES[shopType]
        local label = OX_TO_QL_LABELS[shopType] or shopData.name or 'Shop'

        if not categories then
            -- Default to general categories if unknown type
            categories = { 'food_drinks', 'snacks' }
        end

        -- Initialize counter for this shop type
        if not shopCounter[shopType] then
            shopCounter[shopType] = 1
        end

        -- Get blip config
        local blipConfig = nil
        if shopData.blip and shopData.blip.id then
            blipConfig = OX_BLIP_MAP[shopData.blip.id] or {
                sprite = shopData.blip.id,
                color = shopData.blip.colour or 1,
                scale = shopData.blip.scale or 0.7
            }
        end

        -- Convert each location
        if shopData.targets and #shopData.targets > 0 then
            -- Use targets (more accurate)
            for _, target in ipairs(shopData.targets) do
                local shopId = string.format('ox_sync_%s_%d', string.lower(shopType), shopCounter[shopType])
                shopCounter[shopType] = shopCounter[shopType] + 1

                apexShops[shopId] = {
                    label = label,
                    categories = categories,
                    ped = {
                        model = 'mp_m_shopkeep_01', -- Default ped
                        coords = vector4(target.loc.x, target.loc.y, target.loc.z, target.heading or 0.0)
                    },
                    blip = blipConfig and {
                        sprite = blipConfig.sprite,
                        color = blipConfig.color,
                        scale = blipConfig.scale,
                        label = label
                    } or nil,
                    boss = {
                        enabled = false -- Synced shops don't have boss menu by default
                    },
                    _synced_from_ox = true -- Mark as synced
                }
            end
        elseif shopData.locations and #shopData.locations > 0 then
            -- Use locations (fallback)
            for _, loc in ipairs(shopData.locations) do
                local shopId = string.format('ox_sync_%s_%d', string.lower(shopType), shopCounter[shopType])
                shopCounter[shopType] = shopCounter[shopType] + 1

                apexShops[shopId] = {
                    label = label,
                    categories = categories,
                    ped = {
                        model = 'mp_m_shopkeep_01',
                        coords = vector4(loc.x, loc.y, loc.z, 0.0) -- No heading info
                    },
                    blip = blipConfig and {
                        sprite = blipConfig.sprite,
                        color = blipConfig.color,
                        scale = blipConfig.scale,
                        label = label
                    } or nil,
                    boss = {
                        enabled = false
                    },
                    _synced_from_ox = true
                }
            end
        end
    end

    return apexShops
end

-----------------------------------------------------------
-- CHECK IF LOCATION IS TOO CLOSE TO EXISTING SHOPS
-----------------------------------------------------------
local function IsLocationTooClose(coords, existingShops, minDistance)
    minDistance = minDistance or 5.0 -- Default 5 meters

    for _, shop in pairs(existingShops) do
        if shop.ped and shop.ped.coords then
            local existingCoords = shop.ped.coords
            local distance = #(vector3(coords.x, coords.y, coords.z) - vector3(existingCoords.x, existingCoords.y, existingCoords.z))

            if distance < minDistance then
                return true, distance
            end
        end
    end

    return false, nil
end

-----------------------------------------------------------
-- MERGE OX SHOPS WITH CONFIG SHOPS
-----------------------------------------------------------
function OxSync.MergeShops()
    -- Check if sync is enabled
    if not Config.SyncOxInventoryShops then
        return Config.Shops
    end

    -- Parse ox_inventory shops
    local oxShopsData, err = OxSync.ParseOxShops()
    if err then
        print(string.format('^3[ql-shops]^0 OxSync: %s', err))
        return Config.Shops
    end

    if not oxShopsData then
        return Config.Shops
    end

    -- Convert ox shops to apex format
    local syncedShops = OxSync.ConvertToApexShops(oxShopsData)

    -- Merge with existing config shops
    -- Skip synced shops that are too close to existing shops
    local syncCount = 0
    local skippedCount = 0

    for shopId, shopData in pairs(syncedShops) do
        -- Check if shop ID already exists
        if Config.Shops[shopId] then
            skippedCount = skippedCount + 1
        else
            -- Check if location is too close to existing shops
            local tooClose = IsLocationTooClose(shopData.ped.coords, Config.Shops, 5.0)

            if tooClose then
                skippedCount = skippedCount + 1
            else
                Config.Shops[shopId] = shopData
                syncCount = syncCount + 1
            end
        end
    end

    if syncCount > 0 then
        print(string.format('^2[ql-shops]^0 OxSync: Synced %d shop locations from ox_inventory', syncCount))
        if skippedCount > 0 then
            print(string.format('^3[ql-shops]^0 OxSync: Skipped %d locations (already exist or too close)', skippedCount))
        end
    end

    return Config.Shops
end
