if GetResourceState('sd-phone') == 'missing' then return end
print("^2[MDT Bridge]^7 Detected Phone: ^5sd-phone^7")

local previous = GetPhoneNumber

function GetPhoneNumber(citizenId, source)
    if GetResourceState('sd-phone') ~= 'started' then
        return previous and previous(citizenId, source) or nil
    end
    if type(citizenId) ~= 'string' or citizenId == '' then return nil end

    local ok, number = pcall(function()
        return exports['sd-phone']:getPhoneNumberByIdentifier(citizenId)
    end)
    if ok and number and number ~= '' then return tostring(number) end

    return nil
end
