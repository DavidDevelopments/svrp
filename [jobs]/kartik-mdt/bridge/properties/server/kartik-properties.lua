if (GetResourceState('kartik-properties') ~= "started") then return end

function fetchKartikProperties(citizenId)
    local properties = {}

    if citizenId then
        -- Format for Citizen Profile
        local owned = exports['kartik-properties']:GetCitizenProperties(citizenId) or {}
        for _, property in ipairs(owned) do
            local c = property.coords
            table.insert(properties, {
                id = property.id,
                name = property.tenant and (property.label .. " (Leased)") or property.label,
                coords = c and vec3(c.x, c.y, c.z) or nil,
            })
        end
    else
        local all = exports['kartik-properties']:GetAllProperties() or {}
        for _, property in ipairs(all) do
            local c = property.coords
            table.insert(properties, {
                id = property.id,
                label = property.label,
                price = property.price or 0,
                metadata = {
                    location = property.district
                        or (c and string.format("%.2f, %.2f", c.x, c.y))
                        or "Los Santos",
                    type = property.ownerType == "company" and "Commercial" or "Residential",
                    owner = property.ownerName or "For Sale",
                }
            })
        end
    end

    return properties
end
