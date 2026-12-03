if (GetResourceState('dynyx_prison') ~= "started") then return end
print("^2[MDT Bridge]^7 Detected Prison: ^5dynyx_prison^7")

function JailPerson(source, citizenId, jailTime)
    local validPlayer = GetPlayerByCitizenId(citizenId)
    if validPlayer then
        exports['dynyx_prison']:AddPrisonerExternally(validPlayer.source, jailTime, "MDT Jailed", false, 'prison', nil, nil, source, nil)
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
