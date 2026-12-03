function GetRandomAnimation()
    if not Config.Animations or #Config.Animations == 0 then
        return nil
    end
    
    local randomIndex = math.random(1, #Config.Animations)
    return Config.Animations[randomIndex]
end

local function NormalizeSpawnPos(pos)
    if pos == nil then return nil end

    local x = pos.x or pos[1]
    local y = pos.y or pos[2]
    local z = pos.z or pos[3]
    local w = pos.w or pos[4] or 0.0

    if type(x) ~= 'number' or type(y) ~= 'number' or type(z) ~= 'number' then
        return nil
    end

    return vec4(x, y, z, w)
end

function TriggerSpawnSelector(pos)
    TriggerEvent('prism-multicharacter:client:onPlayerSpawned')

    local spawnPos = NormalizeSpawnPos(pos) or NormalizeSpawnPos(Config.DefaultSpawn)

    local ok, err = pcall(function()
        return exports['prism_spawnselector']:OpenSpawnSelector(spawnPos)
    end)

    if not ok then
        print('^1[prism-multicharacter] OpenSpawnSelector failed: ' .. tostring(err) .. ' — spawning at DefaultSpawn^0')
        local ped = PlayerPedId()
        local fallback = spawnPos or Config.DefaultSpawn
        SetEntityCoords(ped, fallback.x, fallback.y, fallback.z, false, false, false, false)
        SetEntityHeading(ped, fallback.w or 0.0)
        FreezeEntityPosition(ped, false)
        DisplayHud(true)
        DisplayRadar(true)
        if not IsScreenFadedIn() then
            DoScreenFadeIn(500)
        end
    end
end

if Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
    QBCore = exports['qb-core']:GetCoreObject()
elseif Config.FrameWork == 'esx' then
    ESX = exports['es_extended']:getSharedObject()
end

TriggerServerCallback = function (name, cb, ...)
    if Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
        QBCore.Functions.TriggerCallback(name, cb, ...)
    elseif Config.FrameWork == 'esx' then
        ESX.TriggerServerCallback(name, cb, ...)
    end
end

AwaitServerCallback = function(name, ...)
    local args = { ... }
    local promise = promise.new()
    local isResolved = false
    local timeoutMs = 30000

    local function handleCallback(...)
        if not isResolved then
            isResolved = true
            promise:resolve({...})
        end
    end

    local timeoutThread = CreateThread(function()
        Wait(timeoutMs)
        if not isResolved then
            isResolved = true
            print("^1[ERROR] Server callback timeout for: " .. name .. "^0")
            promise:resolve({nil})
        end
    end)

    if GetResourceState('ox_lib') == 'started' then
        local success, result = pcall(function()
            return lib.callback.await(name, false, table.unpack(args))
        end)

        if success then
            if not isResolved then
                isResolved = true
                promise:resolve({result})
            end
        else
            print("^1[ERROR] ox_lib callback failed for: " .. name .. "^0")
            print("^1Error: " .. tostring(result) .. "^0")
            if not isResolved then
                isResolved = true
                promise:resolve({nil})
            end
        end
    elseif Config.FrameWork == 'esx' then
        ESX.TriggerServerCallback(name, handleCallback, table.unpack(args))
    elseif Config.FrameWork == 'qb' or Config.FrameWork == 'qbx' then
        QBCore.Functions.TriggerCallback(name, handleCallback, table.unpack(args))
    else
        print("^1[ERROR] No framework detected (ESX or QBCore)^0")
        isResolved = true
        promise:resolve({nil})
    end

    local result = Citizen.Await(promise)
    return table.unpack(result or {nil})
end

GiveSkinMenu = function(gender, onFinished)
    local Appearance = Config.Appearance

    local function finish()
        if onFinished then
            onFinished()
        end
    end

    if Appearance == 'skinchanger' then
    local defaultSkin = {
        sex = gender,
        tshirt_1 = 1, tshirt_2 = 0,
        torso_1 = 1, torso_2 = 0,
        arms = 15,
        pants_1 = 14, pants_2 = 0,
        shoes_1 = 34, shoes_2 = 0,
        helmet_1 = -1, helmet_2 = 0,
        chain_1 = 0, chain_2 = 0,
        mask_1 = 0, mask_2 = 0,
        bags_1 = 0, bags_2 = 0
    }

    TriggerEvent('skinchanger:loadSkin', defaultSkin)

    Wait(100)

    TriggerEvent('esx_skin:openSaveableMenu', function(skin)
        TriggerServerEvent('prism-multicharacter:server:saveSkin', skin)
        finish()
    end, function(skin)
        TriggerServerEvent('prism-multicharacter:server:saveSkin', skin)
        finish()
    end)
    elseif Appearance == 'fivem-appearance' then
        SetPedHeadBlendData(PlayerPedId(), 0, 0, 0, 0, 0, 0, 0, 0, 0, false)
        exports['fivem-appearance']:startPlayerCustomization(function (skin)
            if skin then
                TriggerServerEvent('prism-multicharacter:server:saveSkin', skin)
            else
                local data = exports['fivem-appearance']:getPedAppearance(PlayerPedId())
                TriggerServerEvent('prism-multicharacter:server:saveSkin', data)
            end
            finish()
        end, {ped = true, headBlend = true, faceFeatures = true, headOverlays = true, components = true, componentConfig = { masks = true, upperBody = true, lowerBody = true, bags = true, shoes = true, scarfAndChains = true, bodyArmor = true, shirts = true, decals = true, jackets = true }, props = true, propConfig = { hats = true, glasses = true, ear = true, watches = true, bracelets = true }, tattoos = true, enableExit = true})
    elseif Appearance == 'illenium-appearance' then
        CloseCharacterUi()
        SetNuiFocus(false, false)
        Wait(300)

        if GetResourceState('esx_skin') == 'started' then
            print('^3[prism-multicharacter] Stop esx_skin when using illenium-appearance to avoid duplicate skin menus.^0')
        end

        local genderLabel = gender == 0 and 'Male' or 'Female'
        local genderLabelAlt = gender == 0 and 'male' or 'female'
        local customizationConfig = {
            ped = true,
            headBlend = true,
            faceFeatures = true,
            headOverlays = true,
            components = true,
            componentConfig = {
                masks = true,
                upperBody = true,
                lowerBody = true,
                bags = true,
                shoes = true,
                scarfAndChains = true,
                bodyArmor = true,
                shirts = true,
                decals = true,
                jackets = true,
            },
            props = true,
            propConfig = {
                hats = true,
                glasses = true,
                ear = true,
                watches = true,
                bracelets = true,
            },
            tattoos = true,
            enableExit = true,
        }

        local function onAppearanceFinished(appearance)
            local skin = appearance
            if not skin then
                pcall(function()
                    skin = exports['illenium-appearance']:getPedAppearance(PlayerPedId())
                end)
            end
            if skin then
                TriggerServerEvent('prism-multicharacter:server:saveSkin', skin)
            end
            finish()
        end

        local opened = pcall(function()
            exports['illenium-appearance']:InitializeCharacter(genderLabel, onAppearanceFinished, onAppearanceFinished)
        end)

        if not opened then
            opened = pcall(function()
                exports['illenium-appearance']:InitializeCharacter(genderLabelAlt, onAppearanceFinished, onAppearanceFinished)
            end)
        end

        if not opened then
            opened = pcall(function()
                exports['illenium-appearance']:startPlayerCustomization(onAppearanceFinished, customizationConfig)
            end)
        end

        if not opened then
            print('^3[prism-multicharacter] illenium-appearance InitializeCharacter missing. Opened via CreateFirstCharacter.^0')
            TriggerEvent('illenium-appearance:client:CreateFirstCharacter')
            TriggerEvent('qb-clothes:client:CreateFirstCharacter')
            finish()
        end
    elseif Appearance == 'qb-clothing' then
        TriggerEvent('qb-clothes:client:CreateFirstCharacter')
    elseif Appearance == 'crm-appearance' then
        local gender = gender == 0 and 'male' or 'female'
        TriggerEvent('crm-appearance:init-new-character', 'crm-'..gender)
    elseif Appearance == 'bl_appearance' then
        exports.bl_appearance:InitialCreation()
    elseif Appearance == 'tgiann-clothing' then
        TriggerEvent("tgiann-clothing:esx:createNew")
    elseif Appearance == 'rcore_clothing' then
        TriggerEvent('rcore_clothing:openCharCreator')
    elseif Appearance == 'dx_clothing' then
        exports['dx_clothing']:StartFirstCustomization()
    elseif Appearance == 'karma_clothing' then
        TriggerEvent('qb-clothes:client:CreateFirstCharacter')
    end
end

local function ResolveAppearanceResource()
    local configured = Config.Appearance
    if configured and GetResourceState(configured) == 'started' then
        return configured
    end

    local fallbacks = {
        'illenium-appearance',
        'fivem-appearance',
    }

    for i = 1, #fallbacks do
        if GetResourceState(fallbacks[i]) == 'started' then
            return fallbacks[i]
        end
    end

    return configured
end

local function TryAppearanceExport(resourceName, exportName, ...)
    if not resourceName or GetResourceState(resourceName) ~= 'started' then
        return false
    end

    local args = { ... }
    local ok, err = pcall(function()
        local resourceExports = exports[resourceName]
        return resourceExports[exportName](resourceExports, table.unpack(args))
    end)

    if not ok then
        print(('[prism-multicharacter] %s:%s failed: %s'):format(resourceName, exportName, tostring(err)))
        return false
    end

    return true
end

local function ApplyAppearanceToPed(ped, skinData)
    if not ped or ped == 0 or not skinData then
        return false
    end

    local appearance = Config.Appearance

    if appearance == 'skinchanger' then
        TriggerEvent('skinchanger:loadSkin', skinData, nil, ped)
        TriggerEvent('skinchanger:loadSkin2', ped, skinData)
        return true
    end

    if appearance == 'fivem-appearance' or appearance == 'illenium-appearance' then
        local resourceName = ResolveAppearanceResource()
        if TryAppearanceExport(resourceName, 'setPedAppearance', ped, skinData) then
            return true
        end

        -- Illenium ESX compatibility event also applies to arbitrary peds
        TriggerEvent('skinchanger:loadSkin2', ped, skinData)
        return true
    end

    if appearance == 'qb-clothing' then
        TriggerEvent('qb-clothing:client:loadPlayerClothing', skinData, ped)
        return true
    end

    if appearance == 'crm-appearance' then
        return TryAppearanceExport('crm-appearance', 'crm_set_ped_appearance', ped, skinData)
    end

    if appearance == 'bl_appearance' then
        return TryAppearanceExport('bl_appearance', 'SetPlayerPedAppearance', skinData)
    end

    if appearance == 'tgiann-clothing' then
        TriggerEvent('tgiann-clothing:client:loadPedClothing', skinData.skin or skinData, ped)
        return true
    end

    if appearance == 'rcore_clothing' then
        return TryAppearanceExport('rcore_clothing', 'setPedSkin', ped, skinData)
    end

    if appearance == 'dx_clothing' then
        return TryAppearanceExport('dx_clothing', 'setPedAppearance', ped, skinData)
    end

    if appearance == 'karma_clothing' then
        TriggerEvent('qb-clothing:client:loadPlayerClothing', skinData.skin or skinData, ped)
        return true
    end

    print(('^1[prism-multicharacter] Unsupported Config.Appearance: %s^0'):format(tostring(appearance)))
    return false
end

SetSkin = function(skinData, isMale, isPlayer, ped)
    local targetPed = ped
    local plyModel

    if skinData ~= nil and skinData.model ~= nil then
        plyModel = type(skinData.model) == 'string' and joaat(skinData.model) or skinData.model
    else
        plyModel = isMale and GetHashKey('mp_m_freemode_01') or GetHashKey('mp_f_freemode_01')
    end

    if isPlayer then
        local timeout = GetGameTimer() + 5000
        RequestModel(plyModel)
        while not HasModelLoaded(plyModel) and GetGameTimer() < timeout do
            RequestModel(plyModel)
            Wait(10)
        end

        if HasModelLoaded(plyModel) then
            SetPlayerModel(PlayerId(), plyModel)
        end

        targetPed = PlayerPedId()
        SetPedDefaultComponentVariation(targetPed)

        local isFreemodePed = plyModel == GetHashKey('mp_m_freemode_01') or plyModel == GetHashKey('mp_f_freemode_01')
        if isFreemodePed then
            SetPedHeadBlendData(targetPed, 0, 0, 0, 0, 0, 0, 0, 0, 0, false)
        end
    elseif targetPed and targetPed ~= 0 and DoesEntityExist(targetPed) then
        SetPedDefaultComponentVariation(targetPed)
        local isFreemodePed = plyModel == GetHashKey('mp_m_freemode_01') or plyModel == GetHashKey('mp_f_freemode_01')
        if isFreemodePed then
            SetPedHeadBlendData(targetPed, 0, 0, 0, 0, 0, 0, 0, 0, 0, false)
        end
    end

    if not targetPed or targetPed == 0 then
        targetPed = PlayerPedId()
    end

    if not skinData then
        return
    end

    ApplyAppearanceToPed(targetPed, skinData)
end
