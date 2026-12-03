local function OpenCreator(stations)
    Creator.Open = true
    HidePrompt()
    SetNuiFocus(true, true)
    local types = {}
    for k, v in pairs(Config.Tablet.Types) do types[#types + 1] = { id = k, label = v.label } end
    table.sort(types, function(a, b) return a.id > b.id end)
    SendNUIMessage({
        action = 'openCreator',
        data = {
            stations = stations or {},
            categories = Config.Categories,
            colors = Config.LightColors,
            tabletTypes = types,
            currency = Config.Currency,
            maxTabletDistance = Config.MaxTabletDistance,
            modelMode = CapsuleModelEnabled(),     -- real capsule: kiosk capsule ke saath aata hai, tablet place nahi karna
            defaults = {
                side = CapsuleSide(nil),
                color = Config.LightColors[1], tabletType = 'kiosk', clerkPed = Config.Tablet.Types.booth.clerkPed,
                blipSprite = Config.DefaultBlip.sprite, blipColor = Config.DefaultBlip.color,
            },
        },
    })
end

RegisterNetEvent('vision-rental:client:openCreator', function(stations)
    if Tablet.focused then return end
    OpenCreator(stations)
end)

RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    Creator.Open = false
    cb({})
end)

local function validModel(model, kind)
    if type(model) ~= 'string' or model == '' then return false end
    local hash = joaat(model)
    if not IsModelInCdimage(hash) then return false end
    if kind == 'vehicle' then return IsModelAVehicle(hash) end
    return IsModelAPed(hash)
end

RegisterNUICallback('saveStation', function(data, cb)
    if data.tabletType == 'booth' and data.clerkPed and data.clerkPed ~= '' and not validModel(data.clerkPed, 'ped') then
        return cb({ ok = false, msg = 'Invalid clerk ped model' })
    end
    local ok, a, b = TriggerCallback('saveStation', data)
    if ok then cb({ ok = true, id = a, stations = b }) else cb({ ok = false, msg = a }) end
end)

RegisterNUICallback('deleteStation', function(data, cb)
    local ok, a = TriggerCallback('deleteStation', data.id)
    if ok then cb({ ok = true, stations = a }) else cb({ ok = false, msg = a }) end
end)

RegisterNUICallback('saveVehicle', function(data, cb)
    if not validModel(data.model, 'vehicle') then
        return cb({ ok = false, msg = 'Vehicle model not found in game files' })
    end
    if not data.label or data.label == '' then
        local name = GetLabelText(GetDisplayNameFromVehicleModel(joaat(data.model)))
        if name and name ~= 'NULL' then data.label = name end
    end
    local ok, a, b = TriggerCallback('saveVehicle', data)
    if ok then cb({ ok = true, id = a, stations = b }) else cb({ ok = false, msg = a }) end
end)

RegisterNUICallback('deleteVehicle', function(data, cb)
    local ok, a = TriggerCallback('deleteVehicle', data.id)
    if ok then cb({ ok = true, stations = a }) else cb({ ok = false, msg = a }) end
end)

RegisterNUICallback('nearestStation', function(_, cb)
    local pc = GetEntityCoords(PlayerPedId())
    local best, bd
    for _, st in ipairs(Rental.Stations) do
        if st.capsule then
            local d = #(pc - V3(st.capsule))
            if not bd or d < bd then best, bd = st, d end
        end
    end
    cb({ id = best and best.id or false, dist = bd })
end)

RegisterNUICallback('teleport', function(data, cb)
    cb({})
    local c = data.coords
    if type(c) ~= 'table' or not c.x then return end
    SetNuiFocus(false, false)
    Creator.Open = false
    local ped = PlayerPedId()
    DoScreenFadeOut(250)
    Wait(300)
    SetEntityCoords(ped, c.x + 0.0, c.y + 0.0, c.z + 1.0, false, false, false, false)
    SetEntityHeading(ped, (c.w or 0.0) + 0.0)
    Wait(300)
    DoScreenFadeIn(250)
end)

-- ================= placement =================
local function groundZ(x, y, z)
    local ok, gz = GetGroundZFor_3dCoord(x, y, z + 2.0, false)
    if ok then return gz end
end

