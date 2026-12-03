function GetCallChannel(src)
    local ch = Player(src).state.callChannel
    ch = tonumber(ch)
    if ch and ch > 0 then return ch end
    return nil
end

function GetCallPartners(src)
    local ch = GetCallChannel(src)
    if not ch then return {} end
    local out = {}
    for _, pid in ipairs(GetPlayers()) do
        local p = tonumber(pid)
        if p ~= src and GetCallChannel(p) == ch then out[#out + 1] = p end
    end
    return out
end
