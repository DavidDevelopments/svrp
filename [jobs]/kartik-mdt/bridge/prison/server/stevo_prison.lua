if (GetResourceState('stevo_prison') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Prison: ^5stevo_prison^7")

function JailPerson(source, citizenId, jailTime)
    local validPlayer = GetPlayerByCitizenId(citizenId)
    if validPlayer then
        export.stevo_prison:sentence(source, validPlayer.source, jailTime, "Crime")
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
