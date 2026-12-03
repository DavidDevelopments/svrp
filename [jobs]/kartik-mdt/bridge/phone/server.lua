function IsSdPhoneShim(name)
    local sdState = GetResourceState('sd-phone')
    if sdState ~= 'started' and sdState ~= 'starting' then return false end
    if GetResourceMetadata(name, 'sd_phone_shim', 0) == 'yes' then return true end
    for i = 0, GetNumResources() - 1 do
        if GetResourceByFindIndex(i) == name then return false end
    end
    return true
end
