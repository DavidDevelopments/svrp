if GetResourceState('pug-paintball') == 'missing' then return end

AddAlertBlocker(function()
    if GetResourceState('pug-paintball') ~= 'started' then return false end
    return exports['pug-paintball']:IsInPaintball() == true
end)
