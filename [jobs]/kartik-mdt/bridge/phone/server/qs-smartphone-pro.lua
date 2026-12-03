if (GetResourceState('qs-smartphone-pro') ~= "started") then return end
if IsSdPhoneShim and IsSdPhoneShim('qs-smartphone-pro') then return end
print("^2[MDT Bridge]^7 Detected Phone: ^5qs-smartphone-pro^7")

function GetPhoneNumber(citizenId)
    return exports['qs-smartphone-pro']:GetPhoneNumberFromIdentifier(citizenId, true) or "Unknown"
end
