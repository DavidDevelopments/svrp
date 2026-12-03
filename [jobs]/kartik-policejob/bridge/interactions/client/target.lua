InteractionBridge = InteractionBridge or {}
InteractionBridge.Target = {}

local activeTargetZones = {}

function InteractionBridge.Target.AddPoly(name, points, thickness, options)
    AddPoly(name, points, thickness, options)
end

function InteractionBridge.Target.AddEntity(entity, options)
    AddEntityTarget(entity, options)
end

function InteractionBridge.Target.Remove(name)
    if RemoveZone then
        RemoveZone(name)
    end
end

-- Kept for backward compatibility
function InteractionBridge.Target.OnEnter(shopId, zoneData, typeConfig, action)
    local zoneId = 'mech_target_' .. shopId .. '_' .. zoneData.type
    if activeTargetZones[zoneId] then return end

    local coords = zoneData.coords or (zoneData.points and zoneData.points[1])
    if not coords then return end

    local options = {
        {
            name = zoneId,
            label = locale(typeConfig.label) or 'Interact',
            icon = typeConfig.icon or 'hand',
            onSelect = function()
                action(shopId, zoneData)
            end,
            canInteract = function()
                local hasPermission = zoneData.public or (CheckJob() == shopId)
                return hasPermission
            end
        }
    }

    activeTargetZones[zoneId] = true
    AddBox(coords, zoneId, options)
end

function InteractionBridge.Target.OnExit(shopId, zoneData)
    local zoneId = 'mech_target_' .. shopId .. '_' .. zoneData.type
    if not activeTargetZones[zoneId] then return end
    
    InteractionBridge.Target.Remove(zoneId)
    activeTargetZones[zoneId] = nil
end

