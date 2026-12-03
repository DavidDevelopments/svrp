if GetResourceState('qb-target') ~= 'started' or GetResourceState('ox_target') == 'started' then return end
Bridge = Bridge or {}
if Bridge.Target then return end

local qb = exports['qb-target']
local Target = { name = 'qb-target' }
Bridge.Target = Target

local zones = {}

local function convert(options)
    local list, distance = {}, 2.0
    for i = 1, #options do
        local opt = options[i]
        distance = math.max(distance, opt.distance or 2.0)
        list[i] = {
            type = 'client',
            label = opt.label,
            icon = opt.icon,
            action = function(entity) opt.onSelect(entity, { entity = entity }) end,
            canInteract = function(entity, dist)
                if opt.distance and dist and dist > opt.distance then return false end
                if not opt.canInteract then return true end
                return opt.canInteract(entity, dist, entity and GetEntityCoords(entity))
            end,
        }
    end
    return { options = list, distance = distance }
end

local function labels(options)
    local list = {}
    for i = 1, #options do list[i] = options[i].label end
    return list
end

function Target.AddZone(name, coords, radius, options)
    Target.RemoveZone(name)
    qb:AddCircleZone(name, coords, radius or 1.5, { name = name, debugPoly = Config.Debug, useZ = true }, convert(options))
    zones[name] = true
end

function Target.RemoveZone(name)
    if zones[name] then
        qb:RemoveZone(name)
        zones[name] = nil
    end
end

function Target.AddEntity(entity, options)
    qb:AddTargetEntity(entity, convert(options))
end

function Target.RemoveEntity(entity, options)
    qb:RemoveTargetEntity(entity, options and labels(options) or nil)
end

function Target.AddModel(models, options)
    qb:AddTargetModel(models, convert(options))
end

function Target.RemoveModel(models, options)
    qb:RemoveTargetModel(models, labels(options))
end

function Target.AddGlobalPlayer(options)
    qb:AddGlobalPlayer(convert(options))
end

function Target.RemoveGlobalPlayer(options)
    qb:RemoveGlobalPlayer(labels(options))
end

function Target.AddGlobalVehicle(options)
    qb:AddGlobalVehicle(convert(options))
end

function Target.RemoveGlobalVehicle(options)
    qb:RemoveGlobalVehicle(labels(options))
end

function Target.RemoveAllZones()
    for name in pairs(zones) do Target.RemoveZone(name) end
end
