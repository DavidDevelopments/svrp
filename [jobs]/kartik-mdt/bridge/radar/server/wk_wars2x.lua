if GetResourceState('wk_wars2x') == 'missing' then return end
print("^2[MDT Bridge]^7 Detected Radar: ^5wk_wars2x^7")

local WarsConfig = {
    useDispatchAlert = true,
    checkScanned = true,
    checkLocked = true,
    autoLockOnHit = true,
    alertFlagged = true,
    alertWarrant = true,
    alertStates = { stolen = true, wanted = true },
    realertSeconds = 60,
    cacheSeconds = 15,
    text = {
        hitTitle = 'Plate Reader Hit',
        lockTitle = 'Plate Reader',
        noRecord = 'no registration on file',
        owner = 'Owner: %s',
        flagged = 'FLAGGED: %s',
        state = 'Status: %s',
        warrant = 'Owner has an active warrant',
    },
}

local resource = GetCurrentResourceName()
local cache = {}
local busy = {}
local pending = {}
local alerted = {}
local lockSeen = {}
local autoLocked = {}

local function now() return GetGameTimer() end

local function cleanPlate(plate)
    if type(plate) ~= 'string' then return nil end
    plate = plate:gsub('^%s+', ''):gsub('%s+$', ''):upper()
    if plate == '' or #plate > 8 then return nil end
    return plate
end

local function canUse(src)
    local data = GetPlayerData and GetPlayerData(src)
    if not data or not data.jobData or not data.jobData.onduty then return false end
    return HasPermission(src, 'view_vehicles')
end

local function lookup(plate)
    local entry = cache[plate]
    if entry and now() - entry.at < WarsConfig.cacheSeconds * 1000 then return entry.data end
    local ok, record = pcall(function() return exports[resource]:LookupPlate(plate) end)
    local data = { record = ok and record or false, warrant = false }
    if data.record and data.record.citizenId and WarsConfig.alertWarrant then
        local okW, warrant = pcall(function() return exports[resource]:HasActiveWarrant(data.record.citizenId) end)
        data.warrant = okW and warrant or false
    end
    cache[plate] = { at = now(), data = data }
    return data
end

local function isHit(data)
    local r = data.record
    if not r then return false end
    if WarsConfig.alertFlagged and r.flagged then return true end
    if WarsConfig.alertStates[r.vehicleState] then return true end
    return WarsConfig.alertWarrant and data.warrant or false
end

