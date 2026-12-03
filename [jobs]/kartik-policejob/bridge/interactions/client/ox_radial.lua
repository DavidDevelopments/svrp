InteractionBridge.Radial = {}

function InteractionBridge.Radial.Add(id, label, icon, onSelect)
    local item = {
        id = id,
        icon = icon or 'hand',
        label = label or 'Interact'
    }
    if type(onSelect) == 'string' then
        item.menu = onSelect
    else
        item.onSelect = onSelect
    end
    lib.addRadialItem(item)
end

function InteractionBridge.Radial.Remove(id)
    lib.removeRadialItem(id)
end

-- Kept for backward compatibility
function InteractionBridge.Radial.OnEnter(shopId, zoneData, typeConfig, action)
    if not typeConfig.disableInteraction then
        InteractionBridge.Radial.Add('mech_zone_' .. shopId .. '_' .. zoneData.type, typeConfig.label, typeConfig.icon or 'wrench', function()
            action(shopId, zoneData)
        end)
    end
    ShowTextUI(typeConfig.label or 'Interaction Available', typeConfig.icon)
end

function InteractionBridge.Radial.OnExit(shopId, zoneData)
    InteractionBridge.Radial.Remove('mech_zone_' .. shopId .. '_' .. zoneData.type)
    HideTextUI()
end

