Rental = {
    Stations = {},
    Status = false,     -- my rental status from the server
    Busy = false,       -- local delivering / returning in progress
}

Creator = { Open = false, Placing = nil }

-- ============ callbacks ============
local cbId, pending = 0, {}

function TriggerCallback(name, ...)
    cbId = cbId + 1
    local id = cbId
    local p = promise.new()
    pending[id] = p
    TriggerServerEvent('vision-rental:cb:' .. name, id, ...)
    SetTimeout(15000, function()
        if pending[id] then
            pending[id] = nil
            p:resolve({ false, 'Request timed out' })
        end
    end)
    return table.unpack(Citizen.Await(p))
end

RegisterNetEvent('vision-rental:cb:response', function(id, ...)
    local p = pending[id]
    if p then
        pending[id] = nil
        p:resolve({ ... })
    end
end)

-- ============ helpers ============
function LoadModel(model)
    local hash = type(model) == 'number' and model or joaat(model)
    if not IsModelInCdimage(hash) then return false end
    RequestModel(hash)
    local timeout = GetGameTimer() + 8000
    while not HasModelLoaded(hash) do
        if GetGameTimer() > timeout then return false end
        Wait(10)
    end
    return hash
end

function Notify(msg, kind)
    SendNUIMessage({ action = 'notify', data = { msg = msg, type = kind or 'info' } })
end
RegisterNetEvent('vision-rental:client:notify', function(msg, kind) Notify(msg, kind) end)

local promptState
function ShowPrompt(key, text)
    local s = key .. text
    if promptState == s then return end
    promptState = s
    SendNUIMessage({ action = 'prompt', data = { show = true, key = key, text = text } })
end

function HidePrompt()
    if not promptState then return end
    promptState = nil
    SendNUIMessage({ action = 'prompt', data = { show = false } })
end

function V3(c) return vector3(c.x, c.y, c.z) end

function Forward(heading)
    local r = math.rad(heading)
    return vector3(-math.sin(r), math.cos(r), 0.0)
end

function Right(heading)
    local r = math.rad(heading)
    return vector3(math.cos(r), math.sin(r), 0.0)
end

function HexToRgb(hex)
    hex = (hex or '#2fd5b8'):gsub('#', '')
    return tonumber(hex:sub(1, 2), 16) or 47, tonumber(hex:sub(3, 4), 16) or 213, tonumber(hex:sub(5, 6), 16) or 184
end

function Lerp(a, b, t) return a + (b - a) * t end
function Ease(t) return t < 0.5 and 2 * t * t or 1 - (-2 * t + 2) ^ 2 / 2 end
function Clamp01(t) return math.max(0.0, math.min(1.0, t)) end

function FindStation(id)
    for _, st in ipairs(Rental.Stations) do
        if st.id == id then return st end
    end
end

function PlaySoundAt(def, c)
    if not def then return end
    PlaySoundFromCoord(-1, def[1], c.x, c.y, c.z, def[2], false, 30, false)
end

-- tablet screen geometry: st.tablet = screen base point, heading = direction the customer faces
-- tablet point: ninelabs kiosk (real capsule model) ya creator se rakha hua tablet
function TabletPoint(st)
    return st.kiosk or st.tablet
end

function ScreenGeometry(st)
    local t = TabletPoint(st)
    local cfg = st.kiosk and Config.Capsule.Model.Screen or Config.Tablet.Types[st.tabletType] or Config.Tablet.Types.kiosk
    local f, r = Forward(t.w), Right(t.w)
    local tilt = math.rad(cfg.tilt or 0.0)
    -- screen "up" leans back (away from customer); normal points to the customer and slightly up
    local up = vector3(0.0, 0.0, math.cos(tilt)) + f * math.sin(tilt)
    local normal = vector3(0.0, 0.0, math.sin(tilt)) - f * math.cos(tilt)
    local w, h = cfg.size[1], cfg.size[2]
    local c = vector3(t.x, t.y, t.z + cfg.screenHeight)
    return {
        center = c, forward = f, right = r, up = up, normal = normal, w = w, h = h,
        tl = c - r * (w / 2) + up * (h / 2),
        tr = c + r * (w / 2) + up * (h / 2),
        bl = c - r * (w / 2) - up * (h / 2),
        br = c + r * (w / 2) - up * (h / 2),
        stand = vector3(t.x, t.y, t.z) - f * 0.9,
    }
end
