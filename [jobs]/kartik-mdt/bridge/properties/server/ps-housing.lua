if (GetResourceState('ps-housing') ~= "started") then return end

function fetchPSProperties(citizenId)
    local query = citizenId
        and "SELECT property_id AS id, street AS label, door_data AS coords FROM properties WHERE owner_citizenid = ?"
        or "SELECT property_id AS id, street AS label, price, door_data AS coords, owner_citizenid AS owner FROM properties"

    local params = citizenId and { citizenId } or {}
    local result = MySQL.query.await(query, params)
    
    local properties = {}
    for _, property in ipairs(result or {}) do
        local coords = property.coords and json.decode(property.coords)
        
        if citizenId then
            -- Format for Citizen Profile
            table.insert(properties, {
                id = property.id,
                name = property.label,
                coords = coords and vec3(coords.x, coords.y, coords.z),
            })
        else
            -- Format for Global Registry
            table.insert(properties, {
                id = property.id,
                label = property.label,
                price = property.price or 0,
                metadata = {
                    location = coords and string.format("%.2f, %.2f", coords.x, coords.y) or "Los Santos",
                    type = "Residential",
                    owner = property.owner or "For Sale"
                }
            })
        end
    end

    return properties
end