if GetResourceState('z_fire') == 'missing' then return end
print("^2[MDT Bridge]^7 Detected Fire: ^5z_fire^7")

local ZFireConfig = {
    enabled = true,
    jobs = { 'fire' },
    pollSeconds = 5,
    groupRadius = 75.0,
    clearWhenOut = true,
    accentColor = '#f97316',
    sound = 'dispatch',
    blip = { sprite = 436, color = 1, scale = 1.0, length = 5 },
    titles = {
        interior = 'Structure Fire',
        grass = 'Grass Fire',
        vehicle = 'Vehicle Fire',
        prop = 'Fire Reported',
        default = 'Fire Reported',
    },
    description = '%s reported. Units requested to respond.',
}

local incidents = {}
local fireIncident = {}

local function toVec(pos)
    if type(pos) ~= 'table' and type(pos) ~= 'vector3' then return nil end
    local x, y, z = tonumber(pos.x or pos[1]), tonumber(pos.y or pos[2]), tonumber(pos.z or pos[3])
    if not x or not y then return nil end
    return vec3(x, y, z or 0.0)
end

local function readFires()
    local ok, list = pcall(function() return exports['z_fire']:getAllFires() end)
    if not ok or type(list) ~= 'table' then return nil end
    local out = {}
    for k, v in pairs(list) do
        if type(v) == 'table' then
            local data = type(v.data) == 'table' and v.data or v
            local id = v.id or data.id or k
            local ptfx = type(data.ptfxData) == 'table' and data.ptfxData or {}
            local pos = toVec(ptfx.pos or data.pos or data.coords)
            if id and pos then
                out[tostring(id)] = { pos = pos, behaviour = data.behaviourType }
            end
        end
    end
    return out
end

local function openIncident(fire)
    local title = ZFireConfig.titles[fire.behaviour or ''] or ZFireConfig.titles.default
    local callId = CreateDispatchCall({
        title = title,
        description = ZFireConfig.description:format(title),
        coords = fire.pos,
        type = 'fire',
        accentColor = ZFireConfig.accentColor,
        sound = ZFireConfig.sound,
        blip = ZFireConfig.blip,
        jobs = ZFireConfig.jobs,
    })
    local incident = { callId = callId, center = fire.pos, fires = 0 }
    incidents[#incidents + 1] = incident
    return incident
end

local function nearestIncident(pos)
    local best, bestDist
    for _, inc in ipairs(incidents) do
        local d = #(inc.center - pos)
        if d <= ZFireConfig.groupRadius and (not bestDist or d < bestDist) then
            best, bestDist = inc, d
        end
    end
    return best
end

local function tick()
    local fires = readFires()
    if not fires then return end

    for _, inc in ipairs(incidents) do inc.fires = 0 end

    for id, fire in pairs(fires) do
        local inc = fireIncident[id]
        if not inc then
            inc = nearestIncident(fire.pos) or openIncident(fire)
            fireIncident[id] = inc
        end
        inc.fires = inc.fires + 1
    end

    for id, inc in pairs(fireIncident) do
        if not fires[id] then fireIncident[id] = nil end
    end

    for i = #incidents, 1, -1 do
        local inc = incidents[i]
        if inc.fires == 0 then
            if ZFireConfig.clearWhenOut and inc.callId then
                exports[GetCurrentResourceName()]:ClearCall(inc.callId)
            end
            table.remove(incidents, i)
        end
    end
end

CreateThread(function()
    if not ZFireConfig.enabled then return end
    while true do
        Wait(math.max(1, ZFireConfig.pollSeconds) * 1000)
        if GetResourceState('z_fire') == 'started' then tick() end
    end
end)
