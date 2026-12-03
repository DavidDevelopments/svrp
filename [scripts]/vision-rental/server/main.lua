local Stations = {}   -- [id] = station
local Vehicles = {}   -- [id] = vehicle
local Rentals = {}    -- [plate] = rental (persisted)
local Busy = {}       -- [stationId] = { plate, kind = 'rise'|'sink', at }
local Ident = {}      -- [src] = identifier
local Ready = false

-- ================= helpers =================
local function bool(v) return v == true or v == 1 or v == '1' end

local function str(v, max, def)
    if type(v) ~= 'string' then return def end
    v = v:gsub('[<>"]', ''):sub(1, max):match('^%s*(.-)%s*$')
    if v == '' then return def end
    return v
end

local function num(v, min, max, def)
    v = tonumber(v)
    if not v then return def end
    return math.min(math.max(v, min), max)
end

local function coords(v)
    if type(v) ~= 'table' then return nil end
    local x, y, z, w = tonumber(v.x), tonumber(v.y), tonumber(v.z), tonumber(v.w) or 0.0
    if not (x and y and z) then return nil end
    return { x = x + 0.0, y = y + 0.0, z = z + 0.0, w = w + 0.0 }
end

local function v3(c) return vector3(c.x, c.y, c.z) end

local function playerPos(src) return GetEntityCoords(GetPlayerPed(src)) end

local function getIdent(src)
    if Ident[src] then return Ident[src] end
    local id = Bridge.GetIdentifier(src)
    if id then Ident[src] = id end
    return id
end

local function srcOf(identifier)
    for src, id in pairs(Ident) do
        if id == identifier and GetPlayerPing(src) > 0 then return src end
    end
    for _, s in ipairs(GetPlayers()) do
        local src = tonumber(s)
        if getIdent(src) == identifier then return src end
    end
end

local function rentalOf(identifier)
    if not identifier then return nil end
    for _, r in pairs(Rentals) do
        if r.identifier == identifier then return r end
    end
end

local function entityOf(r)
    if not r.netId then return nil end
    local ent = NetworkGetEntityFromNetworkId(r.netId)
    if ent and ent ~= 0 and DoesEntityExist(ent) then return ent end
end

-- ================= callbacks =================
local Rate = {}
local function RegisterCallback(name, fn)
    RegisterNetEvent('vision-rental:cb:' .. name, function(reqId, ...)
        local src = source
        local now = GetGameTimer()
        Rate[src] = Rate[src] or {}
        if Rate[src][name] and now - Rate[src][name] < 250 then
            return TriggerClientEvent('vision-rental:cb:response', src, reqId, false, 'Slow down')
        end
        Rate[src][name] = now
        local res = table.pack(pcall(fn, src, ...))
        if not res[1] then
            print(('^1[vision-rental] callback %s error: %s^7'):format(name, tostring(res[2])))
            return TriggerClientEvent('vision-rental:cb:response', src, reqId, false, 'Server error')
        end
        TriggerClientEvent('vision-rental:cb:response', src, reqId, table.unpack(res, 2, res.n))
    end)
end

local function AdminCallback(name, fn)
    RegisterCallback(name, function(src, ...)
        if not Bridge.IsAdmin(src) then return false, 'No permission' end
        return fn(src, ...)
    end)
end

-- ================= database =================
local function InitDB()
    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS `vision_capsule_stations` (
            `id` INT NOT NULL AUTO_INCREMENT,
            `name` VARCHAR(64) NOT NULL,
            `data` LONGTEXT NOT NULL,
            `enabled` TINYINT(1) NOT NULL DEFAULT 1,
            PRIMARY KEY (`id`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]])
    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS `vision_capsule_vehicles` (
            `id` INT NOT NULL AUTO_INCREMENT,
            `station_id` INT NOT NULL,
            `model` VARCHAR(32) NOT NULL,
            `label` VARCHAR(64) NOT NULL,
            `category` VARCHAR(32) NOT NULL DEFAULT 'Other',
            `price` INT NOT NULL DEFAULT 0,
            `deposit` INT NOT NULL DEFAULT 0,
            `image` VARCHAR(255) NOT NULL DEFAULT '',
            PRIMARY KEY (`id`),
            KEY `station_id` (`station_id`),
            CONSTRAINT `fk_vision_capsule_station` FOREIGN KEY (`station_id`)
                REFERENCES `vision_capsule_stations` (`id`) ON DELETE CASCADE
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]])
    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS `vision_capsule_rentals` (
            `plate` VARCHAR(8) NOT NULL,
            `identifier` VARCHAR(80) NOT NULL,
            `data` LONGTEXT NOT NULL,
            PRIMARY KEY (`plate`),
            KEY `identifier` (`identifier`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
    ]])
