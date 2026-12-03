local corridorZ = {
    49.6796875, 54.1564178, 58.3828964, 62.609375, 66.83585,
    71.06233, 75.28881, 79.51528, 83.74177, 87.96824,
    92.4449539, 96.92168, 101.148155, 105.374634, 109.601112,
    113.827583, 118.05407, 122.28054, 126.507011, 130.73349,
}

local blockOrigins = {
    A = vector3(58.5380936, -351.8012, 0.0),
    B = vector3(116.984756, -373.476929, 0.0),
}

local function corridorCoords(block, floor)
    local z = corridorZ[floor]
    if not z then return nil end

    if block == 'A' and floor == 11 then
        return vector3(55.82795, -359.089661, z + (floor * 0.001))
    end

    local origin = blockOrigins[block]
    if not origin then return nil end
    return vector3(origin.x, origin.y, z + (floor * 0.001))
end

local function entitySetsFor(block, floor)
    local sets = {}
    local key = block:lower()
    sets[('block_%s_curtains_open'):format(key)] = floor ~= 10
    sets[('block_%s_curtains_closed'):format(key)] = floor == 10
    sets[('entities_block_%s_floor%02d'):format(key, floor)] = true

    if floor == 11 and Floor11Config and Floor11Config['Block' .. block] then
        local cfg = Floor11Config['Block' .. block]
        sets.entities_lounge_props = cfg.lounge == true
        sets.entities_arcade_props = cfg.arcade == true
    end

    return sets
end

local function waitForInterior(coords)
    for _ = 1, 25 do
        local interior = GetInteriorAtCoords(coords.x, coords.y, coords.z)
        if interior ~= 0 and IsValidInterior(interior) then
            return interior
        end
        Wait(100)
    end
end

local function applyCorridor(block, floor)
    local coords = corridorCoords(block, floor)
    if not coords then return end

    local ipl = ('atmosphere_int_corridor_%s_wing_floor%02d'):format(block:lower(), floor)
    RequestIpl(ipl)

    local interior = waitForInterior(coords)
    if not interior then return end

    for name, enabled in pairs(entitySetsFor(block, floor)) do
        if enabled then
            EnableInteriorProp(interior, name)
        else
            DisableInteriorProp(interior, name)
        end
    end
    RefreshInterior(interior)
end

AddEventHandler('subham-atmosphere:applyEntitySets', function(block, floor)
    if type(block) ~= 'string' or type(floor) ~= 'number' then return end
    applyCorridor(block:upper(), floor)
end)

CreateThread(function()
    RequestIpl('subham_atmosphere_reception_int_placement_01')
    RequestIpl('subham_atmosphere_reception_int_placement_02')
    Wait(2500)
    applyCorridor('A', 11)
    applyCorridor('B', 11)
end)
