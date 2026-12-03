Bridge = Bridge or {}

local adapters = {
    ['illenium-appearance'] = {
        wardrobe = function() TriggerEvent('illenium-appearance:client:openOutfitMenu') end,
        save = function() TriggerServerEvent('illenium-appearance:server:saveAppearance', exports['illenium-appearance']:getPedAppearance(cache.ped)) end,
    },
    ['fivem-appearance'] = {
        wardrobe = function() exports['fivem-appearance']:startPlayerCustomization(function() end, { ped = false, headBlend = false, faceFeatures = false, headOverlays = false, components = true, props = true }) end,
    },
    ['qb-clothing'] = {
        wardrobe = function() TriggerEvent('qb-clothing:client:openOutfitMenu') end,
    },
    ['esx_skin'] = {
        wardrobe = function() TriggerEvent('esx_skin:openSaveableMenu') end,
    },
    ['rcore_clothing'] = {
        wardrobe = function() TriggerEvent('rcore_clothing:openChangingRoom') end,
    },
}

local order = { 'illenium-appearance', 'rcore_clothing', 'fivem-appearance', 'qb-clothing', 'esx_skin' }

local function resolve()
    for _, name in ipairs(order) do
        if GetResourceState(name) == 'started' then return adapters[name] end
    end
end

local snapshot

local function takeSnapshot(ped)
    local data = { components = {}, props = {} }
    for i = 0, 11 do
        data.components[i] = { GetPedDrawableVariation(ped, i), GetPedTextureVariation(ped, i) }
    end
    for i = 0, 7 do
        data.props[i] = { GetPedPropIndex(ped, i), GetPedPropTextureIndex(ped, i) }
    end
    return data
end

local function applyTable(ped, data)
    for id, value in pairs(data.components or {}) do
        SetPedComponentVariation(ped, tonumber(id), value[1], value[2] or 0, 0)
    end
    for id, value in pairs(data.props or {}) do
        if value[1] == -1 then ClearPedProp(ped, tonumber(id)) else SetPedPropIndex(ped, tonumber(id), value[1], value[2] or 0, true) end
    end
end

Bridge.Clothing = {}

function Bridge.Clothing.ApplyUniform(uniform, gender)
    local ped = cache.ped
    if not snapshot then snapshot = takeSnapshot(ped) end
    applyTable(ped, uniform[gender] or uniform.male)
end

function Bridge.Clothing.RestoreCivilian()
    if not snapshot then return false end
    applyTable(cache.ped, snapshot)
    snapshot = nil
    return true
end

function Bridge.Clothing.IsWearingUniform()
    return snapshot ~= nil
end

function Bridge.Clothing.OpenWardrobe()
    local adapter = resolve()
    if adapter and adapter.wardrobe then
        adapter.wardrobe()
        return true
    end
    return false
end
