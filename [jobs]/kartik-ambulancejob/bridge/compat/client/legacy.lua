local function provideExport(resource, name, fn)
    AddEventHandler(('__cfx_export_%s_%s'):format(resource, name), function(setCB) setCB(fn) end)
end

if Config.Compat.legacyReviveEvents then
    local function requestRevive()
        if Bridge.Integrations and Bridge.Integrations.firingLegacy then return end
        if AJ and AJ.GetState and AJ.GetState() == 'alive' then return end
        TriggerServerEvent('kartik-ambulancejob:server:legacyRevive')
    end
    RegisterNetEvent('qbx_medical:client:playerRevived', requestRevive)
    RegisterNetEvent('hospital:client:Revive', requestRevive)
    RegisterNetEvent('esx_ambulancejob:revive', requestRevive)

    local function requestHeal(full)
        TriggerServerEvent('kartik-ambulancejob:server:legacyHeal', full == true)
    end
    RegisterNetEvent('hospital:client:HealInjuries', function(kind) requestHeal(kind == 'full') end)
    RegisterNetEvent('qbx_medical:client:heal', function(kind) requestHeal(kind == 'full') end)
    RegisterNetEvent('esx_ambulancejob:heal', function(kind) requestHeal(kind == 'big') end)
end

--- DisableRespawn / AllowRespawn: client/death.lua reads this flag before a respawn (local only, never replicated)
local function setRespawnBlocked(blocked)
    LocalPlayer.state:set('kaj:respawnBlocked', blocked == true, false)
end

if Config.Compat.legacyExports and GetResourceState('qbx_medical') ~= 'started' then
    provideExport('qbx_medical', 'IsDead', function() return AJ.GetState() == 'dead' end)
    provideExport('qbx_medical', 'IsLaststand', function() return AJ.GetState() == 'laststand' end)
    provideExport('qbx_medical', 'GetDeathTime', function() return AJ.GetTimer() end)
    provideExport('qbx_medical', 'GetLaststandTime', function() return AJ.GetTimer() end)
    provideExport('qbx_medical', 'GetRespawnHoldTimeDeprecated', function() return Config.Death.holdToRespawn end)
    provideExport('qbx_medical', 'DisableDamageEffects', function() end)
    provideExport('qbx_medical', 'EnableDamageEffects', function() end)
    provideExport('qbx_medical', 'DisableRespawn', function() setRespawnBlocked(true) end)
    provideExport('qbx_medical', 'AllowRespawn', function() setRespawnBlocked(false) end)
    provideExport('qbx_medical', 'RemoveBleed', function() TriggerServerEvent('kartik-ambulancejob:server:legacyRemoveBleed') end)
    -- death detection picks the kill up and applies last stand / death rules
    provideExport('qbx_medical', 'KillPlayer', function() SetEntityHealth(cache.ped, 0) end)
    provideExport('qbx_medical', 'StartLastStand', function() SetEntityHealth(cache.ped, 0) end)
    -- effects our own systems own: accepted so callers don't error
    for _, name in ipairs({ 'IncrementDeathTime', 'IncrementLaststandTime', 'PlayDeadAnimation', 'MakePedLimp', 'SendBleedAlert',
        'MakePlayerBlackout', 'MakePlayerFadeOut', 'EnableBleeding', 'DisableBleeding' }) do
        provideExport('qbx_medical', name, function() end)
    end
end

if Config.Compat.legacyExports and GetResourceState('qb-ambulancejob') ~= 'started' then
    provideExport('qb-ambulancejob', 'IsDead', function() return AJ.GetState() == 'dead' end)
    provideExport('qb-ambulancejob', 'InLaststand', function() return AJ.GetState() == 'laststand' end)
    provideExport('qb-ambulancejob', 'GetDeathStatus', function() return AJ.GetState() ~= 'alive' end)
end

if Config.Compat.legacyExports and GetResourceState('esx_ambulancejob') ~= 'started' then
    provideExport('esx_ambulancejob', 'isDead', function() return AJ.GetState() ~= 'alive' end)
    provideExport('esx_ambulancejob', 'getDeathStatus', function() return AJ.GetState() ~= 'alive' end)
end

if Config.Compat.legacyExports and GetResourceState('wasabi_ambulance') ~= 'started' then
    provideExport('wasabi_ambulance', 'isPlayerDead', function() return AJ.GetState() ~= 'alive' end)
end
