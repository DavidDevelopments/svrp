Bridge = Bridge or {}
if Bridge.Target then return end

local Target = { name = 'builtin' }
Bridge.Target = Target

local zones, entities, models, globalPlayer, globalVehicle = {}, {}, {}, {}, {}
local activeZone, shownText

function Target.AddZone(name, coords, radius, options)
    zones[name] = { coords = vec3(coords.x, coords.y, coords.z), radius = radius or 1.5, options = options }
end

function Target.RemoveZone(name)
    zones[name] = nil
    if activeZone == name then activeZone = nil end
end

function Target.RemoveAllZones()
    zones = {}
    activeZone = nil
end

function Target.AddEntity(entity, options)
    entities[entity] = entities[entity] or {}
    for _, opt in ipairs(options) do entities[entity][#entities[entity] + 1] = opt end
end

function Target.RemoveEntity(entity)
    entities[entity] = nil
end

local function toHash(model)
    return type(model) == 'string' and joaat(model) or model
end

function Target.AddModel(list, options)
    for _, model in ipairs(type(list) == 'table' and list or { list }) do
        local hash = toHash(model)
        models[hash] = models[hash] or {}
        for _, opt in ipairs(options) do models[hash][#models[hash] + 1] = opt end
    end
end

function Target.RemoveModel(list)
    for _, model in ipairs(type(list) == 'table' and list or { list }) do models[toHash(model)] = nil end
end

local function addNamed(store, options)
    for _, opt in ipairs(options) do store[#store + 1] = opt end
end

local function removeNamed(store, options)
    local remove = {}
    for _, opt in ipairs(options) do remove[type(opt) == 'table' and opt.name or opt] = true end
    for i = #store, 1, -1 do
        if remove[store[i].name] then table.remove(store, i) end
    end
end

function Target.AddGlobalPlayer(options) addNamed(globalPlayer, options) end
function Target.RemoveGlobalPlayer(options) removeNamed(globalPlayer, options) end
function Target.AddGlobalVehicle(options) addNamed(globalVehicle, options) end
function Target.RemoveGlobalVehicle(options) removeNamed(globalVehicle, options) end

local function available(options, entity, distance, coords)
    local list = {}
    for _, opt in ipairs(options or {}) do
        if distance <= (opt.distance or 2.0) + 0.001 and (not opt.canInteract or opt.canInteract(entity, distance, coords)) then
            list[#list + 1] = opt
        end
    end
    return list
end

local function runOptions(list, entity)
    if #list == 0 then return false end
    if #list == 1 then
        list[1].onSelect(entity, { entity = entity })
        return true
    end
    local menu = {}
    for _, opt in ipairs(list) do
        menu[#menu + 1] = { title = opt.label, icon = opt.icon, onSelect = function() opt.onSelect(entity, { entity = entity }) end }
    end
    Bridge.UI.Context('kaj_builtin_target', 'Interact', menu)
    return true
end

local function closestPed(coords, maxDistance)
    local best, bestDist
    for _, playerId in ipairs(GetActivePlayers()) do
        local ped = GetPlayerPed(playerId)
        if ped ~= cache.ped then
            local dist = #(coords - GetEntityCoords(ped))
            if dist <= maxDistance and (not bestDist or dist < bestDist) then best, bestDist = ped, dist end
        end
    end
    return best, bestDist
end

local function onInteract()
    local coords = GetEntityCoords(cache.ped)

    if activeZone and zones[activeZone] then
        local zone = zones[activeZone]
        if runOptions(available(zone.options, nil, #(coords - zone.coords), zone.coords), nil) then return end
    end

    local list, target = {}, nil

    for entity, options in pairs(entities) do
        if DoesEntityExist(entity) then
            local dist = #(coords - GetEntityCoords(entity))
            local opts = available(options, entity, dist, GetEntityCoords(entity))
            if #opts > 0 then list, target = opts, entity break end
        else
            entities[entity] = nil
        end
    end

    if #list == 0 and next(models) then
        for _, pool in ipairs({ 'CObject', 'CPed' }) do
            for _, entity in ipairs(GetGamePool(pool)) do
                local options = models[GetEntityModel(entity)]
                if options then
                    local dist = #(coords - GetEntityCoords(entity))
                    if dist < 3.0 then
                        local opts = available(options, entity, dist, GetEntityCoords(entity))
                        if #opts > 0 then list, target = opts, entity break end
                    end
                end
            end
            if #list > 0 then break end
        end
    end

    if #list == 0 then
        local ped, dist = closestPed(coords, 3.0)
        if ped then list, target = available(globalPlayer, ped, dist, GetEntityCoords(ped)), ped end
    end

    if #list == 0 then
        local vehicle = lib.getClosestVehicle(coords, 5.0, true)
        if vehicle then
            local dist = #(coords - GetEntityCoords(vehicle))
            list, target = available(globalVehicle, vehicle, dist, GetEntityCoords(vehicle)), vehicle
        end
    end

    runOptions(list, target)
end

CreateThread(function()
    while not Bridge.UI do Wait(100) end
    lib.addKeybind({
        name = 'kaj_interact',
        description = 'EMS: interact',
        defaultKey = Config.Keybinds.interact,
        onPressed = onInteract,
    })

    while true do
        local sleep = 750
        local coords = GetEntityCoords(cache.ped)
        local found, foundLabel
        for name, zone in pairs(zones) do
            local dist = #(coords - zone.coords)
            if dist <= zone.radius + 1.5 then
                local opts = available(zone.options, nil, dist, zone.coords)
                if #opts > 0 then
                    found = name
                    foundLabel = #opts == 1 and opts[1].label or 'Interact'
                    sleep = 250
                    break
                end
            end
        end
        activeZone = found
        local text = found and ('[%s] %s'):format(Config.Keybinds.interact, foundLabel) or nil
        if text ~= shownText then
            if text then Bridge.UI.ShowText(text) else Bridge.UI.HideText() end
            shownText = text
        end
        Wait(sleep)
    end
end)
