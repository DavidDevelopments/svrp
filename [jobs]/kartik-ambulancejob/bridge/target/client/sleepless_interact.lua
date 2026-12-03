if GetResourceState('sleepless_interact') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Target then return end

local interact = exports.sleepless_interact
local Target = { name = 'sleepless_interact' }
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
                opt.onSelect(data and data.entity, data)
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
    if zones[name] then interact:removeCoords(zones[name]) end
    local converted = convert(options)
    for _, opt in ipairs(converted) do opt.distance = math.max(opt.distance, radius or 1.5) end
    zones[name] = interact:addCoords(coords, converted)
end

function Target.RemoveZone(name)
    if zones[name] then
        interact:removeCoords(zones[name])
        zones[name] = nil
    end
end

function Target.AddEntity(entity, options)
    interact:addLocalEntity(entity, convert(options))
end

function Target.RemoveEntity(entity, options)
    interact:removeLocalEntity(entity, options and names(options) or nil)
end

function Target.AddModel(models, options)
    interact:addModel(models, convert(options))
end

function Target.RemoveModel(models, options)
    interact:removeModel(models, names(options))
end

function Target.AddGlobalPlayer(options)
    interact:addGlobalPlayer(convert(options))
end

function Target.RemoveGlobalPlayer(options)
    interact:removeGlobalPlayer(names(options))
end

function Target.AddGlobalVehicle(options)
    interact:addGlobalVehicle(convert(options))
end

function Target.RemoveGlobalVehicle(options)
    interact:removeGlobalVehicle(names(options))
end

function Target.RemoveAllZones()
    for name in pairs(zones) do Target.RemoveZone(name) end
end
