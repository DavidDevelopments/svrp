Capsule = {}

local World = {}   -- [stationId] = { entities = {}, ped = nil }
local Blips = {}
local Anims = {}   -- [stationId] = { kind, start, dur, fired = {} }

local cfg = Config.Capsule
local mcfg = cfg.Model or {}
local DebugFrame = nil   -- /rentalcapsule override
local DebugScreen = false

-- ================= real capsule model (stream/vision_capsule_*) =================
-- Timings & heights from the capsule asset contract (600 frames @30fps, smoothstep curves)
local FPS, TOTAL = 30, 600
local F = { riseStart = 20, above = 160, revealEnd = 250, handover = 300, holdEnd = 350, lowerStart = 440, flush = 580 }
local TRAVEL, PLAT_CLOSED, PLAT_OPEN = 2.64, -2.58, 0.06   -- platform top (local Z)
local PLAT_THICK = 0.07                                      -- platform centre = top - 0.07

local function sideName(fmt, sd) return fmt:format(CapsuleSide(sd)) end
local function smooth(t) t = Clamp01(t) return t * t * (3 - 2 * t) end

-- local platform top Z at an anim frame (matches curves_*.json: smoothstep over 140 frames)
local function platformTop(f)
    if f < F.riseStart then return PLAT_CLOSED end
    if f < F.above then return PLAT_CLOSED + TRAVEL * smooth((f - F.riseStart) / (F.above - F.riseStart)) end
    if f < F.lowerStart then return PLAT_OPEN end
    if f < F.flush then return PLAT_OPEN - TRAVEL * smooth((f - F.lowerStart) / (F.flush - F.lowerStart)) end
    return PLAT_CLOSED
end

-- capsule (roof/frame) height above the closed pose, and shutter wall offset (curves_*.json)
local function capsuleZ(f)
    return platformTop(f) - PLAT_CLOSED
end

local WALL_RETRACT = 2.52
local function wallZ(f)
    if f < 180 or f >= 420 then return 0.0 end
    if f < F.revealEnd then return -WALL_RETRACT * smooth((f - 180) / (F.revealEnd - 180)) end
    if f < F.holdEnd then return -WALL_RETRACT end
    return -WALL_RETRACT * (1.0 - smooth((f - F.holdEnd) / (420 - F.holdEnd)))
end

local function speed() return math.max(0.1, mcfg.Speed or 1.0) end

-- duration (ms) of each kind for the real model
local function modelDur(kind)
    local frames = kind == 'rise' and F.handover or kind == 'close' and (TOTAL - F.handover)
        or (F.revealEnd + (TOTAL - F.holdEnd)) -- sink: rise+reveal, skip identical hold, reseal+lower
    return frames / FPS * 1000 / speed()
end

-- anim frame for a kind after `ms` elapsed
local function frameAt(kind, ms)
    local f = ms * FPS / 1000 * speed()
    if kind == 'rise' then return math.min(f, F.handover)
    elseif kind == 'close' then return math.min(F.handover + f, TOTAL)
    elseif kind == 'open' then return F.handover end
    if f < F.revealEnd then return f end                       -- sink
    return math.min(F.holdEnd + (f - F.revealEnd), TOTAL)
end

local function loadAnimDict(dict)
    if HasAnimDictLoaded(dict) then return true end
    RequestAnimDict(dict)
    local t = GetGameTimer() + 5000
    while not HasAnimDictLoaded(dict) and GetGameTimer() < t do Wait(10) end
    return HasAnimDictLoaded(dict)
end

local function localToWorld(w, x, y, z)
    return w.origin + w.right * x + w.fwd * y + vector3(0.0, 0.0, z)
end

