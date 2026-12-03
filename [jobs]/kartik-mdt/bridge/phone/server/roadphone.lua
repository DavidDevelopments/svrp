if (GetResourceState('roadphone') ~= "started") then return end
if IsSdPhoneShim and IsSdPhoneShim('roadphone') then return end
print("^2[MDT Bridge]^7 Detected Phone: ^5roadphone^7")

function GetPhoneNumber(citizenId)
    return exports['roadphone']:getNumberFromIdentifier(citizenId) or "unknown"
end
