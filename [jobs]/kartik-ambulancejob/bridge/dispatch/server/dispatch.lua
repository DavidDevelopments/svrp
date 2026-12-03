local function clean(value, max, fallback)
    if type(value) ~= 'string' and type(value) ~= 'number' then return fallback end
    local text = tostring(value):gsub('[%z\1-\31<>]', '')
    if text == '' then return fallback end
    return text:sub(1, max)
end

RegisterNetEvent('kartik-ambulancejob:bridge:lbDispatch', function(data)
    local src = source
    if GetResourceState('lb-tablet') ~= 'started' or type(data) ~= 'table' then return end
    -- only a downed player calling for help (or an on-duty medic) may create an alert
    local patient = AJ.Patients and AJ.Patients[src]
    local down = patient and patient.state ~= 'alive'
    local called = patient and patient.flags.emsCallAt and os.time() - patient.flags.emsCallAt < 15
    local panicked = AJ.PanicRecent and AJ.PanicRecent(src)
    if not down and not called and not panicked and not AJ.IsMedic(src) then return end
    local cooldown = ((Config.Death and Config.Death.distressCooldown) or 30) * 1000
    if not AJ.Cooldown(src, 'lbDispatch', cooldown) then return end

    -- the alert is placed where the sender really is, never at client supplied coords
    local coords = AJ.GetCoords(src)
    if not coords then return end
    pcall(function()
        exports['lb-tablet']:AddDispatch({
            priority = 'high',
            code = clean(data.code, 16, Config.Dispatch.code),
            title = clean(data.title, 64, AJ.L('dispatch_title')),
            description = clean(data.message, 200, ''),
            location = { label = clean(data.street, 64, 'Unknown'), coords = vec2(coords.x, coords.y) },
            time = 300,
            job = panicked and Config.PoliceJobs[1] or AJ.PrimaryJob(),
        })
    end)
end)