end

local function SaveRental(r)
    local data = {
        stationId = r.stationId, vehicleId = r.vehicleId, model = r.model, label = r.label,
        deposit = r.deposit, total = r.total, payment = r.payment, state = r.state,
        duration = r.duration, expiresAt = r.expiresAt, createdAt = r.createdAt,
        recovery = r.recovery, warned = r.warned,
    }
    MySQL.query('INSERT INTO `vision_capsule_rentals` (plate, identifier, data) VALUES (?,?,?) ON DUPLICATE KEY UPDATE data = VALUES(data)',
        { r.plate, r.identifier, json.encode(data) })
end

local function DeleteRental(plate)
    Rentals[plate] = nil
    MySQL.query('DELETE FROM `vision_capsule_rentals` WHERE plate = ?', { plate })
end

local function LoadAll()
    Stations, Vehicles = {}, {}
    for _, r in ipairs(MySQL.query.await('SELECT * FROM `vision_capsule_stations`') or {}) do
        local ok, d = pcall(json.decode, r.data or '{}')
        d = ok and d or {}
        Stations[r.id] = {
            id = r.id, name = r.name, enabled = bool(r.enabled),
            capsule = coords(d.capsule), tablet = coords(d.tablet),
            side = CapsuleSide(d.side),
            tabletType = Config.Tablet.Types[d.tabletType] and d.tabletType or 'kiosk',
            clerkPed = d.clerkPed or Config.Tablet.Types.booth.clerkPed,
            color = d.color or Config.LightColors[1],
            blipSprite = d.blipSprite or Config.DefaultBlip.sprite,
            blipColor = d.blipColor or Config.DefaultBlip.color,
            showBlip = d.showBlip ~= false,
        }
        -- real capsule model: tablet = kiosk ki screen (layout se), alag se place nahi karna
        local st = Stations[r.id]
        if CapsuleModelEnabled() and st.capsule then st.tablet = CapsuleLayout(st.capsule, st.side).kiosk end
    end
    for _, r in ipairs(MySQL.query.await('SELECT * FROM `vision_capsule_vehicles`') or {}) do
        Vehicles[r.id] = {
            id = r.id, stationId = r.station_id, model = r.model, label = r.label,
            category = r.category, price = r.price, deposit = r.deposit, image = r.image or '',
        }
    end
end

local function LoadRentals()
    Rentals = {}
    for _, row in ipairs(MySQL.query.await('SELECT * FROM `vision_capsule_rentals`') or {}) do
        local ok, d = pcall(json.decode, row.data or '{}')
        if ok and d then
            local r = d
            r.plate, r.identifier, r.netId = row.plate, row.identifier, nil
            if r.state ~= 'active' and r.state ~= 'pending' then
                -- restart mid animation: active -> lost (recoverable), else back to pending
                r.state = (r.expiresAt or 0) > 0 and 'active' or 'pending'
            end
            Rentals[r.plate] = r
        end
    end
end

