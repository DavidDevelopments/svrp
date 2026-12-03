local menuOpen = false

local function notify(msg)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandThefeedPostTicker(false, false)
end

local function getVehicle()
    local ped = PlayerPedId()
    if not IsPedInAnyVehicle(ped, false) then
        return 0
    end
    return GetVehiclePedIsIn(ped, false)
end

local function modelName(vehicle)
    local archetype = GetEntityArchetypeName(vehicle)
    if archetype and archetype ~= '' then
        return string.lower(archetype)
    end
    local model = GetEntityModel(vehicle)
    for spawn in pairs(Config.VehicleLiveries) do
        if model == joaat(spawn) then
            return spawn
        end
    end
    return string.lower(GetDisplayNameFromVehicleModel(model))
end

local function liveryLabel(code)
    return Config.LiveryNames[code] or code
end

local function buildMenuData(vehicle)
    SetVehicleModKit(vehicle, 0)

    local spawn = modelName(vehicle)
    local extras = {}
    for extraId = 0, 20 do
        if DoesExtraExist(vehicle, extraId) then
            extras[#extras + 1] = {
                id = extraId,
                enabled = IsVehicleExtraTurnedOn(vehicle, extraId),
                label = ('Extra %s'):format(extraId),
            }
        end
    end

    local liveries = {}
    local mapped = Config.VehicleLiveries[spawn]
    local liveryModCount = GetNumVehicleMods(vehicle, 48)
    if liveryModCount and liveryModCount > 0 then
        local current = GetVehicleMod(vehicle, 48)
        liveries[#liveries + 1] = {
            kind = 'mod',
            index = -1,
            selected = current == -1,
            label = 'Stock / none',
        }
        for i = 0, liveryModCount - 1 do
            local code = mapped and mapped[i + 1] or nil
            liveries[#liveries + 1] = {
                kind = 'mod',
                index = i,
                selected = current == i,
                label = code and liveryLabel(code) or ('Livery %s'):format(i + 1),
                code = code,
            }
        end
    end

    local paintCount = GetVehicleLiveryCount(vehicle)
    if paintCount and paintCount > 1 then
        local currentPaint = GetVehicleLivery(vehicle)
        for i = 0, paintCount - 1 do
            liveries[#liveries + 1] = {
                kind = 'paint',
                index = i,
                selected = currentPaint == i,
                label = ('Paint livery %s'):format(i),
            }
        end
    end

    local mods = {}
    for i = 1, #Config.ModTypes do
        local def = Config.ModTypes[i]
        if def.id ~= 48 then
            local count = GetNumVehicleMods(vehicle, def.id)
            if count and count > 0 then
                local current = GetVehicleMod(vehicle, def.id)
                local options = {
                    {
                        index = -1,
                        label = 'Stock',
                        selected = current == -1,
                    },
                }
                for n = 0, count - 1 do
                    local nativeLabel = GetModTextLabel(vehicle, def.id, n)
                    local pretty = nativeLabel and nativeLabel ~= '' and GetLabelText(nativeLabel) or nil
                    if not pretty or pretty == 'NULL' then
                        pretty = ('Option %s'):format(n + 1)
                    end
                    options[#options + 1] = {
                        index = n,
                        label = pretty,
                        selected = current == n,
                    }
                end
                mods[#mods + 1] = {
                    id = def.id,
                    label = def.label,
                    options = options,
                }
            end
        end
    end

    return {
        spawn = spawn,
        display = GetLabelText(spawn),
        extras = extras,
        liveries = liveries,
        mods = mods,
    }
end

local function openMenu()
    if menuOpen then
        return
    end
    local vehicle = getVehicle()
    if vehicle == 0 then
        notify('~y~Sit in a vehicle first.')
        return
    end

    menuOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'open',
        data = buildMenuData(vehicle),
    })
end

local function closeMenu()
    if not menuOpen then
        return
    end
    menuOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

local function applyAndRefresh(handler)
    local vehicle = getVehicle()
    if vehicle == 0 then
        closeMenu()
        notify('~y~You left the vehicle.')
        return
    end
    SetVehicleModKit(vehicle, 0)
    handler(vehicle)
    SendNUIMessage({
        action = 'update',
        data = buildMenuData(vehicle),
    })
