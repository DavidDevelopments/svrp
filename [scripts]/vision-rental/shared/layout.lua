-- Real capsule (ninelabs) layout math, shared by client + server.
-- capsule = bay centre {x,y,z,w}; everything else (model origin, kiosk/tablet point) is derived from it.

-- whole kiosk_* model footprint in local space (ytyp bounding box), used for the ground check
CapsuleFootprint = { minX = -3.95, maxX = 3.95, minY = -2.86, maxY = 3.79 }

function CapsuleModelEnabled()
    return Config.Capsule.Model and Config.Capsule.Model.Enabled == true
end

function CapsuleSide(side)
    if side == 'left' or side == 'right' then return side end
    return (Config.Capsule.Model and Config.Capsule.Model.Side == 'right') and 'right' or 'left'
end

function CapsuleLayout(c, side)
    local m = Config.Capsule.Model or {}
    side = CapsuleSide(side)
    local h = ((c.w or 0.0) + (m.HeadingOffset or 0.0)) % 360.0
    local r = math.rad(h)
    local fx, fy = -math.sin(r), math.cos(r)   -- local +Y (vehicle forward)
    local rx, ry = math.cos(r), math.sin(r)    -- local +X
    local off = (m.BayOffset or {})[side] or { x = 0.0, y = 0.0 }
    local oz = c.z + (m.ZOffset or 0.0)
    local ox = c.x - rx * off.x - fx * off.y
    local oy = c.y - ry * off.x - fy * off.y

    local function toWorld(lx, ly) return ox + rx * lx + fx * ly, oy + ry * lx + fy * ly end

    local s = m.Screen or {}
    local sp = s[side]
    local sx, sy
    if sp then sx, sy = sp.x, sp.y
    else sx, sy = (s.x or 2.35) * (side == 'right' and 1.0 or -1.0), s.y or 0.9 end
    local kx, ky = toWorld(sx, sy)

    return {
        side = side, heading = h,
        origin = { x = ox, y = oy, z = oz },
        right = { x = rx, y = ry }, fwd = { x = fx, y = fy },
        kiosk = { x = kx, y = ky, z = oz, w = ((h + (s.facing or 180.0)) % 360.0) },
        toWorld = toWorld,
    }
end
