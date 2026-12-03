if GetResourceState('qb-target') ~= 'started' then return end

local function wrapOptions(options)
    if not options then return nil end
    local wrapped = {}
    for i = 1, #options do
        local opt = options[i]
        local optCopy = {}
        for k, v in pairs(opt) do
            optCopy[k] = v
        end
        if opt.onSelect then
            local cb = opt.onSelect
            optCopy.action = function(entity)
                cb({ entity = entity })
            end
            optCopy.onSelect = nil
        end
        local originalCanInteract = opt.canInteract
        if originalCanInteract then
            optCopy.canInteract = function(entity, distance, data)
                local tbl = type(entity) == 'table' and entity or { entity = entity, distance = distance, data = data }
                return originalCanInteract(tbl)
            end
        end
        wrapped[i] = optCopy
    end
    return wrapped
end

function AddEntity(netId, options)
    exports['qb-target']:AddTargetEntity(NetworkGetEntityFromNetworkId(netId), {options = wrapOptions(options), distance = 2.5})
end

function RemoveEntity(target, options)
    exports['qb-target']:RemoveTargetEntity(target, options)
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

    local qbOptions = {}
    local distance = 2.0
    local bones = nil

    for _, opt in ipairs(options) do
        bones = opt.bones
        local originalCanInteract = opt.canInteract
        local originalOnSelect = opt.onSelect
        
        local qbOpt = {}
        for k, v in pairs(opt) do
            qbOpt[k] = v
        end

        qbOpt.type = opt.type or "client"
        qbOpt.icon = opt.icon or "fa-solid fa-hand"
        qbOpt.label = opt.label or "Interact"
        qbOpt.action = function(entity)
            if originalOnSelect then
                originalOnSelect({ entity = entity })
            else
                print("[Target] No onSelect defined for:", opt.label)
            end
        end
        qbOpt.onSelect = nil
        qbOpt.canInteract = function(entity, distance, data)
            if originalCanInteract then
                local tbl = type(entity) == 'table' and entity or { entity = entity, distance = distance, data = data }
                return originalCanInteract(tbl)
            end
            return true
        end

        table.insert(qbOptions, qbOpt)
        if opt.distance then distance = opt.distance end
    end

    if bones then
        exports['qb-target']:AddTargetBone(bones, {
            options = qbOptions,
            distance = distance
        })

    else
        exports['qb-target']:AddTargetEntity(entity, {
            options = qbOptions,
            distance = distance
        })

    end
end
exports("AddEntityTarget", AddEntityTarget)

-- Remove Target from Entity
function RemoveEntityTarget(entity, name, bones)
    if bones and type(bones) == "string" then
        bones = { bones }
    end
    if bones then
        exports['qb-target']:RemoveTargetBone(bones, name)

    elseif entity and DoesEntityExist(entity) then
        exports['qb-target']:RemoveTargetEntity(entity, name)

    else
        print("[Target] Invalid parameters passed to RemoveEntityTarget.")
    end
end
exports("RemoveEntityTarget", RemoveEntityTarget)


function AddBox(coords, name, options, size, heading)
    local w = (size and size.x) or 1.5
    local l = (size and size.y) or w
    exports['qb-target']:AddBoxZone(name, vector3(coords.x, coords.y, coords.z), l, w, {
        name = name,
        heading = heading or 0.0,
        debugPoly = false,
        minZ = coords.z - 2.0,
        maxZ = coords.z + 2.0,
    }, {
        options = wrapOptions(options)
    })
end

function AddGlobalPlayer(options)
    exports['qb-target']:AddGlobalPlayer({ options = wrapOptions(options), distance = 2.5 })
end

function AddModel(models, options)
    exports['qb-target']:AddTargetModel(models, { options = wrapOptions(options), distance = 2.5 })
end

function AddPoly(name, points, thickness, options)
    local z = points[1] and points[1].z or 0.0
    local t = (thickness or 4.0) / 2.0
    exports['qb-target']:AddPolyZone(name, points, {
        name = name,
        minZ = z - t,
        maxZ = z + t,
        debugPoly = false,
    }, { options = wrapOptions(options) })
end

function RemoveZone(name)
    exports['qb-target']:RemoveZone(name)
end

function AddGlobalVehicle(options)
    local wrappedOptions = wrapOptions(options)
    local globalOptions = {}
    local boneOptions = {}

    for i=1, #wrappedOptions do
        local opt = wrappedOptions[i]
        -- Check for bones
        if opt.bones then
            local bones = type(opt.bones) == "string" and {opt.bones} or opt.bones
            for _, bone in ipairs(bones) do
                if not boneOptions[bone] then boneOptions[bone] = {} end
                table.insert(boneOptions[bone], opt)
            end
        else
            table.insert(globalOptions, opt)
        end
    end

    -- Register global vehicle options
    if #globalOptions > 0 then
        exports['qb-target']:AddGlobalVehicle({
            options = globalOptions,
            distance = 2.5
        })
    end

    -- Register bone-specific options
    for bone, opts in pairs(boneOptions) do
        exports['qb-target']:AddTargetBone({bone}, {
            options = opts,
            distance = 2.5
        })
    end
end

function DisableTargeting(state)
    -- qb-target doesn't support disabling targeting dynamically
end
exports('DisableTargeting', DisableTargeting)