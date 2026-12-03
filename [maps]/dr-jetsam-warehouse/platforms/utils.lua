local config = Config.Platforms
local curves = {}

local function bezierValue(time, first, second)
    return (((1 - 3 * second + 3 * first) * time + (3 * second - 6 * first)) * time + 3 * first) * time
end
local function bezierSlope(time, first, second)
    return 3 * (1 - 3 * second + 3 * first) * time * time + 2 * (3 * second - 6 * first) * time + 3 * first
end
local function cubicBezier(x1, y1, x2, y2)
    if x1 == y1 and x2 == y2 then return function(progress) return progress end end
    local samples = {}
    for index = 0, 10 do samples[index + 1] = bezierValue(index * 0.1, x1, x2) end
    return function(progress)
        if progress == 0 or progress == 1 then return progress end
        local interval, index = 0.0, 1
        while index < #samples and progress >= samples[index] do interval, index = interval + 0.1, index + 1 end
        index = index - 1
        local estimate = interval + (progress - samples[index]) / (samples[index + 1] - samples[index]) * 0.1
        if bezierSlope(estimate, x1, x2) >= 0.01 then
            for _ = 1, 10 do
                local slope = bezierSlope(estimate, x1, x2)
                if slope == 0 then break end
                estimate = estimate - (bezierValue(estimate, x1, x2) - progress) / slope
            end
        end
        return bezierValue(estimate, y1, y2)
    end
end
local function curveFor(name)
    local key = name or "easeBoth"
    if curves[key] then return curves[key] end
    local curve
    if name == "linear" then curve = function(progress) return progress end
    elseif name == "easeIn" then curve = cubicBezier(0.42, 0, 1, 1)
    elseif name == "easeOut" then curve = cubicBezier(0, 0, 0.58, 1)
    else curve = cubicBezier(0.42, 0, 0.58, 1) end
    curves[key] = curve
    return curve
end

ElevatorAnimGen = ElevatorAnimGen or {}
function TranslateObjectCoordsCubicBezier(entity, target, duration, easing, startedAt, key)
    if not entity or not DoesEntityExist(entity) then return end
    if not duration or duration <= 0 then duration = 1 end
    local generation
    if key then ElevatorAnimGen[key] = (ElevatorAnimGen[key] or 0) + 1; generation = ElevatorAnimGen[key] end
    local origin = GetEntityCoords(entity)
    local startTime, curve = startedAt or GetNetworkTimeAccurate(), curveFor(easing)
    CreateThread(function()
        while DoesEntityExist(entity) do
            if key and ElevatorAnimGen[key] ~= generation then break end
            local progress = math.max(0.0, math.min((GetNetworkTimeAccurate() - startTime) / duration, 1.0))
            if progress >= 1 then SetEntityCoords(entity, target.x, target.y, target.z, false, false, false, false); break end
            local eased = curve(progress)
            SetEntityCoords(entity, origin.x + (target.x - origin.x) * eased, origin.y + (target.y - origin.y) * eased,
                origin.z + (target.z - origin.z) * eased, false, false, false, false)
            Wait(0)
        end
    end)
end

function RidePathZ(path, time)
    local height = path[1].z0
    for _, segment in ipairs(path) do
        if time < segment.t0 then return height end
        if time < segment.t1 then
            return segment.z0 + (segment.z1 - segment.z0) * segment.curve((time - segment.t0) / (segment.t1 - segment.t0))
        end
        height = segment.z1
    end
    return height
end

local function angleDifference(first, second) return (first - second + 180) % 360 - 180 end
local updateInterval, correctionGain = 100, 3.0
function FollowRidePathVelocity(entity, x, y, path, key)
    if not entity or not DoesEntityExist(entity) then return end
    ElevatorAnimGen[key] = (ElevatorAnimGen[key] or 0) + 1
    local generation, rotation = ElevatorAnimGen[key], GetEntityRotation(entity, 2)
    local endTime = path[#path].t1
    FreezeEntityPosition(entity, false)
    SetEntityHasGravity(entity, false)
    SetEntityDynamic(entity, true)
    SetObjectPhysicsParams(entity, 200000.0, 0.0, 0.0, 0.0, 0.0, 0.0, 50.0, 50.0, 0.04, 0.01, 0.0)
    CreateThread(function()
        local nextUpdate = 0
        while true do
            if not DoesEntityExist(entity) or ElevatorAnimGen[key] ~= generation then return end
            local time = GetNetworkTimeAccurate()
            if time >= endTime then break end
            SetEntityAngularVelocity(entity, 0.0, 0.0, 0.0)
            local current = GetEntityRotation(entity, 2)
            local drift = math.max(math.abs(angleDifference(current.x, rotation.x)),
                math.abs(angleDifference(current.y, rotation.y)), math.abs(angleDifference(current.z, rotation.z)))
            if drift > 0.05 then SetEntityRotation(entity, rotation.x, rotation.y, rotation.z, 2, true); nextUpdate = 0 end
            if false or time >= nextUpdate then
                local height, nextHeight = RidePathZ(path, time), RidePathZ(path, time + updateInterval)
                local position = GetEntityCoords(entity)
                SetEntityVelocity(entity, correctionGain * (x - position.x), correctionGain * (y - position.y),
                    (nextHeight - height) / (updateInterval / 1000) + correctionGain * (height - position.z))
                nextUpdate = time + updateInterval
            end
            Wait(0)
        end
        if ElevatorAnimGen[key] ~= generation or not DoesEntityExist(entity) then return end
        SetEntityVelocity(entity, 0.0, 0.0, 0.0)
        FreezeEntityPosition(entity, true)
        SetEntityCoords(entity, x, y, path[#path].z1, false, false, false, false)
        SetEntityRotation(entity, rotation.x, rotation.y, rotation.z, 2, true)
    end)
end

function GetPlatformTravelMs()
    return math.max(3000, math.floor(math.abs(config.Levels.up - config.Levels.down) * config.MsPerUnit))
end
function OtherLevel(level) return level == "up" and "down" or "up" end
function BuildRidePath(state, startedAt)
    return {{t0 = startedAt, t1 = startedAt + GetPlatformTravelMs(), z0 = config.Levels[state.level],
        z1 = config.Levels[state.target], curve = curveFor(config.BezierCurve)}}
end
