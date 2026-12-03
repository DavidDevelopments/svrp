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

Config.Gym = {
	-- Default values a brand new gym starts with in the creator.
	defaultprice = 500000, -- Asking price of a gym that is put up for sale
	defaultentryprice = 1000, -- Price of a single entry
	defaultentryminutes = 60, -- How long a single entry lasts in minutes

	sellpercent = 45, -- Percent of the gym price the owner gets back when he sells it back to the city
	taxpercent = 0, -- Percent of every payment that never reaches the gym balance (0 turns tax off)

	passdays = {7, 14, 30}, -- Pass lengths the owner can offer, in days
	passprice = 600, -- Price per day used to fill in a new pass when a gym is created

	maxentryprice = 5000, -- Most an owner may charge for a single entry
	maxpassprice = 500000, -- Most an owner may charge for a pass
	maxitemprice = 100000, -- Most an owner may charge for one supplement

	-- MOST MACHINES ONE GYM CAN HAVE. This is the one that stops you adding more.
	--
	-- Not to be confused with Config.MaxMachinesPerReport in config.lua, which sounds like the same
	-- thing and is not: that one is how many a client may register in one network message, and
	-- raising it does nothing about this. Both shipped at 60, in two different files, which is a
	-- good way to spend an evening changing the wrong number.
	maxmachines = 100,
	maxnamelength = 40, -- Longest gym name the creator accepts

	entrydistance = 2.0, -- How close the player has to be to the entry point
	managmentdistance = 1.6, -- How close the player has to be to the management point
	storedistance = 1.6, -- How close the player has to be to the supplement store point

	defaultpedmodel = "a_m_y_musclbeac_01", -- Ped used when a gym has no model set, or the one it has
	-- does not exist on this server. The creator lets people type any model name, so this is the net.
	-- It has to be a model that really exists or no reception ped will ever appear anywhere.

	markersize = vector3(0.6, 0.6, 0.4), -- Size of the point markers
	markerdistance = 12.0, -- Distance at which the point markers start to draw

	gymradius = 35.0, -- Machines standing this close to the entry point count as part of the gym,
	-- even when the owner never placed them through the creator (MLO props, furniture from other scripts)

	visitkeepdays = 30, -- How long visits and earnings are kept for the statistics
	nearbydistance = 12.0 -- Range used to list players for a gym transfer
}

Config.GymWhitelist = {
	-- The creator can keep a gym for certain jobs only. The job names are whatever your framework
	-- calls them and they are read through GetPlayerJobRTX() in server/other.lua, so a server with
	-- its own job system only has to change that one function.
	enabled = true -- Set to false and the whitelist section is ignored everywhere
}

Config.GymPeds = {
	-- Ped models the creator offers for the reception ped. Every one of these is a stock GTA V ped,
	-- so they work on a server with no addon peds at all.
	--
	-- You can type any model name you like in the creator, it does not have to be from this list. But
	-- if the name does not exist in the game, nothing spawns and there is no way to tell that from an
	-- empty floor -- so the resource checks them on start and prints the bad ones in the console.
	"a_m_y_musclbeac_01",
	"a_m_y_musclbeac_02",
	"a_f_y_fitness_01",
	"a_f_y_fitness_02",
	"a_m_y_yoga_01",
	"a_f_y_yoga_01",
	"a_m_m_golfer_01",
	"a_m_y_stbla_01"
}

Config.GymPedAnims = {
	-- What the reception ped does while it stands there. The owner picks one of these in the creator,
	-- so a boxing gym and a yoga studio do not have to have the same person behind the desk.
	--
	-- id        = what gets saved with the gym. Keep it stable: renaming an id makes every gym that
	--             already uses it fall back to the first entry in this list.
	-- name      = what the creator shows in the dropdown
	-- scenario  = a GTA scenario name. The easy one, the game handles the whole loop by itself.
	-- dict/anim = a looping animation instead. Use these two INSTEAD of scenario, not as well as it.
	--
	-- Every scenario and every animation below is one this server already has. The animations were
	-- taken from dpemotes (client/AnimationList.lua), so if you want more, that file is full of them
	-- -- look for the ones with EmoteLoop = true, an idle that does not loop stops after one play.
	--
	-- Adding your own is just another block here. Nothing else needs changing.

	{id = "clipboard", name = "Clipboard", scenario = "WORLD_HUMAN_CLIPBOARD"},
	{id = "deskclerk", name = "Behind the counter", dict = "missclothing", anim = "idle_storeclerk"},
	{id = "keeper", name = "Shopkeeper", dict = "misshair_shop@hair_dressers", anim = "keeper_base"},
	{id = "typing", name = "Typing", dict = "anim@heists@prison_heistig1_p1_guard_checks_bus", anim = "loop"},

	{id = "idle", name = "Standing", dict = "anim@heists@heist_corona@team_idles@male_a", anim = "idle"},
	{id = "idlefemale", name = "Standing (female)", dict = "anim@heists@heist_corona@team_idles@female_a", anim = "idle"},
	{id = "crossarms", name = "Arms crossed", dict = "amb@world_human_hang_out_street@female_arms_crossed@idle_a", anim = "idle_a"},
	{id = "guard", name = "Guard", scenario = "WORLD_HUMAN_GUARD_STAND"},
	{id = "impatient", name = "Impatient", scenario = "WORLD_HUMAN_STAND_IMPATIENT"},
	{id = "phone", name = "On the phone", scenario = "WORLD_HUMAN_STAND_MOBILE"},
	{id = "smoking", name = "Smoking", scenario = "WORLD_HUMAN_SMOKING"},

	{id = "leaning", name = "Leaning", scenario = "WORLD_HUMAN_LEANING"},
	{id = "leanwall", name = "Leaning against a wall", dict = "amb@world_human_leaning@male@wall@back@foot_up@idle_a", anim = "idle_a"},

	{id = "muscle", name = "Flexing", scenario = "WORLD_HUMAN_MUSCLE_FLEX"},
	{id = "stretch", name = "Stretching", dict = "mini@triathlon", anim = "idle_e"},
	{id = "stretch2", name = "Stretching 2", dict = "mini@triathlon", anim = "idle_f"},
	{id = "punching", name = "Shadow boxing", dict = "rcmextreme2", anim = "loop_punching"},
	{id = "situps", name = "Sit-ups", dict = "amb@world_human_sit_ups@male@idle_a", anim = "idle_a"},
	{id = "yoga", name = "Yoga", scenario = "WORLD_HUMAN_YOGA"},
	{id = "yogaidle", name = "Yoga (floor)", dict = "timetable@denice@ig_1", anim = "idle_b"}
}

