if (GetResourceState('yseries') ~= "started") then return end
if IsSdPhoneShim and IsSdPhoneShim('yseries') then return end
print("^2[MDT Bridge]^7 Detected Phone: ^5yseries^7")

local function scalar(query, params)
    local ok, result = pcall(MySQL.scalar.await, query, params)
    if ok and result and result ~= '' then return result end
end

function GetPhoneNumber(citizenId)
    if not citizenId then return nil end

    local phoneImei = scalar('SELECT phone_imei FROM yphone_holders WHERE holder_identifier = ? LIMIT 1', { citizenId })
    if not phoneImei then return nil end

    local phoneNumber = scalar('SELECT sim_number FROM yphone_sim_cards WHERE phone_imei = ? LIMIT 1', { phoneImei })
    return phoneNumber and tostring(phoneNumber) or nil
end
