if GetResourceState('ox_target') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Target then return end

local ox = exports.ox_target
local Target = { name = 'ox_target' }
Bridge.Target = Target

local zones = {}

local function convert(options)
    local list = {}
    for i = 1, #options do
        local opt = options[i]
        list[i] = {
            name = opt.name,
            label = opt.label,
            icon = opt.icon,
            distance = opt.distance or 2.0,
            canInteract = opt.canInteract and function(entity, distance, coords)
                return opt.canInteract(entity, distance, coords)
            end or nil,
            onSelect = function(data)
                opt.onSelect(data.entity, data)
            end,
        }
    end
    return list
end

local function names(options)
    local list = {}
    for i = 1, #options do list[i] = type(options[i]) == 'table' and options[i].name or options[i] end
    return list
end

function Target.AddZone(name, coords, radius, options)
    if zones[name] then ox:removeZone(zones[name]) end
    zones[name] = ox:addSphereZone({ coords = coords, radius = radius or 1.5, debug = Config.Debug, options = convert(options) })
end

function Target.RemoveZone(name)
    if zones[name] then
        ox:removeZone(zones[name])
        zones[name] = nil
    end
end

function Target.AddEntity(entity, options)
    ox:addLocalEntity(entity, convert(options))
end

function Target.RemoveEntity(entity, options)
    ox:removeLocalEntity(entity, options and names(options) or nil)
end

function Target.AddModel(models, options)
    ox:addModel(models, convert(options))
end

function Target.RemoveModel(models, options)
    ox:removeModel(models, names(options))
end

function Target.AddGlobalPlayer(options)
    ox:addGlobalPlayer(convert(options))
end

function Target.RemoveGlobalPlayer(options)
    ox:removeGlobalPlayer(names(options))
end

function Target.AddGlobalVehicle(options)
    ox:addGlobalVehicle(convert(options))
end

function Target.RemoveGlobalVehicle(options)
    ox:removeGlobalVehicle(names(options))
end

function Target.RemoveAllZones()
    for name in pairs(zones) do Target.RemoveZone(name) end
end
