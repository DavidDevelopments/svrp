-- Pure helpers: tested independently of FiveM natives.
AtmospherePanelMath = {}
local M = AtmospherePanelMath
function M.finite(n)
    return type(n) == 'number' and n == n and n > -math.huge and n < math.huge
end
function M.localPosition(p, placement)
    local a = math.rad(placement.heading)
    local dx, dy = p.x - placement.cabin.x, p.y - placement.cabin.y
    return {x = dx * math.cos(a) + dy * math.sin(a),
        y = -dx * math.sin(a) + dy * math.cos(a), z = p.z - placement.cabin.z}
end
function M.inside(p, placement)
    local q = M.localPosition(p, placement)
    return q.x > -1.2 and q.x < 1.36 and q.y > -1.16 and q.y < 1.08
        and q.z > -1.6 and q.z < 1.4
end
function M.floor(index)
    if not M.finite(index) or index % 1 ~= 0 or index < 1 or index > 22 then return nil end
    return index - 1 -- 0 = lobby, 21 = roof, never displayed as floor 21.
end
-- The interaction camera is perpendicular to the screen, without roll/easing.
-- Invert the projected screen basis, not the dimensions of the whole viewport.
function M.pointer(x, y, tl, tr, bl, width, height)
    if not M.finite(x) or not M.finite(y) then return nil end
    local ax, ay, bx, by = tr.x - tl.x, tr.y - tl.y, bl.x - tl.x, bl.y - tl.y
    local det = ax * by - ay * bx
    if math.abs(det) < 0.000001 then return nil end
    local dx, dy = x - tl.x, y - tl.y
    local u, v = (dx * by - dy * bx) / det, (ax * dy - ay * dx) / det
    if u < 0 or u > 1 or v < 0 or v > 1 then return nil end
    return math.min(width - 1, math.floor(u * width)), math.min(height - 1, math.floor(v * height))
end
