local elevatorConfig = Config.Elevator
if elevatorConfig.Mode ~= "moving" then return end

local statePrefix = elevatorConfig.StateBagPrefix
local maximumRequestDistance = 40.0
local movementLocks = {}

local function debugLog(message)
    if elevatorConfig.Debug then print("[JETSAM ELEVATOR] " .. message) end
end

local function floorsFor(elevatorId)
    local elevator = elevatorConfig.Elevators[elevatorId]
    if elevator.floors then return elevator.floors end
    local floors = {}
    for floor = 1, #elevatorConfig.FloorHeights do floors[floor] = floor end
    return floors
end

local function servesFloor(elevatorId, floor)
    for _, availableFloor in ipairs(floorsFor(elevatorId)) do
        if availableFloor == floor then return true end
    end
    return false
end

local function playerIsNearby(playerId, elevatorId)
    local ped = GetPlayerPed(playerId)
    if not ped or ped == 0 then return false end
    local position = GetEntityCoords(ped)
    local origin = elevatorConfig.Elevators[elevatorId].baseCoords
    return #(vector2(position.x, position.y) - vector2(origin.x, origin.y)) < maximumRequestDistance
end

CreateThread(function()
    Wait(1000)
    for elevatorId = 1, #elevatorConfig.Elevators do
        local previous = GlobalState[statePrefix .. elevatorId]
        local floor = previous and ((previous.isMoving and previous.targetFloor) or previous.currentFloor)
        if not floor or not servesFloor(elevatorId, floor) then floor = floorsFor(elevatorId)[1] end
        GlobalState[statePrefix .. elevatorId] = {currentFloor = floor, isMoving = false, doorsOpen = true}
        debugLog("elevator " .. elevatorId .. " ready at floor " .. floor)
    end
end)

RegisterNetEvent("prompt_jetsam:elevator:request", function(elevatorId, request)
    local playerId = source
    if type(elevatorId) ~= "number" or not elevatorConfig.Elevators[elevatorId] then return end
    if type(request) ~= "table" or type(request.targetFloor) ~= "number" then return end
    if not servesFloor(elevatorId, request.targetFloor) or not playerIsNearby(playerId, elevatorId) then return end
    if movementLocks[elevatorId] then return end
    local state = GlobalState[statePrefix .. elevatorId]
    if state and state.isMoving then return end
    local currentFloor = state and state.currentFloor or floorsFor(elevatorId)[1]
    if request.targetFloor == currentFloor then return end
    local distance = math.abs(elevatorConfig.FloorHeights[request.targetFloor] - elevatorConfig.FloorHeights[currentFloor])
    local duration = math.max(3000, math.floor(distance * (elevatorConfig.Elevators[elevatorId].msPerUnit or elevatorConfig.MsPerUnit)))
    movementLocks[elevatorId] = true
    debugLog(("src %d: elevator %d floor %d -> %d (%d ms)"):format(playerId, elevatorId, currentFloor, request.targetFloor, duration))
    GlobalState[statePrefix .. elevatorId] = {
        currentFloor = currentFloor, targetFloor = request.targetFloor,
        isMoving = true, doorsOpen = false, departAt = tonumber(request.departAt)
    }
    SetTimeout(duration + 1000, function()
        GlobalState[statePrefix .. elevatorId] = {currentFloor = request.targetFloor, isMoving = false, doorsOpen = true}
        movementLocks[elevatorId] = nil
    end)
end)
