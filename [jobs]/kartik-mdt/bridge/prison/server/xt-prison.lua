if (GetResourceState('xt-prison') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Prison: ^5xt-prison^7")

function JailPerson(source, citizenId, jailTime)
    local validPlayer = GetPlayerByCitizenId(citizenId)
    if validPlayer then
        local sent = lib.callback.await('xt-prison:client:enterJail', validPlayer.source, jailTime)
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
