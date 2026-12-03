Bridge = Bridge or {}

local function street(coords)
    local s1, s2 = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
    local name = GetStreetNameFromHashKey(s1)
    if s2 ~= 0 then name = name .. ' / ' .. GetStreetNameFromHashKey(s2) end
    return name
end

local adapters = {
    ['ps-dispatch'] = function(a)
        -- ps-dispatch matches job names and job types: send the EMS job names plus the 'ems' type
        local jobs = { 'ems' }
        for _, job in ipairs(a.jobs or {}) do if job ~= 'ems' then jobs[#jobs + 1] = job end end
        exports['ps-dispatch']:CustomAlert({
            coords = a.coords, message = a.title, dispatchCode = a.code, description = a.message, radius = 0,
            sprite = a.blip.sprite, color = a.blip.color, scale = a.blip.scale, length = 3, jobs = jobs,
        })
    end,
    ['cd_dispatch'] = function(a)
        TriggerServerEvent('cd_dispatch:AddNotification', {
            job_table = a.jobs, coords = a.coords, title = ('%s - %s'):format(a.code, a.title), message = a.message,
            flash = 0, unique_id = tostring(math.random(1000000, 9999999)), sound = 1,
            blip = { sprite = a.blip.sprite, scale = a.blip.scale, colour = a.blip.color, flashes = true, text = a.title, time = 5, radius = 0 },
        })
    end,
    ['qs-dispatch'] = function(a)
        TriggerServerEvent('qs-dispatch:server:CreateDispatchCall', {
            job = a.jobs, callLocation = a.coords, callCode = { code = a.code, snippet = a.title }, message = a.message,
            flashes = true, blip = { sprite = a.blip.sprite, scale = a.blip.scale, colour = a.blip.color, flashes = true, text = a.title, time = 20000 },
        })
    end,
    ['core_dispatch'] = function(a)
        exports['core_dispatch']:addCall(a.code, a.title, { { icon = 'fa-heartbeat', info = a.message } }, { a.coords.x, a.coords.y, a.coords.z }, a.jobs[1], 5000, a.blip.sprite, a.blip.color)
    end,
    ['rcore_dispatch'] = function(a)
        TriggerServerEvent('rcore_dispatch:server:sendAlert', {
            code = a.code, default_priority = 'high', coords = a.coords, job = a.jobs, text = a.message, type = 'alerts', blip_time = 5,
            blip = { sprite = a.blip.sprite, colour = a.blip.color, scale = a.blip.scale, text = a.title, flashes = true, radius = 0 },
        })
    end,
    ['tk_dispatch'] = function(a)
        exports.tk_dispatch:addCall({
            title = a.title, code = a.code, priority = 'Priority 1', message = a.message, coords = a.coords,
            showLocation = true, playSound = true, blip = { color = a.blip.color, sprite = a.blip.sprite, scale = a.blip.scale }, jobs = a.jobs,
        })
    end,
    ['lb-tablet'] = function(a)
        TriggerServerEvent('kartik-ambulancejob:bridge:lbDispatch', { title = a.title, code = a.code, message = a.message, coords = a.coords, street = street(a.coords) })
    end,
    ['kartik-mdt'] = function(a)
        TriggerServerEvent('kartik-mdt:server:createDispatchCall', {
            title = a.title, description = a.message, coords = a.coords, job = a.jobs, street = street(a.coords), type = a.type or 'medical', isPanic = a.panic,
        })
    end,
}

local order = { 'kartik-mdt', 'lb-tablet', 'ps-dispatch', 'cd_dispatch', 'qs-dispatch', 'core_dispatch', 'rcore_dispatch', 'tk_dispatch' }

local function resolve()
    for _, name in ipairs(order) do
        if GetResourceState(name) == 'started' then return adapters[name] end
    end
end

Bridge.Dispatch = {}

function Bridge.Dispatch.SendAlert(alert)
    local adapter = resolve()
    if not adapter then return end
    alert.jobs = alert.jobs or AJ.GetEmsJobs()
    alert.code = alert.code or Config.Dispatch.code
    alert.blip = alert.blip or Config.Dispatch.blip
    local ok, err = pcall(adapter, alert)
    if not ok then print(('^3[kartik-ambulancejob] dispatch alert failed: %s^7'):format(err)) end
end

function Bridge.Dispatch.HasExternal()
    return resolve() ~= nil
end

function Bridge.Dispatch.Street(coords)
    return street(coords)
end
