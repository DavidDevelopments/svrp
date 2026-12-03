Bridge = Bridge or {}
Bridge.Integrations = {}

function Bridge.Integrations.IsDamageIgnored()
    if LocalPlayer.state.kajIgnoreDamage then return true end -- other resources can set this state bag
    if (Bridge.Integrations.serverArenaUntil or 0) > GetGameTimer() then return true end
    for name, arena in pairs(Config.IgnoreDamageResources) do
        if arena.client and GetResourceState(name) == 'started' then
            local ok, result = pcall(function() return exports[name][arena.client](exports[name]) end)
            if ok and result then return true end
        end
    end
    local coords = GetEntityCoords(cache.ped)
    for _, zone in ipairs(Config.IgnoreDamageZones or {}) do
        if #(coords - zone.coords) <= zone.radius then return true end
    end
    return false
end

-- server confirmed the player is in an arena: treat deaths as arena deaths for a short window
RegisterNetEvent('kartik-ambulancejob:client:arenaDeath', function()
    Bridge.Integrations.serverArenaUntil = GetGameTimer() + 15000
end)

function Bridge.Integrations.DisableAutoSpawn()
    if GetResourceState('spawnmanager') == 'started' then
        pcall(function() exports.spawnmanager:setAutoSpawn(false) end)
    end
end

-- emote menus: a running emote (or its exit clip) fights the downed pose and the
-- ped keeps standing up. Stop it when the player goes down.
local RPEMOTES = { 'rpemotes-reborn', 'rpemotes' }

function Bridge.Integrations.CancelEmotes()
    for _, name in ipairs(RPEMOTES) do
        if GetResourceState(name) == 'started' then
            -- local only: blocks the exit emote right now, the server sets the synced value
            LocalPlayer.state:set('canEmote', false, false)
            pcall(function() exports[name]:EmoteCancel(true) end)
            break
        end
    end
    if GetResourceState('scully_emotemenu') == 'started' then
        pcall(function() exports.scully_emotemenu:cancelEmote() end)
    end
end

function Bridge.Integrations.SetHudHidden(hidden)
    TriggerEvent('kartik-ambulancejob:client:hideHud', hidden)
    if GetResourceState('kartik-hud') == 'started' then
        pcall(function() exports['kartik-hud']:toggleHud(not hidden) end)
    end
end

function Bridge.Integrations.OnStateChanged(state, previous)
    TriggerEvent('kartik-ambulancejob:client:stateChanged', state, previous)
    if state == 'dead' then
        TriggerEvent('qbx_medical:client:onPlayerDied')
    elseif state == 'laststand' then
        TriggerEvent('qbx_medical:client:onPlayerLaststand')
    elseif previous and previous ~= 'alive' then
        Bridge.Integrations.firingLegacy = true
        TriggerEvent('qbx_medical:client:playerRevived', true)
        Bridge.Integrations.firingLegacy = false
    end
end
