Bridge = Bridge or {}
Bridge.Integrations = {}

--- server-side arena check, so a death is ignored even when the client-side check misses
function Bridge.Integrations.IsDamageIgnored(src)
    if Player(src).state.kajIgnoreDamage then return true end
    for name, arena in pairs(Config.IgnoreDamageResources) do
        if arena.server and GetResourceState(name) == 'started' then
            local ok, result = pcall(function() return exports[name][arena.server](exports[name], src) end)
            if ok and result then return true end
        end
    end
    return false
end

-- rpemotes-reborn reads the canEmote state bag: no emotes while downed, so it
-- cannot replay an emote over the downed pose. Only our own block is lifted on
-- revive, a block set by a jail or cuff script stays.
local emoteBlocked = {}

local function rpemotesStarted()
    return GetResourceState('rpemotes-reborn') == 'started' or GetResourceState('rpemotes') == 'started'
end

function Bridge.Integrations.SyncEmoteBlock(src, state)
    local pstate = Player(src).state
    if state ~= 'alive' then
        if not emoteBlocked[src] and rpemotesStarted() and pstate.canEmote ~= false then
            emoteBlocked[src] = true
            pstate:set('canEmote', false, true)
        end
    elseif emoteBlocked[src] then
        emoteBlocked[src] = nil
        pstate:set('canEmote', true, true)
    end
end

AddEventHandler('playerDropped', function()
    emoteBlocked[source] = nil
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    for src in pairs(emoteBlocked) do
        if GetPlayerName(src) then Player(src).state:set('canEmote', true, true) end
    end
end)

local function jailValue(value)
    if type(value) == 'number' then return value > 0 end
    if type(value) == 'string' then return value ~= '' and value ~= '0' and value ~= 'false' end
    return value == true or (type(value) == 'table' and next(value) ~= nil)
end

--- Config.Death.prison: is the player serving a jail sentence (respawns in the prison infirmary)
function Bridge.Integrations.IsJailed(src)
    local cfg = Config.Death.prison
    if not cfg or not cfg.enabled then return false end
    local state = Player(src).state
    for _, key in ipairs(cfg.stateBags or {}) do
        if jailValue(state[key]) then return true end
    end
    for _, key in ipairs(cfg.metadata or {}) do
        local ok, value = pcall(Bridge.Framework.GetMetadata, src, key)
        if ok and jailValue(value) then return true end
    end
    for name, fn in pairs(cfg.exports or {}) do
        if GetResourceState(name) == 'started' then
            local ok, result = pcall(function() return exports[name][fn](exports[name], src) end)
            if ok and jailValue(result) then return true end
        end
    end
    if cfg.insideZone then
        local _, hospital = AJ.GetHospitalAt(AJ.GetCoords(src))
        if hospital and hospital.prison then return true end
    end
    return false
end
