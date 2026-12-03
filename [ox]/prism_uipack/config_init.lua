-- shared file used to retrieve config values
-- used by our version of ox_target to retrieve the primary color

local luaConfig = {}
local useConvars = false

local function loadLuaConfig()
    -- Hardcoded because this file is also started as @prism_uipack/config_init.lua from ox_target
    local resourceName = "prism_uipack"
    local configContent = LoadResourceFile(resourceName, "config.lua")
    if not configContent or configContent == "" then
        print(("[prism_uipack] config.lua could not be read from %s (via config_init)"):format(resourceName))
        return
    end

    if configContent:sub(1, 3) == "\239\187\191" then
        configContent = configContent:sub(4)
    end

    if type(load) ~= "function" then
        print("[prism_uipack] global load() is unavailable; using defaults for target config")
        return
    end

    local chunk, err = load(configContent, ("@%s/config.lua"):format(resourceName), "t")
    if not chunk then
        print(("[prism_uipack] Failed to parse config.lua: %s"):format(err or "unknown error"))
        return
    end

    local ok, loadedConfig = pcall(chunk)
    if not ok then
        print(("[prism_uipack] Failed to execute config.lua: %s"):format(loadedConfig))
        return
    end

    if type(loadedConfig) == "table" then
        luaConfig = loadedConfig
        useConvars = loadedConfig.useConvars == true
    else
        print("[prism_uipack] config.lua must return a table; using defaults")
    end
end

local function getConfigValue(key, defaultValue)
    if useConvars then
        local convarValue = GetConvar("prism:" .. key, "")
        return convarValue ~= "" and convarValue or defaultValue
    end
    return luaConfig[key] ~= nil and luaConfig[key] or defaultValue
end

local function getConfigValueInt(key, defaultValue)
    if useConvars then
        return GetConvarInt("prism:" .. key, defaultValue)
    end
    return luaConfig[key] ~= nil and luaConfig[key] or defaultValue
end

loadLuaConfig()

RegisterNuiCallback('getConfig', function(data, cb)
    cb({
        primaryColor = getConfigValue('primaryColor', '#BEEE11'),
        notificationDuration = getConfigValueInt('notificationDuration', 3000),
        progressCancelKey = getConfigValue('progressCancelKey', 'X'),
        targetIcon = getConfigValue('targetIcon', 'fas fa-share')
    })
end)

RegisterNuiCallback('getConfigValue', function(property, cb)
    if not property then return end

    local value = getConfigValue(property, '')
    cb(value)
end)
