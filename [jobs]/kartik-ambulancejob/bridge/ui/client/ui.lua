Bridge = Bridge or {}
local UI = {}
Bridge.UI = UI

local function started(name) return GetResourceState(name) == 'started' end

function UI.Notify(message, kind, title, duration)
    kind = kind or 'info'
    local provider = Config.Integrations.notify
    if provider == 'kartik' then
        -- built-in toasts (src/views/Notifications.tsx)
        SendNUIMessage({ action = 'notify', data = { message = message, kind = kind, title = title, duration = duration or 5000 } })
    elseif provider == 'lation_ui' and started('lation_ui') then
        exports.lation_ui:notify({ title = title or 'EMS', message = message, type = kind, duration = duration or 5000 })
    elseif provider == 'okokNotify' and started('okokNotify') then
        exports.okokNotify:Alert(title or 'EMS', message, duration or 5000, kind == 'warning' and 'warning' or kind)
    elseif provider == 'framework' and Bridge.Framework then
        if Bridge.Framework.name == 'esx' then
            TriggerEvent('esx:showNotification', message, kind, duration or 5000)
        else
            TriggerEvent('QBCore:Notify', message, kind == 'info' and 'primary' or kind, duration or 5000)
        end
    else
        lib.notify({ title = title, description = message, type = kind == 'warning' and 'warning' or kind, duration = duration or 5000, position = 'top-right' })
    end
end

RegisterNetEvent('kartik-ambulancejob:bridge:notify', function(message, kind, title, duration)
    UI.Notify(message, kind, title, duration)
end)

local function toVec(t) return t and vec3(t[1] or t.x or 0.0, t[2] or t.y or 0.0, t[3] or t.z or 0.0) or nil end

function UI.Progress(opts)
    local provider = Config.Integrations.progress
    local anim = opts.anim and { dict = opts.anim.dict, clip = opts.anim.clip, flag = opts.anim.flag or 49 } or nil
    local prop = opts.prop and { model = opts.prop.model, bone = opts.prop.bone or 60309, pos = toVec(opts.prop.pos), rot = toVec(opts.prop.rot) } or nil
    local disable = { move = not opts.allowMove, car = true, combat = true, mouse = false }

    if provider == 'kartik' then
        local duration = opts.duration or 3000
        local label = opts.label or 'In progress'
        local startTime = GetGameTimer()
        local ped = cache.ped or PlayerPedId()

        if anim and anim.dict and anim.clip then
            lib.requestAnimDict(anim.dict)
            TaskPlayAnim(ped, anim.dict, anim.clip, 8.0, -8.0, duration, anim.flag or 49, 0.0, false, false, false)
        end

        local propObj = nil
        if prop and prop.model then
            lib.requestModel(prop.model)
            local coords = GetEntityCoords(ped)
            propObj = CreateObject(GetHashKey(prop.model), coords.x, coords.y, coords.z, true, true, false)
            AttachEntityToEntity(propObj, ped, GetPedBoneIndex(ped, prop.bone or 60309), prop.pos.x, prop.pos.y, prop.pos.z, prop.rot.x, prop.rot.y, prop.rot.z, true, true, false, true, 1, true)
        end

        local finished, cancelled = false, false
        CreateThread(function()
            while not finished and not cancelled do
                Wait(0)
                local elapsed = GetGameTimer() - startTime
                if elapsed >= duration then
                    finished = true
                    break
                end
                if disable.move then
                    DisableControlAction(0, 30, true)
                    DisableControlAction(0, 31, true)
                end
                DisableControlAction(0, 24, true)
                DisableControlAction(0, 25, true)
                DisableControlAction(0, 140, true)
                if opts.canCancel ~= false and IsDisabledControlJustPressed(0, 73) then
                    cancelled = true
                    break
                end
                local remaining = math.ceil((duration - elapsed) / 1000)
                SendNUIMessage({ action = 'hud:progress', data = { label = label, remaining = remaining, total = math.ceil(duration / 1000) } })
            end
            SendNUIMessage({ action = 'hud:progress', data = nil })
            if propObj and DoesEntityExist(propObj) then DeleteEntity(propObj) end
            if anim and anim.dict then StopAnimTask(ped, anim.dict, anim.clip, 2.0) end
        end)

        while not finished and not cancelled do Wait(50) end
        return not cancelled
    elseif provider == 'lation_ui' and started('lation_ui') then
        return exports.lation_ui:progressBar({
            label = opts.label, duration = opts.duration, canCancel = opts.canCancel ~= false,
            useWhileDead = opts.useWhileDead, disable = disable, anim = anim, prop = prop,
        }) == true
    elseif provider == 'framework' and Bridge.Framework and Bridge.Framework.name ~= 'esx' and started('progressbar') then
        local p = promise.new()
        exports.progressbar:Progress({
            name = 'kaj_progress', duration = opts.duration, label = opts.label, useWhileDead = opts.useWhileDead,
            canCancel = opts.canCancel ~= false,
            controlDisables = { disableMovement = disable.move, disableCarMovement = true, disableMouse = false, disableCombat = true },
            animation = anim and { animDict = anim.dict, anim = anim.clip, flags = anim.flag } or nil,
        }, function(cancelled) p:resolve(not cancelled) end)
        return Citizen.Await(p)
    end

    local data = {
        duration = opts.duration, label = opts.label, useWhileDead = opts.useWhileDead or false,
        canCancel = opts.canCancel ~= false, disable = disable, anim = anim, prop = prop,
    }
    if provider == 'ox_lib_circle' then
        data.position = 'bottom'
        return lib.progressCircle(data) == true
    end
    return lib.progressBar(data) == true
