local function ready()
    return GetResourceState('ox_doorlock') == 'started'
end

local cache, cachedAt = nil, 0

local function allDoors()
    if cache and GetGameTimer() - cachedAt < 60000 then return cache end
    local ok, doors = pcall(function() return exports.ox_doorlock:getAllDoors() end)
    cache, cachedAt = ok and doors or {}, GetGameTimer()
    return cache
end

function DoorlockNearest(coords, range)
    if not ready() then return nil end
    local best, bestD
    for _, door in ipairs(allDoors()) do
        local c = door.coords
        if c then
            local d = #(vector3(c.x, c.y, c.z) - coords)
            if d <= range and (not bestD or d < bestD) then best, bestD = door, d end
        end
    end
    if not best then return nil end
    local ok, live = pcall(function() return exports.ox_doorlock:getDoor(best.id) end)
    local door = ok and live or best
    return { id = door.id, locked = door.state == 1, coords = vector3(best.coords.x, best.coords.y, best.coords.z) }
end

function DoorlockIsLocked(id)
    if not ready() then return false end
    local ok, door = pcall(function() return exports.ox_doorlock:getDoor(id) end)
    return ok and door and door.state == 1 or false
end

function DoorlockSet(id, locked)
    if not ready() then return false end
    return pcall(function() exports.ox_doorlock:setDoorState(id, locked and 1 or 0) end)
end
