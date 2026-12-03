if (GetResourceState('r_prison') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Prison: ^5r_prison^7")

function JailPerson(source, citizenId, jailTime)
    local validPlayer = GetPlayerByCitizenId(citizenId)
    if validPlayer then
        local sent = exports.r_prison:JailPlayer(validPlayer.source, jailTime, 0) -- bail is set to 0
        if sent then
            return {success = true} -- return true when fined
        end
    end
    return {success = false}
end

function CommunityServicePerson(source, citizenId, hours)
    local validPlayer = GetPlayerByCitizenId(citizenId)
    if validPlayer then
        return {success = true}
    end
    return {success = false}
end
