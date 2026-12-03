--       _                           _   _             _                   _             _                
--   ___| | ___  __ _ _ __   ___  __| | | |__  _   _  | |__  _ __ __ _  __| |_   _   ___| |_ ___ _ __     
--  / __| |/ _ \/ _` | '_ \ / _ \/ _` | | '_ \| | | | | '_ \| '__/ _` |/ _` | | | | / __| __/ _ \ '_ \    
-- | (__| |  __/ (_| | | | |  __/ (_| | | |_) | |_| | | |_) | | | (_| | (_| | |_| | \__ \ ||  __/ | | |   
--  \___|_|\___|\__,_|_| |_|\___|\__,_| |_.__/ \__, | |_.__/|_|  \__,_|\__,_|\__, | |___/\__\___|_| |_|   
--  / _(_)_  _____  __| | | |__  _   _  | |__  |___/ ___(_)_ __ ___   | |__  |___/_ __ _ __ ___ _ __ __ _ 
-- | |_| \ \/ / _ \/ _` | | '_ \| | | | | '_ \ / _` |_  / | '_ ` _ \  | '_ \ / _ \ '__| '__/ _ \ '__/ _` |
-- |  _| |>  <  __/ (_| | | |_) | |_| | | | | | (_| |/ /| | | | | | | | | | |  __/ |  | | |  __/ | | (_| |
-- |_| |_/_/\_\___|\__,_| |_.__/ \__, | |_| |_|\__,_/___|_|_| |_| |_| |_| |_|\___|_|  |_|  \___|_|  \__,_|
--                               |___/
--   

-- ================================================================================================
--
--  THE GYMS THIS RESOURCE SHIPS WITH
--
--  You do not have to touch this file. Everything you build in game with /gymcreator is saved in
--  the database, and that is how the resource is meant to be used -- placing machines by typing
--  coordinates is the slow way to do something the creator does in a couple of minutes.
--
--  What is here is so a fresh install has somewhere to walk into, and so that anybody who would
--  rather keep their gyms in a file instead of the database can.
--
--  A GYM IN THIS FILE IS A REAL GYM. It is loaded into the database on the first start and from
--  then on it can be bought, managed, sold and edited in the creator like any other.
--
--  MOST OF THESE ARE BUILT INSIDE A MAP, AND ONLY LOAD IF YOU HAVE IT. Each one names the resource
--  its map comes in on its `requires` line. On a server that does not have that resource the gym is
--  simply never created -- no blip pointing at an empty street corner -- and the console says which
--  gym it skipped and what it was waiting for. Muscle Sands is on a beach and needs nothing.
--
--  Everything ELSE about gyms -- who may use the creator, what a new gym starts with, reception
--  peds, blip colours, the job whitelist -- is in configs/gyms.lua.
--
--  GETTING WHAT YOU BUILT IN GAME INTO THIS FILE
--  Type gymexport in the SERVER CONSOLE. It writes every gym the server is running -- the ones from
--  this file and the ones built with /gymcreator, together -- into configs/exportedgyms.txt, in
--  exactly the shape below. Rename that file over this one and the whole server is in the config.
--  It is written as .txt on purpose: configs/*.lua is loaded automatically, so an export left in
--  there as .lua would be a second copy of every gym on the next restart.
--
-- ================================================================================================

Config.Gyms = {
	-- The key ("musclesands") is the gym id, it is what gets stored in the database.
	--
	-- label     = name shown in the interface and on the blip
	-- address   = line under the name, leave "" to let the resource read the street itself
	-- requires  = resource names the gym needs, leave the line out and the gym always loads
	-- mode      = "sale" a player can buy it, "city" the city runs it, "free" nobody pays anything
	-- price     = what it costs when mode is "sale", and what a sale back to the city is based on
	-- entry     = price of a single entry and how many minutes it lasts
	-- passes    = price of every pass length from Config.Gym.passdays, leave a length out to hide it
	-- points    = where the player interacts, all of them are optional except entry
	--   entry     = the front desk, this is also where the blip goes
	--   managment = where the owner manages the gym
	--   store     = the supplement store counter
	--   ped       = where the reception ped stands
	-- ped       = reception ped, set enabled to false to skip it
	-- blip      = map blip, set enabled to false to hide it
	-- markers   = the markers drawn on the points
	-- hours     = opening hours, set enabled to false and the gym never closes
	-- store     = supplement store on or off, separate = true gives it its own counter and needs
	--             the store point above, false folds it into the front desk
	-- machines  = machines that get placed for this gym
	--   type    = machine type from configs/machines.lua, NOT a model name
	--   coords  = where it stands
	--   heading = which way it faces
	--
	-- Machines that are already standing in the world (MLO props, furniture from another script)
	-- do not have to be listed, the world scanner picks them up and any machine inside a gym
	-- belongs to that gym.
	--
	-- A GYM THAT LIVES IN A MAP SHOULD SAY SO.
	--
	--   requires = {"prompt_gym"}
	--
	-- Name the resource the map comes in and the gym is only created on a server that has it. A gym
	-- that is already in the database from an install that DID have the map is left alone; this only
	-- ever decides whether a gym gets created, it never deletes one.
	--
	-- Installed is the test, not running. Resources come up in the order server.cfg lists them and a
	-- map can easily start after this one, so waiting for it to be started would throw gyms away on
	-- a server that has the map sitting right there.
	--
	-- Leave the line out entirely and the gym always loads, which is what Muscle Sands does -- it is
	-- on a beach and there is no map to have.

	["musclesands"] = {
		label = "Muscle Sands",
		address = "Goma St, Vespucci Beach",

		mode = "sale",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4500, [14] = 7900, [30] = 13500},

		points = {
			entry = vector3(-1207.04028, -1571.34167, 4.08895),
			managment = vector3(-1195.41284, -1577.27283, 4.10707),
			store = vector3(-1210.85999, -1573.23999, 4.61),
			ped = vector3(-1205.92004, -1570.02002, 4.61)
		},

		ped = {enabled = true, model = "a_m_y_musclbeac_01", heading = 125.0, anim = "clipboard"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = true},

		machines = {
			{type = "chestpress", coords = vector3(-1211.39587, -1563.24377, 3.60799), heading = 124.99672},
			{type = "pulldown", coords = vector3(-1208.10181, -1566.84131, 3.60789), heading = 125.0},
			{type = "pulldown", coords = vector3(-1209.66223, -1564.71106, 3.60631), heading = 125.0},
			{type = "legpress", coords = vector3(-1201.89392, -1564.66992, 3.60905), heading = 125.51778},
			{type = "legpress", coords = vector3(-1203.97754, -1566.07544, 3.60905), heading = 123.9807},
			{type = "cable", coords = vector3(-1202.44055, -1558.6803, 3.61726), heading = -55.0},
			{type = "bob", coords = vector3(-1194.39099, -1571.62964, 3.60946), heading = -147.55385},
			{type = "punchingbag", coords = vector3(-1196.67322, -1573.28699, 3.61278), heading = -111.99876},
			{type = "rowing", coords = vector3(-1203.35168, -1572.76099, 3.60821), heading = 125.48946},
			{type = "bench", coords = vector3(-1200.42712, -1577.22791, 3.60867), heading = 125.9361},
			{type = "thread", coords = vector3(-1196.96997, -1566.45142, 3.5449), heading = -53.62384},
			{type = "cardiostairs", coords = vector3(-1196.1156, -1567.88171, 3.6203), heading = -53.90327},
			{type = "bike", coords = vector3(-1199.12976, -1563.02063, 3.62092), heading = 122.73335},
			{type = "deadlift", coords = vector3(-1199.44788, -1579.6178, 3.60799), heading = 125.68064},
			{type = "chinupsmachine", coords = vector3(-1206.99011, -1568.68933, 3.60799), heading = -55.53874},
			{type = "leg", coords = vector3(-1200.17725, -1561.73254, 3.62035), heading = -55.59233},
			{type = "rowing", coords = vector3(-1202.5752, -1573.85022, 3.60821), heading = 125.48946},
			{type = "bench", coords = vector3(-1201.81934, -1575.30701, 3.60867), heading = 125.9361},
			{type = "bike", coords = vector3(-1198.42517, -1564.07361, 3.62092), heading = 125.72475},
			{type = "thread", coords = vector3(-1197.75159, -1565.3905, 3.5449), heading = -53.62384},
			{type = "cardiostairs", coords = vector3(-1195.34863, -1568.93347, 3.6203), heading = -53.90327},
			{type = "curlbarbell", coords = vector3(-1206.28015, -1556.17419, 3.61665), heading = -173.35094},
			{type = "barbell", coords = vector3(-1208.36987, -1556.7467, 3.61226), heading = -174.2097},
			{type = "jumprope", coords = vector3(-1210.15503, -1557.90393, 3.60801), heading = -146.90506},
			{type = "mat", coords = vector3(-1211.14575, -1560.02405, 3.60799), heading = 77.43699},
			{type = "chinupsmachine", coords = vector3(-1206.0918, -1569.99817, 3.60799), heading = -55.53873},
			{type = "chinups", coords = vector3(-1201.8689, -1567.02795, 3.61132), heading = -146.7271}
		}
	},

	["vespucci"] = {
		label = "Vespucci Gym",
		address = "Milton Rd / Hawick Ave, West Vinewood",
		requires = {"dr-realistic-gym-mlos"},

		mode = "sale",
		price = 400000,

		entry = {price = 800, minutes = 60},
		passes = {[14] = 6900, [30] = 11500},

		points = {
			entry = vector3(-535.74396, 42.28222, 44.08144),
			managment = vector3(-537.83887, 45.87957, 44.08144),
			store = vector3(-529.59467, 45.59912, 44.08144),
			ped = vector3(-535.99329, 44.13032, 44.08144)
		},

		ped = {enabled = true, model = "a_f_y_fitness_01", heading = 191.0, anim = "clipboard"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = true},

		machines = {
			{type = "chestpress", coords = vector3(-525.35474, 35.14146, 43.58145), heading = -94.5},
			{type = "legpress", coords = vector3(-524.41254, 28.22781, 43.58145), heading = 84.99169},
			{type = "pulldown", coords = vector3(-524.28241, 36.48571, 43.58145), heading = 175.5},
			{type = "bob", coords = vector3(-517.85724, 31.80695, 43.58145), heading = -108.33997},
			{type = "cable", coords = vector3(-517.70105, 28.81798, 43.58145), heading = -94.10225},
			{type = "cardiostairs", coords = vector3(-531.78461, 28.12136, 43.58145), heading = 85.5},
			{type = "cardiostairs", coords = vector3(-531.69348, 29.27888, 43.58145), heading = 85.5},
			{type = "thread", coords = vector3(-531.19946, 30.57263, 43.52579), heading = 85.82816},
			{type = "thread", coords = vector3(-531.09558, 31.99763, 43.52579), heading = 85.82816},
			{type = "bike", coords = vector3(-525.96429, 27.74513, 43.58144), heading = -3.47798},
			{type = "bike", coords = vector3(-527.12238, 27.81552, 43.58144), heading = -3.47798},
			{type = "rowing", coords = vector3(-522.80048, 28.14859, 43.58144), heading = 175.85718},
			{type = "leg", coords = vector3(-528.40515, 27.93999, 43.58144), heading = 175.71739},
			{type = "chinupsmachine", coords = vector3(-517.65314, 34.5199, 43.58144), heading = 86.42014},
			{type = "bench", coords = vector3(-522.91663, 35.40848, 43.58144), heading = 85.76348},
			{type = "deadlift", coords = vector3(-524.49902, 33.77908, 43.58144), heading = -4.60955},
			{type = "punchingbag", coords = vector3(-517.78357, 33.31236, 43.58144), heading = -91.36092},
			{type = "jumprope", coords = vector3(-519.42615, 27.25293, 43.60347), heading = -5.50537},
			{type = "curlbarbell", coords = vector3(-516.14807, 40.05239, 43.58144), heading = 86.2703},
			{type = "barbell", coords = vector3(-516.86731, 36.25571, 43.58144), heading = 85.65133},
			{type = "barbell", coords = vector3(-516.74298, 37.89026, 43.58144), heading = 85.65133},
			{type = "mat", coords = vector3(-521.12897, 27.86716, 43.58144), heading = -94.00964},
			{type = "bob", coords = vector3(-529.63422, 26.42065, 37.10455), heading = 172.02049},
			{type = "bob", coords = vector3(-530.901, 26.59823, 37.10455), heading = 172.02046},
			{type = "bob", coords = vector3(-528.34283, 26.23964, 37.10455), heading = 172.02042},
			{type = "punchingbag", coords = vector3(-526.97052, 25.95653, 37.10455), heading = 171.83374},
			{type = "punchingbag", coords = vector3(-525.64056, 25.80389, 37.10455), heading = 175.69209},
			{type = "punchingbag", coords = vector3(-524.34277, 25.70613, 37.10455), heading = 175.69209},
			{type = "punchingbag", coords = vector3(-523.00574, 25.60542, 37.10455), heading = 175.69209},
			{type = "bob", coords = vector3(-532.04602, 26.75875, 37.10455), heading = 172.0204},
			{type = "chinups", coords = vector3(-512.46667, 39.55088, 37.10455), heading = 83.37402}
		}
	},

	["davisavegym"] = {
		label = "Davis Ave Gym",
		address = "Davis Ave, Davis",
		requires = {"dr-realistic-gym-mlos"},

		mode = "sale",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4200, [14] = 8400, [30] = 18000},

		points = {
			entry = vector3(210.96593, -1523.48352, 28.79208),
			managment = vector3(206.74374, -1522.86707, 28.79208),
			ped = vector3(209.17599, -1523.396, 28.79208)
		},

		ped = {enabled = true, model = "a_f_y_fitness_01", heading = 295.0, anim = "deskclerk"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = false},

		machines = {
			{type = "thread", coords = vector3(216.6389, -1531.25903, 28.29208), heading = -51.07859},
			{type = "thread", coords = vector3(217.81096, -1532.71045, 28.29208), heading = -51.07857},
			{type = "thread", coords = vector3(218.81503, -1533.95386, 28.29208), heading = -51.07857},
			{type = "cardiostairs", coords = vector3(222.31311, -1537.90015, 28.29208), heading = -52.1819},
			{type = "cardiostairs", coords = vector3(223.08955, -1538.90051, 28.29208), heading = -52.1819},
			{type = "cardiostairs", coords = vector3(223.83191, -1539.85693, 28.29208), heading = -52.1819},
			{type = "bike", coords = vector3(224.69594, -1540.77844, 28.29208), heading = 126.88671},
			{type = "bike", coords = vector3(225.40431, -1541.72229, 28.29208), heading = 126.88669},
			{type = "bike", coords = vector3(226.19815, -1542.78003, 28.29208), heading = 126.88669},
			{type = "rowing", coords = vector3(225.85706, -1544.90051, 28.29208), heading = -56.75267},
			{type = "cable", coords = vector3(219.70816, -1548.46143, 28.29208), heading = -151.48424},
			{type = "bench", coords = vector3(216.2805, -1547.94507, 28.29208), heading = 128.2103},
			{type = "bench", coords = vector3(214.61952, -1545.83508, 28.29208), heading = 128.2103},
			{type = "chestpress", coords = vector3(217.58049, -1539.74438, 28.29208), heading = 39.17309},
			{type = "pulldown", coords = vector3(216.09392, -1537.8479, 28.29208), heading = -142.00601},
			{type = "deadlift", coords = vector3(220.43385, -1536.224, 28.29208), heading = -50.89494},
			{type = "legpress", coords = vector3(212.7807, -1533.62329, 28.29208), heading = -52.39611},
			{type = "chinupsmachine", coords = vector3(222.59036, -1546.10876, 28.29208), heading = 34.19217},
			{type = "bob", coords = vector3(213.0463, -1543.24084, 28.29208), heading = 122.95322},
			{type = "punchingbag", coords = vector3(211.69363, -1541.95447, 28.29208), heading = 124.32056},
			{type = "leg", coords = vector3(216.04979, -1539.59766, 28.29208), heading = -53.02339},
			{type = "barbell", coords = vector3(209.76703, -1540.70801, 28.29208), heading = -52.72718},
			{type = "curlbarbell", coords = vector3(208.16966, -1538.87231, 28.29208), heading = -50.72449},
			{type = "jumprope", coords = vector3(220.2366, -1543.37463, 28.29208), heading = -142.44862},
			{type = "mat", coords = vector3(209.45396, -1536.42896, 28.29208), heading = -53.36564},
			{type = "mat", coords = vector3(210.91432, -1535.33228, 28.29208), heading = -53.36563},
			{type = "bob", coords = vector3(213.72046, -1515.02698, 21.81704), heading = -57.35081},
			{type = "bob", coords = vector3(214.48044, -1516.01917, 21.81704), heading = -57.35079},
			{type = "bob", coords = vector3(215.30612, -1517.05981, 21.81704), heading = -57.35079},
			{type = "bob", coords = vector3(216.20053, -1518.26196, 21.81704), heading = -57.35079},
			{type = "bob", coords = vector3(216.96989, -1519.19421, 21.81704), heading = -57.35079},
			{type = "punchingbag", coords = vector3(217.86255, -1520.19653, 21.81704), heading = -51.56769},
			{type = "punchingbag", coords = vector3(218.77513, -1521.34668, 21.81704), heading = -51.56769},
			{type = "punchingbag", coords = vector3(219.67041, -1522.47498, 21.81704), heading = -51.56769},
			{type = "punchingbag", coords = vector3(220.52489, -1523.55188, 21.81704), heading = -51.56769}
		}
	},

	["chumashgym"] = {
		label = "Chumash Gym",
		address = "Barbareno Rd, Chumash",
		requires = {"prompt_gym"},

		mode = "city",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4200, [14] = 8400, [30] = 18000},

		points = {
			entry = vector3(-3159.59814, 1185.39001, 20.22459),
			managment = vector3(-3159.2334, 1183.22009, 20.22459),
			ped = vector3(-3159.82886, 1183.96204, 20.22459)
		},

		ped = {enabled = true, model = "a_f_y_fitness_02", heading = 6.0, anim = "deskclerk"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = false},

		machines = {
			{type = "barbell", coords = vector3(-3161.05615, 1167.4696, 19.75264), heading = -4.67566},
			{type = "deadlift", coords = vector3(-3161.55908, 1177.36816, 19.75264), heading = 85.41621},
			{type = "chestpress", coords = vector3(-3161.73511, 1174.67041, 19.75264), heading = 85.71484},
			{type = "pulldown", coords = vector3(-3161.50781, 1172.57861, 19.75264), heading = 85.0842},
			{type = "bench", coords = vector3(-3161.66235, 1170.57007, 19.75264), heading = 86.28205},
			{type = "bob", coords = vector3(-3157.35669, 1176.53442, 19.75264), heading = -7.11808},
			{type = "cardiostairs", coords = vector3(-3159.06079, 1167.45569, 19.75264), heading = 176.76396},
			{type = "rowing", coords = vector3(-3157.93164, 1167.6521, 19.75264), heading = 175.22653},
			{type = "bike", coords = vector3(-3156.85889, 1167.35815, 19.75264), heading = -4.46732},
			{type = "legpress", coords = vector3(-3152.92285, 1167.59229, 19.75264), heading = 118.65154},
			{type = "chinups", coords = vector3(-3151.61084, 1175.17981, 19.75264), heading = 82.70587},
			{type = "leg", coords = vector3(-3151.89966, 1172.68823, 19.75264), heading = -93.42207},
			{type = "thread", coords = vector3(-3155.61401, 1167.52869, 19.75264), heading = 177.62978},
			{type = "chinupsmachine", coords = vector3(-3152.11304, 1170.67261, 19.75264), heading = 87.54977},
			{type = "curlbarbell", coords = vector3(-3162.45239, 1168.55725, 19.75264), heading = -92.72785},
			{type = "mat", coords = vector3(-3154.86499, 1171.85291, 19.75264), heading = -95.38857},
			{type = "mat", coords = vector3(-3157.08057, 1172.06934, 19.75264), heading = -95.38857},
			{type = "jumprope", coords = vector3(-3158.94287, 1172.80212, 19.75264), heading = -94.61011},
			{type = "punchingbag", coords = vector3(-3160.03687, 1180.72351, 19.75264), heading = -3.4147},
			{type = "punchingbag", coords = vector3(-3139.05762, 1182.03052, 19.72459), heading = -95.3711},
			{type = "bob", coords = vector3(-3141.37842, 1179.55664, 19.72459), heading = 177.77998},
			{type = "bob", coords = vector3(-3142.86182, 1179.61243, 19.72459), heading = 177.77998},
			{type = "punchingbag", coords = vector3(-3139.29663, 1180.32642, 19.74531), heading = -95.3711}
		}
	},

	["dcfitness"] = {
		label = "DC Fitness",
		address = "La Puerta Fwy, Little Seoul",
		requires = {"dc_fitness"},

		mode = "city",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4200, [14] = 8400, [30] = 18000},

		points = {
			entry = vector3(-515.54095, -607.16577, 34.21291),
			managment = vector3(-515.93005, -604.06049, 34.21291),
			ped = vector3(-515.41541, -605.50732, 34.21291)
		},

		ped = {enabled = true, model = "a_f_y_fitness_01", heading = 190.0, anim = "clipboard"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = false},

		machines = {
			{type = "cable", coords = vector3(-532.47119, -605.43005, 34.83434), heading = -88.83369},
			{type = "legpress", coords = vector3(-536.14813, -603.67926, 34.83434), heading = -88.71951},
			{type = "legpress", coords = vector3(-537.95752, -603.71259, 34.83434), heading = -88.7195},
			{type = "legpress", coords = vector3(-539.7038, -603.75415, 34.83434), heading = -88.7195},
			{type = "pulldown", coords = vector3(-542.22992, -604.34949, 34.83434), heading = 0.58412},
			{type = "pulldown", coords = vector3(-543.9809, -604.36737, 34.83434), heading = 0.58412},
			{type = "chestpress", coords = vector3(-546.14685, -603.91498, 34.83434), heading = 1.30984},
			{type = "chestpress", coords = vector3(-548.37909, -603.96606, 34.83434), heading = 1.30984},
			{type = "bench", coords = vector3(-551.04944, -604.59888, 34.83434), heading = 0.97138},
			{type = "bench", coords = vector3(-553.55225, -604.64136, 34.83434), heading = 0.97138},
			{type = "bench", coords = vector3(-556.0683, -604.68402, 34.83434), heading = 0.97138},
			{type = "deadlift", coords = vector3(-558.97418, -604.51831, 34.83434), heading = 0.33111},
			{type = "deadlift", coords = vector3(-561.69305, -604.534, 34.83434), heading = 0.33111},
			{type = "leg", coords = vector3(-564.9082, -604.87476, 34.83434), heading = 2.59209},
			{type = "leg", coords = vector3(-566.57111, -604.95007, 34.83434), heading = 2.59209},
			{type = "leg", coords = vector3(-568.37115, -605.03156, 34.83434), heading = 2.59209},
			{type = "chinups", coords = vector3(-572.62439, -607.5318, 34.83434), heading = -91.44905},
			{type = "chinups", coords = vector3(-572.54938, -604.5675, 34.83434), heading = -91.44904},
			{type = "curlbarbell", coords = vector3(-569.73029, -601.71484, 34.83434), heading = -179.31616},
			{type = "curlbarbell", coords = vector3(-567.86823, -601.69263, 34.83434), heading = -179.31616},
			{type = "curlbarbell", coords = vector3(-565.94702, -601.66974, 34.83434), heading = -179.31616},
			{type = "curlbarbell", coords = vector3(-564.005, -601.64661, 34.83434), heading = -179.31616},
			{type = "curlbarbell", coords = vector3(-561.9696, -601.62231, 34.83434), heading = -179.31616},
			{type = "barbell", coords = vector3(-559.93823, -602.03583, 34.83434), heading = -179.90492},
			{type = "barbell", coords = vector3(-558.13824, -602.03284, 34.83434), heading = -179.90489},
			{type = "barbell", coords = vector3(-556.24628, -602.02972, 34.83434), heading = -179.90486},
			{type = "barbell", coords = vector3(-554.07935, -602.02612, 34.83434), heading = -179.90483},
			{type = "barbell", coords = vector3(-551.96344, -602.02264, 34.83434), heading = -179.90482},
			{type = "thread", coords = vector3(-572.54803, -602.67145, 39.01804), heading = 0.29608},
			{type = "thread", coords = vector3(-571.3064, -602.66498, 39.01804), heading = 0.29608},
			{type = "thread", coords = vector3(-569.91302, -602.65778, 39.01804), heading = 0.29608},
			{type = "thread", coords = vector3(-568.4317, -602.65009, 39.01804), heading = 0.29608},
			{type = "thread", coords = vector3(-566.86328, -602.64197, 39.01804), heading = 0.29608},
			{type = "thread", coords = vector3(-565.41418, -602.63446, 39.01804), heading = 0.29608},
			{type = "cardiostairs", coords = vector3(-564.07019, -602.21112, 39.018), heading = 0.296},
			{type = "cardiostairs", coords = vector3(-562.69733, -602.20398, 39.018), heading = 0.296},
			{type = "cardiostairs", coords = vector3(-561.48224, -602.19769, 39.018), heading = 0.296},
			{type = "cardiostairs", coords = vector3(-560.15796, -602.1908, 39.018), heading = 0.296},
			{type = "cardiostairs", coords = vector3(-558.76172, -602.18353, 39.018), heading = 0.296},
			{type = "cardiostairs", coords = vector3(-557.3515, -602.17621, 39.018), heading = 0.296},
			{type = "cardiostairs", coords = vector3(-555.90485, -602.1687, 39.018), heading = 0.296},
			{type = "bike", coords = vector3(-554.63, -602.10278, 39.018), heading = -179.56447},
			{type = "bike", coords = vector3(-553.26038, -602.09235, 39.018), heading = -179.56447},
			{type = "bike", coords = vector3(-551.86835, -602.08173, 39.018), heading = -179.56447},
			{type = "bike", coords = vector3(-550.53741, -602.07159, 39.018), heading = -179.56447},
			{type = "bike", coords = vector3(-549.20435, -602.06146, 39.018), heading = -179.56447},
			{type = "bike", coords = vector3(-547.94635, -602.05188, 39.018), heading = -179.56447},
			{type = "rowing", coords = vector3(-546.45538, -602.84003, 39.01804), heading = -0.13058},
			{type = "rowing", coords = vector3(-545.04486, -602.84326, 39.01804), heading = -0.13058},
			{type = "rowing", coords = vector3(-543.28711, -602.84729, 39.01804), heading = -0.13058},
			{type = "rowing", coords = vector3(-541.63202, -602.85107, 39.01804), heading = -0.13058},
			{type = "rowing", coords = vector3(-540.16486, -602.85443, 39.01804), heading = -0.13058},
			{type = "rowing", coords = vector3(-538.54626, -602.85815, 39.01804), heading = -0.13058},
			{type = "chinupsmachine", coords = vector3(-536.6369, -602.36945, 39.01804), heading = 179.89708},
			{type = "chinupsmachine", coords = vector3(-535.20508, -602.37201, 39.01804), heading = 179.89705},
			{type = "chinupsmachine", coords = vector3(-533.49731, -602.37512, 39.01804), heading = 179.89702},
			{type = "jumprope", coords = vector3(-572.68591, -582.49506, 34.83434), heading = -179.8037},
			{type = "jumprope", coords = vector3(-580.48029, -583.00909, 34.83434), heading = -1.84568},
			{type = "bob", coords = vector3(-571.711, -600.45624, 39.01804), heading = -173.12924},
			{type = "bob", coords = vector3(-573.17883, -600.44629, 39.01804), heading = 174.63051},
			{type = "bob", coords = vector3(-574.41547, -600.40344, 39.01804), heading = 174.63048},
			{type = "bob", coords = vector3(-575.7182, -600.42352, 39.01804), heading = 174.63046},
			{type = "punchingbag", coords = vector3(-581.99756, -581.75879, 39.01804), heading = 2.07834},
			{type = "punchingbag", coords = vector3(-580.47375, -581.75323, 39.01804), heading = 2.07834},
			{type = "punchingbag", coords = vector3(-579.01495, -581.70032, 39.01804), heading = 2.07834},
			{type = "punchingbag", coords = vector3(-577.56891, -581.64783, 39.01804), heading = 2.07834},
			{type = "punchingbag", coords = vector3(-576.01428, -581.59143, 39.01804), heading = 2.07834},
			{type = "punchingbag", coords = vector3(-574.4256, -581.53375, 39.01804), heading = 2.07834},
			{type = "punchingbag", coords = vector3(-572.88171, -581.47772, 39.01804), heading = 2.07834},
			{type = "punchingbag", coords = vector3(-571.36426, -581.42267, 39.01804), heading = 2.07834}
		}
	},

	["groovegym"] = {
		label = "Groove Gym",
		address = "Davis Ave / Strawberry Ave, Chamberlain Hills",
		requires = {"prompt_gym"},

		mode = "city",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4200, [14] = 8400, [30] = 18000},

		points = {
			entry = vector3(-170.84572, -1743.61572, 32.18287),
			managment = vector3(-169.64908, -1741.61182, 32.18287),
			ped = vector3(-169.53708, -1742.51379, 32.18287)
		},

		ped = {enabled = true, model = "a_m_y_musclbeac_01", heading = 166.0, anim = "deskclerk"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = false},

		machines = {
			{type = "punchingbag", coords = vector3(-183.59534, -1727.99634, 31.70359), heading = 57.12825},
			{type = "punchingbag", coords = vector3(-184.3494, -1728.98218, 31.70359), heading = 45.27069},
			{type = "deadlift", coords = vector3(-165.51385, -1724.97144, 31.71092), heading = 0.35443},
			{type = "chinups", coords = vector3(-161.07538, -1728.33704, 31.71092), heading = -41.49346},
			{type = "bike", coords = vector3(-163.79962, -1736.82068, 31.71092), heading = -128.47189},
			{type = "thread", coords = vector3(-162.90274, -1735.12256, 31.71092), heading = -129.71169},
			{type = "barbell", coords = vector3(-171.63628, -1730.78552, 31.71092), heading = -129.88478},
			{type = "curlbarbell", coords = vector3(-170.63762, -1729.17126, 31.71092), heading = -130.39122},
			{type = "chinupsmachine", coords = vector3(-160.09634, -1732.91125, 31.71092), heading = 50.11185},
			{type = "jumprope", coords = vector3(-167.18306, -1734.57886, 31.71092), heading = -36.30195},
			{type = "mat", coords = vector3(-163.28169, -1729.99084, 31.71092), heading = 136.63254},
			{type = "mat", coords = vector3(-164.26015, -1731.09875, 31.71092), heading = 136.63254},
			{type = "bench", coords = vector3(-163.21552, -1726.60327, 31.71092), heading = -39.55459},
			{type = "bob", coords = vector3(-181.81656, -1727.82068, 31.68287), heading = 16.90387},
			{type = "pulldown", coords = vector3(-168.39594, -1728.45105, 31.71092), heading = 49.5696},
			{type = "leg", coords = vector3(-165.78468, -1739.57654, 31.71092), heading = -133.62878},
			{type = "rowing", coords = vector3(-161.92436, -1733.87646, 31.71092), heading = -129.15417},
			{type = "cardiostairs", coords = vector3(-164.89268, -1738.05444, 31.71092), heading = -126.89621},
			{type = "chestpress", coords = vector3(-167.61588, -1726.17566, 31.71092), heading = 49.77831},
			{type = "legpress", coords = vector3(-159.10072, -1730.42017, 31.71092), heading = -173.91489}
		}
	},

	["musclegym"] = {
		label = "Muscle Gym",
		address = "West Eclipse Blvd / South Mo Milton Dr, Rockford Hills",
		requires = {"k4mb1-gym"},

		mode = "free",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4200, [14] = 8400, [30] = 18000},

		points = {
			entry = vector3(-764.49188, 250.14897, 75.17744),
			managment = vector3(-763.27301, 253.63297, 75.17744),
			ped = vector3(-764.34619, 252.32259, 75.17744)
		},

		ped = {enabled = true, model = "a_f_y_fitness_01", heading = 211.0, anim = "deskclerk"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = false},

		machines = {
			{type = "thread", coords = vector3(-783.2489, 237.20038, 74.70625), heading = 101.35725},
			{type = "thread", coords = vector3(-783.48523, 238.37688, 74.70625), heading = 101.35724},
			{type = "thread", coords = vector3(-783.72156, 239.55338, 74.70625), heading = 101.35724},
			{type = "cardiostairs", coords = vector3(-784.16711, 240.75439, 74.67744), heading = 101.65337},
			{type = "cardiostairs", coords = vector3(-784.40948, 241.92966, 74.67744), heading = 101.65337},
			{type = "cardiostairs", coords = vector3(-784.65186, 243.10492, 74.67744), heading = 101.65336},
			{type = "rowing", coords = vector3(-784.33862, 244.36494, 74.67744), heading = 100.18362},
			{type = "rowing", coords = vector3(-784.55078, 245.54604, 74.67744), heading = 100.18362},
			{type = "jumprope", coords = vector3(-779.65411, 238.09944, 74.67744), heading = 12.53697},
			{type = "mat", coords = vector3(-782.13776, 253.26538, 74.67744), heading = -79.48576},
			{type = "mat", coords = vector3(-780.58618, 253.50899, 74.67744), heading = -79.48576},
			{type = "chinupsmachine", coords = vector3(-779.59973, 249.27429, 74.67744), heading = 101.5738},
			{type = "chinupsmachine", coords = vector3(-778.69586, 244.86055, 74.67744), heading = 101.57378},
			{type = "cable", coords = vector3(-746.77374, 257.95944, 74.67744), heading = -169.5106},
			{type = "chestpress", coords = vector3(-742.91937, 258.60373, 74.67744), heading = -167.8931},
			{type = "pulldown", coords = vector3(-741.04962, 259.63669, 74.716), heading = -167.89297},
			{type = "deadlift", coords = vector3(-739.06543, 259.55054, 74.67744), heading = -168.2473},
			{type = "legpress", coords = vector3(-750.30341, 270.73724, 74.67744), heading = -77.89314},
			{type = "legpress", coords = vector3(-748.67633, 271.08875, 74.67744), heading = -77.89314},
			{type = "bench", coords = vector3(-746.53949, 271.52069, 74.67744), heading = 11.75401},
			{type = "bench", coords = vector3(-744.1062, 272.02698, 74.67744), heading = 11.75401},
			{type = "barbell", coords = vector3(-742.10559, 270.39398, 74.67744), heading = 124.78404},
			{type = "curlbarbell", coords = vector3(-739.47766, 265.88821, 74.67744), heading = 117.34293},
			{type = "bob", coords = vector3(-739.10181, 264.11868, 74.67744), heading = -81.84435},
			{type = "punchingbag", coords = vector3(-738.74042, 262.57272, 74.67744), heading = -80.03175},
			{type = "chinups", coords = vector3(-745.92395, 266.11478, 74.67744), heading = 11.62589},
			{type = "chinups", coords = vector3(-745.17029, 263.64792, 74.67744), heading = -168.39279},
			{type = "leg", coords = vector3(-750.27429, 265.57944, 74.67744), heading = 100.00358},
			{type = "bike", coords = vector3(-785.48401, 247.839, 74.677), heading = -79.18063},
			{type = "bike", coords = vector3(-785.25873, 246.66034, 74.677), heading = -79.18063}
		}
	},

	["pumprun"] = {
		label = "Pump & Run",
		address = "Boulevard Del Perro / Boulevard Del Perro, Rockford Hills",
		requires = {"lks_gym"},

		mode = "city",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4200, [14] = 8400, [30] = 18000},

		points = {
			entry = vector3(-1254.04224, -354.58139, 36.45958),
			managment = vector3(-1256.6842, -354.91171, 36.45958),
			ped = vector3(-1255.19849, -355.24524, 36.45958)
		},

		ped = {enabled = true, model = "a_f_y_yoga_01", heading = 314.0, anim = "deskclerk"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = false},

		machines = {
			{type = "punchingbag", coords = vector3(-1269.41296, -355.401, 35.95958), heading = 36.19941},
			{type = "punchingbag", coords = vector3(-1270.50403, -356.21725, 35.95958), heading = 42.26003},
			{type = "punchingbag", coords = vector3(-1271.33801, -357.5033, 35.95958), heading = 57.9723},
			{type = "thread", coords = vector3(-1265.53101, -355.46494, 36.00235), heading = -154.6922},
			{type = "bike", coords = vector3(-1263.02698, -354.36734, 35.99986), heading = 28.91537},
			{type = "bike", coords = vector3(-1262.20117, -353.91806, 35.99986), heading = 28.91537},
			{type = "thread", coords = vector3(-1264.2251, -354.77347, 36.00235), heading = -149.18336},
			{type = "cable", coords = vector3(-1261.2959, -360.8952, 35.95958), heading = -61.92512},
			{type = "pulldown", coords = vector3(-1264.08875, -369.83722, 35.9982), heading = -151.12302},
			{type = "leg", coords = vector3(-1256.81323, -359.41229, 35.99582), heading = -64.75463},
			{type = "deadlift", coords = vector3(-1257.77515, -357.35486, 35.95958), heading = -63.2999},
			{type = "barbell", coords = vector3(-1258.79968, -355.26758, 35.95958), heading = 119.02908},
			{type = "chinups", coords = vector3(-1270.68188, -362.89752, 35.95958), heading = -63.4853},
			{type = "cardiostairs", coords = vector3(-1266.56567, -356.19464, 35.95958), heading = -153.3714},
			{type = "legpress", coords = vector3(-1261.50879, -369.92358, 35.95958), heading = 119.55497},
			{type = "jumprope", coords = vector3(-1265.55713, -360.48959, 35.95958), heading = -150.80315},
			{type = "rowing", coords = vector3(-1257.72058, -366.77179, 35.95958), heading = -148.87509},
			{type = "bench", coords = vector3(-1259.79919, -367.78491, 35.95958), heading = -152.1076},
			{type = "chinupsmachine", coords = vector3(-1269.59424, -364.94745, 35.95958), heading = -60.60594},
			{type = "chestpress", coords = vector3(-1268.6571, -366.49658, 35.95958), heading = 119.16124},
			{type = "mat", coords = vector3(-1263.49585, -364.42935, 35.95958), heading = -149.6626},
			{type = "bob", coords = vector3(-1271.68286, -360.74866, 35.95958), heading = 102.85979},
			{type = "bob", coords = vector3(-1271.52368, -359.21414, 35.95958), heading = 80.40253},
			{type = "curlbarbell", coords = vector3(-1268.52832, -369.42813, 35.95958), heading = -59.35436},
			{type = "mat", coords = vector3(-1264.26514, -363.11786, 35.95958), heading = -149.6626}
		}
	},

	["vinewoodgym"] = {
		label = "Vinewood Gym",
		address = "Eclipse Blvd, West Vinewood",
		requires = {"prompt_gym"},

		mode = "city",
		price = 500000,

		entry = {price = 1000, minutes = 60},
		passes = {[7] = 4200, [14] = 8400, [30] = 18000},

		points = {
			entry = vector3(-485.46695, 270.03439, 82.81631),
			managment = vector3(-483.0899, 270.06888, 82.81631),
			store = vector3(-487.18338, 272.89365, 82.81631),
			ped = vector3(-484.04468, 269.70859, 82.81631)
		},

		ped = {enabled = true, model = "a_f_y_fitness_02", heading = 97.0, anim = "deskclerk"},
		blip = {enabled = true, sprite = 311, color = 47, scale = 0.8, display = 4},
		markers = {enabled = true, type = 1, color = "#ff66ff"},
		hours = {enabled = false, open = 6, close = 23},
		store = {enabled = true, separate = true},

		machines = {
			{type = "chinupsmachine", coords = vector3(-482.3887, 284.45618, 82.31631), heading = -97.55587},
			{type = "deadlift", coords = vector3(-476.13776, 272.16837, 82.34435), heading = 83.25063},
			{type = "pulldown", coords = vector3(-476.36526, 268.00381, 82.34435), heading = 175.00768},
			{type = "legpress", coords = vector3(-467.03275, 275.96979, 82.34435), heading = -142.47002},
			{type = "barbell", coords = vector3(-480.2612, 268.04245, 82.34435), heading = -8.36862},
			{type = "curlbarbell", coords = vector3(-478.452, 267.6062, 82.34435), heading = -5.36502},
			{type = "bench", coords = vector3(-474.39709, 267.71432, 82.34435), heading = 172.61009},
			{type = "leg", coords = vector3(-472.59915, 267.34164, 82.34435), heading = 173.5414},
			{type = "chinups", coords = vector3(-470.08136, 267.15866, 82.34435), heading = 171.45615},
			{type = "mat", coords = vector3(-471.80972, 270.51981, 82.34435), heading = 171.90898},
			{type = "mat", coords = vector3(-471.59491, 272.07916, 82.34435), heading = 171.90895},
			{type = "chestpress", coords = vector3(-467.67993, 268.80423, 82.34435), heading = -94.65173},
			{type = "rowing", coords = vector3(-469.7113, 276.30051, 82.34435), heading = -7.56601},
			{type = "cardiostairs", coords = vector3(-471.271, 276.5654, 82.34435), heading = -6.78291},
			{type = "thread", coords = vector3(-473.20135, 276.84528, 82.34435), heading = -5.68343},
			{type = "bike", coords = vector3(-475.00418, 277.47781, 82.34435), heading = 172.96735},
			{type = "cable", coords = vector3(-479.63126, 289.31073, 82.33703), heading = -7.18319},
			{type = "jumprope", coords = vector3(-469.95468, 270.81726, 82.34435), heading = -92.40683},
			{type = "punchingbag", coords = vector3(-467.3121, 270.25412, 82.34435), heading = -100.29136},
			{type = "punchingbag", coords = vector3(-467.02539, 271.68048, 82.34435), heading = -95.84776},
			{type = "punchingbag", coords = vector3(-466.80783, 273.392, 82.34435), heading = -95.84777},
			{type = "bob", coords = vector3(-478.32764, 286.35132, 82.34435), heading = -99.53205},
			{type = "bob", coords = vector3(-478.53687, 284.86166, 82.34435), heading = -99.53206}
		}
	}

}

Config.GymsOverwrite = false -- Rewrite the layout of the gyms above from this file on every start.
--
-- LEAVE THIS FALSE. True means the file wins over the database every restart, so a gym somebody
-- built in the creator is thrown away the next time the server comes up. Ownership, the money in
-- the till and whether the doors are locked always stay in the database either way -- only the
-- layout is refreshed. Turn it on deliberately, for one restart, when the layout in this file is
-- the one you want and the one in the database is not.
