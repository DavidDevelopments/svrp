if (GetResourceState('vms_housing') ~= "started") then return end

function fetchVMSProperties(citizenId)
    local properties = {}
    local result = exports['vms_housing']:GetPlayerProperties(citizenId)
    if not result then return properties end

    for _, property in pairs(result) do
        local coords = nil
        if property.metadata and property.metadata.enter then
            coords = {
                x = property.metadata.enter.x or 0.0,
                y = property.metadata.enter.y or 0.0,
                z = property.metadata.enter.z or 0.0
            }
        end

        table.insert(properties, {
            id = property.id or 0,
            name = property.name or "Unknown",
            address = property.address or "Unknown",
            coords = coords
        })
    end

    return properties
end