end

RegisterCommand(Config.Command, function()
    if menuOpen then
        closeMenu()
        return
    end
    openMenu()
end, Config.Restricted)

TriggerEvent('chat:addSuggestion', '/' .. Config.Command, Config.CommandHelp)

RegisterCommand(Config.LiveryCommand, function(_, args)
    local vehicle = getVehicle()
    if vehicle == 0 then
        notify('~y~Sit in a vehicle first.')
        return
    end
    local index = tonumber(args[1])
    if index == nil then
        notify('~y~Usage: /' .. Config.LiveryCommand .. ' [number]  (0 = stock)')
        return
    end
    SetVehicleModKit(vehicle, 0)
    if GetNumVehicleMods(vehicle, 48) > 0 then
        SetVehicleMod(vehicle, 48, index - 1, false)
        notify(('~g~Livery set to %s'):format(index == 0 and 'stock' or tostring(index)))
    elseif GetVehicleLiveryCount(vehicle) > 0 then
        SetVehicleLivery(vehicle, index)
        notify(('~g~Paint livery set to %s'):format(index))
    else
        notify('~r~This vehicle has no liveries.')
    end
end, Config.Restricted)

TriggerEvent('chat:addSuggestion', '/' .. Config.LiveryCommand, 'Set the current vehicle livery', {
    { name = 'id', help = '0 = stock, 1-6 = department liveries' },
})

RegisterCommand(Config.ExtraCommand, function(_, args)
    local vehicle = getVehicle()
    if vehicle == 0 then
        notify('~y~Sit in a vehicle first.')
        return
    end
    local extraId = tonumber(args[1])
    if extraId == nil then
        notify('~y~Usage: /' .. Config.ExtraCommand .. ' [extra number]')
        return
    end
    if not DoesExtraExist(vehicle, extraId) then
        notify(('~r~Extra %s does not exist on this vehicle.'):format(extraId))
        return
    end
    local enabled = IsVehicleExtraTurnedOn(vehicle, extraId)
    -- SetVehicleExtra: 0 = on, 1 = off
    SetVehicleExtra(vehicle, extraId, enabled and 1 or 0)
    notify(('~g~Extra %s %s'):format(extraId, enabled and 'disabled' or 'enabled'))
end, Config.Restricted)

TriggerEvent('chat:addSuggestion', '/' .. Config.ExtraCommand, 'Toggle a vehicle extra', {
    { name = 'id', help = 'Extra number (usually 1-12)' },
})

RegisterNUICallback('close', function(_, cb)
    closeMenu()
    cb({ ok = true })
end)

RegisterNUICallback('toggleExtra', function(data, cb)
    applyAndRefresh(function(vehicle)
        local extraId = tonumber(data.id)
        if extraId and DoesExtraExist(vehicle, extraId) then
            local enabled = IsVehicleExtraTurnedOn(vehicle, extraId)
            SetVehicleExtra(vehicle, extraId, enabled and 1 or 0)
        end
    end)
    cb({ ok = true })
end)

RegisterNUICallback('setAllExtras', function(data, cb)
    applyAndRefresh(function(vehicle)
        local turnOn = data.enabled == true
        for extraId = 0, 20 do
            if DoesExtraExist(vehicle, extraId) then
                SetVehicleExtra(vehicle, extraId, turnOn and 0 or 1)
            end
        end
    end)
    cb({ ok = true })
end)

RegisterNUICallback('setLivery', function(data, cb)
    applyAndRefresh(function(vehicle)
        local index = tonumber(data.index)
        if data.kind == 'paint' then
            SetVehicleLivery(vehicle, index or 0)
        else
            SetVehicleMod(vehicle, 48, index or -1, false)
        end
    end)
    cb({ ok = true })
end)

RegisterNUICallback('setMod', function(data, cb)
    applyAndRefresh(function(vehicle)
        local modType = tonumber(data.modType)
        local index = tonumber(data.index)
        if modType then
            SetVehicleMod(vehicle, modType, index or -1, false)
        end
    end)
    cb({ ok = true })
end)

CreateThread(function()
    while true do
        if menuOpen then
            if getVehicle() == 0 then
                closeMenu()
            end
            Wait(250)
        else
            Wait(500)
        end
    end
end)
