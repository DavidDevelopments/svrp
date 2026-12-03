if (GetResourceState('interact-sound') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Sound: ^5interact-sound^7")

function PlaySound(sound)
    if sound then
        TriggerServerEvent("InteractSound_SV:PlayOnSource", sound, 0.25) -- Interact Sound
    end
end