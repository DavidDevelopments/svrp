Tablet = { dui = nil, focused = false, station = nil, cam = nil, idleFor = nil }

local TXD, TXN = 'vision_rental_tablet', 'screen'
local RES_W, RES_H = Config.Tablet.Resolution[1], Config.Tablet.Resolution[2]
-- kiosk ke upar wala sign board (station ka naam)
local SIGN_TXD, SIGN_TXN = 'vision_rental_sign', 'sign'
local function signCfg() local m = Config.Capsule.Model return m and m.Sign and m.Sign.Enabled ~= false and m.Sign or nil end

local function ensureDui()
    if Tablet.dui then return true end
    local res = GetCurrentResourceName()
    Tablet.dui = CreateDui(('nui://%s/html/tablet.html?res=%s'):format(res, res), RES_W, RES_H)
    local t = GetGameTimer() + 5000
    while not IsDuiAvailable(Tablet.dui) and GetGameTimer() < t do Wait(50) end
    local txd = CreateRuntimeTxd(TXD)
    CreateRuntimeTextureFromDuiHandle(txd, TXN, GetDuiHandle(Tablet.dui))
    local sc = signCfg()
    if sc and not Tablet.signDui then
        local w, h = (sc.Resolution or {})[1] or 1024, (sc.Resolution or {})[2] or 256
        Tablet.signDui = CreateDui(('nui://%s/html/sign.html'):format(res), w, h)
        local t2 = GetGameTimer() + 5000
        while not IsDuiAvailable(Tablet.signDui) and GetGameTimer() < t2 do Wait(50) end
        CreateRuntimeTextureFromDuiHandle(CreateRuntimeTxd(SIGN_TXD), SIGN_TXN, GetDuiHandle(Tablet.signDui))
    end
    return true
end

-- sign board pe nearest station ka naam (AddReplaceTexture global hai, isliye ek DUI = sabse paas wala station)
-- DUI page thodi der se load hota hai aur pehla message miss ho sakta hai, isliye har 2s dobara bhejte hain
local signFor, signAt = nil, 0
local function updateSign(st)
    if not Tablet.signDui or not st then return end
    local key = ('%s|%s|%s'):format(st.id, st.name, st.color)
    local now = GetGameTimer()
    if key == signFor and now < signAt then return end
    signFor, signAt = key, now + 2000
    local sc = signCfg() or {}
    SendDuiMessage(Tablet.signDui, json.encode({ action = 'sign', data = { name = st.name, color = st.color, sub = sc.SubText } }))
end

-- kiosk screen texture -> DUI. Kiosk spawn hone ke BAAD hi lagta hai (pehle lagao to grey placeholder dikhta hai),
-- aur kiosk dobara spawn ho (stream out/in) to dobara lagana padta hai.
local replaced = {}   -- side -> { kiosk = st.kiosk ref, again = time of 2nd pass }
local function applyKioskTexture(st, force)
    local m = Config.Capsule.Model
    if not (Tablet.dui and st and st.kiosk and m and m.Enabled and m.KioskTexture) then return end
    local side = CapsuleSide(st.side)
    local r = replaced[side]
    local now = GetGameTimer()
    if force or not r or r.kiosk ~= st.kiosk or (r.again and now > r.again) then
        local dict = m.KioskTexture.dict:format(side)
        RemoveReplaceTexture(dict, m.KioskTexture.name)
        AddReplaceTexture(dict, m.KioskTexture.name, TXD, TXN)
        local sc = signCfg()
        if sc and Tablet.signDui then
            RemoveReplaceTexture(dict, sc.Texture)
            AddReplaceTexture(dict, sc.Texture, SIGN_TXD, SIGN_TXN)
        end
        -- pehli baar ke ~1.5s baad ek baar aur (drawable ki txd thodi der se ready hoti hai)
        local fresh = force or not r or r.kiosk ~= st.kiosk
        replaced[side] = { kiosk = st.kiosk, again = fresh and (now + 1500) or nil }
    end
end

local function send(action, data)
    if Tablet.dui then SendDuiMessage(Tablet.dui, json.encode({ action = action, data = data })) end
end

