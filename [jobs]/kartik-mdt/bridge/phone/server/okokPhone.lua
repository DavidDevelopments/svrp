if (GetResourceState('okokPhone') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Phone: ^5okokPhone^7")

function GetPhoneNumber(citizenId)
    local ok, result = pcall(MySQL.query.await,
        'SELECT phone_number FROM okokphone_phones WHERE owner = ? ORDER BY created_at DESC LIMIT 1',
        { citizenId }
    )

    local phoneNumber = ok and result and result[1] and result[1].phone_number
    return phoneNumber or 'unknown'
end
