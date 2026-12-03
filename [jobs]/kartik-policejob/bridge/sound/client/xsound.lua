if (GetResourceState('xsound') ~= "started") then
    return
end
print("^2[PoliceJob Bridge]^7 Detected Sound: ^5xsound^7")

function PlaySound(sound, volume)
    if sound then
        TriggerServerEvent("InteractSound_SV:PlayOnSource", sound, volume or 0.25) -- xsound
    end
end