-- returns z or nil, slope
local function flatCheck(c)
    local center = groundZ(c.x, c.y, c.z)
    if not center then return nil, 99 end
    local lo, hi = center, center
    local R = Config.Capsule.Radius
    for i = 0, 7 do
        local a = math.rad(i * 45.0)
        for _, rr in ipairs({ R * 0.5, R }) do
            local gz = groundZ(c.x + math.cos(a) * rr, c.y + math.sin(a) * rr, c.z)
            if not gz then return nil, 99 end
            lo, hi = math.min(lo, gz), math.max(hi, gz)
        end
    end
    return center, hi - lo
end

local function finishPlacement(kind, result)
    Creator.Placing = nil
    HidePrompt()
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'placementDone', data = { type = kind, coords = result, cancelled = result == nil } })
end

-- ================= real capsule placement (ghost preview of kiosk + capsule) =================
local function footprintCheck(c, side)
    local L = CapsuleLayout(c, side)
    local center = groundZ(c.x, c.y, c.z)
    if not center then return nil, 99 end
    local lo, hi = center, center
    local fp = CapsuleFootprint
    for ix = 0, 4 do
        for iy = 0, 3 do
            local lx = fp.minX + (fp.maxX - fp.minX) * ix / 4
            local ly = fp.minY + (fp.maxY - fp.minY) * iy / 3
            local wx, wy = L.toWorld(lx, ly)
            local gz = groundZ(wx, wy, c.z)
            if not gz then return nil, 99 end
            lo, hi = math.min(lo, gz), math.max(hi, gz)
        end
    end
    return center, hi - lo
end

local function spawnGhost(model, anim)
    local hash = LoadModel(model)
    if not hash then return nil end
    local pc = GetEntityCoords(PlayerPedId())
    local e = CreateObjectNoOffset(hash, pc.x, pc.y, pc.z - 10.0, false, false, false)
    SetModelAsNoLongerNeeded(hash)
    FreezeEntityPosition(e, true)
    SetEntityCollision(e, false, false)
    SetEntityAlpha(e, 170, false)
    if anim then
        RequestAnimDict(anim.dict)
        local t = GetGameTimer() + 3000
        while not HasAnimDictLoaded(anim.dict) and GetGameTimer() < t do Wait(10) end
        if HasAnimDictLoaded(anim.dict) then
            PlayEntityAnim(e, anim.clip, anim.dict, 1000.0, false, true, false, 0.5, 0)
            SetEntityAnimSpeed(e, anim.dict, anim.clip, 0.0)
        end
    end
    return e
end

-- Editor-style placement: character ruka rehta hai, orbit camera, capsule ko keys se move/rotate karo.
--   W/A/S/D  move (camera ke hisaab se)      SHIFT = tez, CTRL = dheere (fine)
--   Mouse    camera ghumao                    Wheel / ←→ = rotate (CTRL = 1°)
--   R        heading 90° pe seedha (snap)     PAGE UP/DOWN = height adjust
--   G        kiosk side                       F = wapas apne paas
--   E        place                            BACKSPACE = cancel
local PC = {
    W = 32, S = 33, A = 34, D = 35, SHIFT = 21, CTRL = 36, WHEEL_UP = 241, WHEEL_DOWN = 242,
    LEFT = 174, RIGHT = 175, R = 45, G = 47, F = 23, PGUP = 10, PGDN = 11, E = 38, BACK = 177,
}
local MAX_RANGE = 60.0

