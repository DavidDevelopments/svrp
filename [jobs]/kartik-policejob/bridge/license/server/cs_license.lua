if GetResourceState('cs_license') ~= 'started' then return end

function UpdateBridgeLicense(citizenId, licenseType, granted, playerId)
    if not playerId then return end
    if granted then
        exports['cs_license']:RegisterCard(playerId, licenseType, 30, nil)
    else
        exports['cs_license']:RevokeCard(playerId, licenseType)
    end
end