-- puts the mech on an exact frame, keeps it paused, and moves the collision proxies with it
local function setMechFrame(w, f)
    local e = w.mech
    if not e or not DoesEntityExist(e) then return end
    f = math.max(0.0, math.min(TOTAL, f))
    if w.lastFrame and math.abs(w.lastFrame - f) < 0.05 and IsEntityPlayingAnim(e, w.dict, w.clip, 3) then return end
    local phase = f / TOTAL
    if not IsEntityPlayingAnim(e, w.dict, w.clip, 3) then
        if not HasAnimDictLoaded(w.dict) then RequestAnimDict(w.dict) return end
        PlayEntityAnim(e, w.clip, w.dict, 1000.0, false, true, false, phase, 0)
    end
    SetEntityAnimCurrentTime(e, w.dict, w.clip, phase)
    SetEntityAnimSpeed(e, w.dict, w.clip, 0.0)
    w.lastFrame = f

    -- platform proxy: origin + local Z = platform centre. Solid only in the open stationary hold.
    if w.platCol and DoesEntityExist(w.platCol) then
        local p = w.origin + vector3(0.0, 0.0, platformTop(f) - PLAT_THICK)
        SetEntityCoordsNoOffset(w.platCol, p.x, p.y, p.z, false, false, false)
        local solid = f >= F.revealEnd and f <= F.holdEnd
        SetEntityCollision(w.platCol, solid, solid)
    end
    -- capsule body proxies follow the capsule height (curves: capsuleZ / wallLocalZ)
    local cz = capsuleZ(f)
    -- solid whenever the capsule is above ground, also while it rises / lowers
    -- (vehicle inside has its own collision off during travel, so it is never blocked)
    local raised = cz > 0.05
    -- roof: closed lid at origin, canopy when raised
    if w.roofCol and DoesEntityExist(w.roofCol) then
        local p = w.origin + vector3(0.0, 0.0, cz)
        SetEntityCoordsNoOffset(w.roofCol, p.x, p.y, p.z, false, false, false)
        SetEntityCollision(w.roofCol, true, true)
    end
    -- frame posts: move with the capsule, solid while it is up
    if w.frameCol and DoesEntityExist(w.frameCol) then
        local p = w.origin + vector3(0.0, 0.0, cz)
        SetEntityCoordsNoOffset(w.frameCol, p.x, p.y, p.z, false, false, false)
        SetEntityCollision(w.frameCol, raised, raised)
    end
    -- shutter walls: capsule height + wall retraction; solid while up and not fully retracted
    if w.wallCol and DoesEntityExist(w.wallCol) then
        local wz = wallZ(f)
        local p = w.origin + vector3(0.0, 0.0, cz + wz)
        SetEntityCoordsNoOffset(w.wallCol, p.x, p.y, p.z, false, false, false)
        local solid = raised and wz > -2.4
        SetEntityCollision(w.wallCol, solid, solid)
    end
end


