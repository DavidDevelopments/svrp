if (GetResourceState('lh34-jail') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Prison: ^5lh34-jail^7")

function JailPerson(source, citizenId, jailTime)
    local validPlayer = GetPlayerByCitizenId(citizenId)
    if validPlayer then
        exports['lh34-jail']:jailPlayer(validPlayer.source, true, jailTime)
        return {success = true} -- return true when fined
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
