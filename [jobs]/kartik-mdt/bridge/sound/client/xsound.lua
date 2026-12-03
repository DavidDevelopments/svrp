if (GetResourceState('xsound') ~= "started") then
    return
end
print("^2[MDT Bridge]^7 Detected Sound: ^5xsound^7")

function PlaySound(sound)
    if sound then
        TriggerServerEvent("InteractSound_SV:PlayOnSource", sound, 0.25) -- xsound
    end
end