local function buildModel(st, w)
    if not mcfg.Enabled then return false end
    local c = st.capsule
    local sd = CapsuleSide(st.side)
    local mechHash = LoadModel(sideName(mcfg.Mech, sd))
    if not mechHash then
        print('^3[vision-rental]^7 capsule model load nahi hua (vision-rental/stream files check karo) - drawn capsule use ho raha hai')
        return false
    end
    local L = CapsuleLayout(c, sd)                     -- shared/layout.lua (server uses the same math)
    local h = L.heading
    w.h, w.right, w.fwd = h, Right(h), Forward(h)
    w.origin = vector3(L.origin.x, L.origin.y, L.origin.z)
    w.bay = vector3(c.x, c.y, w.origin.z)

    local function place(model, collide)
        local hash = type(model) == 'number' and model or LoadModel(model)
        if not hash then return nil end
        local o = w.origin
        local obj = CreateObjectNoOffset(hash, o.x, o.y, o.z, false, false, false)
        SetEntityHeading(obj, h)
        SetEntityCoordsNoOffset(obj, o.x, o.y, o.z, false, false, false)
        FreezeEntityPosition(obj, true)
        if collide == false then SetEntityCollision(obj, false, false) end
        SetModelAsNoLongerNeeded(hash)
        w.entities[#w.entities + 1] = obj
        return obj
    end

    if mcfg.Kiosk then
        w.kiosk = place(sideName(mcfg.Kiosk, sd), true)   -- static kiosk collision (rim + posts) is inside the model
    end
    for _, m in ipairs(mcfg.Props or {}) do place(sideName(m, sd), true) end
    w.mech = place(mechHash, false)                    -- animated mechanism: never collides
    if not w.mech then return false end
    w.platCol = mcfg.PlatformCollision and place(sideName(mcfg.PlatformCollision, sd), true) or nil
    w.roofCol = mcfg.RoofCollision and place(sideName(mcfg.RoofCollision, sd), true) or nil
    if w.platCol then SetEntityVisible(w.platCol, false, false) end
    if w.roofCol then SetEntityVisible(w.roofCol, false, false) end
    w.wallCol = mcfg.WallCollision and place(sideName(mcfg.WallCollision, sd), true) or nil
    w.frameCol = mcfg.FrameCollision and place(sideName(mcfg.FrameCollision, sd), true) or nil
    if w.wallCol then SetEntityVisible(w.wallCol, false, false) end
    if w.frameCol then SetEntityVisible(w.frameCol, false, false) end

    w.dict, w.clip = sideName(mcfg.AnimDict, sd), mcfg.AnimClip or 'capsule_cycle'
    loadAnimDict(w.dict)
    w.model = true
    w.topZ = w.origin.z + PLAT_OPEN
    w.radius = (mcfg.BayWidth or 3.6) / 2
    if w.kiosk then st.kiosk = L.kiosk end
    setMechFrame(w, 0)
    return true
end

-- vehicle position on the platform at a frame (contract: capsuleCenter - AABB midpoint, z = platformTop - minZ)
local function vehicleOnPlatform(w, veh, f)
    local mn, mx = GetModelDimensions(GetEntityModel(veh))
    local mid = w.right * ((mn.x + mx.x) / 2) + w.fwd * ((mn.y + mx.y) / 2)
    local p = w.bay - mid
    return vector3(p.x, p.y, w.origin.z + platformTop(f) - mn.z)
end

function Capsule.IsModel(st)
    local w = World[st.id]
    return w and w.model == true
end

-- is the bay free of vehicles and players (so the capsule may close)
local function bayClear(w)
    local b = w.bay + vector3(0.0, 0.0, 0.5)
    if IsAnyVehicleNearPoint(b.x, b.y, b.z, 2.6) then return false end
    for _, pl in ipairs(GetActivePlayers()) do
        if #(GetEntityCoords(GetPlayerPed(pl)) - b) < 3.2 then return false end
    end
    return true
end

-- ================= world objects =================
local function spawnObject(model, pos, heading)
    local hash = LoadModel(model)
    if not hash then return nil end
    local obj = CreateObject(hash, pos.x, pos.y, pos.z, false, false, false)
    SetEntityHeading(obj, heading)
    FreezeEntityPosition(obj, true)
    SetModelAsNoLongerNeeded(hash)
    return obj
end

local function buildStation(st)
    local w = { entities = {} }
    local c = st.capsule
    local hasModel = buildModel(st, w)
    if not hasModel and cfg.UsePlatformProp == true and cfg.PlatformProp then
        local plat = spawnObject(cfg.PlatformProp, vector3(c.x, c.y, c.z), c.w)
        if plat then
            SetEntityCollision(plat, false, false)
            w.entities[#w.entities + 1] = plat
            local mn, mx = GetModelDimensions(GetEntityModel(plat))
            local ext = { x = mx.x - mn.x, y = mx.y - mn.y, z = mx.z - mn.z }
            local ctr = { x = (mn.x + mx.x) / 2, y = (mn.y + mx.y) / 2, z = (mn.z + mx.z) / 2 }
            -- thinnest axis becomes "up" so the prop lies flat on the ground
            local thin = 'z'
            if ext.x <= ext.y and ext.x <= ext.z then thin = 'x' elseif ext.y <= ext.x and ext.y <= ext.z then thin = 'y' end
            local diameter = thin == 'x' and math.max(ext.y, ext.z) or thin == 'y' and math.max(ext.x, ext.z) or math.max(ext.x, ext.y)
            local targetD, sc = diameter, 1.0
            if cfg.PlatformAutoScale then
                targetD = cfg.Radius * 2.0 * (cfg.PlatformSize or 1.1)
                sc = diameter > 0.01 and targetD / diameter or 1.0
            end
            local F, Rt, U = Forward(c.w), Right(c.w), vector3(0.0, 0.0, 1.0)
            local vx, vy, vz -- world direction of local X / Y / Z
            if thin == 'y' then vx, vy, vz = Rt, U, F * -1.0
            elseif thin == 'x' then vx, vy, vz = U, F, Rt * -1.0
            else vx, vy, vz = Rt, F, U end
            local off = { x = ctr.x, y = ctr.y, z = ctr.z }
            off[thin] = (thin == 'x' and mn.x) or (thin == 'y' and mn.y) or mn.z -- bottom of the thin axis on the ground
            local target = vector3(c.x, c.y, c.z + (cfg.PlatformZOffset or 0.0))
            local at = target - (vx * off.x + vy * off.y + vz * off.z) * sc
            w.matrix = { vy * sc, vx * sc, vz * sc, at }
            w.hasProp = true
            w.topZ = target.z + ext[thin] * sc
            w.radius = targetD / 2
            Capsule.ApplyMatrix(plat, w.matrix)
            w.plat = plat
        end
    end
    if w.kiosk then
        -- ninelabs kiosk replaces the tablet / booth props
        World[st.id] = w
        return
    end
    st.kiosk = nil
    local t = st.tablet
    local tcfg = Config.Tablet.Types[st.tabletType] or Config.Tablet.Types.kiosk
    local f = Forward(t.w)
    local base = vector3(t.x, t.y, t.z)

    if st.tabletType == 'booth' then
        local desk = spawnObject(tcfg.desk, base + f * tcfg.deskBack, t.w + tcfg.deskHeading)
        if desk then w.entities[#w.entities + 1] = desk end
        local clerkPos = base + f * tcfg.clerkBack
        if tcfg.clerkSeated and tcfg.chair then
            local chair = spawnObject(tcfg.chair, clerkPos, t.w + 180.0)
            if chair then w.entities[#w.entities + 1] = chair end
        end
        local hash = LoadModel(st.clerkPed or tcfg.clerkPed) or LoadModel(tcfg.clerkPed)
        if hash then
            local ped = CreatePed(4, hash, clerkPos.x, clerkPos.y, clerkPos.z, t.w + 180.0, false, true)
            SetModelAsNoLongerNeeded(hash)
            SetEntityInvincible(ped, true)
            SetBlockingOfNonTemporaryEvents(ped, true)
            SetPedCanRagdoll(ped, false)
            if tcfg.clerkSeated then
                TaskStartScenarioAtPosition(ped, 'PROP_HUMAN_SEAT_CHAIR_UPRIGHT', clerkPos.x, clerkPos.y, clerkPos.z + 0.5, t.w + 180.0, 0, true, true)
            else
                FreezeEntityPosition(ped, true)
                TaskStartScenarioInPlace(ped, 'WORLD_HUMAN_STAND_IMPATIENT', 0, true)
            end
            w.ped = ped
        end
    else
        if tcfg.prop then
            local kiosk = spawnObject(tcfg.prop, base + f * tcfg.propBack, t.w + tcfg.propHeading)
            if kiosk then w.entities[#w.entities + 1] = kiosk end
        end
    end
    World[st.id] = w
end

local function clearStation(id)
    local w = World[id]
    if not w then return end
    for _, e in ipairs(w.entities) do if DoesEntityExist(e) then DeleteEntity(e) end end
    if w.ped and DoesEntityExist(w.ped) then DeleteEntity(w.ped) end
    World[id] = nil
end

function Capsule.ApplyMatrix(e, m)
    local f, r, u, at = m[1], m[2], m[3], m[4]
    SetEntityMatrix(e, f.x, f.y, f.z, r.x, r.y, r.z, u.x, u.y, u.z, at.x, at.y, at.z)
end

function Capsule.Top(st)
    local w = World[st.id]
    return (w and w.topZ) or st.capsule.z
end

function Capsule.Radius(st)
    local w = World[st.id]
    if cfg.MatchPropRadius and w and w.radius and w.radius > 0.5 then return w.radius end
    return cfg.Radius
end

function Capsule.Rebuild()
    for id in pairs(World) do clearStation(id) end
    for _, b in ipairs(Blips) do if DoesBlipExist(b) then RemoveBlip(b) end end
    Blips = {}
    for _, st in ipairs(Rental.Stations) do
        if st.enabled and st.showBlip and st.capsule then
            local b = AddBlipForCoord(st.capsule.x, st.capsule.y, st.capsule.z)
            SetBlipSprite(b, st.blipSprite or Config.DefaultBlip.sprite)
            SetBlipColour(b, st.blipColor or Config.DefaultBlip.color)
            SetBlipScale(b, Config.DefaultBlip.scale)
            SetBlipAsShortRange(b, true)
            BeginTextCommandSetBlipName('STRING')
            AddTextComponentSubstringPlayerName(st.name)
            EndTextCommandSetBlipName(b)
            Blips[#Blips + 1] = b
        end
    end
end

function Capsule.ClearAll()
    for id in pairs(World) do clearStation(id) end
    for _, b in ipairs(Blips) do if DoesBlipExist(b) then RemoveBlip(b) end end
    Blips = {}
end

-- streaming
CreateThread(function()
    while true do
        local pc = GetEntityCoords(PlayerPedId())
        for _, st in ipairs(Rental.Stations) do
            if st.enabled and st.capsule and st.tablet then
                local d = #(pc - V3(st.capsule))
                if d < 90.0 and not World[st.id] then buildStation(st)
                elseif d > 110.0 and World[st.id] then clearStation(st.id) end
            elseif World[st.id] then
                clearStation(st.id)
            end
        end
        Wait(2000)
    end
end)

-- ================= visuals =================
local function smoke(c)
    local s = cfg.Smoke
    if not s then return end
    CreateThread(function()
        RequestNamedPtfxAsset(s.asset)
        local t = GetGameTimer() + 3000
        while not HasNamedPtfxAssetLoaded(s.asset) and GetGameTimer() < t do Wait(10) end
        if not HasNamedPtfxAssetLoaded(s.asset) then return end
        local handles = {}
        for i = 0, 3 do
            local a = math.rad(i * 90.0 + 45.0)
            UseParticleFxAssetNextCall(s.asset)
            handles[#handles + 1] = StartParticleFxLoopedAtCoord(s.name, c.x + math.cos(a) * cfg.Radius, c.y + math.sin(a) * cfg.Radius, c.z, 0.0, 0.0, 0.0, s.scale, false, false, false, false)
        end
        Wait(s.time)
        for _, h in ipairs(handles) do StopParticleFxLooped(h, false) end
    end)
end

RegisterNetEvent('vision-rental:client:capsuleAnim', function(stationId, kind)
    if kind == 'stop' then Anims[stationId] = nil return end
    local st = FindStation(stationId)
    if not st then return end
    if #(GetEntityCoords(PlayerPedId()) - V3(st.capsule)) > 150.0 then return end
    if World[stationId] then World[stationId].openSince = nil end
    local dur = kind == 'rise' and cfg.RiseTime or cfg.SinkTime
    if mcfg.Enabled and (Capsule.IsModel(st) or not World[stationId]) then dur = modelDur(kind) end
    Anims[stationId] = { kind = kind, start = GetGameTimer(), dur = dur, fired = {} }
end)

-- ================= custom drawn capsule =================
-- timeline helpers: returns 0..1 for a window [a,b] of the animation
local function win(p, a, b) return Ease(Clamp01((p - a) / (b - a))) end

-- per-kind timeline: hatch open, wall height, front door open
local function timeline(kind, p)
    if kind == 'rise' then
        local hatch = win(p, 0.00, 0.14) - win(p, 0.78, 0.88)
        local walls = win(p, 0.06, 0.30) - win(p, 0.88, 1.00)
        local door  = win(p, 0.76, 0.88)
        return hatch, walls, door
    else
        local hatch = win(p, 0.18, 0.28) - win(p, 0.82, 0.92)
        local walls = win(p, 0.00, 0.20) - win(p, 0.86, 1.00)
        local door  = 1.0 - win(p, 0.12, 0.24)
        return hatch, walls, door
    end
end

local function tri2(a, b, c, r, g, bl, al)
    DrawPoly(a.x, a.y, a.z, b.x, b.y, b.z, c.x, c.y, c.z, r, g, bl, al)
    DrawPoly(c.x, c.y, c.z, b.x, b.y, b.z, a.x, a.y, a.z, r, g, bl, al)
end

local function quad2(a, b, c, d, r, g, bl, al) -- a-b top edge, c-d bottom edge
    tri2(a, b, c, r, g, bl, al)
    tri2(b, d, c, r, g, bl, al)
end

local SEG = 32
local TAU = math.pi * 2

local function P(c, ang, rad, z) return vector3(c.x + math.cos(ang) * rad, c.y + math.sin(ang) * rad, z) end

local function ring(c, r1, r2, z, col, al, a0, a1, segs)
    a0, a1, segs = a0 or 0.0, a1 or TAU, segs or SEG
    local step = (a1 - a0) / segs
    for i = 0, segs - 1 do
        local x, y = a0 + i * step, a0 + (i + 1) * step
        quad2(P(c, x, r2, z), P(c, y, r2, z), P(c, x, r1, z), P(c, y, r1, z), col[1], col[2], col[3], al)
    end
end

local function disc(c, rad, z, col, al, a0, a1, segs)
    a0, a1, segs = a0 or 0.0, a1 or TAU, segs or SEG
    local step = (a1 - a0) / segs
    local ctr = vector3(c.x, c.y, z)
    for i = 0, segs - 1 do
        tri2(ctr, P(c, a0 + i * step, rad, z), P(c, a0 + (i + 1) * step, rad, z), col[1], col[2], col[3], al)
    end
end

local DARK, RIM, PIT, HATCH = { 22, 25, 33 }, { 40, 45, 56 }, { 3, 4, 7 }, { 30, 34, 44 }

local function drawPlatform(st, now, hatch)
    local c, R = st.capsule, Capsule.Radius(st)
    local col = { HexToRgb(st.color) }
    local z = Capsule.Top(st) + 0.02
    local wo = World[st.id]
    if wo and wo.hasProp then
        local pulse = 0.6 + 0.4 * math.sin(now / 450.0)
        local f, rgt = Forward(c.w), Right(c.w)
        ring(c, R * 0.97, R * 1.02, z, col, math.floor(140 + 110 * pulse))        -- light strip on the prop edge
        ring(c, R * 1.02, R * 1.06, z - 0.01, col, math.floor(50 * pulse))       -- soft outer glow
        if hatch > 0.01 then                                                      -- iris opening from the centre
            local hr = R * 0.78 * hatch
            disc(c, hr, z + 0.004, PIT, 255)
            ring(c, hr, hr + 0.06, z + 0.006, col, 230)
        end
        local tip = vector3(c.x, c.y, z + 0.008) + f * (R * 0.9)
        tri2(tip, tip - f * 0.35 + rgt * 0.25, tip - f * 0.35 - rgt * 0.25, col[1], col[2], col[3], math.floor(120 + 100 * pulse))
        return
    end
    local pulse = 0.6 + 0.4 * math.sin(now / 450.0)
    local f = Forward(c.w)
    local rgt = Right(c.w)
    local ar = math.atan(rgt.y, rgt.x)
    local HR = R * 0.80

    ring(c, HR, R, z, RIM, 255)                                    -- metal rim
    ring(c, R * 0.93, R * 0.975, z + 0.004, col, math.floor(140 + 110 * pulse)) -- light strip
    ring(c, HR - 0.02, HR + 0.03, z + 0.004, col, 120)             -- inner glow edge
    disc(c, HR, z - 0.002, PIT, 255)                               -- pit (seen when hatch opens)

    -- hatch doors slide apart along the right vector
    local off = hatch * HR * 0.95
    if hatch < 0.999 then
        for s = -1, 1, 2 do
            local hc = vector3(c.x + rgt.x * s * off, c.y + rgt.y * s * off, z + 0.003)
            local a0 = s == 1 and ar - math.pi / 2 or ar + math.pi / 2
            disc(hc, HR, hc.z, HATCH, 255, a0, a0 + math.pi, SEG / 2)
            -- seam light on the door edge
            local e1 = hc + f * HR
            local e2 = hc - f * HR
            local n = rgt * (-s * 0.035)
            quad2(e1 + vector3(0, 0, 0.002), e2 + vector3(0, 0, 0.002), e1 + n + vector3(0, 0, 0.002), e2 + n + vector3(0, 0, 0.002), col[1], col[2], col[3], math.floor(110 + 120 * pulse))
            -- inner decorative arc
            ring(hc, HR * 0.52, HR * 0.55, hc.z + 0.002, col, 70, a0, a0 + math.pi, SEG / 2)
        end
    end
    -- forward arrow (direction the car leaves)
    local tip = vector3(c.x, c.y, z + 0.006) + f * (R * 0.9)
    tri2(tip, tip - f * 0.35 + rgt * 0.25, tip - f * 0.35 - rgt * 0.25, col[1], col[2], col[3], math.floor(120 + 100 * pulse))
end

local function drawCapsule(st, walls, door, now)
    local c, R, H = st.capsule, Capsule.Radius(st) * 0.86, cfg.Height * walls
    if H < 0.03 then return end
    local col = { HexToRgb(st.color) }
    local z0 = Capsule.Top(st) + 0.02
    local z1 = z0 + H
    local f = Forward(c.w)
    local af = math.atan(f.y, f.x)
    local gap = door * math.rad(105.0)
    local step = TAU / SEG
    for i = 0, SEG - 1 do
        local a, b = i * step, (i + 1) * step
        local mid = (a + b) / 2
        local diff = math.abs(((mid - af + math.pi) % TAU) - math.pi)
        if diff >= gap then
            local ta, tb = P(c, a, R, z1), P(c, b, R, z1)
            local ba, bb = P(c, a, R, z0), P(c, b, R, z0)
            quad2(ta, tb, ba, bb, col[1], col[2], col[3], 38)                    -- glass
            local tba, tbb = P(c, a, R, z1 - 0.07), P(c, b, R, z1 - 0.07)
            quad2(ta, tb, tba, tbb, col[1], col[2], col[3], 210)                 -- top band
            local bba, bbb = P(c, a, R, z0 + 0.06), P(c, b, R, z0 + 0.06)
            quad2(bba, bbb, ba, bb, col[1], col[2], col[3], 160)                 -- bottom band
            if i % 4 == 0 then
                DrawLine(ba.x, ba.y, ba.z, ta.x, ta.y, ta.z, 230, 240, 255, 170) -- strut
            end
        end
    end
    -- door edges
    if gap > 0.01 then
        for s = -1, 1, 2 do
            local e = P(c, af + s * gap, R, z0)
            DrawLine(e.x, e.y, e.z, e.x, e.y, z1, 255, 255, 255, 230)
        end
    end
    -- roof
    disc(c, R, z1, col, 28)
    ring(c, R * 0.55, R * 0.6, z1 + 0.002, col, 120)
end

local function fireOnce(a, key, p, at, fn)
    if p >= at and not a.fired[key] then a.fired[key] = true fn() end
end

CreateThread(function()
    while true do
        local sleep = 1000
        local pc = GetEntityCoords(PlayerPedId())
        local now = GetGameTimer()
        for _, st in ipairs(Rental.Stations) do
            if st.enabled and st.capsule and #(pc - V3(st.capsule)) < 70.0 then
                sleep = 0
                local c = st.capsule
                local r, g, b = HexToRgb(st.color)
                local a = Anims[st.id]
                local hatch, walls, door = 0.0, 0.0, 0.0
                local wo = World[st.id]
                local isModel = wo and wo.model
                if a then
                    local p = Clamp01((now - a.start) / a.dur)
                    hatch, walls, door = timeline(a.kind, p)
                    if isModel then
                        local fr = frameAt(a.kind, now - a.start)
                        if a.kind == 'rise' or a.kind == 'sink' then
                            fireOnce(a, 'snd', fr, F.riseStart, function() PlaySoundAt(cfg.Sounds.rise, c) end)
                            fireOnce(a, 'door', fr, 180, function() PlaySoundAt(cfg.Sounds.door, c) end)
                        end
                        if a.kind == 'sink' or a.kind == 'close' then
                            fireOnce(a, 'low', fr, F.lowerStart, function() PlaySoundAt(cfg.Sounds.sink, c) end)
                        end
                    elseif a.kind == 'rise' then
                        fireOnce(a, 'snd', p, 0.0, function() PlaySoundAt(cfg.Sounds.rise, c) smoke(c) end)
                        fireOnce(a, 'door', p, 0.76, function() PlaySoundAt(cfg.Sounds.door, c) end)
                    elseif a.kind == 'sink' then
                        fireOnce(a, 'snd', p, 0.18, function() PlaySoundAt(cfg.Sounds.sink, c) smoke(c) end)
                        fireOnce(a, 'door', p, 0.86, function() PlaySoundAt(cfg.Sounds.door, c) end)
                    end
                    if p >= 1.0 then
                        Anims[st.id] = nil
                        if a.kind == 'rise' and isModel then wo.openSince = now end
                    end
                end
                if isModel then
                    -- real model: scrub the capsule_cycle anim, no drawn capsule
                    local fr = 0
                    local cur = Anims[st.id]
                    if cur then
                        fr = frameAt(cur.kind, now - cur.start)
                    elseif wo.openSince then
                        fr = F.handover
                        -- hold open until the bay is clear of vehicles + players (optional force close after CloseDelay)
                        local force = (mcfg.CloseDelay or 0) > 0 and now - wo.openSince > mcfg.CloseDelay
                        if (now - wo.openSince > 2500 and bayClear(wo)) or force then
                            wo.openSince = nil
                            Anims[st.id] = { kind = 'close', start = now, dur = modelDur('close'), fired = {} }
                        end
                    end
                    setMechFrame(wo, DebugFrame or fr)
                    if DebugScreen then Capsule.DrawScreenOutline(st) end
                else
                    if wo and wo.plat and wo.matrix and DoesEntityExist(wo.plat) then Capsule.ApplyMatrix(wo.plat, wo.matrix) end
                    if cfg.DrawPlatform ~= false then drawPlatform(st, now, hatch) end
                    drawCapsule(st, walls, door, now)
                end
                DrawLightWithRange(c.x, c.y, Capsule.Top(st) + 0.8, r, g, b, Capsule.Radius(st) + 2.0, a and 2.5 or 0.8)
            end
        end
        Wait(sleep)
    end
end)

-- ================= delivery (renter's client moves the vehicle) =================
function Capsule.Deliver(st, res)
    local c = st.capsule
    local hash = LoadModel(res.model)
    if not hash then return false end
    local depth = cfg.Depth
    local veh = CreateVehicle(hash, c.x, c.y, c.z - depth, c.w, true, false)
    local t = GetGameTimer() + 5000
    while not DoesEntityExist(veh) and GetGameTimer() < t do Wait(10) end
    SetModelAsNoLongerNeeded(hash)
    if not DoesEntityExist(veh) then return false end

    SetVehicleNumberPlateText(veh, res.plate)
    SetEntityAsMissionEntity(veh, true, true)
    SetVehicleHasBeenOwnedByPlayer(veh, true)
    SetVehicleDirtLevel(veh, 0.0)
    SetVehicleDoorsLocked(veh, 2)
    FreezeEntityPosition(veh, true)
    SetEntityCollision(veh, false, false)
    SetEntityInvincible(veh, true)
    local netId = NetworkGetNetworkIdFromEntity(veh)
    SetNetworkIdCanMigrate(netId, true)

    local top = Capsule.Top(st)
    local start = GetGameTimer()
    local w = World[st.id]
    if w and w.model then
        -- real capsule: vehicle rides the platform curve up to the handover frame
        while true do
            local fr = frameAt('rise', GetGameTimer() - start)
            local pos = vehicleOnPlatform(w, veh, fr)
            SetEntityCoordsNoOffset(veh, pos.x, pos.y, pos.z, false, false, false)
            SetEntityHeading(veh, w.h)
            if fr >= F.handover then break end
            Wait(0)
        end
        -- platform proxy is solid in the hold; release the vehicle on it
        setMechFrame(w, F.handover)
        local pos = vehicleOnPlatform(w, veh, F.handover)
        SetEntityCoordsNoOffset(veh, pos.x, pos.y, pos.z + 0.02, false, false, false)
        SetEntityHeading(veh, w.h)
        SetEntityCollision(veh, true, true)
        FreezeEntityPosition(veh, false)
        SetEntityInvincible(veh, false)
    else
        local dur = cfg.RiseTime
        while true do
            local p = Clamp01((GetGameTimer() - start) / dur)
            local m = Clamp01((p - 0.30) / 0.45)  -- vehicle moves between 30% and 75%
            local z = Lerp(c.z - depth, top, Ease(m))
            local h = c.w + (cfg.SpinVehicle and (1.0 - Ease(m)) * 360.0 or 0.0)
            SetEntityCoordsNoOffset(veh, c.x, c.y, z, false, false, false)
            SetEntityHeading(veh, h % 360.0)
            if p >= 0.75 then break end
            Wait(0)
        end
        SetEntityCoordsNoOffset(veh, c.x, c.y, top + 0.3, false, false, false)
        SetEntityHeading(veh, c.w)
        SetEntityCollision(veh, true, true)
        FreezeEntityPosition(veh, false)
        SetEntityInvincible(veh, false)
        SetVehicleOnGroundProperly(veh)
    end
    SetVehicleDoorsLocked(veh, 1)
    SetVehicleEngineOn(veh, false, true, true)
    pcall(Config.SetFuel, veh, 100.0)
    pcall(Config.GiveKeys, veh, res.plate)
    TriggerServerEvent('vision-rental:server:delivered', res.plate, netId)
    return true
end

-- ================= return (sink) =================
function Capsule.Sink(st, res)
    local c = st.capsule
    if not NetworkDoesNetworkIdExist(res.netId) then
        TriggerServerEvent('vision-rental:server:sunk', res.plate)
        return
    end
    local veh = NetToVeh(res.netId)
    local t = GetGameTimer() + 2000
    while not NetworkHasControlOfEntity(veh) and GetGameTimer() < t do
        NetworkRequestControlOfEntity(veh)
        Wait(50)
    end
    SetVehicleDoorsLocked(veh, 2)
    SetVehicleEngineOn(veh, false, true, true)
    FreezeEntityPosition(veh, true)
    SetEntityCollision(veh, false, false)

    local from = GetEntityCoords(veh)
    local fromH = GetEntityHeading(veh)
    local start = GetGameTimer()
    local dur = cfg.SinkTime
    local depth = cfg.Depth
    local w = World[st.id]
    if w and w.model then
        -- real capsule: fade the car out, capsule rises (walls closed), car appears on the
        -- platform as the walls retract, then reseals and lowers with the car on it
        while true do
            local fr = frameAt('sink', GetGameTimer() - start)
            if fr < F.riseStart then
                SetEntityAlpha(veh, math.floor(255 * (1.0 - fr / F.riseStart)), false)
            else
                if fr < 180 then
                    SetEntityAlpha(veh, 0, false)
                else
                    ResetEntityAlpha(veh)
                end
                local pos = vehicleOnPlatform(w, veh, fr)
                SetEntityCoordsNoOffset(veh, pos.x, pos.y, pos.z, false, false, false)
                SetEntityHeading(veh, w.h)
            end
            if fr >= F.flush - 5 then break end
            Wait(0)
        end
        SetEntityVisible(veh, false, false)
        TriggerServerEvent('vision-rental:server:sunk', res.plate)
        return
    end
    while true do
        local p = Clamp01((GetGameTimer() - start) / dur)
        local align = Ease(Clamp01(p / 0.25))
        local m = Ease(Clamp01((p - 0.25) / 0.55))
        local x = Lerp(from.x, c.x, align)
        local y = Lerp(from.y, c.y, align)
        local z = Lerp(from.z, Capsule.Top(st) + 0.3, align) - (depth + Capsule.Top(st) - c.z) * m
        SetEntityCoordsNoOffset(veh, x, y, z, false, false, false)
        SetEntityHeading(veh, (Lerp(fromH, c.w, align) + (cfg.SpinVehicle and m * 360.0 or 0.0)) % 360.0)
        if p >= 0.80 then break end
        Wait(0)
    end
    SetEntityVisible(veh, false, false)
    TriggerServerEvent('vision-rental:server:sunk', res.plate)
end

-- ================= tuning helper =================
-- /rentalcapsule <0..600>  -> nearest capsule ko us anim frame pe rok do (0 band, 300 khula, 600 band)
-- /rentalcapsule screen    -> kiosk screen ka outline on/off (Config.Capsule.Model.Screen tune karne ke liye)
-- /rentalcapsule off       -> normal
function Capsule.DrawScreenOutline(st)
    if not st.kiosk then return end
    local g = ScreenGeometry(st)
    local function L(a, b) DrawLine(a.x, a.y, a.z, b.x, b.y, b.z, 255, 0, 80, 255) end
    L(g.tl, g.tr) L(g.tr, g.br) L(g.br, g.bl) L(g.bl, g.tl) L(g.tl, g.br)
    local n = g.center + g.normal * 0.4
    DrawLine(g.center.x, g.center.y, g.center.z, n.x, n.y, n.z, 0, 255, 120, 255)
end

RegisterCommand('rentalcapsule', function(_, args)
    local arg = args[1]
    if not arg or arg == 'off' then
        DebugFrame, DebugScreen = nil, false
        print('[vision-rental] debug off')
        return
    end
    if arg == 'screen' then
        DebugScreen = not DebugScreen
        print('[vision-rental] screen outline ' .. (DebugScreen and 'on' or 'off'))
        return
    end
    local fr = tonumber(arg)
    if not fr then print('usage: /rentalcapsule <0..600 | screen | off>') return end
    DebugFrame = math.max(0, math.min(TOTAL, fr))
    local pc, best, bd = GetEntityCoords(PlayerPedId()), nil, 1e9
    for _, st in ipairs(Rental.Stations) do
        if st.capsule and World[st.id] and World[st.id].model then
            local d = #(pc - V3(st.capsule))
            if d < bd then best, bd = st, d end
        end
    end
    if not best then print('[vision-rental] paas me koi real-model capsule nahi mila') return end
    local w = World[best.id]
    print(('[vision-rental] station %s  frame %d  playing=%s  platformTop=%.2f'):format(best.id, DebugFrame,
        tostring(IsEntityPlayingAnim(w.mech, w.dict, w.clip, 3)), platformTop(DebugFrame)))
end, false)

AddEventHandler('onResourceStop', function(r)
    if r == GetCurrentResourceName() then Capsule.ClearAll() end
end)
