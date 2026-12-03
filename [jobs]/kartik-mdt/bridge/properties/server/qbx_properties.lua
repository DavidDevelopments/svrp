if (GetResourceState('qbx_properties') ~= "started") then return end

function fetchQBXProperties(citizenId)
    local query = citizenId 
        and "SELECT id, property_name, coords FROM properties WHERE owner = ?"
        or "SELECT id, property_name, price, coords, owner FROM properties"
    
    local params = citizenId and { citizenId } or {}
    local result = MySQL.query.await(query, params)
    
    local properties = {}
    for _, property in ipairs(result or {}) do
        local coords = property.coords and json.decode(property.coords)
        
        if citizenId then
            -- Format for Citizen Profile
            table.insert(properties, {
                id = property.id,
                name = property.property_name,
                coords = coords and vec3(coords.x, coords.y, coords.z),
            })
        else
            -- Format for Global Registry
            table.insert(properties, {
                id = property.id,
                label = property.property_name,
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
