-- Karma presentation bridge. Transactions, ownership and exercise scoring remain in RTX.
local resource = GetCurrentResourceName()
local desks, pending, failed = {}, {}, {}
local display, lastInterface, ready = nil, nil, false
local boundDui, runtimeDictionary, textureBound
local width, height = 1440, 864
local drawPoly = DrawTexturedPoly or DrawSpritePoly
-- Exact prop_laptop_01a calibration from the illegal-business terminal.
local screen = {x = -0.0005, y = 0.0638, z = 0.1378, w = 0.334, h = 0.201, tilt = 15.8}
local deskModels = {
    vespucci = 'rtx_djn_vinewood_southe_gym_reception',
    davisavegym = 'rtx_djn_downtown_sc1_13_gym_reception'
}

function GymSendUI(data)
    if data.message == "GymBoosts" then GymHudBoosts(data) end
    if data.message == 'updateinterfacedata' then lastInterface = data end
    SendNUIMessage(data)
    if display and display.dui and type(data.message) == 'string' and (data.message:find('GymManagment', 1, true)
        or data.message:find('GymBuy', 1, true) or data.message == 'updateinterfacedata') then
        SendDuiMessage(display.dui, json.encode(data))
    end
end

local function loadModel(name)
    local hash = GetHashKey(name)
    if not IsModelInCdimage(hash) or not IsModelValid(hash) then return end
    RequestModel(hash)
    local deadline = GetGameTimer() + 5000
    while not HasModelLoaded(hash) and GetGameTimer() < deadline do Wait(25) end
    if HasModelLoaded(hash) then return hash end
end

local function groundProbe(x, y, z, ignore)
    local probe = StartShapeTestRay(x, y, z + 2.0, x, y, z - 1.5, 17, ignore or PlayerPedId(), 7)
    local status, hit, position, normal, entity
    local deadline = GetGameTimer() + 500
    repeat
        Wait(0)
        status, hit, position, normal, entity = GetShapeTestResult(probe)
    until status ~= 1 or GetGameTimer() > deadline
    if hit == 1 and normal.z > 0.9 then return position, entity end
end

local function deleteDesk(id)
    local desk = desks[id]
    if not desk then return end
    if DoesEntityExist(desk.entity) then DeleteEntity(desk.entity) end
    if desk.table and DoesEntityExist(desk.table) then DeleteEntity(desk.table) end
    desks[id] = nil
end

local function placeDesk(id, gym)
    local point = gym.points and gym.points.mgmt
    if not point then return end
    local origin = vec3(point.x, point.y, point.z)
    local position, heading, tableEntity
    local modelName = deskModels[id]
    if modelName then
        -- These reception entities are inside the supplied MLOs. Sample the actual collision
        -- surface near management, rather than placing a laptop at a guessed floor height.
        local desk = GetClosestObjectOfType(origin.x, origin.y, origin.z, 20.0, GetHashKey(modelName), false, false, false)
        local best
        for dx = -3.0, 3.0, 0.5 do
            for dy = -3.0, 3.0, 0.5 do
                local hit, entity = groundProbe(origin.x + dx, origin.y + dy, origin.z)
                if hit and hit.z > origin.z + 0.15 and hit.z < origin.z + 1.35
                    and (desk == 0 or entity == desk) then
                    local score = dx * dx + dy * dy
                    if not best or score < best then best, position = score, hit end
                end
            end
        end
        if not position then return end -- Retain the ordinary management point if the MLO is not loaded.
        local ped = gym.points.ped or gym.points.entry
        heading = ped and GetHeadingFromVector_2d(ped.x - position.x, ped.y - position.y) + 180.0 or 0.0
    else
        local tableHash = loadModel('prop_table_03')
        if not tableHash then return end
        local floor = groundProbe(origin.x, origin.y, origin.z)
        if not floor then SetModelAsNoLongerNeeded(tableHash) return end
        local minimum, maximum = GetModelDimensions(tableHash)
        tableEntity = CreateObjectNoOffset(tableHash, floor.x, floor.y, floor.z - minimum.z, false, false, false)
        SetModelAsNoLongerNeeded(tableHash)
        if tableEntity == 0 then return end
        FreezeEntityPosition(tableEntity, true)
        position = GetOffsetFromEntityInWorldCoords(tableEntity, 0.0, 0.0, maximum.z)
        heading = 0.0
    end
    local hash = loadModel('prop_laptop_01a')
    if not hash then if tableEntity then DeleteEntity(tableEntity) end return end
    local minimum = GetModelDimensions(hash)
    local entity = CreateObjectNoOffset(hash, position.x, position.y, position.z - minimum.z + 0.008, false, false, false)
    SetModelAsNoLongerNeeded(hash)
    if entity == 0 then if tableEntity then DeleteEntity(tableEntity) end return end
    SetEntityHeading(entity, heading)
    FreezeEntityPosition(entity, true)
    desks[id] = {entity = entity, table = tableEntity, coords = GetEntityCoords(entity)}