local function stationInfo(st)
    return { id = st.id, name = st.name, color = st.color, x = st.tablet.x, y = st.tablet.y, count = #(st.vehicles or {}) }
end

local function allStations()
    local list = {}
    for _, s in ipairs(Rental.Stations) do
        if s.enabled and s.tablet then list[#list + 1] = stationInfo(s) end
    end
    return list
end

local function idlePayload(st)
    return { station = stationInfo(st), stations = allStations(), vehicles = st.vehicles or {}, durations = Config.Durations, currency = Config.Currency, rental = Rental.Status, map = Config.Tablet.Map }
end

local function drawQuad(g, alpha)
    local tl, tr, bl, br = g.tl, g.tr, g.bl, g.br
    -- front face (both windings so it is visible regardless of culling)
    DrawSpritePoly(bl.x, bl.y, bl.z, tr.x, tr.y, tr.z, tl.x, tl.y, tl.z, 255, 255, 255, alpha, TXD, TXN, 0.0, 1.0, 1.0, 1.0, 0.0, 1.0, 0.0, 0.0, 1.0)
    DrawSpritePoly(bl.x, bl.y, bl.z, br.x, br.y, br.z, tr.x, tr.y, tr.z, 255, 255, 255, alpha, TXD, TXN, 0.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 0.0, 1.0)
    DrawSpritePoly(tl.x, tl.y, tl.z, tr.x, tr.y, tr.z, bl.x, bl.y, bl.z, 255, 255, 255, alpha, TXD, TXN, 0.0, 0.0, 1.0, 1.0, 0.0, 1.0, 0.0, 1.0, 1.0)
    DrawSpritePoly(tr.x, tr.y, tr.z, br.x, br.y, br.z, bl.x, bl.y, bl.z, 255, 255, 255, alpha, TXD, TXN, 1.0, 0.0, 1.0, 1.0, 1.0, 1.0, 0.0, 1.0, 1.0)
end

local function poly2(a, b, c, d, r, g, bl, al)
    -- quad a(tl) b(tr) c(bl) d(br), both windings
    DrawPoly(c.x, c.y, c.z, b.x, b.y, b.z, a.x, a.y, a.z, r, g, bl, al)
    DrawPoly(c.x, c.y, c.z, d.x, d.y, d.z, b.x, b.y, b.z, r, g, bl, al)
    DrawPoly(a.x, a.y, a.z, b.x, b.y, b.z, c.x, c.y, c.z, r, g, bl, al)
    DrawPoly(b.x, b.y, b.z, d.x, d.y, d.z, c.x, c.y, c.z, r, g, bl, al)
end

local function rect(g, grow, back)
    local up = g.up
    local hw, hh = g.w / 2 + grow, g.h / 2 + grow
    local c = g.center - g.normal * back
    return c - g.right * hw + up * hh, c + g.right * hw + up * hh, c - g.right * hw - up * hh, c + g.right * hw - up * hh
end

-- small dark stand from the desk top to the back of the screen (booth)
local function drawStand(st, g)
    local t = st.tablet
    local deskTop = t.z + 0.78
    local topC = g.center - g.normal * 0.03
    local botC = vector3(topC.x, topC.y, deskTop) + g.forward * 0.06
    local hw = g.right * 0.04
    poly2(topC - hw, topC + hw, botC - hw, botC + hw, 22, 26, 36, 255)
    local bw, bd = g.right * 0.12, g.forward * 0.08
    local up = vector3(0.0, 0.0, 0.005)
    poly2(botC - bw - bd + up, botC + bw - bd + up, botC - bw + bd + up, botC + bw + bd + up, 22, 26, 36, 255)
end

-- self-built kiosk: glowing accent edge + dark bezel + pole + base
local function drawFrame(st, g)
    local tcfg = Config.Tablet.Types[st.tabletType] or Config.Tablet.Types.kiosk
    if not tcfg.frame then return end
    local r, gg, b = HexToRgb(st.color)
    local pulse = 0.75 + 0.25 * math.sin(GetGameTimer() / 500.0)
    local a1, b1, c1, d1 = rect(g, 0.045, 0.02)
    poly2(a1, b1, c1, d1, r, gg, b, math.floor(200 * pulse))
    local a2, b2, c2, d2 = rect(g, 0.032, 0.012)
    poly2(a2, b2, c2, d2, 14, 17, 25, 255)
    if tcfg.pole then
        local t = st.tablet
        local p = vector3(t.x, t.y, t.z) + g.forward * 0.05
        local poleH = math.min(g.bl.z, g.br.z) - t.z + 0.02
        DrawMarker(1, p.x, p.y, t.z, 0, 0, 0, 0, 0, 0, 0.11, 0.11, poleH, 22, 26, 36, 255, false, false, 2, false, nil, nil, false)
        DrawMarker(1, p.x, p.y, t.z, 0, 0, 0, 0, 0, 0, 0.55, 0.55, 0.05, 22, 26, 36, 255, false, false, 2, false, nil, nil, false)
        DrawMarker(25, p.x, p.y, t.z + 0.06, 0, 0, 0, 0, 0, 0, 0.62, 0.62, 1.0, r, gg, b, math.floor(170 * pulse), false, false, 2, false, nil, nil, false)
    end
    if tcfg.stand then drawStand(st, g) end
    local lp = g.center + g.normal * 0.4
    DrawLightWithRange(lp.x, lp.y, lp.z, r, gg, b, 2.0, 0.5)
end

local function drawTablet(st, g)
    if st.kiosk then
        -- ninelabs kiosk: screen texture already replaced; optional overlay quad
        if Config.Capsule.Model.Screen.drawQuad then drawQuad(g, 255) end
        return
    end
    drawFrame(st, g)
    drawQuad(g, 255)
end

function Tablet.Payload(st, cash, bank, status)
    return {
        station = stationInfo(st),
        stations = allStations(),
        map = Config.Tablet.Map,
        vehicles = st.vehicles or {},
        durations = Config.Durations,
        currency = Config.Currency,
        recoverFee = Config.RecoverFee,
        balance = { cash = cash or 0, bank = bank or 0 },
        rental = status or false,
    }
end

-- ================= focus mode =================
local function exitFocus()
    if not Tablet.focused then return end
    Tablet.focused = false
    RenderScriptCams(false, true, 450, true, true)
    if Tablet.cam then DestroyCam(Tablet.cam, false) Tablet.cam = nil end
    ClearPedTasks(PlayerPedId())
    if Tablet.station then send('idle', idlePayload(Tablet.station)) end
end
Tablet.Exit = exitFocus

local function enterFocus(st)
    if Tablet.focused or not ensureDui() then return end
    applyKioskTexture(st, true)
    Tablet.focused = true
    Tablet.station = st
    HidePrompt()

    local cash, bank, status = TriggerCallback('tabletOpen', st.id)
    if status ~= nil then Rental.Status = status end
    send('open', Tablet.Payload(st, cash, bank, Rental.Status))

    local g = ScreenGeometry(st)
    local ped = PlayerPedId()
    -- kiosk: 'world' = camera kiosk screen pe, '2d' = tablet game screen ke beech me
    local flat = st.kiosk and (Config.Capsule.Model.Screen.focus or '2d') == '2d'
    local tp = TabletPoint(st)
    if flat then
        TaskTurnPedToFaceCoord(ped, tp.x, tp.y, tp.z + 1.0, 600)
    else
        TaskTurnPedToFaceCoord(ped, g.center.x, g.center.y, g.center.z, 600)
    end
    Wait(400)
    local dict = 'amb@prop_human_atm@male@idle_a'
    RequestAnimDict(dict)
    local t = GetGameTimer() + 2000
    while not HasAnimDictLoaded(dict) and GetGameTimer() < t do Wait(10) end
    if HasAnimDictLoaded(dict) then TaskPlayAnim(ped, dict, 'idle_a', 4.0, 4.0, -1, 1, 0, false, false, false) end

    if not flat then
        local fov = Config.Tablet.CamFov
        local dist = (st.kiosk and Config.Capsule.Model.Screen.camDistance) or ((g.h / 2 * 1.18) / math.tan(math.rad(fov / 2)))
        fov = math.deg(2 * math.atan((g.h / 2 * 1.12) / dist))
        local cp = g.center + g.normal * dist
        Tablet.cam = CreateCamWithParams('DEFAULT_SCRIPTED_CAMERA', cp.x, cp.y, cp.z, 0.0, 0.0, 0.0, fov, false, 0)
        PointCamAtCoord(Tablet.cam, g.center.x, g.center.y, g.center.z)
        SetCamActive(Tablet.cam, true)
        RenderScriptCams(true, true, 450, true, true)
    end

    CreateThread(function()
        local down = false
        while Tablet.focused do
            Wait(0)
            DisableAllControlActions(0)
            EnableControlAction(0, 249, true) -- push to talk
            SetMouseCursorActiveThisFrame()
            local x1, y1, x2, y2
            if flat then
                -- screen ke beech me DUI sprite (portrait), mouse seedha usi pe map hota hai
                local sh = Config.Capsule.Model.Screen.focusHeight or 0.86
                local sw = sh * (RES_W / RES_H) / GetAspectRatio(false)
                DrawRect(0.5, 0.5, 1.0, 1.0, 0, 0, 0, 120)
                DrawSprite(TXD, TXN, 0.5, 0.5, sw, sh, 0.0, 255, 255, 255, 255)
                x1, y1, x2, y2 = 0.5 - sw / 2, 0.5 - sh / 2, 0.5 + sw / 2, 0.5 + sh / 2
            else
                drawTablet(st, g)
                SetEntityLocallyInvisible(PlayerPedId())   -- player ka sar camera aur screen ke beech na aaye
                local _
                _, x1, y1 = GetScreenCoordFromWorldCoord(g.tl.x, g.tl.y, g.tl.z)
                _, x2, y2 = GetScreenCoordFromWorldCoord(g.br.x, g.br.y, g.br.z)
            end
            local cx, cy = GetDisabledControlNormal(0, 239), GetDisabledControlNormal(0, 240)
            if x2 ~= x1 and y2 ~= y1 then
                local u, v = (cx - x1) / (x2 - x1), (cy - y1) / (y2 - y1)
                if u >= 0 and u <= 1 and v >= 0 and v <= 1 then
                    SendDuiMouseMove(Tablet.dui, math.floor(u * RES_W), math.floor(v * RES_H))
                end
            end
            if IsDisabledControlJustPressed(0, 237) then SendDuiMouseDown(Tablet.dui, 'left') down = true end
            if IsDisabledControlJustReleased(0, 237) and down then SendDuiMouseUp(Tablet.dui, 'left') down = false end
            if IsDisabledControlJustPressed(0, 241) then SendDuiMouseWheel(Tablet.dui, 120, 0) end
            if IsDisabledControlJustPressed(0, 242) then SendDuiMouseWheel(Tablet.dui, -120, 0) end
            if IsDisabledControlJustReleased(0, 177) or IsDisabledControlJustReleased(0, 200) or IsDisabledControlJustReleased(0, 202) then
                exitFocus()
            end
        end
    end)
end

-- ================= DUI -> Lua =================
RegisterNUICallback('tablet:close', function(_, cb) cb({}) exitFocus() end)

RegisterNUICallback('tablet:reserve', function(data, cb)
    local st = Tablet.station
    if not st or not Tablet.focused then return cb({ ok = false, msg = 'Tablet not active' }) end
    local ok, res = TriggerCallback('reserve', st.id, data.vehicleId, (tonumber(data.duration) or 0) + 1, data.payment)
    if not ok then return cb({ ok = false, msg = res }) end
    Rental.Status = res
    cb({ ok = true, rental = res })
end)

RegisterNUICallback('tablet:recover', function(_, cb)
    local st = Tablet.station
    if not st or not Tablet.focused then return cb({ ok = false, msg = 'Tablet not active' }) end
    local ok, res = TriggerCallback('recover', st.id)
    if not ok then return cb({ ok = false, msg = res }) end
    Rental.Status = res
    cb({ ok = true, rental = res })
end)

RegisterNUICallback('tablet:waypoint', function(data, cb)
    cb({})
    local st = FindStation(tonumber(data and data.stationId) or -1) or (Rental.Status and FindStation(Rental.Status.stationId))
    if st then SetNewWaypoint(st.capsule.x, st.capsule.y) Notify('Waypoint set to ' .. st.name, 'info') end
end)

-- ================= render + interaction loop =================
CreateThread(function()
    while true do
        local sleep = 800
        if not Tablet.focused and not Creator.Open and not Creator.Placing then
            local ped = PlayerPedId()
            local pc = GetEntityCoords(ped)
            local nearest, nd
            for _, st in ipairs(Rental.Stations) do
                if st.enabled and st.tablet then
                    local d = #(pc - V3(TabletPoint(st)))
                    if d < Config.Tablet.RenderDistance and (not nd or d < nd) then nearest, nd = st, d end
                end
            end
            if nearest then
                sleep = 0
                ensureDui()
                applyKioskTexture(nearest, false)
                updateSign(nearest)
                if Tablet.idleFor ~= nearest.id then
                    Tablet.idleFor = nearest.id
                    Tablet.station = nearest
                    send('idle', idlePayload(nearest))
                end
                local g = ScreenGeometry(nearest)
                drawTablet(nearest, g)
                if nd <= Config.Tablet.UseDistance + 0.9 and not IsPedInAnyVehicle(ped, false) then
                    ShowPrompt('E', 'Use Rental Tablet')
                    Rental.TabletPrompt = true
                    if IsControlJustReleased(0, Config.InteractKey) then enterFocus(nearest) end
                elseif Rental.TabletPrompt then
                    Rental.TabletPrompt = false
                    HidePrompt()
                end
            elseif Rental.TabletPrompt then
                Rental.TabletPrompt = false
                HidePrompt()
            end
        end
        Wait(sleep)
    end
end)

function Tablet.RefreshIdle()
    if Tablet.dui and Tablet.station and not Tablet.focused then
        send('idle', idlePayload(Tablet.station))
    elseif Tablet.focused then
        send('rental', Rental.Status)
    end
end

AddEventHandler('onResourceStop', function(r)
    if r ~= GetCurrentResourceName() then return end
    if Tablet.focused then exitFocus() end
    if Tablet.dui then DestroyDui(Tablet.dui) end
    if Tablet.signDui then DestroyDui(Tablet.signDui) end
end)
