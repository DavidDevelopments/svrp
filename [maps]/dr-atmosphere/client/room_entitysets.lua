local roomZ = {
    49.68068, 54.15741, 58.38389, 62.6103668, 66.8368454,
    71.063324, 75.2898, 79.51627, 83.74276, 87.96923,
    96.92267, 101.149147, 105.375626, 109.602104, 113.828575,
    118.055061, 122.281532, 126.508, 130.734482,
}

local floors = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20 }

local zByFloor = {}
for index, floor in ipairs(floors) do
    zByFloor[floor] = roomZ[index]
end

local rooms = {
    A = {
        { x = 71.285614, y = -341.291077 },
        { x = 54.37388, y = -342.846832 },
        { x = 67.2696838, y = -352.1226 },
        { x = 58.39101, y = -332.015839 },
    },
    B = {
        { x = 128.603622, y = -362.559845 },
        { x = 111.676582, y = -364.027679 },
        { x = 124.524117, y = -373.369263 },
        { x = 115.734207, y = -353.2646 },
    },
}

local function waitForInterior(coords)
    for _ = 1, 25 do
        local interior = GetInteriorAtCoords(coords.x, coords.y, coords.z)
        if interior ~= 0 and IsValidInterior(interior) then
            return interior
        end
        Wait(100)
    end
end

local function applyRooms(block, floor)
    local z = zByFloor[floor]
    local positions = rooms[block]
    if not z or not positions then return end

    for index, pos in ipairs(positions) do
        local roomNumber = index + 2
        local curtainsClosed = block == 'B' and floor == 10 and roomNumber == 4
        local coords = vector3(pos.x, pos.y, z)
        local interior = waitForInterior(coords)
        if interior then
            if curtainsClosed then
                DisableInteriorProp(interior, 'regular_curtains_open')
                EnableInteriorProp(interior, 'regular_curtains_closed')
            else
                EnableInteriorProp(interior, 'regular_curtains_open')
                DisableInteriorProp(interior, 'regular_curtains_closed')
            end
            RefreshInterior(interior)
        end
    end
end

AddEventHandler('subham-atmosphere:applyEntitySets', function(block, floor)
    if type(block) ~= 'string' or type(floor) ~= 'number' then return end
    applyRooms(block:upper(), floor)
end)
