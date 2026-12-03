if (GetResourceState('qb-prison') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Prison: ^5qb-prison^7")

function JailPerson(source, citizenId, jailTime)
    local validPlayer = GetPlayerByCitizenId(citizenId)
    if validPlayer then
        local playerSource = validPlayer.source
        TriggerClientEvent('prison:client:Enter', playerSource, jailTime)
        return {success = true}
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
