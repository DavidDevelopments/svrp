HideHud = function ()
    CreateThread(function()
        while isSpawnSelectorOpen do
            HideHudAndRadarThisFrame()
            Wait(0)
        end
    end)
end

ShowHud = function ()
    DisplayRadar(true)
end
