if GetResourceState('lb-phone') == 'missing' then return end
if IsSdPhoneShim and IsSdPhoneShim('lb-phone') then return end
print("^2[MDT Bridge]^7 Detected Phone: ^5lb-phone^7")

local previous = GetPhoneNumber

local queries = {
    'SELECT phone_number FROM phone_last_phone WHERE id = ? LIMIT 1',
    'SELECT phone_number FROM phone_phones WHERE id = ? LIMIT 1',
    'SELECT phone_number FROM phone_phones WHERE owner_id = ? LIMIT 1',
}

function GetPhoneNumber(citizenId, source)
    if GetResourceState('lb-phone') ~= 'started' then
        return previous and previous(citizenId, source) or nil
    end
    if not citizenId then return 'Unknown' end

    local ok, number = pcall(function()
        return exports['lb-phone']:GetEquippedPhoneNumber(citizenId)
    end)
    if ok and number and number ~= '' then return tostring(number) end

    for _, query in ipairs(queries) do
        local okQuery, result = pcall(MySQL.scalar.await, query, { citizenId })
        if okQuery and result and result ~= '' then return tostring(result) end
    end

    return 'Unknown'
end