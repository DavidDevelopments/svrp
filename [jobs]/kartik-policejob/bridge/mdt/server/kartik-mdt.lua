if GetResourceState('kartik-mdt') ~= 'started' then return end

function RegisterWeaponInSystem(source, citizenId, item, label, serial)
    local imageUrl = GetItemImage(item) or ""
    
    local success = exports['kartik-mdt']:CreateWeaponInfo(serial, imageUrl, citizenId, label or item, item)
    
    if success then
        print("^2[MDT Integration]^7 Weapon successfully registered: " .. tostring(serial))
    else
        print("^1[MDT Integration]^7 Failed to register weapon: " .. tostring(serial))
    end
    
    if LogAdmin then
        LogAdmin(source, 'armoury_weapon_registered', ('Weapon %s (%s) registered with serial %s'):format(item, label or item, serial))
    end

    return success
end