local function BuildPayload()
    local list = {}
    for id, st in pairs(Stations) do
        local vehs = {}
        for _, v in pairs(Vehicles) do
            if v.stationId == id then vehs[#vehs + 1] = v end
        end
        table.sort(vehs, function(a, b) return a.price < b.price end)
        local s = {}
        for k, v in pairs(st) do s[k] = v end
        s.vehicles = vehs
        list[#list + 1] = s
    end
    table.sort(list, function(a, b) return a.id < b.id end)
    return list
end

local function SyncAll() TriggerClientEvent('vision-rental:client:sync', -1, BuildPayload()) end

-- status that the client / tablet sees
local function Status(r)
    if not r then return false end
    local now = os.time()
    local st = Stations[r.stationId]
    local lost = r.state == 'active' and entityOf(r) == nil
    return {
        plate = r.plate, label = r.label, model = r.model, state = r.state, lost = lost,
        stationId = r.stationId, stationName = st and st.name or 'Unknown',
        remaining = (r.expiresAt or 0) > 0 and math.max(0, r.expiresAt - now) or r.duration,
        started = (r.expiresAt or 0) > 0, netId = r.netId, deposit = r.deposit,
    }
end

local function Push(r, src)
    src = src or (r and srcOf(r.identifier))
    if src then TriggerClientEvent('vision-rental:client:rental', src, Status(r)) end
end

CreateThread(function()
    InitDB()
    LoadAll()
    LoadRentals()
    Ready = true
    SyncAll()
    local c = 0
    for _ in pairs(Stations) do c = c + 1 end
    print(('^2[vision-rental]^7 loaded ^3%d^7 capsule stations'):format(c))
end)

RegisterNetEvent('vision-rental:server:requestSync', function()
    local src = source
    while not Ready do Wait(100) end
    TriggerClientEvent('vision-rental:client:sync', src, BuildPayload())
end)

-- ================= admin =================
RegisterCommand(Config.Command, function(src)
    if src == 0 then return print('In-game command') end
    if not Bridge.IsAdmin(src) then return Bridge.Notify(src, 'You do not have permission', 'error') end
    TriggerClientEvent('vision-rental:client:openCreator', src, BuildPayload())
end, false)

AdminCallback('saveStation', function(_, data)
    if type(data) ~= 'table' then return false, 'Invalid data' end
    local name = str(data.name, 64)
    if not name then return false, 'Station name required' end
    local capsule, tablet = coords(data.capsule), coords(data.tablet)
    if not capsule then return false, 'Place the capsule first' end
    local side = CapsuleSide(data.side)
    if CapsuleModelEnabled() then
        tablet = CapsuleLayout(capsule, side).kiosk   -- kiosk capsule ke saath hi aata hai
    else
        if not tablet then return false, 'Place the tablet first' end
        local dist = #(v3(capsule) - v3(tablet))
        if dist > Config.MaxTabletDistance then
            return false, ('Tablet must be within %dm of the capsule'):format(math.floor(Config.MaxTabletDistance))
        end
        if dist < Config.Capsule.Radius + 0.8 then return false, 'Tablet is inside the capsule bay' end
    end

    local color = str(data.color, 7, Config.LightColors[1])
    if not color:match('^#%x%x%x%x%x%x$') then color = Config.LightColors[1] end
    local d = {
        capsule = capsule, tablet = tablet, side = side,
        tabletType = Config.Tablet.Types[data.tabletType] and data.tabletType or 'kiosk',
        clerkPed = str(data.clerkPed, 64, Config.Tablet.Types.booth.clerkPed),
        color = color,
        blipSprite = math.floor(num(data.blipSprite, 1, 900, Config.DefaultBlip.sprite)),
        blipColor = math.floor(num(data.blipColor, 0, 85, Config.DefaultBlip.color)),
        showBlip = data.showBlip ~= false,
    }
    local enabled = data.enabled ~= false and 1 or 0
    local id = tonumber(data.id)
    if id and Stations[id] then
        MySQL.update.await('UPDATE `vision_capsule_stations` SET name=?, data=?, enabled=? WHERE id=?', { name, json.encode(d), enabled, id })
    else
        id = MySQL.insert.await('INSERT INTO `vision_capsule_stations` (name, data, enabled) VALUES (?,?,?)', { name, json.encode(d), enabled })
    end
    LoadAll()
    SyncAll()
    return true, id, BuildPayload()
end)

AdminCallback('deleteStation', function(_, id)
    id = tonumber(id)
    if not id or not Stations[id] then return false, 'Station not found' end
    MySQL.update.await('DELETE FROM `vision_capsule_vehicles` WHERE station_id = ?', { id })
    MySQL.update.await('DELETE FROM `vision_capsule_stations` WHERE id = ?', { id })
    LoadAll()
    SyncAll()
    return true, BuildPayload()
end)

AdminCallback('saveVehicle', function(_, data)
    if type(data) ~= 'table' then return false, 'Invalid data' end
    local stId = tonumber(data.stationId)
    if not stId or not Stations[stId] then return false, 'Save the station first' end
    local model = str(data.model, 32)
    if not model then return false, 'Vehicle model required' end
    model = model:lower()
    if not model:match('^[%w_%-]+$') then return false, 'Invalid model name' end
    local label = str(data.label, 64, model)
    local category = str(data.category, 32, 'Other')
    local price = math.floor(num(data.price, 0, 100000000, 0))
    local deposit = math.floor(num(data.deposit, 0, 100000000, 0))
    local image = str(data.image, 255, '')
    if image ~= '' and not image:match('^https?://') and not image:match('^nui://') then image = '' end

    local id = tonumber(data.id)
    if id and Vehicles[id] then
        MySQL.update.await('UPDATE `vision_capsule_vehicles` SET station_id=?, model=?, label=?, category=?, price=?, deposit=?, image=? WHERE id=?',
            { stId, model, label, category, price, deposit, image, id })
    else
        id = MySQL.insert.await('INSERT INTO `vision_capsule_vehicles` (station_id, model, label, category, price, deposit, image) VALUES (?,?,?,?,?,?,?)',
            { stId, model, label, category, price, deposit, image })
    end
    LoadAll()
    SyncAll()
    return true, id, BuildPayload()
end)

AdminCallback('deleteVehicle', function(_, id)
    id = tonumber(id)
    if not id or not Vehicles[id] then return false, 'Vehicle not found' end
    MySQL.update.await('DELETE FROM `vision_capsule_vehicles` WHERE id = ?', { id })
    LoadAll()
    SyncAll()
    return true, BuildPayload()
end)

-- ================= player: tablet =================
local function nearTablet(src, st)
    return st and st.enabled and st.tablet and #(playerPos(src) - v3(st.tablet)) <= 6.0
end

local function GeneratePlate()
    local prefix = (Config.PlatePrefix or ''):upper():sub(1, 4)
    local plate
    repeat
        plate = prefix
        while #plate < 8 do plate = plate .. tostring(math.random(0, 9)) end
    until not Rentals[plate]
    return plate
end

RegisterCallback('myRental', function(src)
    return Status(rentalOf(getIdent(src)))
end)

RegisterCallback('tabletOpen', function(src)
    return Bridge.GetMoney(src, 'cash'), Bridge.GetMoney(src, 'bank'), Status(rentalOf(getIdent(src)))
end)

RegisterCallback('reserve', function(src, stationId, vehicleId, durationIndex, payment)
    local st = Stations[tonumber(stationId)]
    local veh = Vehicles[tonumber(vehicleId)]
    local dur = Config.Durations[tonumber(durationIndex)]
    if not st or not st.enabled or not veh or veh.stationId ~= st.id or not dur then return false, 'Invalid request' end
    if not nearTablet(src, st) then return false, 'You are too far from the tablet' end
    local identifier = getIdent(src)
    if not identifier then return false, 'Character not loaded' end
    if rentalOf(identifier) then return false, 'You already have a rental' end
    if payment ~= 'cash' and payment ~= 'bank' then payment = 'bank' end

    local fee = math.floor(veh.price * dur.multiplier + 0.5)
    local total = fee + veh.deposit
    if not Bridge.RemoveMoney(src, payment, total, 'capsule-rental') then return false, 'Not enough money' end

    local r = {
        plate = GeneratePlate(), identifier = identifier, stationId = st.id, vehicleId = veh.id,
        model = veh.model, label = veh.label, deposit = veh.deposit, total = total, payment = payment,
        state = 'pending', duration = dur.minutes * 60, expiresAt = 0, createdAt = os.time(),
        recovery = false, warned = false,
    }
    Rentals[r.plate] = r
    SaveRental(r)
    Push(r, src)
    return true, Status(r)
end)

RegisterCallback('recover', function(src, stationId)
    local st = Stations[tonumber(stationId)]
    if not nearTablet(src, st) then return false, 'You are too far from the tablet' end
    local r = rentalOf(getIdent(src))
    if not r or r.state ~= 'active' then return false, 'Nothing to recover' end
    if entityOf(r) then return false, 'Your vehicle still exists' end
    if r.expiresAt > 0 and r.expiresAt <= os.time() then return false, 'Rental already expired' end
    if Config.RecoverFee > 0 and not Bridge.RemoveMoney(src, 'bank', Config.RecoverFee, 'capsule-rental-recover')
        and not Bridge.RemoveMoney(src, 'cash', Config.RecoverFee, 'capsule-rental-recover') then
        return false, 'Not enough money for the recovery fee'
    end
    r.state, r.recovery, r.stationId, r.netId = 'pending', true, st.id, nil
    SaveRental(r)
    Push(r, src)
    return true, Status(r)
end)

-- ================= player: capsule =================
RegisterCallback('deliver', function(src, stationId)
    local st = Stations[tonumber(stationId)]
    local r = rentalOf(getIdent(src))
    if not st or not st.enabled or not r or r.state ~= 'pending' or r.stationId ~= st.id then return false, 'invalid' end
    if #(playerPos(src) - v3(st.capsule)) > Config.Capsule.TriggerRadius + 6.0 then return false, 'far' end
    if Busy[st.id] then return false, 'busy' end
    Busy[st.id] = { plate = r.plate, kind = 'rise', at = os.time() }
    r.state = 'delivering'
    TriggerClientEvent('vision-rental:client:capsuleAnim', -1, st.id, 'rise')
    return true, { plate = r.plate, model = r.model, label = r.label }
end)

RegisterNetEvent('vision-rental:server:delivered', function(plate, netId)
    local src = source
    local r = Rentals[plate]
    if not r or r.state ~= 'delivering' or r.identifier ~= getIdent(src) then return end
    local b = Busy[r.stationId]
    if b and b.plate == plate then Busy[r.stationId] = nil end
    r.netId = netId
    r.state = 'active'
    if not r.recovery or (r.expiresAt or 0) == 0 then r.expiresAt = os.time() + r.duration end
    r.recovery = false
    SaveRental(r)
    if GetResourceState('qbx_vehiclekeys') == 'started' then
        local ent = NetworkGetEntityFromNetworkId(netId)
        if ent and ent ~= 0 then pcall(function() exports.qbx_vehiclekeys:GiveKeys(src, ent) end) end
    end
    Push(r, src)
    Bridge.Notify(src, ('%s is ready — plate %s. Timer started.'):format(r.label, plate), 'success')
end)

RegisterNetEvent('vision-rental:server:deliverFailed', function(plate)
    local src = source
    local r = Rentals[plate]
    if not r or r.identifier ~= getIdent(src) or r.state ~= 'delivering' then return end
    local b = Busy[r.stationId]
    if b and b.plate == plate then Busy[r.stationId] = nil end
    r.state = 'pending'
    TriggerClientEvent('vision-rental:client:capsuleAnim', -1, r.stationId, 'stop')
    Push(r, src)
    Bridge.Notify(src, 'Vehicle could not be delivered — step away and come back to retry', 'error')
end)

local function FinishReturn(plate)
    local r = Rentals[plate]
    if not r then return end
    local ent = entityOf(r)
    if ent then DeleteEntity(ent) end
    local b = Busy[r.stationId]
    if b and b.plate == plate then Busy[r.stationId] = nil end
    local src = srcOf(r.identifier)
    if src then
        if r.refund and r.deposit > 0 then Bridge.AddMoney(src, r.payment, r.deposit, 'capsule-rental-deposit') end
        TriggerClientEvent('vision-rental:client:rental', src, false)
        if r.deposit <= 0 then
            Bridge.Notify(src, 'Vehicle returned. Thanks for renting!', 'success')
        elseif r.refund then
            Bridge.Notify(src, ('Vehicle returned — %s%d deposit refunded'):format(Config.Currency, r.deposit), 'success')
        else
            Bridge.Notify(src, 'Vehicle returned damaged — deposit kept', 'error')
        end
    end
    DeleteRental(plate)
end

RegisterCallback('returnVehicle', function(src, stationId)
    local st = Stations[tonumber(stationId)]
    local r = rentalOf(getIdent(src))
    if not st or not st.enabled or not r or r.state ~= 'active' then return false, 'No active rental' end
    local ent = entityOf(r)
    if not ent then return false, 'Your vehicle is missing — recover it at a tablet' end
    local cpos = v3(st.capsule)
    if #(GetEntityCoords(ent) - cpos) > Config.Capsule.ReturnRadius then return false, 'Park the vehicle on the capsule platform' end
    if GetPedInVehicleSeat(ent, -1) ~= 0 then return false, 'Step out of the vehicle first' end
    if #(playerPos(src) - cpos) > Config.Capsule.Radius + 6.0 then return false, 'Stand beside the bay' end
    if Busy[st.id] then return false, 'Capsule is busy, wait a moment' end

    local health = (GetVehicleBodyHealth(ent) + GetVehicleEngineHealth(ent)) / 2
    r.refund = health >= Config.DepositRefundMinHealth
    r.state = 'returning'
    r.stationId = st.id
    Busy[st.id] = { plate = r.plate, kind = 'sink', at = os.time() }
    TriggerClientEvent('vision-rental:client:capsuleAnim', -1, st.id, 'sink')
    return true, { plate = r.plate, netId = r.netId }
end)

RegisterNetEvent('vision-rental:server:sunk', function(plate)
    local src = source
    local r = Rentals[plate]
    if not r or r.state ~= 'returning' or r.identifier ~= getIdent(src) then return end
    FinishReturn(plate)
end)

-- ================= main loop =================
CreateThread(function()
    while not Ready do Wait(500) end
    while true do
        Wait(5000)
        local now = os.time()

        for id, b in pairs(Busy) do
            if now - b.at > 35 then -- real capsule model: rise 10s, return ~17s
                local r = Rentals[b.plate]
                if r and r.state == 'returning' then FinishReturn(b.plate)
                elseif r and r.state == 'delivering' then r.state = 'pending'; Push(r) end
                Busy[id] = nil
            end
        end

        for plate, r in pairs(Rentals) do
            local src = srcOf(r.identifier)
            if r.state == 'pending' and not r.recovery and now - r.createdAt > Config.PendingTimeout * 60 then
                if src then
                    Bridge.AddMoney(src, r.payment, r.total, 'capsule-rental-refund')
                    Bridge.Notify(src, 'Your reservation was not picked up — refunded', 'warning')
                    TriggerClientEvent('vision-rental:client:rental', src, false)
                    DeleteRental(plate)
                end
            elseif (r.expiresAt or 0) > 0 and now >= r.expiresAt and r.state ~= 'returning' then
                local ent = entityOf(r)
                if ent then DeleteEntity(ent) end
                if src then
                    Bridge.Notify(src, ('Your rental %s has expired — deposit forfeited'):format(plate), 'error')
                    TriggerClientEvent('vision-rental:client:rental', src, false)
                end
                DeleteRental(plate)
            elseif r.state == 'active' and not r.warned and (r.expiresAt - now) <= Config.WarnBeforeExpire * 60 and src then
                r.warned = true
                SaveRental(r)
                Bridge.Notify(src, ('Your rental ends in %d minutes — return it to a capsule to keep your deposit'):format(Config.WarnBeforeExpire), 'warning')
            end
        end
    end
end)

AddEventHandler('playerDropped', function()
    local src = source
    local r = rentalOf(Ident[src])
    if r and r.state == 'active' then
        local ent = entityOf(r)
        if ent then DeleteEntity(ent) end
        r.netId = nil -- rental keeps running; vehicle can be recovered at a tablet
    end
    Ident[src] = nil
    Rate[src] = nil
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    for _, r in pairs(Rentals) do
        local ent = entityOf(r)
        if ent then DeleteEntity(ent) end
    end
end)
