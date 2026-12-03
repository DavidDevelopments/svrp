-- Fallback: if no sound resource bridge defined PlaySound() above us, define a safe no-op.
if not PlaySound then
    function PlaySound(sound, volume) end
end

-- PlaySoundUI: send to NUI for ogg playback from this resource's sounds/ folder.
function PlaySoundUI(sound, volume)
    if sound then
        SendNUIMessage({ action = 'playSound', sound = sound, volume = volume or 0.4 })
    end
end
