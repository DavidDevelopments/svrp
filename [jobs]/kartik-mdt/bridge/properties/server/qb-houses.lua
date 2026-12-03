if (GetResourceState('qb-houses') ~= "started") then return end

function fetchQBProperties(citizenId)
    if citizenId then
        local query = [[
            (
                SELECT 
                    hl.id AS id,
                    hl.label AS label,
                    hl.coords AS coords
                FROM player_houses ph
                JOIN houselocations hl ON ph.house = hl.name
                WHERE ph.citizenid = ?
            )
            UNION ALL
            (
                SELECT 
                    a.id AS id,
                    a.label AS label,
                    NULL AS coords
                FROM apartments a
                WHERE a.citizenid = ?
            );
        ]]

        local result = MySQL.query.await(query, { citizenId, citizenId })
        local properties = {}
        for _, property in ipairs(result or {}) do
            local coords = property.coords and json.decode(property.coords)
            table.insert(properties, {
                id = property.id,
                name = property.label,
                coords = coords and vec3(coords.x, coords.y, coords.z),
            })
        end
        return properties
    else
        -- Global Registry
        local query = [[
            SELECT hl.id, hl.label, hl.price, hl.coords, ph.citizenid AS owner 
            FROM houselocations hl
            LEFT JOIN player_houses ph ON ph.house = hl.name
        ]]
        local result = MySQL.query.await(query)
        local properties = {}
        for _, property in ipairs(result or {}) do
            local coords = property.coords and json.decode(property.coords)
            table.insert(properties, {
                id = property.id,
                label = property.label,
                price = property.price or 0,
                metadata = {
                    location = coords and coords.enter and string.format("%.2f, %.2f", coords.enter.x, coords.enter.y) or "Los Santos",
                    type = "Residential",
                    owner = property.owner or "For Sale"
                }
            })
        end
        return properties
    end
end