end

function UI.IsProgressActive()
    return lib.progressActive()
end

function UI.CancelProgress()
    if lib.progressActive() then lib.cancelProgress() end
end

--- qb-core DrawText. qbx_core only has it with its qb bridge enabled, so a missing export falls back to the ox_lib text UI
local function frameworkText()
    return Bridge.Framework and Bridge.Framework.name ~= 'esx' and started('qb-core')
end

function UI.ShowText(text, icon)
    local provider = Config.Integrations.textui
    if provider == 'kartik' then
        -- built-in keybinds bar (src/views/KeybindsBar.tsx): "[KEY] label" parts become key caps
        SendNUIMessage({ action = 'keybinds:show', data = { text = text } })
    elseif provider == 'lation_ui' and started('lation_ui') then
        exports.lation_ui:showText({ description = text, icon = icon })
    elseif provider == 'framework' and frameworkText() and pcall(function() exports['qb-core']:DrawText(text, 'left') end) then
        return
    else
        lib.showTextUI(text, { position = 'left-center', icon = icon })
    end
end

function UI.HideText()
    local provider = Config.Integrations.textui
    if provider == 'kartik' then
        SendNUIMessage({ action = 'keybinds:hide' })
    elseif provider == 'lation_ui' and started('lation_ui') then
        exports.lation_ui:hideText()
    elseif provider == 'framework' and frameworkText() and pcall(function() exports['qb-core']:HideText() end) then
        return
    else
        lib.hideTextUI()
    end
end

function UI.SkillCheck(difficulty, keys)
    local provider = Config.Integrations.minigame
    if provider == 'lation_ui' and started('lation_ui') then
        return exports.lation_ui:skillCheck(nil, difficulty, keys or { 'e' }) == true
    end
    return lib.skillCheck(difficulty, keys or { 'e' }) == true
end

--[[ pick menu: options = { { title, description?, disabled?, onSelect } } ]]
local menu -- the open built-in menu: { options, onExit }

function UI.Context(id, title, options, onExit)
    if Config.Integrations.menu == 'ox_lib' or not AJ or not AJ.NuiOpen then
        lib.registerContext({ id = id, title = title, options = options, onExit = onExit })
        lib.showContext(id)
        return
    end
    local items = {}
    for i, option in ipairs(options) do
        items[i] = { title = option.title, description = option.description, disabled = option.disabled or nil }
    end
    menu = { options = options, onExit = onExit }
    AJ.NuiOpen('menu', 'menu:open', { id = id, title = title, items = items }, true)
end

RegisterNUICallback('menu:select', function(data, cb)
    cb(1)
    local open = menu
    menu = nil
    if AJ and AJ.NuiClose then AJ.NuiClose('menu') end
    local option = open and data and open.options[tonumber(data.index)]
    if option and not option.disabled and option.onSelect then CreateThread(option.onSelect) end
end)

-- closed without a pick (ESC)
AddEventHandler('kartik-ambulancejob:client:viewClosed', function(view)
    if view ~= 'menu' or not menu then return end
    local open = menu
    menu = nil
    if open.onExit then open.onExit() end
end)

function UI.RegisterContext(id, title, options, parent)
    lib.registerContext({ id = id, title = title, options = options, menu = parent })
end

function UI.ShowContext(id)
    lib.showContext(id)
end

local dialog -- the open built-in dialog: { id, promise }
local dialogId = 0

local function builtInDialog()
    return Config.Integrations.dialog ~= 'ox_lib' and AJ and AJ.NuiOpen
end

local function answerDialog(confirmed, value)
    local open = dialog
    dialog = nil
    if open then open.promise:resolve({ confirmed = confirmed, value = value }) end
end

local function openDialog(data)
    answerDialog(false) -- a newer dialog replaces one still waiting
    dialogId = dialogId + 1
    data.id = dialogId
    dialog = { id = dialogId, promise = promise.new() }
    local p = dialog.promise
    AJ.NuiOpen('dialog', 'dialog:open', data, true)
    return Citizen.Await(p)
end

RegisterNUICallback('dialog:answer', function(data, cb)
    cb(1)
    if not dialog or not data or tonumber(data.id) ~= dialog.id then return end
    answerDialog(data.confirmed == true, data.value)
    if AJ and AJ.NuiClose then AJ.NuiClose('dialog', true) end
end)

-- closed without an answer (ESC)
AddEventHandler('kartik-ambulancejob:client:viewClosed', function(view)
    if view == 'dialog' then answerDialog(false) end
end)

function UI.Input(title, rows)
    local row = #rows == 1 and rows[1]
    if not builtInDialog() or not row or (row.type ~= 'input' and row.type ~= 'textarea') then
        return lib.inputDialog(title, rows)
    end
    local result = openDialog({
        title = title,
        input = { label = row.label, placeholder = row.placeholder, max = row.max, required = row.required, multiline = row.type == 'textarea', default = row.default },
    })
    if not result.confirmed then return nil end
    return { result.value or '' }
end

function UI.Confirm(title, content)
    if not builtInDialog() then
        return lib.alertDialog({ header = title, content = content, centered = true, cancel = true }) == 'confirm'
    end
    return openDialog({ title = title, content = content }).confirmed
end
