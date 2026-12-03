if (GetResourceState('bit-licenses') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected License: ^5bit-licenses^7")

function UpdateBridgeLicense(citizenId, licenseType, status, playerId)
    if not playerId then return end
    if status then
        exports["bit-licenses"]:Addlicense(playerId, licenseType) -- Register card through cs_license (30 days expiry, no item)
    else
        exports["bit-licenses"]:RemoveLicense(playerId, licenseType) -- Revoke
    end
end