local function describe(plate, cam, data)
    local t, r = WarsConfig.text, data.record
    local parts = { ('%s (%s)'):format(plate, cam) }
    if not r then
        parts[#parts + 1] = t.noRecord
        return table.concat(parts, ' | ')
    end
    if r.label and r.label ~= '' then parts[#parts + 1] = r.label end
    parts[#parts + 1] = t.owner:format(r.owner or '?')
    if r.vehicleState and r.vehicleState ~= 'clean' and r.vehicleState ~= 'garage' and r.vehicleState ~= 'out' then
        parts[#parts + 1] = t.state:format(r.vehicleState)
    end
    if r.flagged then parts[#parts + 1] = t.flagged:format(r.flagReason ~= '' and r.flagReason or '-') end
    if data.warrant then parts[#parts + 1] = t.warrant end
    return table.concat(parts, ' | ')
end

local function sendDispatchAlert(src, cam, plate, data)
    local ped = GetPlayerPed(src)
    if not ped or ped == 0 or not DoesEntityExist(ped) then return false end
    local coords = GetEntityCoords(ped)
    if #(coords - vec3(0.0, 0.0, 0.0)) < 1.0 then return false end
    local r = data.record or {}

    local reasons = {}
    if r.flagged then
        reasons[#reasons + 1] = ('FLAGGED: %s'):format(r.flagReason ~= '' and r.flagReason or 'Flagged')
    end
    if r.vehicleState and WarsConfig.alertStates[r.vehicleState] then
        reasons[#reasons + 1] = ('Status: %s'):format(tostring(r.vehicleState):upper())
    end
    if data.warrant then
        reasons[#reasons + 1] = ('Active Warrant (%s)'):format(r.owner or 'Unknown')
    end
    local reasonStr = #reasons > 0 and table.concat(reasons, ' | ') or describe(plate, cam, data)

    local dispatchData = {
        title = ('ALPR Hit: %s (%s)'):format(plate, cam:upper()),
        description = ('Radar ALPR hit on vehicle %s. %s'):format(plate, reasonStr),
        coords = coords,
        job = 'police',
        street = nil,
        plate = plate,
        vehicle = r.label or r.model or 'Vehicle',
        color = nil,
        type = 'vehicle',
        accentColor = '#f59e0b',
        code = '10-37',
        isPanic = false,
    }

    if CreateDispatchCall then
        CreateDispatchCall(dispatchData, src)
    else
        exports[resource]:CreateCall(dispatchData, src)
    end
    return true
end

local function handle(src, cam, plate, locked, startedAt)
    if not canUse(src) then return end
    local data = lookup(plate)
    local hit = isHit(data)

    if locked then
        local own = autoLocked[src] and autoLocked[src][cam]
        if own then
            autoLocked[src][cam] = nil
            if own == plate then return end
        end
        if hit then
            alerted[src] = alerted[src] or {}
            local last = alerted[src][plate]
            if not last or now() - last >= WarsConfig.realertSeconds * 1000 then
                alerted[src][plate] = now()
                if WarsConfig.useDispatchAlert then
                    sendDispatchAlert(src, cam, plate, data)
                end
            end
        end
        return SendNotification(src, WarsConfig.text.lockTitle, describe(plate, cam, data), hit and 'error' or 'inform')
    end

    if not hit then return end
    alerted[src] = alerted[src] or {}
    local last = alerted[src][plate]
    if last and now() - last < WarsConfig.realertSeconds * 1000 then return end
    alerted[src][plate] = now()

    if WarsConfig.useDispatchAlert then sendDispatchAlert(src, cam, plate, data) end
    SendNotification(src, WarsConfig.text.hitTitle, describe(plate, cam, data), 'error')

    local seen = lockSeen[src] and lockSeen[src][cam]
    if WarsConfig.autoLockOnHit and not (seen and seen >= startedAt - 2000) and GetResourceState('wk_wars2x') == 'started' then
        autoLocked[src] = autoLocked[src] or {}
        autoLocked[src][cam] = plate
        pcall(function() exports['wk_wars2x']:TogglePlateLock(src, cam, false, true) end)
    end
end

local function run(src)
    if busy[src] then return end
    busy[src] = true
    CreateThread(function()
        while pending[src] and next(pending[src]) do
            local cam, req = next(pending[src])
            pending[src][cam] = nil
            local ok, err = pcall(handle, src, cam, req.plate, req.locked, req.at)
            if not ok then print(('^1[MDT Radar]^7 %s'):format(err)) end
            Wait(250)
        end
        busy[src] = nil
    end)
end

local function queue(src, cam, plate, locked)
    if cam ~= 'front' and cam ~= 'rear' then return end
    plate = cleanPlate(plate)
    if not plate then return end
    pending[src] = pending[src] or {}
    local current = pending[src][cam]
    if current and current.locked and not locked then return end
    pending[src][cam] = { plate = plate, locked = locked, at = now() }
    run(src)
end

RegisterNetEvent('wk:onPlateScanned', function(cam, plate)
    if not WarsConfig.checkScanned then return end
    queue(source, cam, plate, false)
end)

RegisterNetEvent('wk:onPlateLocked', function(cam, plate)
    local src = source
    if cam == 'front' or cam == 'rear' then
        lockSeen[src] = lockSeen[src] or {}
        lockSeen[src][cam] = now()
    end
    if not WarsConfig.checkLocked then return end
    queue(src, cam, plate, true)
end)

AddEventHandler('playerDropped', function()
    local src = source
    busy[src], pending[src], alerted[src], lockSeen[src], autoLocked[src] = nil, nil, nil, nil, nil
end)

CreateThread(function()
    while true do
        Wait(60000)
        local t = now()
        for plate, entry in pairs(cache) do
            if t - entry.at >= WarsConfig.cacheSeconds * 1000 then cache[plate] = nil end
        end
        for src, plates in pairs(alerted) do
            for plate, at in pairs(plates) do
                if t - at >= WarsConfig.realertSeconds * 1000 then plates[plate] = nil end
            end
            if not next(plates) then alerted[src] = nil end
        end
    end
end)
