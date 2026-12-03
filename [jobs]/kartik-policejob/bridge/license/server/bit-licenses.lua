if GetResourceState('bit-licenses') ~= 'started' then return end

function UpdateBridgeLicense(citizenId, licenseType, granted, playerId)
    if not playerId then return end
    if granted then
        exports['bit-licenses']:Addlicense(playerId, licenseType)
    else
        exports['bit-licenses']:RemoveLicense(playerId, licenseType)
    end
end
