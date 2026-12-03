if Config.framework.targetScript ~= "ox_target" then return end

madCore.addZoneTarget = function(coords, option)
    exports.ox_target:addBoxZone({
		coords = coords,
		size = vec3(2, 2, 2),
		debug = false,
		options = {
			{
				name = option.name,
				icon = option.icon,
				label = option.label,
				canInteract = option.canInteract,
				onSelect = option.onSelect,
			}
		}
	})
end

madCore.addEntityTarget = function(entity, option)
	exports.ox_target:addLocalEntity(entity, {
		{
			icon = option.icon or "fa-hand",
			label = option.label,
			canInteract = option.canInteract,
			onSelect = option.onSelect,
			distance = option.distance or 2.0
		}
	})
end