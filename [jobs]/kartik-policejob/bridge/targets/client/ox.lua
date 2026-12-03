if GetResourceState('ox_target') ~= 'started' then return end

local function wrapOptions(options)
    if not options then return nil end
    local wrapped = {}
    for i = 1, #options do
        local opt = options[i]
        local optCopy = {}
        for k, v in pairs(opt) do
            optCopy[k] = v
        end
        local originalCanInteract = opt.canInteract
        if originalCanInteract then
            optCopy.canInteract = function(entity, distance, coords, name, bone)
                local tbl = type(entity) == 'table' and entity or { entity = entity, distance = distance, coords = coords, name = name, bone = bone }
                return originalCanInteract(tbl)
            end
        end
        wrapped[i] = optCopy
    end
    return wrapped
end

function AddGlobalVehicle(options)
    exports.ox_target:addGlobalVehicle(wrapOptions(options))
end

function AddEntity(netId, options)
    exports.ox_target:addEntity(netId, wrapOptions(options))
end

function AddEntityTarget(entity, options)
    if not entity or not DoesEntityExist(entity) then
        print("[Target] Invalid entity passed to AddEntityTarget.")
        return
    end

    if not options or type(options) ~= "table" then
        print("[Target] Invalid options table passed to AddEntityTarget.")
        return
    end

    exports.ox_target:addLocalEntity(entity, wrapOptions(options))
end
exports('AddEntityTarget', AddEntityTarget)


function RemoveEntityTarget(entity, name)
    if not entity or not DoesEntityExist(entity) then
        print("[Target] Invalid entity passed to RemoveEntityTarget.")
        return
    end

    exports.ox_target:removeLocalEntity(entity, name)
end
exports('RemoveEntityTarget', RemoveEntityTarget)


function RemoveEntity(target, options)
    exports.ox_target:removeEntity(target, options)
end

function AddBox(coords, name, options, size, heading)
    exports.ox_target:addBoxZone({
        coords = coords,
        name = name,
        size = size or vec3(2.0, 2.0, 2.0),
        rotation = heading or 0.0,
        options = wrapOptions(options)
    })
end

function AddGlobalPlayer(options)
    exports.ox_target:addGlobalPlayer(wrapOptions(options))
end

function AddModel(models, options)
    exports.ox_target:addModel(models, wrapOptions(options))
end

function AddPoly(name, points, thickness, options)
    exports.ox_target:addPolyZone({
        points = points,
        thickness = thickness or 4.0,
        name = name,
        options = wrapOptions(options),
    })
end

function RemoveZone(name)
    exports.ox_target:removeZone(name)
end

function DisableTargeting(state)
    exports.ox_target:disableTargeting(state)
end
exports('DisableTargeting', DisableTargeting)