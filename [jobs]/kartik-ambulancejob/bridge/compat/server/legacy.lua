-- bridge files load before server/*.lua, so the global table may not exist yet
AJ = AJ or {}
local function provideExport(resource, name, fn)
    AddEventHandler(('__cfx_export_%s_%s'):format(resource, name), function(setCB) setCB(fn) end)
end

local QBX_DEATH_STATE = { alive = 1, laststand = 2, dead = 3 }

--- mirrors the statebags qbx_medical sets (pma-voice, phones, appearance menus... read these)
function AJ.SyncLegacyStateBags(src, state)
    local pstate = Player(src).state
    pstate:set('isDead', state ~= 'alive', true)
    pstate:set('dead', state ~= 'alive', true)
    pstate:set('qbx_medical:deathState', QBX_DEATH_STATE[state] or 1, true)
end

--- a legacy client revive request is only trusted when an admin is right next to the player
local function reviveAllowed(src)
    if Config.Compat.trustClientReviveEvents then return true end
    local coords = AJ.GetCoords(src)
    if not coords then return false end
    for _, playerSrc in ipairs(Bridge.Framework.GetPlayers()) do
        if AJ.IsAdmin(playerSrc) then
            local other = AJ.GetCoords(playerSrc)
            if other and #(other - coords) <= 10.0 then return true end
        end
    end
    return false
end

RegisterNetEvent('kartik-ambulancejob:server:legacyRevive', function()
    local src = source
    if not Config.Compat.legacyReviveEvents then return end
    if not AJ or not AJ.IsDown(src) then return end
    if not reviveAllowed(src) then
        Bridge.Log('admin', 'Blocked legacy revive event', { Note = 'Client revive event without an admin / medic nearby (Config.Compat.trustClientReviveEvents = false)' }, src)
        return
    end
    AJ.Revive(src, { full = true, reason = 'legacy revive event' })
    Bridge.Log('admin', 'Legacy revive event', { Note = 'Revived through a compatibility event (admin menu / other script)' }, src)
end)

if Config.Compat.legacyExports and GetResourceState('qbx_medical') ~= 'started' then
    provideExport('qbx_medical', 'Revive', function(src) AJ.Revive(src, { full = true, reason = 'qbx_medical export' }) end)
    provideExport('qbx_medical', 'Heal', function(src) AJ.Heal(src, { full = true }) end)
    provideExport('qbx_medical', 'HealPartially', function(src) AJ.Heal(src, { full = false }) end)
    provideExport('qbx_medical', 'GetPlayerStatus', function(src)
        local patient = AJ.GetPatient(src)
        return {
            isDead = patient and patient.state == 'dead' or false,
            inLaststand = patient and patient.state == 'laststand' or false,
            injuries = patient and AJ.GetInjuryLabels(patient) or {},
            bleedLevel = patient and AJ.GetWorstBleeding(patient) or 0,
            damageCauses = {},
        }
    end)
end

if Config.Compat.legacyExports and GetResourceState('wasabi_ambulance') ~= 'started' then
    provideExport('wasabi_ambulance', 'RevivePlayer', function(src) AJ.Revive(src, { full = true, reason = 'export' }) end)
end

RegisterNetEvent('kartik-ambulancejob:server:legacyHeal', function(full)
    local src = source
    if not Config.Compat.legacyReviveEvents or not AJ.Patients[src] then return end
    if not AJ.Cooldown(src, 'legacyHeal', 2000) or not reviveAllowed(src) then return end
    if AJ.IsDown(src) then return end -- healing never revives, the revive events do that
    AJ.Heal(src, { full = full == true })
    Bridge.Log('admin', 'Legacy heal event', { Full = tostring(full == true) }, src)
end)

RegisterNetEvent('kartik-ambulancejob:server:legacyRemoveBleed', function()
    local src = source
    local patient = AJ.Patients[src]
    if not Config.Compat.legacyExports or not patient then return end
    if not AJ.Cooldown(src, 'legacyBleed', 2000) or not reviveAllowed(src) then return end
    for _, z in pairs(patient.zones) do
        if z.bleeding > 0 then z.control, z.controlBy = z.bleeding, 'bandage' end
    end
    patient.dirtySelf, patient.dirtyView, patient.dirtySave = true, true, true
    AJ.Flush(patient)
end)

local function legacyDown(src, state, reason)
    if not Config.Compat.legacyReviveEvents then return end
    local patient = AJ.Patients[src]
    if not patient or patient.state ~= 'alive' then return end
    if not AJ.Cooldown(src, 'legacyDown', 5000) then return end
    AJ.SetState(patient, state, { cause = { class = 'other', label = reason } })
    AJ.Flush(patient)
end

RegisterNetEvent('hospital:server:SetDeathStatus', function(isDead)
    if isDead == true then legacyDown(source, 'dead', 'hospital:server:SetDeathStatus') end
end)

RegisterNetEvent('hospital:server:SetLaststandStatus', function(inLaststand)
    if inLaststand == true then legacyDown(source, 'laststand', 'hospital:server:SetLaststandStatus') end
end)

RegisterNetEvent('esx_ambulancejob:setDeathStatus', function(isDead)
    if isDead == true or isDead == 1 then legacyDown(source, 'dead', 'esx_ambulancejob:setDeathStatus') end
end)

RegisterNetEvent('hospital:server:resetHungerThirst', function()
    local src = source
    if not Config.Compat.legacyReviveEvents or not AJ.Patients[src] or not AJ.Cooldown(src, 'legacyNeeds', 10000) then return end
    if not reviveAllowed(src) then return end
    Bridge.Framework.RestoreNeeds(src)
end)

if Config.Compat.legacyExports and GetResourceState('qb-ambulancejob') ~= 'started' then
    provideExport('qb-ambulancejob', 'IsDead', function(src) local p = AJ.Patients[tonumber(src)] return p and p.state == 'dead' or false end)
    provideExport('qb-ambulancejob', 'InLaststand', function(src) local p = AJ.Patients[tonumber(src)] return p and p.state == 'laststand' or false end)
    provideExport('qb-ambulancejob', 'Revive', function(src) return AJ.Revive(tonumber(src), { full = true, reason = 'qb-ambulancejob export' }) end)
end

if Config.Compat.legacyExports and GetResourceState('esx_ambulancejob') ~= 'started' then
    provideExport('esx_ambulancejob', 'isDead', function(src) return AJ.IsDown(tonumber(src)) end)
    provideExport('esx_ambulancejob', 'revive', function(src) return AJ.Revive(tonumber(src), { full = true, reason = 'esx_ambulancejob export' }) end)
end

RegisterNetEvent('hospital:server:RevivePlayer', function(target)
    local src = source
    target = tonumber(target)
    if not target or not AJ.IsDown(target) then return end
    local admin = Bridge.Framework.IsAdmin(src)
    if not admin then
        if not AJ.IsMedic(src) or not AJ.IsNear(src, target, 5.0) then return end
        if not AJ.ConsumeItem(src, Config.Revive.firstAidKit.item, 1) then return end
    end
    AJ.Revive(target, { full = admin, reason = 'hospital:server:RevivePlayer' })
end)

if Config.Compat.txAdminHeal then
    -- builds that fire both events would revive twice
    local lastHeal = {}
    local function txAdminHeal(id, author)
        id = tonumber(id)
        if not id then return end
        local now = GetGameTimer()
        if lastHeal[id] and now - lastHeal[id] < 1000 then return end
        lastHeal[id] = now
        local by = author and (' by %s'):format(author) or ''
        if id == -1 then
            for key, patient in pairs(AJ.Patients) do
                if patient.src then AJ.Revive(key, { full = true, reason = 'txAdmin heal all' .. by }) end
            end
        elseif AJ.Patients[id] then
            AJ.Revive(id, { full = true, reason = 'txAdmin heal' .. by })
        end
    end

    -- txAdmin v8+
    AddEventHandler('txAdmin:events:playerHealed', function(data)
        if type(data) == 'table' then txAdminHeal(data.target, data.author) end
    end)

    -- txAdmin before v8 (deprecated there)
    AddEventHandler('txAdmin:events:healedPlayer', function(data)
        if type(data) == 'table' then txAdminHeal(data.id) end
    end)
end

function AJ.EnviMedicActive()
    return Config.Compat.enviMedic and GetResourceState('envi-medic') == 'started'
end

exports('EnviRevive', function(src, finalRevive)
    src = tonumber(src)
    local patient = src and AJ.Patients[src]
    if not patient then return false end
    if finalRevive then
        return AJ.Revive(src, { full = true, reason = 'envi-medic' })
    end
    AJ.StabiliseOnly(patient)
    patient.blood = Config.Vitals.bloodMax
    return AJ.Revive(src, { health = 1.0, reason = 'envi-medic' })
end)