Config.GymBlipColors = {
	-- Blip colours the creator offers. The key is the GTA blip colour id, the value is the colour
	-- the interface paints the swatch with, so what the owner picks is what he sees on the map.
	["1"] = "#c1382b", ["2"] = "#5cb85c", ["3"] = "#3a6fb0", ["4"] = "#ffffff",
	["5"] = "#f1c40f", ["6"] = "#e07a3c", ["7"] = "#b57ad6", ["8"] = "#f08fbe",
	["17"] = "#e8a13a", ["18"] = "#7fb3e8", ["25"] = "#2f6f4f", ["27"] = "#d1477a",
	["38"] = "#3b6fd6", ["46"] = "#2ecc71", ["47"] = "#ff66ff", ["48"] = "#3ec6c6",
	["59"] = "#ff8c1a", ["63"] = "#7a5cc6", ["66"] = "#c3f53f", ["83"] = "#c96fd8"
}

-- The supplement list used to live here. It is in configs/supplements.lua now, because what an
-- item costs is the least interesting thing about it -- that file says what each one actually does
-- when the player takes it.


Config.GymPassItem = {
	-- The gym pass item. A gym can hand out this item instead of writing the pass to the database,
	-- which lets players give their pass to somebody else.
	defaultname = "gympass", -- Item name in your inventory
	defaultdays = 7, -- How many days the item is worth
	label = "Gym pass" -- Name shown in the interface
}

Config.MachineImages = {
	-- Picture shown for a machine in the creator's picker and on the exercise card.
	--
	-- Normally there is nothing to write here: a type uses html/img/machines/<type>.webp and that is
	-- the end of it. This is for the types that share a picture with another one, because a separate
	-- render of the same thing would be the same picture twice.
	--
	-- A type with no picture and no entry here falls back to the icon below, which is a flat symbol
	-- and looks nothing like the rest of the list.
	chinupsmachine = "img/machines/chinups.webp", -- the assisted version of the same bar
	barbellfree = "img/machines/barbell.webp", -- the same dumbbells, just not on a rack
	curlbarbellfree = "img/machines/curlbarbell.webp", -- the same curl bar, just not on a stand
	mat = "img/machines/pushups.webp" -- the mat, shown by the exercise most people buy it for

	-- The rope, the jumping jacks and the squats need nothing here: drop
	-- html/img/machines/<type>.webp in and they find it on their own. A line is only needed when
	-- the file is named after something other than the type.
}

Config.MachineIcons = {
	-- Fallback icon for the machine picker, only used when the machine has no picture at all.
	legpress = "fa-dumbbell",
	chestpress = "fa-dumbbell",
	pulldown = "fa-dumbbell",
	cable = "fa-dumbbell",
	leg = "fa-dumbbell",
	bench = "fa-dumbbell",
	deadlift = "fa-weight-hanging",
	barbell = "fa-weight-hanging",
	barbellfree = "fa-weight-hanging",
	curlbarbell = "fa-weight-hanging",
	curlbarbellfree = "fa-weight-hanging",
	pushups = "fa-person",
	situps = "fa-arrows-up-down", -- was fa-person as well, so the mat listed two identical icons
	chinups = "fa-person",
	chinupsmachine = "fa-person",
	thread = "fa-person-running",
	cardiostairs = "fa-stairs",
	bike = "fa-bicycle",
	rowing = "fa-water",
	punchingbag = "fa-hand-fist",
	bob = "fa-hand-fist",
	yoga = "fa-spa",
	jumprope = "fa-rotate",
	jumpingjack = "fa-child-reaching",
	squats = "fa-person-walking",
	mat = "fa-person"
}
