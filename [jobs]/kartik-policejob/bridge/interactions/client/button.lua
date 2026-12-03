InteractionBridge = InteractionBridge or {}

InteractionBridge.Button = {}

function InteractionBridge.Button.Show(text, icon)
    ShowTextUI(text, icon)
end

function InteractionBridge.Button.Hide()
    HideTextUI()
end

-- Kept for backward compatibility
function InteractionBridge.Button.OnEnter(shopId, zoneData, typeConfig)
    InteractionBridge.Button.Show(typeConfig.textUI, typeConfig.icon)
end

function InteractionBridge.Button.OnExit()
    InteractionBridge.Button.Hide()
end

function InteractionBridge.Button.Inside(shopId, zoneData, action)
    if IsControlJustPressed(0, 38) then -- E
        action(shopId, zoneData)
    end
end