end

function GymLaptopCoords(id)
    return desks[id] and desks[id].coords
end

function GymLaptopBusy()
    return display ~= nil
end

function GymLaptopClose()
    if not display then return end
    local old = display
    display = nil
    SendNUIMessage({message = 'KarmaLaptopHost', active = false})
    if old.dui then
        SendDuiMouseUp(old.dui, 'left')
        SendDuiMessage(old.dui, json.encode({message = 'KarmaPanelsClose'}))
    end
    if old.camera then
        RenderScriptCams(false, true, 600, true, true)
        DestroyCam(old.camera, false)
    end
    if old.frozen then FreezeEntityPosition(PlayerPedId(), false) end
    SetNuiFocus(false, false)
end

local function corners(entity)
    local tilt = math.rad(screen.tilt)
    local dy = math.sin(tilt) * screen.h * 0.5
    local dz = math.cos(tilt) * screen.h * 0.5
    return GetOffsetFromEntityInWorldCoords(entity, screen.x-screen.w/2, screen.y+dy, screen.z+dz),
        GetOffsetFromEntityInWorldCoords(entity, screen.x+screen.w/2, screen.y+dy, screen.z+dz),
        GetOffsetFromEntityInWorldCoords(entity, screen.x-screen.w/2, screen.y-dy, screen.z-dz),
        GetOffsetFromEntityInWorldCoords(entity, screen.x+screen.w/2, screen.y-dy, screen.z-dz)
end

local function dot(a, b)
    return a.x*b.x + a.y*b.y + a.z*b.z
end

local function pointer(entity, x, y)
    if type(x) ~= 'number' or type(y) ~= 'number' or x ~= x or y ~= y
        or x < 0 or x > 1 or y < 0 or y > 1 then return end
    local tl, tr, bl = corners(entity)
    local right, down = tr-tl, bl-tl
    local normal = vector3(right.y*down.z-right.z*down.y,
        right.z*down.x-right.x*down.z, right.x*down.y-right.y*down.x)
    local origin, direction = GetWorldCoordFromScreenCoord(x, y)
    local denominator = dot(direction, normal)
    if math.abs(denominator) < 0.00001 then return end
    local distance = dot(tl-origin, normal) / denominator
    if distance <= 0 then return end
    local hit = origin + direction*distance - tl
    local u, v = dot(hit,right)/dot(right,right), dot(hit,down)/dot(down,down)
    if u < 0 or u > 1 or v < 0 or v > 1 then return end
    return math.floor(u*(width-1)), math.floor(v*(height-1))
end

function GymLaptopOpen(id)
    local desk = desks[id]
    if not desk or not DoesEntityExist(desk.entity) then return false end
    GymLaptopClose()
    display = {entity = desk.entity, gymid = id, opened = GetGameTimer()}
    local active = display
    -- Reuse the bound browser, as the business terminal does. Rebinding a recreated
    -- browser to the same runtime texture can leave an old frozen screen on reopen.
    if not boundDui then
        ready = false
        boundDui = CreateDui(('https://cfx-nui-%s/html/ui.html?laptop=1'):format(resource), width, height)
    end
    active.dui = boundDui
    local deadline = GetGameTimer() + 7000
    while display == active and (not IsDuiAvailable(active.dui) or not ready) and GetGameTimer() < deadline do Wait(25) end
    if display ~= active then return false end
    if not ready then
        GymLaptopClose()
        DestroyDui(boundDui)
        boundDui, textureBound = nil, false
        return false
    end
    if not textureBound then
        runtimeDictionary = runtimeDictionary or CreateRuntimeTxd('karma_gym_laptop')
        CreateRuntimeTextureFromDuiHandle(runtimeDictionary, 'screen', GetDuiHandle(active.dui))
        textureBound = true
    end
    active.texture = 'karma_gym_laptop'
    if lastInterface then SendDuiMessage(active.dui, json.encode(lastInterface)) end
    active.camera = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    local target = GetOffsetFromEntityInWorldCoords(desk.entity, screen.x, screen.y, screen.z)
    local camera = GetOffsetFromEntityInWorldCoords(desk.entity, screen.x, screen.y-0.47, screen.z+0.145)
    SetCamCoord(active.camera, camera.x, camera.y, camera.z)
    PointCamAtCoord(active.camera, target.x, target.y, target.z)
    SetCamFov(active.camera, 38.0)
    SetCamNearClip(active.camera, 0.01)
    RenderScriptCams(true, true, 850, true, true)
    active.frozen = not IsEntityPositionFrozen(PlayerPedId())
    if active.frozen then FreezeEntityPosition(PlayerPedId(), true) end
    SendNUIMessage({message = 'KarmaLaptopHost', active = true})
    SetNuiFocus(true, true)
    SetNuiFocusKeepInput(false)
    SetCursorLocation(0.5, 0.5)
    return true
