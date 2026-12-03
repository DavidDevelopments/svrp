if GetResourceState('wk_wars2x') == 'missing' then return end

exports('GetRadarState', function()
    return GetResourceState('wk_wars2x')
end)

exports('ToggleRadar', function()
    if GetResourceState('wk_wars2x') == 'started' then
        ExecuteCommand('radar_remote')
    end
end)
