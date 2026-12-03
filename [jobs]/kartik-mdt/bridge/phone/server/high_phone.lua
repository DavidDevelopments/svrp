if (GetResourceState('high_phone') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Phone: ^5high_phone^7")

function GetPhoneNumber(citizenId, source)
    return exports.high_phone:getPlayerPhoneNumber(source) or "Unknown"
end
