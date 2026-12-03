local platformConfig = Config.Platforms
local statePrefix = platformConfig.StateBagPrefix
local maximumRequestDistance = 30.0
local movementDuration = math.max(3000, math.floor(math.abs(platformConfig.Levels.up - platformConfig.Levels.down) * platformConfig.MsPerUnit))
local movementLocks = {}

local function debugLog(message)
    if platformConfig.Debug then print("[JETSAM WH PLATFORM] " .. message) end
end

local function playerIsNearby(playerId, bayId)
    local ped = GetPlayerPed(playerId)
    if not ped or ped == 0 then return false end
    local position = GetEntityCoords(ped)
    return #(vector2(position.x, position.y) - platformConfig.Bays[bayId].coords) < maximumRequestDistance
end

CreateThread(function()
    Wait(1000)
    for bayId, bay in ipairs(platformConfig.Bays) do
        local previous = GlobalState[statePrefix .. bayId]
        local level = previous and ((previous.isMoving and previous.target) or previous.level)
        if level ~= "up" and level ~= "down" then level = bay.start or "down" end
        GlobalState[statePrefix .. bayId] = {level = level, isMoving = false}
        debugLog(("bay %d ready (%s)"):format(bayId, level))
    end
end)

RegisterNetEvent("prompt_jetsam_warehouse:platform:request", function(bayId, request)
    local playerId = source
    local function reject(reason)
        debugLog(("src %s: bay %s request rejected: %s"):format(playerId, tostring(bayId), reason))
    end
    if type(bayId) ~= "number" or not platformConfig.Bays[bayId] then return reject("unknown bay") end
    if type(request) ~= "table" or (request.target ~= "up" and request.target ~= "down") then return reject("bad target") end
    if not playerIsNearby(playerId, bayId) then
        local ped = GetPlayerPed(playerId)
        if not ped or ped == 0 then return reject("player ped unavailable") end
        local position = GetEntityCoords(ped)
        return reject(("player not near bay (server sees %.1f, %.1f, %.1f)"):format(position.x, position.y, position.z))
    end
    if movementLocks[bayId] then return reject("already moving (lock)") end
    local state = GlobalState[statePrefix .. bayId]
    if not state then return reject("no state yet") end
    if state.isMoving then return reject("already moving") end
    if state.level == request.target then return reject("already " .. state.level) end
    movementLocks[bayId] = true
    debugLog(("src %d: bay %d %s -> %s (%d ms)"):format(playerId, bayId, state.level, request.target, movementDuration))
    GlobalState[statePrefix .. bayId] = {
        level = state.level, target = request.target, isMoving = true, departAt = tonumber(request.departAt)
    }
    SetTimeout(movementDuration + 1000, function()
        GlobalState[statePrefix .. bayId] = {level = request.target, isMoving = false}
        movementLocks[bayId] = nil
    end)
end)
