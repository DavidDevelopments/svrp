function TaserDropBlood(src, coords)
    if GetResourceState('kartik-evidence') ~= 'started' then return end
    pcall(function()
        exports['kartik-evidence']:AddEvidenceToCoords(src, 'blood', vector3(coords.x, coords.y, coords.z - 0.95), {})
    end)
end
