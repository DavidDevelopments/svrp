-- Pure shared state machine. Coordinates are ordinary tables for easy testing.
LiftEngine = {}
local E = LiftEngine
function E.distance(a, b)
    return math.sqrt((a.x-b.x)^2 + (a.y-b.y)^2 + (a.z-b.z)^2)
end
function E.smooth(t)
    t = math.max(0, math.min(1, t))
    return t*t*(3-2*t)
end
function E.progress(s, now)
    return math.max(0, math.min(1, (now-s.started)/math.max(1, s.duration)))
end
function E.position(c, s, now)
    local a = c.floors[s.floor].position
    if s.phase ~= 'moving' then return {x=a.x, y=a.y, z=a.z} end
    local b = c.floors[s.destination].position
    local t = E.smooth(E.progress(s, now))
    return {x=a.x+(b.x-a.x)*t, y=a.y+(b.y-a.y)*t, z=a.z+(b.z-a.z)*t}
end
function E.door(s, now)
    if s.phase == 'open' then return 1 end
    if s.phase == 'opening' then return E.smooth(E.progress(s, now)) end
    if s.phase == 'closing' then return 1-E.smooth(E.progress(s, now)) end
    return 0
end
function E.inside(p, origin, box, heading, margin)
    local r = math.rad(heading)
    local dx, dy = p.x-origin.x, p.y-origin.y
    local x, y, z = dx*math.cos(r)+dy*math.sin(r), -dx*math.sin(r)+dy*math.cos(r), p.z-origin.z
    margin = margin or 0
    return x>=box.min.x-margin and x<=box.max.x+margin
        and y>=box.min.y-margin and y<=box.max.y+margin
        and z>=box.min.z-margin and z<=box.max.z+margin
end
function E.new(c, now)
    return {floor=c.home, destination=nil, phase='idle', started=now, duration=0, queue={}, revision=1}
end
local function phase(s, name, now, duration)
    s.phase, s.started, s.duration = name, now, duration
    s.revision = s.revision+1
end
function E.request(c, s, floor, now)
    if not c.floors[floor] then return false end
    if floor == s.floor and (s.phase == 'open' or s.phase == 'opening') then return true end
    if floor == s.floor and s.phase == 'idle' then
        phase(s, 'opening', now, c.doorMs)
        return true
    end
    if floor == s.destination then return true end
    for _, queued in ipairs(s.queue) do if queued == floor then return true end end
    if #s.queue >= #c.floors then return false end
    s.queue[#s.queue+1] = floor
    s.revision = s.revision+1
    return true
end
function E.tick(c, s, now, blocked)
    local old = s.revision
    if s.phase == 'idle' and #s.queue>0 then
        s.destination = table.remove(s.queue, 1)
        if s.destination == s.floor then
            s.destination = nil
            phase(s, 'opening', now, c.doorMs)
        else
            -- Cabin starts closed. Still allow a boarding/clearance interval.
            phase(s, 'closed', now, c.settleMs)
        end
    elseif s.phase == 'opening' and now-s.started>=s.duration then
        phase(s, 'open', now, c.dwellMs)
    elseif s.phase == 'open' and now-s.started>=s.duration and not blocked then
        phase(s, 'closing', now, c.doorMs)
    elseif s.phase == 'closing' then
        if blocked then
            -- Reverse without jumping the door position.
            local elapsed = math.min(s.duration, now-s.started)
            phase(s, 'opening', now-(c.doorMs-elapsed), c.doorMs)
        elseif now-s.started>=s.duration then
            phase(s, 'closed', now, c.settleMs)
        end
    elseif s.phase == 'closed' and now-s.started>=s.duration then
        if not s.destination and #s.queue>0 then s.destination=table.remove(s.queue,1) end
        if not s.destination then
            phase(s, 'idle', now, 0)
        elseif s.destination == s.floor then
            s.destination=nil
            phase(s, 'opening', now, c.doorMs)
        else
            local distance=E.distance(c.floors[s.floor].position,c.floors[s.destination].position)
            -- Smoothstep peak speed = 1.5 * distance / duration.
            phase(s, 'moving', now, math.max(c.minTravelMs, 1500*distance/c.speed))
        end
    elseif s.phase == 'moving' and now-s.started>=s.duration then
        s.floor, s.destination = s.destination, nil
        phase(s, 'opening', now, c.doorMs)
    end
    return old ~= s.revision
end
function E.validate(c)
    local function number(n) return type(n)=='number' and n==n and math.abs(n)<math.huge end
    local function point(p)
        assert(type(p)=='table' and number(p.x) and number(p.y) and number(p.z), 'invalid coordinate')
    end
    local function box(b)
        assert(type(b)=='table', 'missing bounds')
        point(b.min); point(b.max)
        assert(b.min.x<b.max.x and b.min.y<b.max.y and b.min.z<b.max.z, 'invalid bounds')
    end
    assert(c.verified == true, 'verify cabin, doors and clear vertical shaft first')
    assert(number(c.heading) and number(c.bucket) and c.bucket>=0 and c.bucket%1==0, 'invalid heading/routing bucket')
    assert(type(c.floors)=='table' and #c.floors>=2, 'at least two stops required')
    assert(c.floors[c.home], 'invalid home floor')
    assert(c.speed>0 and c.doorMs>=500 and c.dwellMs>=1500 and c.settleMs>=250 and c.minTravelMs>=1000, 'invalid timings')
    assert(c.cabin and c.cabin.model and c.cabin.search, 'missing cabin binding')
    assert(c.bounds and c.threshold and c.panelOffset, 'missing cabin/doorway bounds or panel')
    box(c.bounds); box(c.threshold); point(c.panelOffset)
    assert(#c.cabinDoors>0, 'missing cabin doors')
    local first=c.floors[1].position
    local seen={}
    for _, f in ipairs(c.floors) do
        assert(f.position and f.call and f.landingDoors and #f.landingDoors>0, 'incomplete stop')
        point(f.position); point(f.call)
        assert(math.abs(f.position.x-first.x)<25.0 and math.abs(f.position.y-first.y)<25.0, 'stops are not in the same elevator')
        assert(not seen[f.position.z], 'duplicate stop height')
        seen[f.position.z]=true
    end
    local function binding(b, door)
        assert(b.model and b.search and b.closed and b.heading, 'incomplete entity binding')
        assert(type(b.model)=='string' or number(b.model), 'invalid model')
        point(b.search); point(b.closed)
        assert(number(b.heading), 'invalid entity heading')
        if door then point(b.openOffset) end
    end
    binding(c.cabin, false)
    for _, d in ipairs(c.cabinDoors) do binding(d,true) end
    for _, f in ipairs(c.floors) do for _, d in ipairs(f.landingDoors) do binding(d,true) end end
end
