if Config.framework.targetScript ~= "qb-target" then return end

madCore.addZoneTarget = function(coords, option)
    exports['qb-target']:AddBoxZone(option.name, coords, 2.0, 2.0, {
        name = option.name,
        debugPoly = false,
        minZ = coords.z - 0.5,
        maxZ = coords.z + 0.5,
    }, {
        options = {
            {
                name = option.name,
                icon = option.icon,
                label = option.label,
                canInteract = option.canInteract,
                action = option.onSelect,
            }
        },
        distance = 3.0
    })
end

madCore.addEntityTarget = function(entity, option)
	exports['qb-target']:AddTargetEntity(entity, {
		options = { 
			{
				icon = option.icon or "fa-hand",
				label = option.label,
				canInteract = option.canInteract,
				action = option.onSelect,
			}
		},
		distance = option.distance or 2.0
	})
end