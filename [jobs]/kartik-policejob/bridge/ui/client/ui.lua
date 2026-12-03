UI = {}

local function provider(kind)
    return (Config.Integrations or {})[kind] or 'ox_lib'
end

local function started(name)
    return GetResourceState(name) == 'started'
end

local function try(resource, fn, ...)
    if not started(resource) then return false end
    local ok, result = pcall(fn, ...)
    if not ok then
        print(('^3[PoliceJob UI]^7 %s call failed, falling back to ox_lib: %s'):format(resource, result))
        return false
    end
    return true, result
end

local function framework()
    if started('qbx_core') then return 'qbx' end
    if started('qb-core') then return 'qb' end
    if started('es_extended') then return 'esx' end
end

function UI.UsesBuiltIn(kind)
    return provider(kind) == 'kartik'
end

function UI.Notify(data)
    if type(data) ~= 'table' then return false end
    local p = provider('notify')
    local kind = data.type == 'inform' and 'info' or (data.type or 'info')
    local message = data.description or data.title or ''
    local duration = data.duration or 5000

    if p == 'lation_ui' then
        return (try('lation_ui', function()
            exports.lation_ui:notify({ title = data.title, message = data.description, type = kind, duration = duration, position = data.position })
        end))
    elseif p == 'okokNotify' then
        return (try('okokNotify', function()
            exports.okokNotify:Alert(data.title or 'Police', message, duration, kind)
        end))
    elseif p == 'framework' then
        local fw = framework()
        if data.title and data.description then message = ('%s: %s'):format(data.title, data.description) end
        if fw == 'qbx' then
            return (try('qbx_core', function() exports.qbx_core:Notify(message, kind == 'info' and 'inform' or kind, duration) end))
        elseif fw == 'qb' then
            TriggerEvent('QBCore:Notify', message, kind == 'info' and 'primary' or kind, duration)
            return true
        elseif fw == 'esx' then
            TriggerEvent('esx:showNotification', message, kind, duration)
            return true
        end
    end
    return false
end

RegisterNetEvent('kartik-policejob:client:notify', function(data)
    lib.notify(data)
end)

function UI.Progress(opts)
    local p = provider('progress')

    if p == 'lation_ui' then
        local ok, result = try('lation_ui', function() return exports.lation_ui:progressBar(opts) end)
        if ok then return result == true end
    elseif p == 'framework' then
        local fw = framework()
        local disable = opts.disable or {}
        local anim = opts.anim
        if (fw == 'qb' or fw == 'qbx') and started('progressbar') then
            local done = promise.new()
            local ok = try('progressbar', function()
                exports.progressbar:Progress({
                    name = 'kpj_progress', duration = opts.duration, label = opts.label,
                    useWhileDead = opts.useWhileDead, canCancel = opts.canCancel ~= false,
                    controlDisables = { disableMovement = disable.move, disableCarMovement = disable.car, disableMouse = disable.mouse, disableCombat = disable.combat },
                    animation = anim and { animDict = anim.dict, anim = anim.clip, flags = anim.flag or 49 } or nil,
                }, function(cancelled) done:resolve(not cancelled) end)
            end)
            if ok then return Citizen.Await(done) end
        elseif fw == 'esx' and started('esx_progressbar') then
            local done = promise.new()
            local ok = try('esx_progressbar', function()
                exports.esx_progressbar:Progressbar(opts.label, opts.duration, {
                    FreezePlayer = disable.move,
                    animation = anim and { type = 'anim', dict = anim.dict, lib = anim.clip } or nil,
                    onFinish = function() done:resolve(true) end,
                    onCancel = function() done:resolve(false) end,
                })
            end)
            if ok then return Citizen.Await(done) end
        end
    elseif p == 'ox_lib_circle' then
        local data = {}
        for k, v in pairs(opts) do data[k] = v end
        data.position = data.position or 'bottom'
        return lib.progressCircle(data) == true
    end
    return lib.progressBar(opts) == true
end

function UI.IsProgressActive()
    if provider('progress') == 'lation_ui' then
        local ok, active = try('lation_ui', function() return exports.lation_ui:progressActive() end)
        if ok then return active == true end
    end
    return lib.progressActive()
end

function UI.CancelProgress()
    if provider('progress') == 'lation_ui' and try('lation_ui', function() exports.lation_ui:cancelProgress() end) then return end
    if lib.progressActive() then lib.cancelProgress() end
end

local function qbText()
    local fw = framework()
    return fw == 'qb' and 'qb-core' or fw == 'qbx' and 'qbx_core' or nil
end

function UI.ShowText(text, icon, progress)
    if progress then text = ('%s  %d%%'):format(text, math.floor(progress * 100 + 0.5)) end
    local p = provider('textui')

    if p == 'lation_ui' and try('lation_ui', function() exports.lation_ui:showText({ description = text, icon = icon }) end) then
        return
    elseif p == 'framework' then
        local core = qbText()
        if core and try(core, function() exports[core]:DrawText(text, 'left') end) then return end
        if framework() == 'esx' and try('esx_textui', function() exports.esx_textui:TextUI(text, 'info') end) then return end
    end
    lib.showTextUI(text, { position = 'left-center', icon = icon })
end

function UI.HideText()
    local p = provider('textui')

    if p == 'lation_ui' and try('lation_ui', function() exports.lation_ui:hideText() end) then
        return
    elseif p == 'framework' then
        local core = qbText()
        if core and try(core, function() exports[core]:HideText() end) then return end
        if framework() == 'esx' and try('esx_textui', function() exports.esx_textui:HideUI() end) then return end
    end
    lib.hideTextUI()
end

function UI.SkillCheck(difficulty, keys)
    if provider('minigame') == 'lation_ui' then
        local ok, result = try('lation_ui', function() return exports.lation_ui:skillCheck(nil, difficulty, keys or { 'e' }) end)
        if ok then return result == true end
    end
    return lib.skillCheck(difficulty, keys) == true
end

function UI.RegisterContext(menu)
    if provider('menu') == 'lation_ui' then
        try('lation_ui', function() exports.lation_ui:registerMenu(menu) end)
    end
    lib.registerContext(menu)
end

function UI.ShowContext(id)
    if provider('menu') == 'lation_ui' and try('lation_ui', function() exports.lation_ui:showMenu(id) end) then return end
    lib.showContext(id)
end

function UI.HideContext(runOnExit)
    if provider('menu') == 'lation_ui' and try('lation_ui', function() exports.lation_ui:hideMenu(runOnExit) end) then return end
    lib.hideContext(runOnExit)
end

function UI.Input(title, rows, options)
    if provider('dialog') == 'lation_ui' then
        local ok, result = try('lation_ui', function()
            return exports.lation_ui:input({ title = title, options = rows, submitText = options and options.submitText })
        end)
        if ok then return result end
    end
    return lib.inputDialog(title, rows, options)
end

function UI.Alert(data)
    if provider('dialog') == 'lation_ui' then
        local ok, result = try('lation_ui', function() return exports.lation_ui:alert(data) end)
        if ok then return result end
    end
    return lib.alertDialog(data)
end