local function drawFootprint(L, z, col)
    local fp = CapsuleFootprint
    local pts = {}
    for _, p in ipairs({ { fp.minX, fp.minY }, { fp.maxX, fp.minY }, { fp.maxX, fp.maxY }, { fp.minX, fp.maxY } }) do
        local x, y = L.toWorld(p[1], p[2])
        pts[#pts + 1] = vector3(x, y, z + 0.05)
    end
    for i = 1, 4 do
        local a, b = pts[i], pts[i % 4 + 1]
        DrawLine(a.x, a.y, a.z, b.x, b.y, b.z, col[1], col[2], col[3], 255)
    end
end

local function modelPlacement(data)
    local m = Config.Capsule.Model
    local side = CapsuleSide(data.side)
    local ghosts = {}
    local function clearGhosts()
        for _, e in ipairs(ghosts) do if DoesEntityExist(e) then DeleteEntity(e) end end
        ghosts = {}
    end
    local function buildGhosts()
        clearGhosts()
        local k = spawnGhost(m.Kiosk:format(side))
        local mech = spawnGhost(m.Mech:format(side), { dict = m.AnimDict:format(side), clip = m.AnimClip or 'capsule_cycle' })
        if k then ghosts[#ghosts + 1] = k end
        if mech then ghosts[#ghosts + 1] = mech end
        if #ghosts == 0 then Notify('Capsule models load nahi hue - vision-rental/stream files check karo', 'error') end
    end
    buildGhosts()

    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)
    local ent = veh ~= 0 and veh or ped
    local start = GetEntityCoords(ent)
    FreezeEntityPosition(ent, true)

    -- capsule state (edit karte waqt station ka purana capsule ho to wahin se shuru)
    local hasCap = type(data.capsule) == "table" and data.capsule.x ~= nil
    local pos = hasCap and vector3(data.capsule.x + 0.0, data.capsule.y + 0.0, data.capsule.z + 0.0) or start
    local heading = ((hasCap and data.capsule.w) or GetEntityHeading(ent)) + 0.0
    local zAdj = 0.0
    local anchor = pos   -- move range iske around (F = apne paas)

    -- orbit camera
    local camYaw, camPitch, camDist = heading + 180.0, -35.0, 14.0
    local cam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    SetCamFov(cam, 55.0)
    RenderScriptCams(true, true, 400, true, true)

    local function cleanup()
        clearGhosts()
        RenderScriptCams(false, true, 400, true, true)
        DestroyCam(cam, false)
        FreezeEntityPosition(ent, false)
    end

    local slope, groundOk, nextCheck = 0.0, nil, 0
    local last = GetGameTimer()
    while Creator.Placing do
        Wait(0)
        local now = GetGameTimer()
        local dt = math.min(0.1, (now - last) / 1000.0)
        last = now
        DisableAllControlActions(0)
        EnableControlAction(0, 249, true) -- push to talk

        local fast, fine = IsDisabledControlPressed(0, PC.SHIFT), IsDisabledControlPressed(0, PC.CTRL)

        -- camera orbit (mouse)
        camYaw = camYaw - GetDisabledControlNormal(0, 1) * 6.0
        camPitch = math.max(-85.0, math.min(-8.0, camPitch - GetDisabledControlNormal(0, 2) * 4.0))

        -- move relative to camera direction
        local speed = (fast and 8.0 or fine and 0.6 or 3.0) * dt
        local yr = math.rad(camYaw)                -- camera Forward(camYaw) ki taraf dekhta hai
        local fx, fy = -math.sin(yr), math.cos(yr)
        local rx, ry = math.cos(yr), math.sin(yr)
        local mx, my = 0.0, 0.0
        if IsDisabledControlPressed(0, PC.W) then mx, my = mx + fx, my + fy end
        if IsDisabledControlPressed(0, PC.S) then mx, my = mx - fx, my - fy end
        if IsDisabledControlPressed(0, PC.D) then mx, my = mx + rx, my + ry end
        if IsDisabledControlPressed(0, PC.A) then mx, my = mx - rx, my - ry end
        if mx ~= 0.0 or my ~= 0.0 then
            local n = math.sqrt(mx * mx + my * my)
            local nx, ny = pos.x + mx / n * speed, pos.y + my / n * speed
            if #(vector2(nx, ny) - vector2(anchor.x, anchor.y)) <= MAX_RANGE then
                pos = vector3(nx, ny, pos.z)
                nextCheck = 0
            end
        end

        -- rotate
        local step = fine and 1.0 or 5.0
        if IsDisabledControlJustPressed(0, PC.WHEEL_UP) then heading = heading + step nextCheck = 0 end
        if IsDisabledControlJustPressed(0, PC.WHEEL_DOWN) then heading = heading - step nextCheck = 0 end
        if IsDisabledControlPressed(0, PC.LEFT) then heading = heading + (fine and 10.0 or 45.0) * dt nextCheck = 0 end
        if IsDisabledControlPressed(0, PC.RIGHT) then heading = heading - (fine and 10.0 or 45.0) * dt nextCheck = 0 end
        if IsDisabledControlJustPressed(0, PC.R) then heading = math.floor(heading / 90.0 + 0.5) * 90.0 nextCheck = 0 end
        heading = heading % 360.0

        -- height fine tune
        if IsDisabledControlPressed(0, PC.PGUP) then zAdj = math.min(1.0, zAdj + 0.25 * dt) end
        if IsDisabledControlPressed(0, PC.PGDN) then zAdj = math.max(-1.0, zAdj - 0.25 * dt) end

        if IsDisabledControlJustPressed(0, PC.F) then
            pos, anchor, zAdj = start, start, 0.0
            nextCheck = 0
        end

        local gz = groundZ(pos.x, pos.y, pos.z + 1.0) or pos.z
        pos = vector3(pos.x, pos.y, gz)
        local c = { x = pos.x, y = pos.y, z = gz + zAdj, w = heading }
        local L = CapsuleLayout(c, side)
        for _, e in ipairs(ghosts) do
            SetEntityCoordsNoOffset(e, L.origin.x, L.origin.y, L.origin.z, false, false, false)
            SetEntityHeading(e, L.heading)
        end

        -- camera follow
        local pr, yw = math.rad(camPitch), math.rad(camYaw)
        local cx = c.x - math.sin(yw) * math.cos(pr) * -camDist
        local cy = c.y + math.cos(yw) * math.cos(pr) * -camDist
        local cz = c.z - math.sin(pr) * camDist
        SetCamCoord(cam, cx, cy, cz)
        PointCamAtCoord(cam, c.x, c.y, c.z + 1.0)

        if now > nextCheck then
            nextCheck = now + 250
            groundOk, slope = footprintCheck(c, side)
        end
        local maxSlope = m.MaxSlope or 0.5
        local good = groundOk and slope <= maxSlope
        local col = good and { 47, 213, 184 } or { 255, 92, 122 }

        drawFootprint(L, c.z, col)
        DrawMarker(25, c.x, c.y, c.z + 0.08, 0, 0, 0, 0, 0, 0, 1.2, 1.2, 1.0, col[1], col[2], col[3], 200, false, false, 2, false, nil, nil, false)
        local f = Forward(L.heading)
        DrawMarker(2, c.x + f.x * 3.6, c.y + f.y * 3.6, c.z + 0.8, f.x, f.y, 0.0, 0.0, 90.0, 0.0, 0.6, 0.6, 0.6, 255, 255, 255, 200, false, false, 2, false, nil, nil, false)
        local k = L.kiosk
        DrawMarker(1, k.x, k.y, k.z, 0, 0, 0, 0, 0, 0, 0.6, 0.6, 0.15, 255, 255, 255, 120, false, false, 2, false, nil, nil, false)

        local status = not groundOk and 'No ground' or good and ('Ground OK %.2fm'):format(slope) or ('Not flat %.2fm'):format(slope)
        ShowPrompt('E', ('Place · WASD Move · Wheel Rotate (%.0f°) · R Straight · G Side: %s · PgUp/Dn Height %+.2f · F Reset · BACKSPACE Cancel · %s')
            :format(heading, side:upper(), zAdj, status))

        if IsDisabledControlJustReleased(0, PC.G) then
            side = side == 'left' and 'right' or 'left'
            buildGhosts()
            nextCheck = 0
        elseif IsDisabledControlJustReleased(0, PC.E) then
            local z, sl = footprintCheck(c, side)
            if not z then
                Notify('Could not find solid ground here', 'error')
            elseif sl > maxSlope then
                Notify(('Ground is not flat enough (%.2fm difference)'):format(sl), 'error')
            else
                cleanup()
                -- capsule.w = bay heading without HeadingOffset (layout adds it back)
                finishPlacement('capsule', { x = c.x, y = c.y, z = z + zAdj, w = heading, side = side })
                return
            end
        elseif IsDisabledControlJustReleased(0, PC.BACK) then
            cleanup()
            finishPlacement('capsule', nil)
            return
        end
    end
    cleanup()
end

RegisterNUICallback('startPlacement', function(data, cb)
    cb({})
    if CapsuleModelEnabled() then
        Creator.Placing = 'capsule'
        SetNuiFocus(false, false)
        SendNUIMessage({ action = 'hideCreator' })
        CreateThread(function() modelPlacement(data) end)
        return
    end
    local kind = data.type == 'tablet' and 'tablet' or 'capsule'
    local tabletType = Config.Tablet.Types[data.tabletType] and data.tabletType or 'kiosk'
    local capsuleRef = type(data.capsule) == 'table' and data.capsule.x and vector3(data.capsule.x, data.capsule.y, data.capsule.z) or nil
    local color = { HexToRgb(data.color) }
    Creator.Placing = kind
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'hideCreator' })

    CreateThread(function()
        ShowPrompt('E', kind == 'capsule' and 'Place Capsule (centre of bay)  ·  BACKSPACE Cancel' or 'Place Tablet (stand where customer stands)  ·  BACKSPACE Cancel')
        local R = Config.Capsule.Radius
        while Creator.Placing do
            Wait(0)
            DisableControlAction(0, 200, true)
            DisableControlAction(0, 177, true)
            local ped = PlayerPedId()
            local veh = GetVehiclePedIsIn(ped, false)
            local ent = veh ~= 0 and veh or ped
            local c = GetEntityCoords(ent)
            local h = GetEntityHeading(ent)

            if kind == 'capsule' then
                local gz = groundZ(c.x, c.y, c.z) or (c.z - 1.0)
                DrawMarker(25, c.x, c.y, gz + 0.05, 0, 0, 0, 0, 0, 0, R * 2, R * 2, 1.0, color[1], color[2], color[3], 200, false, false, 2, false, nil, nil, false)
                DrawMarker(1, c.x, c.y, gz, 0, 0, 0, 0, 0, 0, R * 2, R * 2, Config.Capsule.Height, color[1], color[2], color[3], 40, false, false, 2, false, nil, nil, false)
                local f = Forward(h)
                DrawMarker(2, c.x + f.x * R, c.y + f.y * R, gz + 0.6, f.x, f.y, 0.0, 0.0, 90.0, 0.0, 0.5, 0.5, 0.5, 255, 255, 255, 200, false, false, 2, false, nil, nil, false)
            else
                local f = Forward(h)
                local base = vector3(c.x, c.y, (groundZ(c.x, c.y, c.z) or (c.z - 1.0))) + f * 0.9
                local fake = { tablet = { x = base.x, y = base.y, z = base.z, w = h }, tabletType = tabletType }
                local g = ScreenGeometry(fake)
                DrawPoly(g.bl.x, g.bl.y, g.bl.z, g.tr.x, g.tr.y, g.tr.z, g.tl.x, g.tl.y, g.tl.z, color[1], color[2], color[3], 150)
                DrawPoly(g.bl.x, g.bl.y, g.bl.z, g.br.x, g.br.y, g.br.z, g.tr.x, g.tr.y, g.tr.z, color[1], color[2], color[3], 150)
                DrawPoly(g.tl.x, g.tl.y, g.tl.z, g.tr.x, g.tr.y, g.tr.z, g.bl.x, g.bl.y, g.bl.z, color[1], color[2], color[3], 150)
                DrawPoly(g.tr.x, g.tr.y, g.tr.z, g.br.x, g.br.y, g.br.z, g.bl.x, g.bl.y, g.bl.z, color[1], color[2], color[3], 150)
                DrawMarker(1, base.x, base.y, base.z, 0, 0, 0, 0, 0, 0, 0.6, 0.6, 0.2, color[1], color[2], color[3], 150, false, false, 2, false, nil, nil, false)
                if capsuleRef then
                    local d = #(base - capsuleRef)
                    local okDist = d <= Config.MaxTabletDistance and d >= R + 0.8
                    DrawLine(base.x, base.y, base.z + 0.2, capsuleRef.x, capsuleRef.y, capsuleRef.z + 0.2, okDist and 47 or 255, okDist and 213 or 92, okDist and 184 or 122, 255)
                end
            end

            if IsControlJustReleased(0, 38) then
                if kind == 'capsule' then
                    local z, slope = flatCheck(c)
                    if not z then
                        Notify('Could not find solid ground here', 'error')
                    elseif slope > Config.Capsule.MaxSlope then
                        Notify(('Ground is not flat enough (%.2fm difference)'):format(slope), 'error')
                    else
                        finishPlacement(kind, { x = c.x, y = c.y, z = z, w = h })
                    end
                else
                    if veh ~= 0 then
                        Notify('Step out of the vehicle to place the tablet', 'error')
                    else
                        local f = Forward(h)
                        local gz = groundZ(c.x, c.y, c.z) or (c.z - 1.0)
                        local base = vector3(c.x, c.y, gz) + f * 0.9
                        local d = capsuleRef and #(base - capsuleRef)
                        if d and d > Config.MaxTabletDistance then
                            Notify(('Tablet must be within %dm of the capsule'):format(math.floor(Config.MaxTabletDistance)), 'error')
                        elseif d and d < R + 0.8 then
                            Notify('Tablet must be clear of the capsule bay', 'error')
                        else
                            finishPlacement(kind, { x = base.x, y = base.y, z = gz, w = h })
                        end
                    end
                end
            elseif IsDisabledControlJustReleased(0, 177) then
                finishPlacement(kind, nil)
            end
        end
    end)
end)
