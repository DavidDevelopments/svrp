> OX Inventory (ox_inventory/data/items.lua)
```lua
    ['idcard'] = {
		label = 'Identity Card',
		description = "Proving that you are who you say you are, because apparently just telling people isn't convincing enough.",
		weight = 50,
		stack = false,
		server = {
			export = "cad-identity.useCards"
		}
	},
	["drivinglicense"] = {
		label = "Driving License",
		weight = 50,
		degrade = 43800,
		stack = false,
		description = "The ultimate badge of adulthood, this piece of plastic gives you the ability to legally drive a car and the responsibility to make sure you don't crash it.",
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["weaponlicense"] = {
		label = "Weapon License",
		weight = 50,
		degrade = 43800,
		stack = false,
		description = "Arms permit provided by a government authority.",
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["wildlifelicense"] = {
		label = "Wildlife License",
		weight = 50,
		degrade = 43800,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["barlicense"] = {
		label = "Bar License",
		weight = 50,
		degrade = 43800,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["medicallicense"] = {
		label = "Medical License",
		weight = 50,
        degrade = 43800,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["medialicense"] = {
		label = "Media License",
		weight = 50,
        degrade = 43800,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["coplicense"] = {
		label = "Cop Badge",
		weight = 50,
		degrade = 43800,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["flyinglicense"] = {
		label = "Pilot License",
		weight = 50,
		degrade = 43800,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["businesslicense"] = {
		label = "Business License",
		weight = 50,
		degrade = 43800,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["voteridcard"] = {
		label = "Voter ID",
		weight = 50,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["visa"] = {
		label = "Visa",
		weight = 50,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
	["customidcard"] = {
		label = "Custom ID",
		weight = 50,
		stack = false,
		server = {
			export = 'cad-identity.useCards'
		}
	},
```

> QB/PS/LJ Inventory (qb-core/shared/items.lua)
```lua
    idcard = {
		name = 'idcard',
		label = 'Identity Card',
		weight = 50,
		type = 'item',
		image = 'idcard.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "Proving that you are who you say you are, because apparently just telling people isn't convincing enough."
	},
	drivinglicense = {
		name = 'drivinglicense',
		label = 'Driving License',
		weight = 50,
		type = 'item',
		image = 'drivinglicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "The ultimate badge of adulthood, this piece of plastic gives you the ability to legally drive a car and the responsibility to make sure you don't crash it."
	},
	weaponlicense = {
		name = 'weaponlicense',
		label = 'Weapon License',
		weight = 50,
		type = 'item',
		image = 'weaponlicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "Arms permit provided by a government authority."
	},
	wildlifelicense = {
		name = 'wildlifelicense',
		label = 'Wildlife License',
		weight = 50,
		type = 'item',
		image = 'wildlifelicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "License allowing you to engage in activities related to wildlife."
	},
	barlicense = {
		name = 'barlicense',
		label = 'Bar License',
		weight = 50,
		type = 'item',
		image = 'barlicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "A license that allows you to serve alcohol in a bar."
	},
	medicallicense = {
		name = 'medicallicense',
		label = 'Medical License',
		weight = 50,
		type = 'item',
		image = 'medicallicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "License that proves you are certified to practice medicine."
	},
	medialicense = {
		name = 'medialicense',
		label = 'Media License',
		weight = 50,
		type = 'item',
		image = 'medialicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "License that allows you to work in the media industry."
	},
	copbadge = {
		name = 'copbadge',
		label = 'Cop Badge',
		weight = 50,
		type = 'item',
		image = 'copbadge.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "Badge that identifies you as a law enforcement officer."
	},
	pilotlicense = {
		name = 'pilotlicense',
		label = 'Pilot License',
		weight = 50,
		type = 'item',
		image = 'pilotlicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "License that allows you to operate aircraft."
	},
	businesslicense = {
		name = 'businesslicense',
		label = 'Business License',
		weight = 50,
		type = 'item',
		image = 'businesslicense.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "License that allows you to operate a business."
	},
	voteridcard = {
		name = 'voteridcard',
		label = 'Voter ID',
		weight = 50,
		type = 'item',
		image = 'voteridcard.png',
		unique = true,
		useable = true,
		shouldClose = true,
		description = "Voting permit provided by a government authority."
	},
	visa = {
		name = 'visa'
		label = 'Visa',
		weight = 50,
		type = 'item',
		image = 'visa.png',
		stack = false,
		unique = true,
		useable = true,
		shouldClose = true,
		description = "Permit grants a non citizen legal permission to enter, stay, or transit within its borders for a specific purpose and duration."
	},
	customidcard = {
		name = 'customidcard'
		label = 'Custom ID',
		weight = 50,
		type = 'item',
		image = 'customidcard.png',
		stack = false,
		unique = true,
		useable = true,
		shouldClose = true,
		description = ''
	},

```