end

RegisterNUICallback('karma_laptop_ready', function(_, cb) ready = true cb({}) end)
RegisterNUICallback('karma_laptop_mouse', function(data, cb)
    local d = display
    if d and d.dui and DoesEntityExist(d.entity) then
        local x, y = pointer(d.entity, data.x, data.y)
        SendDuiMouseMove(d.dui, x or -1, y or -1)
        local button = data.button == 'right' and 'right' or 'left'
        if data.kind == 'down' and x then SendDuiMouseDown(d.dui, button) end
        -- Always release, including when the cursor leaves the physical screen.
        if data.kind == 'up' then SendDuiMouseUp(d.dui, button) end
        if data.kind == 'wheel' and x and type(data.delta) == 'number' and data.delta == data.delta then
            SendDuiMouseWheel(d.dui, math.floor(math.max(-200, math.min(200, -data.delta))), 0)
        end
    end
    cb({})
end)
RegisterNUICallback('karma_laptop_key', function(data, cb)
    if display and display.dui and type(data.key) == 'string' and #data.key <= 20 then
        SendDuiMessage(display.dui, json.encode({message = 'KarmaLaptopKey', key = data.key, shift = data.shift == true, ctrl = data.ctrl == true}))
    end
    cb({})
end)
RegisterNUICallback('karma_laptop_close', function(_, cb)
    if CloseGymInterfaces then CloseGymInterfaces() end
    GymLaptopClose()
    cb({})
end)

RegisterNetEvent('rtx_gym:Karma:ManagementDenied', function(id)
    if display and display.gymid == id then
        GymLaptopClose()
        exports['dr-notify']:Notify('Only the gym owner can use this laptop.', 'error', 4000)
    end
end)

CreateThread(function()
    while true do
        if display and display.texture then
            local d = display
            if not DoesEntityExist(d.entity) or IsEntityDead(PlayerPedId()) or #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(d.entity)) > 5.0
                or (GetGameTimer() - d.opened > 10000 and (not gympanel or not gympanel.open)) then
                GymLaptopClose()
            else
                local a,b,c,e = corners(d.entity)
                drawPoly(a.x,a.y,a.z,c.x,c.y,c.z,b.x,b.y,b.z,255,255,255,255,d.texture,'screen',0.0,0.0,1.0,0.0,1.0,1.0,1.0,0.0,1.0)
                drawPoly(b.x,b.y,b.z,c.x,c.y,c.z,e.x,e.y,e.z,255,255,255,255,d.texture,'screen',1.0,0.0,1.0,0.0,1.0,1.0,1.0,1.0,1.0)
                -- Match the business laptop: both windings keep the screen visible at any heading.
                drawPoly(a.x,a.y,a.z,b.x,b.y,b.z,c.x,c.y,c.z,255,255,255,255,d.texture,'screen',0.0,0.0,1.0,1.0,0.0,1.0,0.0,1.0,1.0)
                drawPoly(b.x,b.y,b.z,e.x,e.y,e.z,c.x,c.y,c.z,255,255,255,255,d.texture,'screen',1.0,0.0,1.0,1.0,1.0,1.0,0.0,1.0,1.0)

            end
            Wait(0)
        else Wait(250) end
    end
end)

CreateThread(function()
    while true do
        Wait(2000)
        local player = GetEntityCoords(PlayerPedId())
        for id, gym in pairs(gymsdata or {}) do
            local point = gym.points and gym.points.mgmt
            if point then
                local distance = #(player - vec3(point.x, point.y, point.z))
                if distance < 45.0 and not desks[id] and not pending[id] and GetGameTimer() > (failed[id] or 0) then
                    pending[id] = true
                    CreateThread(function()
                        local ok, err = pcall(placeDesk, id, gym)
                        pending[id] = nil
                        if not ok then print(('[RTX GYM] Laptop placement failed for %s: %s'):format(id, err)) end
                        if not desks[id] then failed[id] = GetGameTimer() + 30000 end
                    end)
                elseif distance > 65.0 and desks[id] and (not display or display.gymid ~= id) then deleteDesk(id) end
            end
        end
        for id in pairs(desks) do if not (gymsdata or {})[id] then deleteDesk(id) end end
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= resource then return end
    GymLaptopClose()
    for id in pairs(desks) do deleteDesk(id) end
    if boundDui then DestroyDui(boundDui) boundDui = nil end
end)

AddEventHandler('dui_session_guard:reset',function()
 if not (display)then return end
 local ok,err=pcall(GymLaptopClose)
 if not ok then print('[DUI recovery] '..tostring(err))end
 SetNuiFocus(false,false);SetNuiFocusKeepInput(false)
end)
