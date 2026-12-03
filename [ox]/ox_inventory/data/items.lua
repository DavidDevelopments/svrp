return {
	['testburger'] = {
		label = 'Test Burger',
		weight = 220,
		degrade = 60,
		client = {
			image = 'burger_chicken.png',
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			export = 'ox_inventory_examples.testburger'
		},
		server = {
			export = 'ox_inventory_examples.testburger',
			test = 'what an amazingly delicious burger, amirite?'
		},
		buttons = {
			{
				label = 'Lick it',
				action = function(slot)
					print('You licked the burger')
				end
			},
			{
				label = 'Squeeze it',
				action = function(slot)
					print('You squeezed the burger :(')
				end
			},
			{
				label = 'What do you call a vegan burger?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('A misteak.')
				end
			},
			{
				label = 'What do frogs like to eat with their hamburgers?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('French flies.')
				end
			},
			{
				label = 'Why were the burger and fries running?',
				group = 'Hamburger Puns',
				action = function(slot)
					print('Because they\'re fast food.')
				end
			}
		},
		consume = 0.3
	},
	['debit_card'] = {
    label = 'Debit card',
    weight = 10,
    stack = false,
    close = true,
    description = 'A Los Santos Banking debit card.',
},
['WEAPON_ACIDPACKAGE'] = {
    label = 'Newspaper',
    weight = 0,
    throwable = true,
},
['WEAPON_WATERGUN'] = {
    label = 'Watergun',
    weight = 0,
    description = 'A watergun that sprays water',
},
['WEAPON_FIRE_HOZE'] = {
    label = 'Fire Hose',
    weight = 0,
    description = 'A fire hose for spraying water at high pressure',
},

['credit_card'] = {
    label = 'Credit card',
    weight = 10,
    stack = false,
    close = true,
    description = 'A Los Santos Banking credit card.',
},

	['idcard'] = {
	label = 'Identity Card',
	description = "Proving that you are who you say you are, because apparently just telling people isn't convincing enough.",
	weight = 50,
        degrade = 21600,
	stack = false,
	server = {
		export = "cad-identity.useCards"
	}
},
["drivinglicense"] = {
	label = "Driving License",
	weight = 50,
	degrade = 21600,
	stack = false,
	description = "The ultimate badge of adulthood, this piece of plastic gives you the ability to legally drive a car and the responsibility to make sure you don't crash it.",
	server = {
		export = 'cad-identity.useCards'
	}
},
["weaponlicense"] = {
	label = "Weapon License",
	weight = 50,
	degrade = 21600,
	stack = false,
	description = "Arms permit provided by a government authority.",
	server = {
		export = 'cad-identity.useCards'
	}
},
["wildlifelicense"] = {
	label = "Wildlife License",
	weight = 50,
	degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["barlicense"] = {
	label = "Bar License",
	weight = 50,
	degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["medicallicense"] = {
	label = "Medical License",
	weight = 50,
        degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["medialicense"] = {
	label = "Media License",
	weight = 50,
        degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["coplicense"] = {
	label = "Cop Badge",
	weight = 50,
	degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["flyinglicense"] = {
	label = "Pilot License",
	weight = 50,
	degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["businesslicense"] = {
	label = "Business License",
	weight = 50,
	degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["voteridcard"] = {
	label = "Voter ID",
	weight = 50,
	degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},
["customidcard"] = {
	label = "Custom ID",
	weight = 50,
	degrade = 21600,
	stack = false,
	server = {
		export = 'cad-identity.useCards'
	}
},

	['bandage'] = {
		label = 'Bandage',
		weight = 115,
		client = {
			anim = { dict = 'missheistdockssetup1clipboard@idle_a', clip = 'idle_a', flag = 49 },
			prop = { model = `prop_rolled_sock_02`, pos = vec3(-0.14, -0.14, -0.08), rot = vec3(-50.0, -50.0, 0.0) },
			disable = { move = true, car = true, combat = true },
			usetime = 2500,
		}
	},
	['store_invoice'] = {
        label = 'Store Invoice',
        weight = 10,
        stack = false,
        consume = 0,
        close = true,
        description = 'Receipt of purchase from a store. Contains transaction details.',
        client = {
            export = 'ql-shops.useStoreInvoice'  -- Must match resource folder name!
        }
    },

	['black_money'] = {
		label = 'Dirty Money',
	},

	['burger'] = {
		label = 'Burger',
		weight = 220,
		rarity = 'epic',
		client = {
			status = { hunger = 200000 },
			anim = 'eating',
			prop = 'burger',
			usetime = 2500,
			notification = 'You ate a delicious burger'
		},
	},

	['sprunk'] = {
		label = 'Sprunk',
		weight = 350,
		rarity = 'uncommon',
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_can_01`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
			usetime = 2500,
			notification = 'You quenched your thirst with a sprunk'
		}
	},

	['parachute'] = {
		label = 'Parachute',
		rarity = 'legendary',
		weight = 8000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 1500
		}
	},

	['garbage'] = {
		label = 'Garbage',
	},

	['paperbag'] = {
		label = 'Paper Bag',
		weight = 1,
		rarity = 'rare',
		stack = false,
		close = false,
		consume = 0
	},

	['identification'] = {
		label = 'Identification',
		client = {
			image = 'card_id.png'
		}
	},

	['panties'] = {
		label = 'Knickers',
		weight = 10,
		consume = 0,
		client = {
			status = { thirst = -100000, stress = -25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_cs_panties_02`, pos = vec3(0.03, 0.0, 0.02), rot = vec3(0.0, -13.5, -1.5) },
			usetime = 2500,
		}
	},

	['lockpick'] = {
		label = 'Lockpick',
		weight = 160,
	},

	['phone'] = {
		label = 'Phone',
		weight = 190,
		stack = false,
		consume = 0,
		client = {
			add = function(total)
				if total > 0 then
					pcall(function() return exports.npwd:setPhoneDisabled(false) end)
				end
			end,

			remove = function(total)
				if total < 1 then
					pcall(function() return exports.npwd:setPhoneDisabled(true) end)
				end
			end
		}
	},

	['money'] = {
		label = 'Money',
	},

	['mustard'] = {
		label = 'Mustard',
		weight = 500,
		client = {
			status = { hunger = 25000, thirst = 25000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
			usetime = 2500,
			notification = 'You.. drank mustard'
		}
	},

	['water'] = {
		label = 'Water',
		weight = 500,
		client = {
			status = { thirst = 200000 },
			anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
			prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
			usetime = 2500,
			cancel = true,
			notification = 'You drank some refreshing water'
		}
	},

	['radio'] = {
		label = 'Radio',
		weight = 1000,
		stack = false,
		allowArmed = true
	},

	['armour'] = {
		label = 'Bulletproof Vest',
		weight = 3000,
		stack = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
			usetime = 3500
		}
	},

	['clothing'] = {
		label = 'Clothing',
		weight = 100,
		stack = false,
		consume = 0,
		close = false,
		client = {
			anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d', flag = 49 },
			usetime = 1500,
			export = ('%s.equipClothing'):format(GetCurrentResourceName()),
		}
	},

	['mastercard'] = {
		label = 'Fleeca Card',
		stack = false,
		weight = 10,
		client = {
			image = 'card_bank.png'
		}
	},

	['engine_oil'] = {
		label = 'Engine Oil',
		weight = 1000,
	},

	['tyre_replacement'] = {
		label = 'Tyre Replacement',
		weight = 1000,
	},

	['clutch_replacement'] = {
		label = 'Clutch Replacement',
		weight = 1000,
	},

	['air_filter'] = {
		label = 'Air Filter',
		weight = 100,
	},

	['spark_plug'] = {
		label = 'Spark Plug',
		weight = 1000,
	},

	['brakepad_replacement'] = {
		label = 'Brakepad Replacement',
		weight = 1000,
	},

	['suspension_parts'] = {
		label = 'Suspension Parts',
		weight = 1000,
	},

	['i4_engine'] = {
		label = 'I4 Engine',
		weight = 1000,
	},

	['v6_engine'] = {
		label = 'V6 Engine',
		weight = 1000,
	},

	['v8_engine'] = {
		label = 'V8 Engine',
		weight = 1000,
	},

	['v12_engine'] = {
		label = 'V12 Engine',
		weight = 1000,
	},

	['turbocharger'] = {
		label = 'Turbocharger',
		weight = 1000,
	},

	['ev_motor'] = {
		label = 'EV Motor',
		weight = 1000,
	},

	['ev_battery'] = {
		label = 'EV Battery',
		weight = 1000,
	},

	['ev_coolant'] = {
		label = 'EV Coolant',
		weight = 1000,
	},

	['awd_drivetrain'] = {
		label = 'AWD Drivetrain',
		weight = 1000,
	},

	['rwd_drivetrain'] = {
		label = 'RWD Drivetrain',
		weight = 1000,
	},

	['fwd_drivetrain'] = {
		label = 'FWD Drivetrain',
		weight = 1000,
	},

	['slick_tyres'] = {
		label = 'Slick Tyres',
		weight = 1000,
	},

	['semi_slick_tyres'] = {
		label = 'Semi Slick Tyres',
		weight = 1000,
	},

	['offroad_tyres'] = {
		label = 'Offroad Tyres',
		weight = 1000,
	},

	['drift_tuning_kit'] = {
		label = 'Drift Tuning Kit',
		weight = 1000,
	},

	['ceramic_brakes'] = {
		label = 'Ceramic Brakes',
		weight = 1000,
	},

	['lighting_controller'] = {
		label = 'Lighting Controller',
		weight = 100,
		client = {
			event = 'jg-mechanic:client:show-lighting-controller',
		}
	},

	['stancing_kit'] = {
		label = 'Stancer Kit',
		weight = 100,
		client = {
			event = 'jg-mechanic:client:show-stancer-kit',
		}
	},

	['cosmetic_part'] = {
		label = 'Cosmetic Parts',
		weight = 100,
	},

	['respray_kit'] = {
		label = 'Respray Kit',
		weight = 1000,
	},

	['vehicle_wheels'] = {
		label = 'Vehicle Wheels Set',
		weight = 1000,
	},

	['tyre_smoke_kit'] = {
		label = 'Tyre Smoke Kit',
		weight = 1000,
	},

	['bulletproof_tyres'] = {
		label = 'Bulletproof Tyres',
		weight = 1000,
	},

	['extras_kit'] = {
		label = 'Extras Kit',
		weight = 1000,
	},

	['nitrous_bottle'] = {
		label = 'Nitrous Bottle',
		weight = 1000,
		client = {
			event = 'jg-mechanic:client:use-nitrous-bottle',
		}
	},

	['empty_nitrous_bottle'] = {
		label = 'Empty Nitrous Bottle',
		weight = 1000,
	},

	['nitrous_install_kit'] = {
		label = 'Nitrous Install Kit',
		weight = 1000,
	},

	['cleaning_kit'] = {
		label = 'Cleaning Kit',
		weight = 1000,
		client = {
			event = 'jg-mechanic:client:clean-vehicle',
		}
	},

	['repair_kit'] = {
		label = 'Repair Kit',
		weight = 1000,
		client = {
			event = 'jg-mechanic:client:repair-vehicle',
		}
	},

	['duct_tape'] = {
		label = 'Duct Tape',
		weight = 1000,
		client = {
			event = 'jg-mechanic:client:use-duct-tape',
		}
	},

	['performance_part'] = {
		label = 'Performance Parts',
		weight = 1000,
	},

	['mechanic_tablet'] = {
		label = 'Mechanic Tablet',
		weight = 1000,
		client = {
			event = 'jg-mechanic:client:use-tablet',
		}
	},

	['manual_gearbox'] = {
		label = 'Manual Gearbox',
		weight = 1000,
	},

	['scrapmetal'] = {
		label = 'Scrap Metal',
		weight = 80,
	},

	["alive_chicken"] = {
		label = "Living chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["blowpipe"] = {
		label = "Blowtorch",
		weight = 2,
		stack = true,
		close = true,
	},

	["bread"] = {
		label = "Bread",
		weight = 1,
		stack = true,
		close = true,
	},

	["cannabis"] = {
		label = "Cannabis",
		weight = 3,
		stack = true,
		close = true,
	},

	["carokit"] = {
		label = "Body Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["carotool"] = {
		label = "Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["clothe"] = {
		label = "Cloth",
		weight = 1,
		stack = true,
		close = true,
	},

	["copper"] = {
		label = "Copper",
		weight = 1,
		stack = true,
		close = true,
	},

	["cutted_wood"] = {
		label = "Cut wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["diamond"] = {
		label = "Diamond",
		weight = 1,
		stack = true,
		close = true,
	},

	["essence"] = {
		label = "Gas",
		weight = 1,
		stack = true,
		close = true,
	},

	["fabric"] = {
		label = "Fabric",
		weight = 1,
		stack = true,
		close = true,
	},

	["fish"] = {
		label = "Fish",
		weight = 1,
		stack = true,
		close = true,
	},

	["fixkit"] = {
		label = "Repair Kit",
		weight = 3,
		stack = true,
		close = true,
	},

	["fixtool"] = {
		label = "Repair Tools",
		weight = 2,
		stack = true,
		close = true,
	},

	["gazbottle"] = {
		label = "Gas Bottle",
		weight = 2,
		stack = true,
		close = true,
	},

	["gold"] = {
		label = "Gold",
		weight = 1,
		stack = true,
		close = true,
	},

	["scrunchie"] = {
		label = "scrunchie",
		weight = 1,
		stack = true,
		close = true,
	},

	["marijuana"] = {
		label = "Marijuana",
		weight = 2,
		stack = true,
		close = true,
	},

	["medikit"] = {
		label = "Medikit",
		weight = 2,
		stack = true,
		close = true,
	},

	["packaged_chicken"] = {
		label = "Chicken fillet",
		weight = 1,
		stack = true,
		close = true,
	},

	["packaged_plank"] = {
		label = "Packaged wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol"] = {
		label = "Oil",
		weight = 1,
		stack = true,
		close = true,
	},

	["petrol_raffin"] = {
		label = "Processed oil",
		weight = 1,
		stack = true,
		close = true,
	},
['scratch_card'] = {
    label = 'Scratch Card',
},
['scratch_card_premium'] = {
    label = ' Premium Scratch Card',
},
['scratch_card_vip'] = {
    label = 'Vip Scratch Card',
},
	["slaughtered_chicken"] = {
		label = "Slaughtered chicken",
		weight = 1,
		stack = true,
		close = true,
	},

	["stone"] = {
		label = "Stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["washed_stone"] = {
		label = "Washed stone",
		weight = 1,
		stack = true,
		close = true,
	},

	["wood"] = {
		label = "Wood",
		weight = 1,
		stack = true,
		close = true,
	},

	["wool"] = {
		label = "Wool",
		weight = 1,
		stack = true,
		close = true,
	},

	['crafting_table'] = {
		label = 'Portable Crafting Table',
		weight = 5000,
		stack = false,
		close = true,
		description = 'A portable crafting table that can be placed anywhere',
		client = {
			export = 'prism_crafting.useCraftingTable'
		}
	},

	['pistol_blueprint'] = {
		label = 'Pistol Blueprint',
		weight = 80,
		durability = 100,
	},

	['smg_blueprint'] = {
		label = 'SMG Blueprint',
		weight = 80,
		durability = 100,
	},

	['rifle_blueprint'] = {
		label = 'Rifle Blueprint',
		weight = 80,
		durability = 100,
	},

	-- prism_fishing
-- rod
	['basic_rod'] = {
		label = 'Basic Rod',
		weight = 1000,
		stack = false,
		close = true,
		description = 'A basic fishing rod suitable for beginner fishers.',
	},

	['rod_2'] = {
		label = 'Rod Level 2',
		weight = 1000,
		stack = false,
		close = true,
		description = 'A stronger fishing rod for intermediate fishers.',
	},

	['rod_3'] = {
		label = 'Rod Level 3',
		weight = 1000,
		stack = false,
		close = true,
		description = 'A powerful fishing rod suitable for catching larger fish.',
	},

	-- bait
	['worms'] = {
		label = 'Worms',
		weight = 500,
		stack = true,
		close = true,
		description = 'Live worms commonly used as basic fishing bait.',
	},

	['commonbait'] = {
		label = 'Common Bait',
		weight = 500,
		stack = true,
		close = true,
		description = 'A common type of bait used to attract various fish.',
	},

	['artificial_bait'] = {
		label = 'Artificial Bait',
		weight = 500,
		stack = true,
		close = true,
		description = 'Synthetic fishing bait designed to mimic small fish.',
	},

	-- fish
	['anchovy'] = {
		label = 'Anchovy',
		weight = 500,
		stack = true,
		close = true,
		description = 'A small saltwater fish commonly found in coastal waters.',
	},

	['dolphin'] = {
		label = 'Dolphin',
		weight = 3000,
		stack = false,
		close = true,
		description = 'A highly intelligent marine mammal. Rarely caught while fishing.',

	},

	['fish'] = {
		label = 'Fish',
		weight = 800,
		stack = true,
		close = true,
		description = 'A standard catch, often found in open waters.',

	},

	['grouper'] = {
		label = 'Grouper',
		weight = 1500,
		stack = true,
		close = true,
		description = 'A large, strong fish commonly found in deep waters.',
	},

	['haddock'] = {
		label = 'Haddock',
		weight = 1200,
		stack = true,
		close = true,
		description = 'A white-fleshed fish commonly sought after by fishermen.',

	},

	['hammershark'] = {
		label = 'Hammer Shark',
		weight = 3500,
		stack = false,
		close = true,
		description = 'A rare species of shark with a distinctive hammer-shaped head.',

	},

	['humpback'] = {
		label = 'Humpback',
		weight = 5000,
		stack = false,
		close = true,
		description = 'A massive marine mammal. Extremely rare catch.',

	},

	['killerwhale'] = {
		label = 'Killer Whale',
		weight = 6000,
		stack = false,
		close = true,
		description = 'A powerful apex predator of the ocean. Unusually large catch.',

	},

	['mahi_mahi'] = {
		label = 'Mahi Mahi',
		weight = 1600,
		stack = true,
		close = true,
		description = 'A vibrant-colored fish known for its speed and flavor.',

	},

	['piranha'] = {
		label = 'Piranha',
		weight = 700,
		stack = true,
		close = true,
		description = 'A small but aggressive freshwater fish with sharp teeth.',

	},

	['red_snapper'] = {
		label = 'Red Snapper',
		weight = 1400,
		stack = true,
		close = true,
		description = 'A popular saltwater fish known for its reddish color.',

	},

	['salmon'] = {
		label = 'Salmon',
		weight = 1500,
		stack = true,
		close = true,
		description = 'A well-known fish that migrates upstream to spawn.',

	},

	['shark'] = {
		label = 'Shark',
		weight = 4000,
		stack = false,
		close = true,
		description = 'A dangerous, large ocean predator. A rare and valuable catch.',

	},

	['stingray'] = {
		label = 'Stingray',
		weight = 1800,
		stack = true,
		close = true,
		description = 'A flat-bodied fish with a venomous stinger on its tail.',

	},

	['tigershark'] = {
		label = 'Tiger Shark',
		weight = 4500,
		stack = false,
		close = true,
		description = 'A highly aggressive shark species with tiger-like patterns.',

	},

	['trout'] = {
		label = 'Trout',
		weight = 900,
		stack = true,
		close = true,
		description = 'A freshwater fish commonly found in rivers and lakes.',

	},

	['tuna'] = {
		label = 'Tuna',
		weight = 2000,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',

	},



	['crabs_trab'] = {
		label = 'Crabs Trab',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['crabs_trab_premium'] = {
		label = 'Crabs Trap Premium',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['fish_scraps'] = {
		label = 'Fish Scraps',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['chicken'] = {
		label = 'Chicken',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['squid'] = {
		label = 'Squid',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['blue_crab'] = {
		label = 'Blue Crab',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['snow_crab'] = {
		label = 'Snow Crab',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['lobster'] = {
		label = 'Lobster',
		weight = 1,
		stack = true,
		close = true,
		description = 'A fast-swimming fish commonly targeted by fishermen.',
	},
	['minnow_trap'] = {
		label = 'Basic Minnow Trap',
		weight = 500,
		stack = true,
		close = true,
		description = 'A basic trap for catching bait fish. No bait required!',
	},
	['minnow_trap_premium'] = {
		label = 'Premium Minnow Trap',
		weight = 500,
		stack = true,
		close = true,
		description = 'A premium trap with higher capacity and better catch rates.',
	},
	['minnow_trap_advanced'] = {
		label = 'Advanced Minnow Trap',
		weight = 500,
		stack = true,
		close = true,
		description = 'The best trap available! Maximum capacity and catch rate.',
	},
	
	-- minnow trap bait fish
	['bait_fish'] = {
		label = 'Bait Fish',
		weight = 50,
		stack = true,
		close = true,
		description = 'A small fish perfect for catching larger fish.',
	},
	
	['small_sardine'] = {
		label = 'Small Sardine',
		weight = 60,
		stack = true,
		close = true,
		description = 'A high-quality bait fish for better catches.',
	},
	
	['minnow_bundle'] = {
		label = 'Minnow Bundle',
		weight = 75,
		stack = true,
		close = true,
		description = 'An excellent bundle of minnows for premium bait.',
	},

-- FISH QUALITY VARIANTS --
-- Perfect Quality Fish ()


	['anchovy_perfect'] = {
		label = '⭐ Perfect Anchovy',
		weight = 500,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['trout_perfect'] = {
		label = '⭐ Perfect Trout',
		weight = 900,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['fish_perfect'] = {
		label = '⭐ Perfect Fish',
		weight = 800,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['shark_perfect'] = {
		label = '⭐ Perfect Shark',
		weight = 4000,
		stack = false,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['tuna_perfect'] = {
		label = '⭐ Perfect Tuna',
		weight = 2000,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	-- Bruised Quality Fish (⚠️)
	['anchovy_bruised'] = {
		label = '⚠️ Bruised Anchovy',
		weight = 500,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['trout_bruised'] = {
		label = '⚠️ Bruised Trout',
		weight = 900,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',
	
	},

	['fish_bruised'] = {
		label = '⚠️ Bruised Fish',
		weight = 800,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['shark_bruised'] = {
		label = '⚠️ Bruised Shark',
		weight = 4000,
		stack = false,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['tuna_bruised'] = {
		label = '⚠️ Bruised Tuna',
		weight = 2000,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['stingray_perfect'] = {
		label = '⭐ Perfect Stingray',
		weight = 1800,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['stingray_bruised'] = {
		label = '⚠️ Bruised Stingray',
		weight = 1800,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	-- Perfect Quality - Other Fish
	['dolphin_perfect'] = {
		label = '⭐ Perfect Dolphin',
		weight = 3000,
		stack = false,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['grouper_perfect'] = {
		label = '⭐ Perfect Grouper',
		weight = 1500,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['haddock_perfect'] = {
		label = '⭐ Perfect Haddock',
		weight = 1200,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['hammershark_perfect'] = {
		label = '⭐ Perfect Hammer Shark',
		weight = 3500,
		stack = false,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['humpback_perfect'] = {
		label = '⭐ Perfect Humpback',
		weight = 5000,
		stack = false,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['killerwhale_perfect'] = {
		label = '⭐ Perfect Killer Whale',
		weight = 6000,
		stack = false,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['mahi_mahi_perfect'] = {
		label = '⭐ Perfect Mahi Mahi',
		weight = 1600,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['piranha_perfect'] = {
		label = '⭐ Perfect Piranha',
		weight = 700,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['red_snapper_perfect'] = {
		label = '⭐ Perfect Red Snapper',
		weight = 1400,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['salmon_perfect'] = {
		label = '⭐ Perfect Salmon',
		weight = 1500,
		stack = true,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	['tigershark_perfect'] = {
		label = '⭐ Perfect Tiger Shark',
		weight = 4500,
		stack = false,
		description = 'A perfect catch, pristine condition. 50% more valuable.',

	},

	-- Bruised Quality - Other Fish
	['dolphin_bruised'] = {
		label = '⚠️ Bruised Dolphin',
		weight = 3000,
		stack = false,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['grouper_bruised'] = {
		label = '⚠️ Bruised Grouper',
		weight = 1500,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['haddock_bruised'] = {
		label = '⚠️ Bruised Haddock',
		weight = 1200,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',
	},

	['hammershark_bruised'] = {
		label = '⚠️ Bruised Hammer Shark',
		weight = 3500,
		stack = false,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['humpback_bruised'] = {
		label = '⚠️ Bruised Humpback',
		weight = 5000,
		stack = false,
		description = 'Damaged during capture. 60% less valuable.',
	
	},

	['killerwhale_bruised'] = {
		label = '⚠️ Bruised Killer Whale',
		weight = 6000,
		stack = false,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['mahi_mahi_bruised'] = {
		label = '⚠️ Bruised Mahi Mahi',
		weight = 1600,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['piranha_bruised'] = {
		label = '⚠️ Bruised Piranha',
		weight = 700,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['red_snapper_bruised'] = {
		label = '⚠️ Bruised Red Snapper',
		weight = 1400,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',

	},

	['salmon_bruised'] = {
		label = '⚠️ Bruised Salmon',
		weight = 1500,
		stack = true,
		description = 'Damaged during capture. 60% less valuable.',
		
	},

	['tigershark_bruised'] = {
		label = '⚠️ Bruised Tiger Shark',
		weight = 4500,
		stack = false,
		description = 'Damaged during capture. 60% less valuable.',
	
	},
['testitem'] = {
    label = 'Test Item',
    weight = 0,
    stack = true,
    close = true,
    description = 'Samo za testiranje useable item flow-a.',
    client = {}, -- <-- ovo dodaj
},
	-- prism_fishing ruined variants (fish exchange)
	['anchovy_ruined'] = { label = '⚠️ Bruised Anchovy', weight = 500, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['trout_ruined'] = { label = '⚠️ Bruised Trout', weight = 900, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['fish_ruined'] = { label = '⚠️ Bruised Fish', weight = 800, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['piranha_ruined'] = { label = '⚠️ Bruised Piranha', weight = 700, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['grouper_ruined'] = { label = '⚠️ Bruised Grouper', weight = 1500, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['stingray_ruined'] = { label = '⚠️ Bruised Stingray', weight = 1800, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['haddock_ruined'] = { label = '⚠️ Bruised Haddock', weight = 1200, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['salmon_ruined'] = { label = '⚠️ Bruised Salmon', weight = 1500, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['red_snapper_ruined'] = { label = '⚠️ Bruised Red Snapper', weight = 1400, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['mahi_mahi_ruined'] = { label = '⚠️ Bruised Mahi Mahi', weight = 1600, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['tuna_ruined'] = { label = '⚠️ Bruised Tuna', weight = 2000, stack = true, close = true, description = 'Severely damaged, barely sellable.' },
	['shark_ruined'] = { label = '⚠️ Bruised Shark', weight = 4000, stack = false, close = true, description = 'Severely damaged, barely sellable.' },
	['tigershark_ruined'] = { label = '⚠️ Bruised Tiger Shark', weight = 4500, stack = false, close = true, description = 'Severely damaged, barely sellable.' },
	['hammershark_ruined'] = { label = '⚠️ Bruised Hammer Shark', weight = 3500, stack = false, close = true, description = 'Severely damaged, barely sellable.' },
	['dolphin_ruined'] = { label = '⚠️ Bruised Dolphin', weight = 3000, stack = false, close = true, description = 'Severely damaged, barely sellable.' },
	['humpback_ruined'] = { label = '⚠️ Bruised Humpback', weight = 5000, stack = false, close = true, description = 'Severely damaged, barely sellable.' },
	['killerwhale_ruined'] = { label = '⚠️ Bruised Killer Whale', weight = 6000, stack = false, close = true, description = 'Severely damaged, barely sellable.' },
}