local M = AtmospherePanelMath
local resource = GetCurrentResourceName()
local model = joaat('atmosphere_dui_panel')
local width, height = 720, 1280
local txdName, textureName = 'atmosphere_elevator_runtime', 'panel'
local screenTxd, screenTexture = 'atmosphere_dui_panel', 'atmosphere_panel_screen'
local panel, dui, runtimeTxd, runtimeTexture, camera, session, trip
local generation, serial, selected = 0, 0, nil
local ready, busy, stopped, shown, mouseDown = false, false, false, false, false
local suppressUntil, retryAt = 0, 0
local pinned = {}

local function xyz(p) return vector3(p.x, p.y, p.z) end
local function notify(text, kind)
    lib.notify({title = 'Atmosphere Elevator', description = text, type = kind or 'inform'})
end
local function hidePrompt()
    if shown then lib.hideTextUI(); shown = false end
end
local elevatorInteract
local clearElevatorInteract
local bindElevatorInteract
local function message(data)
    if dui and ready then SendDuiMessage(dui, json.encode(data)) end
end
local function broadcast(data)
    message(data)
    SendNUIMessage(data)
end
local function pushState(interactive)
    if not panel then return end
    local floors = {}
    for index, stop in ipairs(AtmosphereElevatorLegacyLocations[panel.block]) do
        floors[#floors + 1] = {index = index, label = stop.label}
    end
    broadcast({type = 'state', block = panel.block:upper(), current = panel.index,
        floors = floors, session = session and session.id or 0,
        interactive = interactive == true, status = 'IDLE'})
end
local function releasePointer()
    if dui and mouseDown then
        -- Moving off-document prevents a release during close from clicking Confirm.
        SendDuiMouseMove(dui, -1, -1)
        SendDuiMouseUp(dui, 'left')
    end
    mouseDown = false
end
local function closePanel(keepStatus)
    local hadSession = session ~= nil
    session, selected = nil, nil
    releasePointer()
    if hadSession then
        SendNUIMessage({type = 'focus', open = false})
        SetNuiFocus(false, false)
        SetNuiFocusKeepInput(false)
        suppressUntil = GetGameTimer() + 250
    end
    if camera then
        RenderScriptCams(false, false, 0, true, false)
        DestroyCam(camera, false)
        camera = nil
    end
    if not keepStatus then broadcast({type = 'close'}) end
    hidePrompt()
end
local function destroyPanel(full)
    closePanel()
    if clearElevatorInteract then clearElevatorInteract() end
    if panel and DoesEntityExist(panel.entity) then DeleteEntity(panel.entity) end
    panel = nil
    if full then
        RemoveReplaceTexture(screenTxd, screenTexture)
        if dui then DestroyDui(dui); dui = nil end
        ready = false
    end
end
local function ensureDui()
    if dui and ready and IsDuiAvailable(dui) then
        AddReplaceTexture(screenTxd, screenTexture, txdName, textureName)
        return true
    end
    if dui then DestroyDui(dui); dui = nil end
    generation = generation + 1
    ready = false
    dui = CreateDui(('https://cfx-nui-%s/nui/elevator/index.html?resource=%s&generation=%d'):format(resource, resource, generation), width, height)
    if not dui or dui == 0 then dui = nil; return false end
    local deadline = GetGameTimer() + 10000
    while not stopped and dui and (not IsDuiAvailable(dui) or not ready) and GetGameTimer() < deadline do Wait(50) end
    if stopped or not dui or not ready or not IsDuiAvailable(dui) then
        if dui then DestroyDui(dui); dui = nil end
        ready = false
        return false
    end
    runtimeTxd = runtimeTxd or CreateRuntimeTxd(txdName)
    if not runtimeTexture then
        runtimeTexture = CreateRuntimeTextureFromDuiHandle(runtimeTxd, textureName, GetDuiHandle(dui))
    end
    if not runtimeTexture then return false end
    AddReplaceTexture(screenTxd, screenTexture, txdName, textureName)
    return true
end
local function stickToWall(obj, spot, heading)
    local h = math.rad(heading)
    local fx, fy = -math.sin(h), math.cos(h)
    local dirs = {{fx, fy}, {-fx, -fy}, {fy, -fx}, {-fy, fx}}
    local rays = {}
    for i = 1, #dirs do
        local d = dirs[i]
        rays[i] = StartShapeTestRay(spot.x, spot.y, spot.z, spot.x + d[1] * 1.35, spot.y + d[2] * 1.35, spot.z, 1, obj, 7)
    end
    local best, bestDist, bestNormal
    local deadline = GetGameTimer() + 500
    local pending = #rays
    while pending > 0 and GetGameTimer() < deadline do
        pending = 0
        for i = 1, #rays do
            if rays[i] then
                local state, hit, at, normal = GetShapeTestResult(rays[i])
                if state == 2 then
                    rays[i] = nil
                    if (hit == 1 or hit == true) and normal and math.abs(normal.z) < 0.35 then
                        local dist = #(vector3(at.x, at.y, spot.z) - vector3(spot.x, spot.y, spot.z))
                        if not bestDist or dist < bestDist then
                            best, bestDist, bestNormal = at, dist, normal
                        end
                    end
                else
                    pending = pending + 1
                end
            end
        end
        if pending > 0 then Wait(0) end
    end
    if not best then return false end
    local embed = 0.02
    SetEntityCoordsNoOffset(obj, best.x - bestNormal.x * embed, best.y - bestNormal.y * embed, spot.z, false, false, false)
    SetEntityHeading(obj, GetHeadingFromVector_2d(-bestNormal.x, -bestNormal.y))
    return true
end
local function closest()
    local p = GetEntityCoords(PlayerPedId())
    local best, distance = nil, 7.0
    for block, stops in pairs(AtmosphereElevatorPanels) do
        for index, placement in ipairs(stops) do
            local d = #(p - xyz(placement.cabin))
            if d < distance and math.abs(p.z - placement.cabin.z) < 1.8 then
                best, distance = {block = block, index = index, placement = placement}, d
            end
        end
    end
    return best
end
local function usable()
    if not panel or not ready or not DoesEntityExist(panel.entity) then return false end
    local ped = PlayerPedId()
    if IsEntityDead(ped) or IsPedInAnyVehicle(ped, false) or IsPauseMenuActive() then return false end
    local p = GetEntityCoords(ped)
    return M.inside(p, panel.placement) and #(p - xyz(panel.placement.panel)) < 1.85
end
RegisterNUICallback('elevatorReady', function(data, cb)
    local valid = dui ~= nil and type(data) == 'table' and data.generation == generation
    if valid then ready = true end
    cb({ok = valid})
end)
local function createPanel(here)
    if clearElevatorInteract then clearElevatorInteract() end
    if panel and DoesEntityExist(panel.entity) then DeleteEntity(panel.entity) end
    panel = nil
    if not HasModelLoaded(model) then
        RequestModel(model)
        local deadline = GetGameTimer() + 8000
        while not stopped and not HasModelLoaded(model) and GetGameTimer() < deadline do Wait(50) end
        if stopped or not HasModelLoaded(model) then return false end
    end
    local p = here.placement.panel
    local obj = CreateObjectNoOffset(model, p.x, p.y, p.z, false, false, false)
    if obj == 0 then return false end
    here.entity = obj
    panel = here
    SetEntityAsMissionEntity(obj, true, true)
    SetEntityHeading(obj, here.placement.heading)
    FreezeEntityPosition(obj, true)
    SetEntityCollision(obj, false, false)
    SetEntityInvincible(obj, true)
    SetEntityVisible(obj, true, false)
    SetEntityLodDist(obj, 80)
    local ped = PlayerPedId()
    local interior = GetInteriorFromEntity(ped)
    if interior == 0 then interior = GetInteriorAtCoords(p.x, p.y, p.z) end
    if interior ~= 0 then ForceRoomForEntity(obj, interior, GetRoomKeyFromEntity(ped)) end
    stickToWall(obj, p, here.placement.heading)
    generation = generation + 1
    if not ensureDui() then
        if panel and DoesEntityExist(panel.entity) then DeleteEntity(panel.entity) end
        panel = nil
        return false
    end
    pushState(false)
    if bindElevatorInteract then bindElevatorInteract() end
    return true
end
local function openPanel()
    if busy or session or not usable() or IsNuiFocused() then return end
    serial = serial + 1
    session = {id = serial, block = panel.block, index = panel.index, ped = PlayerPedId()}
    selected = nil
    mouseDown = false
    hidePrompt()
    local at = GetOffsetFromEntityInWorldCoords(panel.entity, 0.0, -0.02, 0.0)
    local eye = GetOffsetFromEntityInWorldCoords(panel.entity, 0.0, -1.15, 0.0)
    camera = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    SetCamCoord(camera, eye.x, eye.y, eye.z)
    PointCamAtCoord(camera, at.x, at.y, at.z)
    SetCamFov(camera, 42.0)
    SetCamNearClip(camera, 0.02)
    RenderScriptCams(true, true, 450, true, false)
    pushState(true)
    SetNuiFocus(true, true)
    SetNuiFocusKeepInput(false)
    SetCursorLocation(0.5, 0.5)
end
clearElevatorInteract = function()
    if elevatorInteract and GetResourceState('interact') == 'started' then
        exports.interact:RemoveInteraction(elevatorInteract)
    end
    elevatorInteract = nil
end
bindElevatorInteract = function()
    clearElevatorInteract()
    if not panel or not panel.entity or not DoesEntityExist(panel.entity) then return end
    if GetResourceState('interact') ~= 'started' then return end
    -- Screen faces local -Y. Sit the prompt on the panel face, same point the camera looks at.
    elevatorInteract = exports.interact:AddLocalEntityInteraction({
        entity = panel.entity,
        offset = vec3(0.0, -0.05, 0.0),
        distance = 8.0,
        interactDst = 2.2,
        options = {
            {
                label = 'Elevator',
                canInteract = function()
                    return usable() and not session and not IsNuiFocused()
                end,
                action = function()
                    openPanel()
                end,
            },
        },
    })
end
local function validSession(data)
    return not busy and session and type(data) == 'table' and data.session == session.id
        and PlayerPedId() == session.ped and usable()
end
local function projected(x, z)
    local p = GetOffsetFromEntityInWorldCoords(panel.entity, x, -0.027, z)
    local ok, sx, sy = GetScreenCoordFromWorldCoord(p.x, p.y, p.z)
    return ok and {x = sx, y = sy} or nil
end
local function dot(a, b) return a.x * b.x + a.y * b.y + a.z * b.z end
local function clamp01(n)
    if n < -0.08 or n > 1.08 then return nil end
    if n < 0 then return 0 end
    if n > 1 then return 1 end
    return n
end
local function fromRay(nx, ny)
    local entity = panel.entity
    local center = GetOffsetFromEntityInWorldCoords(entity, 0.0, -0.027, 0.0)
    local right = GetOffsetFromEntityInWorldCoords(entity, 1.0, -0.027, 0.0) - center
    local up = GetOffsetFromEntityInWorldCoords(entity, 0.0, -0.027, 1.0) - center
    local normal = center - GetOffsetFromEntityInWorldCoords(entity, 0.0, -1.027, 0.0)
    local origin, dir = GetWorldCoordFromScreenCoord(nx, ny)
    if not origin or not dir or not dir.x then return nil end
    local denom = dot(normal, dir)
    if math.abs(denom) < 0.000001 then return nil end
    local t = dot(center - origin, normal) / denom
    if not t or t < 0 then return nil end
    local hit = origin + dir * t
    local rel = hit - center
    local u, v = clamp01((dot(rel, right) / 0.25 + 1) * 0.5), clamp01((-dot(rel, up) / (4 / 9) + 1) * 0.5)
    if not u or not v then return nil end
    return math.floor(u * (width - 1)), math.floor(v * (height - 1))
end
local function fromScreen(nx, ny)
    local tl, tr, bl = projected(-0.25, 4/9), projected(0.25, 4/9), projected(-0.25, -4/9)
    if not tl or not tr or not bl then return nil end
    local ax, ay, bx, by = tr.x - tl.x, tr.y - tl.y, bl.x - tl.x, bl.y - tl.y
    local det = ax * by - ay * bx
    if math.abs(det) < 0.000001 then return nil end
    local u = clamp01(((nx - tl.x) * by - (ny - tl.y) * bx) / det)
    local v = clamp01((ax * (ny - tl.y) - ay * (nx - tl.x)) / det)
    if not u or not v then return nil end
    return math.floor(u * (width - 1)), math.floor(v * (height - 1))
end
local function duiPixel(nx, ny)
    if not panel or not panel.entity or not dui or not nx or not ny then return nil end
    local x, y = fromRay(nx, ny)
    if x then return x, y end
    return fromScreen(nx, ny)
end
RegisterNUICallback('elevatorPointer', function(data, cb)
    if not session or type(data) ~= 'table' or data.session ~= session.id or not dui then cb({ok = false}); return end
    local x, y = duiPixel(tonumber(data.x), tonumber(data.y))
    if x then SendDuiMouseMove(dui, x, y) else SendDuiMouseMove(dui, -1, -1) end
    if data.action == 'down' and x and not mouseDown then
        mouseDown = true
        SendDuiMouseDown(dui, 'left')
    elseif data.action == 'up' and mouseDown then
        mouseDown = false
        SendDuiMouseUp(dui, 'left')
    end
    cb({ok = true})
end)
RegisterNUICallback('elevatorClose', function(data, cb)
    if session and type(data) == 'table' and data.session == session.id then closePanel() end
    cb({ok = true})
end)
RegisterNUICallback('elevatorSelect', function(data, cb)
    if not validSession(data) or not M.floor(data.index) then cb({ok = false}); return end
    selected = data.index
    message({type = 'selected', index = selected})
    cb({ok = true})
end)
local doorHome = {}
local function cabinDoors()
    if not panel then return {} end
    local origin = xyz(panel.placement.cabin)
    local found = {}
    for _, obj in ipairs(GetGamePool('CObject')) do
        if obj ~= panel.entity and DoesEntityExist(obj) and #(GetEntityCoords(obj) - origin) < 2.6 then
            local name = (GetEntityArchetypeName(obj) or ''):lower()
            if name:find('door', 1, true) or name:find('lift', 1, true) then
                found[#found + 1] = obj
                if not doorHome[obj] then doorHome[obj] = GetEntityCoords(obj) end
            end
        end
    end
    return found
end
local function slideDoors(closed)
    local doors = cabinDoors()
    if #doors == 0 or not panel then return false end
    local origin = xyz(panel.placement.cabin)
    local h = math.rad(panel.placement.heading)
    local rx, ry = math.cos(h), math.sin(h)
    CreateThread(function()
        local start = GetGameTimer()
        local from = {}
        for _, obj in ipairs(doors) do from[obj] = GetEntityCoords(obj) end
        while not stopped and GetGameTimer() - start < 700 do
            local k = (GetGameTimer() - start) / 700
            for _, obj in ipairs(doors) do
                if DoesEntityExist(obj) and from[obj] and doorHome[obj] then
                    local home = doorHome[obj]
                    local rel = (home.x - origin.x) * rx + (home.y - origin.y) * ry
                    local sign = rel >= 0 and 1 or -1
                    local shut = vector3(origin.x + rx * sign * 0.08, origin.y + ry * sign * 0.08, home.z)
                    local goal = closed and shut or home
                    local a = from[obj]
                    SetEntityCoordsNoOffset(obj, a.x + (goal.x - a.x) * k, a.y + (goal.y - a.y) * k, a.z + (goal.z - a.z) * k, false, false, false)
                end
            end
            Wait(0)
        end
    end)
    return true
end
RegisterNUICallback('elevatorAction', function(data, cb)
    if not validSession(data) then cb({ok = false}); return end
    if data.action == 'close' then
        message({type = 'feedback', text = slideDoors(true) and 'Doors closing.' or 'No elevator doors found beside this panel.'})
    elseif data.action == 'open' then
        message({type = 'feedback', text = slideDoors(false) and 'Doors opening.' or 'No elevator doors found beside this panel.'})
    end
    cb({ok = true})
end)
local function pin(interior)
    if interior ~= 0 and not pinned[interior] then PinInteriorInMemory(interior); pinned[interior] = true end
end
local function unpin()
    for interior in pairs(pinned) do UnpinInterior(interior) end
    pinned = {}
end
local function requestDestination(block, index)
    if index >= 2 and index <= 21 then
        if not LoadAtmosphereFloor(block, index - 1) then
            RequestIpl(AtmosphereElevatorPanels[block][index].ipl)
        end
    else RequestIpl(AtmosphereElevatorPanels[block][index].ipl) end
end
local function waitDestination(block, index, ped, checkPed)
    local placement = AtmosphereElevatorPanels[block][index]
    local stop = AtmosphereElevatorLegacyLocations[block][index]
    local deadline = GetGameTimer() + (checkPed and 4000 or 8000)
    while not stopped and GetGameTimer() < deadline do
        RequestCollisionAtCoord(stop.x, stop.y, stop.z)
        RequestAdditionalCollisionAtCoord(stop.x, stop.y, stop.z)
        local interiorReady = true
        if placement.probe then
            local p = placement.probe
            local interior = GetInteriorAtCoords(p.x, p.y, p.z + 0.02)
            if interior ~= 0 and IsValidInterior(interior) then
                pin(interior)
                interiorReady = IsInteriorReady(interior)
            end
        end
        local collisionReady = not checkPed or HasCollisionLoadedAroundEntity(ped)
        if IsIplActive(placement.ipl) and interiorReady and collisionReady then return true end
        Wait(50)
    end
    return IsIplActive(placement.ipl)
end
local function transfer(from, index)
    local ped = from.ped
    local stop = AtmosphereElevatorLegacyLocations[from.block][index]
    trip = {ped = ped, position = GetEntityCoords(ped), heading = GetEntityHeading(ped),
        frozen = IsEntityPositionFrozen(ped), from = from, moved = false}
    local saved = trip
    AtmosphereElevatorTransition = true
    FreezeEntityPosition(ped, true)
    pin(GetInteriorFromEntity(ped))
    DoScreenFadeOut(900)
    local fadeDeadline = GetGameTimer() + 2000
    while not IsScreenFadedOut() and GetGameTimer() < fadeDeadline do Wait(0) end
    if not IsScreenFadedOut() then DoScreenFadeOut(0) end
    SetFocusPosAndVel(stop.x, stop.y, stop.z, 0.0, 0.0, 0.0)
    pcall(requestDestination, from.block, index)
    local preload = GetGameTimer() + 2000
    while not stopped and GetGameTimer() < preload do
        RequestCollisionAtCoord(stop.x, stop.y, stop.z)
        RequestAdditionalCollisionAtCoord(stop.x, stop.y, stop.z)
        Wait(0)
    end
    if stopped or not DoesEntityExist(ped) then busy = false; return end
    saved.moved = true
    SetEntityCoords(ped, stop.x, stop.y, stop.z, false, false, false, false)
    SetEntityHeading(ped, stop.heading)
    SetEntityVelocity(ped, 0.0, 0.0, 0.0)
    local settle = GetGameTimer() + 1500
    while not stopped and GetGameTimer() < settle and not HasCollisionLoadedAroundEntity(ped) do
        RequestCollisionAtCoord(stop.x, stop.y, stop.z)
        Wait(0)
    end
    pcall(function()
        if index >= 2 and index <= 21 then TriggerEvent('subham-atmosphere:applyEntitySets', from.block, index - 1) end
        FinishAtmosphereElevatorTransition(from.block, index)
    end)
    ClearFocus()
    unpin()
    if DoesEntityExist(ped) then FreezeEntityPosition(ped, from.restoreFrozen == true) end
    trip = nil
    if panel and DoesEntityExist(panel.entity) then
        local placement = AtmosphereElevatorPanels[from.block][index]
        panel.block, panel.index, panel.placement = from.block, index, placement
        local spot = placement.panel
        SetEntityCoordsNoOffset(panel.entity, spot.x, spot.y, spot.z, false, false, false)
        SetEntityHeading(panel.entity, placement.heading)
        SetEntityVisible(panel.entity, true, false)
        SetEntityLodDist(panel.entity, 80)
        stickToWall(panel.entity, spot, placement.heading)
        local interior = GetInteriorAtCoords(spot.x, spot.y, spot.z)
        if interior ~= 0 then ForceRoomForEntity(panel.entity, interior, GetRoomKeyFromEntity(ped)) end
        AddReplaceTexture(screenTxd, screenTexture, txdName, textureName)
    end
    closePanel()
    pushState(false)
    Wait(350)
    DoScreenFadeIn(900)
    busy = false
    notify(('Arrived at %s — Block %s'):format(stop.label, from.block:upper()), 'success')
end
RegisterNUICallback('elevatorConfirm', function(data, cb)
    if not validSession(data) or not M.floor(data.index) or data.index ~= selected then cb({ok = false}); return end
    if data.index == session.index then
        cb({ok = true, sameFloor = true})
        broadcast({type = 'feedback', text = 'You are already on this floor.'})
        return
    end
    local from, index = session, data.index
    busy = true
    cb({ok = true})
    message({type = 'moving'})
    SendNUIMessage({type = 'close'})
    from.restoreFrozen = IsEntityPositionFrozen(from.ped)
    session, selected = nil, nil
    releasePointer()
    SetNuiFocus(false, false)
    SetNuiFocusKeepInput(false)
    suppressUntil = GetGameTimer() + 250
    CreateThread(function()
        if camera then
            RenderScriptCams(false, true, 600, true, false)
            Wait(650)
            DestroyCam(camera, false)
            camera = nil
        end
        local ped = from.ped
        if DoesEntityExist(ped) and panel and DoesEntityExist(panel.entity) then
            local at = GetEntityCoords(panel.entity)
            TaskTurnPedToFaceCoord(ped, at.x, at.y, at.z, 400)
            Wait(450)
            local dict, clip = 'anim@apt_trans@buzzer', 'buzz_reg'
            RequestAnimDict(dict)
            local loaded = GetGameTimer() + 2000
            while not HasAnimDictLoaded(dict) and GetGameTimer() < loaded do Wait(0) end
            if HasAnimDictLoaded(dict) then
                TaskPlayAnim(ped, dict, clip, 8.0, -8.0, 1600, 0, 0.0, false, false, false)
                local untilPress = GetGameTimer() + 1600
                while GetGameTimer() < untilPress do
                    DisableControlAction(0, 30, true)
                    DisableControlAction(0, 31, true)
                    DisableControlAction(0, 21, true)
                    DisableControlAction(0, 22, true)
                    DisableControlAction(0, 24, true)
                    Wait(0)
                end
                StopAnimTask(ped, dict, clip, 1.0)
                RemoveAnimDict(dict)
            end
        end
        FreezeEntityPosition(from.ped, true)
        if not stopped then transfer(from, index) end
    end)
end)
CreateThread(function()
    while not stopped do
        if not busy and not session then
            local here = closest()
            if here and panel and DoesEntityExist(panel.entity) and (panel.block ~= here.block or panel.index ~= here.index) then
                panel.block, panel.index, panel.placement = here.block, here.index, here.placement
                local p = here.placement.panel
                SetEntityCoordsNoOffset(panel.entity, p.x, p.y, p.z, false, false, false)
                SetEntityHeading(panel.entity, here.placement.heading)
                SetEntityVisible(panel.entity, true, false)
                stickToWall(panel.entity, p, here.placement.heading)
                local interior = GetInteriorFromEntity(PlayerPedId())
                if interior ~= 0 then ForceRoomForEntity(panel.entity, interior, GetRoomKeyFromEntity(PlayerPedId())) end
                AddReplaceTexture(screenTxd, screenTexture, txdName, textureName)
                pushState(false)
            elseif panel and (not here or not DoesEntityExist(panel.entity)) then
                destroyPanel()
            end
            if here and (not panel or not DoesEntityExist(panel and panel.entity or 0)) and GetGameTimer() >= retryAt then
                if not createPanel(here) then
                    retryAt = GetGameTimer() + 1500
                    print('[Atmosphere elevator] Panel model or DUI not ready; retrying.')
                end
            end
        end
        Wait(500)
    end
end)
CreateThread(function()
    while not stopped do
        local sleep = 250
        if session then
            sleep = 0
            DisableAllControlActions(0)
            DisableAllControlActions(1)
            DisableAllControlActions(2)
            local ped = PlayerPedId()
            SetLocalPlayerInvisibleLocally(true)
            SetEntityLocallyInvisible(ped)
            if session and (not usable() or PlayerPedId() ~= session.ped) then closePanel() end
            if session and (IsDisabledControlJustPressed(0, 177) or IsDisabledControlJustPressed(0, 200)) then closePanel() end
        elseif GetGameTimer() < suppressUntil then
            sleep = 0
            DisableControlAction(0, 199, true)
            DisableControlAction(0, 200, true)
            DisableControlAction(0, 177, true)
        elseif GetResourceState('interact') ~= 'started' and usable() and not IsNuiFocused() then
            sleep = 0
            if not shown then lib.showTextUI('[E] Elevator panel', {icon = 'elevator'}); shown = true end
            if IsControlJustReleased(0, 38) then openPanel() end
        else hidePrompt() end
        Wait(sleep)
    end
end)
local function cleanup(name)
    if name ~= resource or stopped then return end
    stopped = true
    destroyPanel(true)
    if trip then
        if DoesEntityExist(trip.ped) then
            if trip.moved and AtmosphereElevatorTransition then
                SetEntityCoordsNoOffset(trip.ped, trip.position.x, trip.position.y, trip.position.z, false, false, false)
                SetEntityHeading(trip.ped, trip.heading)
            end
            FreezeEntityPosition(trip.ped, trip.frozen)
        end
        ClearFocus()
        DoScreenFadeIn(0)
    end
    unpin()
    AtmosphereElevatorTransition = false
    trip, runtimeTexture, runtimeTxd = nil, nil, nil
    busy = false
end
AddEventHandler('onClientResourceStart', function(name)
    if name ~= 'interact' then return end
    elevatorInteract = nil
    if bindElevatorInteract then bindElevatorInteract() end
end)
AddEventHandler('onResourceStop', cleanup)
AddEventHandler('onClientResourceStop', cleanup)

AddEventHandler('dui_session_guard:reset',function()
 if not (session or camera)then return end
 local ok,err=pcall(closePanel)
 if not ok then print('[DUI recovery] '..tostring(err))end
 SetNuiFocus(false,false);SetNuiFocusKeepInput(false)
 if camera then pcall(RenderScriptCams,false,false,0,true,false);pcall(DestroyCam,camera,false);camera=nil end
end)
