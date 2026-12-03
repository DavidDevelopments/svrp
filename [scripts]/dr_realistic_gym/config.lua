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
--  Dracula REALISTIC GYM SYSTEM
--
--  This file holds the settings you are most likely to change. Everything below is grouped and
--  numbered, and the sections are in the order people actually touch them: framework first,
--  looks second, keys third, and the machinery of the thing at the bottom where it belongs.
--
--  WHERE EVERYTHING ELSE LIVES
--
--    configs/defaultgyms.lua  the gyms a fresh install starts with. Everything you build in game
--                             with /gymcreator is saved in the database instead, so most servers
--                             never open this file
--    configs/gyms.lua         defaults for a new gym, price and pass limits, reception peds, blip
--                             colours, the job whitelist
--    configs/machines.lua     every machine: its model, its animations, where the player attaches,
--                             which weights it hands out. This is the file for adding a machine.
--    configs/exercises.lua    what each machine is like to play: minigame, weights, reps, stamina,
--                             energy, what it trains
--    configs/stats.lua        the stats themselves, levels, decay, energy, and training out in the
--                             world (running, swimming, diving)
--    configs/supplements.lua  what the store sells and what each item does
--    configs/cameras.lua      the camera angles for each machine
--    configs/integration.lua  the events other resources use to talk to this one, and the ones it
--                             fires back. Nothing a normal server has to open.
--    language/main.lua        every line of text the player sees
--    client/other.lua         what a stat DOES in game -- open source, edit freely
--    server/other.lua         money, inventory and jobs for your framework -- open source
--
--
-- ================================================================================================

Config = {}


-- ================================================================================================
--  1. FRAMEWORK
--
--  The only section you MUST get right. Everything else has a working default.
-- ================================================================================================

Config.Framework = "qbcore" -- "esx", "qbcore" or "standalone"
-- Pick one of the three names above. The block of the same name below is the only one that is
-- ever read -- if you run QBCore, nothing in the esx block matters and you can leave it alone.

Config.Frameworks = {
	esx = {
		resource = "es_extended", -- Name of your framework's resource folder
		playerloaded = "esx:playerLoaded", -- Event it fires once the player is fully loaded

		newversion = true, -- false only for ESX old enough to still hand the shared object out
		-- through an event instead of an export. On a current ESX this stays true; turning it off
		-- is what causes the old SharedObject errors, not what fixes them.

		getsharedobject = "esx:getSharedObject" -- The event above, used only when newversion is false
	},

	qbcore = {
		resource = "qb-core",
		playerloaded = "QBCore:Client:OnPlayerLoaded"
	},

	standalone = {
		playerloaded = "playerLoaded" -- Nothing fires this by itself. Trigger it from whatever your
		-- server uses to say a player is in, or the resource waits forever.
	}
}

Config.Inventory = {
	system = "ox", -- "ox" for ox_inventory, "framework" for the one your framework ships with

	qbnewversion = true -- QBCore only, and only with system = "framework". true for the newer
	-- qb-inventory, false for the old one. The two take their item arguments differently, and
	-- getting it wrong is silent -- items simply never arrive.
}
-- WHAT ACTUALLY MOVES ITEMS is server/other.lua. It is open source and it is the file to edit if
-- your inventory is not one of these -- these two lines only pick between the ones it already
-- knows.


-- ================================================================================================
--  2. LANGUAGE & INTERFACE
-- ================================================================================================

Config.Language = ({["ar"]="Arabic",["cs"]="Czech",["de"]="German",["en"]="English",["es"]="Spanish",["fr"]="French",["hu"]="Hungarian",["it"]="Italian",["ja"]="Japanese",["ko"]="Korean",["nl"]="Dutch",["pl"]="Polish",["pt"]="Portuguese",["ro"]="Romanian",["ru"]="Russian",["th"]="Thai",["tr"]="Turkish",["zh"]="Chinese"})[AdminConfigLanguage('en',{"ar","cs","de","en","es","fr","hu","it","ja","ko","nl","pl","pt","ro","ru","th","tr","zh"},{['zh-cn']='zh',['zh-tw']='zh',['pt-br']='pt'})] or 'English' -- UI language used by the script (English, German, Spanish, French, Czech, Polish, Portuguese, Italian, Russian, Turkish, Korean, Dutch, Chinese, Romanian, Hungarian, Thai, Japanese, Arabic) (located in language/<code>.lua and html/languages/<code>.json)

Config.InterfaceColor = "#ff66ff" -- The accent colour of the whole interface, in HEX

Config.Currency = "$" -- Currency symbol shown everywhere in the interface

Config.CurrencySuffix = false -- true prints it behind the amount instead: 100 $ rather than $100

Config.ExerciseHudSide = "right" -- Where the bar and the rep counter sit while he is training.
-- "right"   beside the exercise card, so he can watch himself train
-- "center"  along the bottom in the middle


-- ================================================================================================
--  3. INTERACTION & KEYS
-- ================================================================================================

Config.GymInteractionSystem = 5 -- How a prompt looks when he walks up to something.
-- 1 = custom interaction    2 = 3D text    3 = GTA Online style
-- 4 = floating help text    5 = Dracula prompt (matches the rest of this interface)

Config.Target = {
	enabled = true, -- true and everything is done through a target system instead of the prompt
	-- above. The keys below still work for getting off a machine and switching camera -- those
	-- happen while he is already on it, where there is nothing to look at.

	system = "interact", -- Which one: "qtarget", "qbtarget" or "oxtarget"

	resources = {interact = "interact", qtarget = "qtarget", qbtarget = "qb-target", oxtarget = "ox_target"}, -- Their folder names

	distance = 5.0, -- How far away a machine or a gym point can be looked at, in metres.
	-- MEASURED TO THE MIDDLE OF THE MACHINE, not to the part you are pointing at. A cable stack or
	-- a row of stairs is two metres long, so standing at one end and aiming at the other is already
	-- past a limit that sounds generous. This is not Config.MachineInteractDistance below -- that
	-- one is how close he has to STAND for the prompt, which is a different question with a
	-- different answer.

	icons = {
		machine = "fa-solid fa-dumbbell", -- A machine
		entry = "fa-solid fa-door-open", -- The front desk
		buy = "fa-solid fa-tag", -- The front desk of a gym that is for sale
		managment = "fa-solid fa-clipboard-list", -- The office
		store = "fa-solid fa-basket-shopping" -- The supplement counter
	}
}
-- The registering itself is in client/other.lua, in AddTargetZone and RemoveTargetZone. It is open
-- source, so a target system that is not one of these three is one function to add there.

Config.Keys = {
	-- Default interaction keys (used if you are NOT using a target system)
	machineuse = "E", -- Start using the machine you are standing next to
	machineexercise = "SPACE", -- Toggle between resting on the machine and actually exercising
	machinestop = "BACK", -- Get off the machine
	-- Switch camera while training, see Config.ExerciseCameras.
	--
	-- NOT V. V is the game's own change-view key, so pressing it did two things at once: it moved
	-- our shot on AND cycled GTA between third person, close and first person underneath. Half the
	-- time the two disagreed and the switch looked like it had gone wrong -- because it had.
	--
	-- The game's key is blocked while somebody is on a machine anyway (see GymBlockedControls in
	-- client/main.lua), so V would work now. It is still not the one to ship: a player who rebinds
	-- this back to V loses his view key inside a gym and has no idea why.
	camera = "CAPITAL", -- Caps Lock
}

-- ================================================================================================
--  4. COMMANDS
--
--  Rename any of these, or set one to "" and it is never registered at all.
-- ================================================================================================

Config.Integration = {
	-- The events another resource uses to talk to this one, and the ones it fires back, used to be
	-- in this file too. They are in configs/integration.lua now -- they are a developer's business,
	-- not a server owner's, and they were the longest thing in here.

	commands = {
		stats = "stats", -- Opens the player's training record
		creator = "gymcreator", -- Opens the gym creator (who may use it is section 5 below)
		workout = "workout" -- Train on the floor, see section 6
	}
}


-- ================================================================================================
--  5. WHO MAY BUILD GYMS
--
--  The gym creator places machines, moves reception desks, deletes gyms and takes them off their
--  owners. Nobody should reach it who is not meant to.
--
--  Three ways in, and they are checked in this order: ACE, then job, then identifier. Any one of
--  them saying yes is enough, so a server can hand it to its admins by ACE and to one builder by
--  his licence without those two having anything to do with each other.
--
--  `actions` is the same five everywhere:
--    create          make a new gym
--    edit            change one that exists -- machines, points, prices, the reception ped
--    delete          remove a gym completely
--    removeownership take a gym off the player who bought it
--    tp              teleport to a gym from the creator's list
--
--  SHIPPED WITH ACE ON AND NOTHING ELSE. Out of the box the creator belongs to whoever your
--  server.cfg gives gymcreator.use to, which on most servers is already the admin group:
--
--      add_ace group.admin gymcreator.use allow
--
--  The COMMAND that opens it is Config.Integration.commands.creator, in section 4 above.
-- ================================================================================================

Config.GymCreatorPermissions = {
	ace = {
		enabled = true, -- ACE permissions, set in your server.cfg
		permission = "gymcreator.use",
		actions = {create = true, edit = true, delete = true, removeownership = true, tp = true}
	},

	job = {
		enabled = true, -- Anybody holding this job
		name = "gym",
		actions = {create = true, edit = true, delete = true, removeownership = true, tp = true}
	},

	identifiers = {
		enabled = true, -- Named people, by licence, steam or discord id

		-- One entry per person. type is "license", "steam" or "discord", and value is the whole
		-- identifier including the part before the colon, exactly as the server prints it.
		--
		-- KEEP THIS LIST SHORT AND KEEP IT YOURS. An identifier left in here from somewhere else is
		-- a stranger who can delete every gym on the server.
		list = {
			{type = "license", value = "license:710c977c1753400e82fc7504a7e5e3112ba46f35", actions = {create = true, edit = true, delete = true, removeownership = true, tp = true}},
		}
	}
}


-- ================================================================================================
--  6. TRAINING ANYWHERE
--
--  Push ups, sit ups and yoga need floor, not a machine. This lets anybody drop and do a set
--  wherever they are standing. Which exercises it covers is not decided here -- a machine type is
--  allowed on the floor when it has `anywhere = true` in configs/machines.lua.
-- ================================================================================================

Config.AnywhereExercises = {
	enabled = true, -- false and everything has to be done on a placed spot

	-- The command is Config.Integration.commands.workout, in section 4 with the rest of them.
	-- /workout on its own lists what he can do, /workout pushups starts one.
	key = "", -- Optional key that opens the same list, e.g. "K". Leave "" for no key.

	onlyinsidegym = false, -- true and this only works while standing inside a gym, so people cannot
	-- train in the middle of the street. The gym still has to let him in, same as any machine.

	-- What gets refused is the state he is in -- in the air, in the water, in a car, or still
	-- moving. Nothing measures the floor: a push up on a gentle slope looks fine, and the game's own
	-- ground probe returns nothing on plenty of solid floors (inside an MLO, on props, wherever
	-- collision has not streamed), so asking it would turn people down while they stand on concrete.

	stats = 0.7, -- What training on the floor is worth compared to the same exercise on a placed spot.
	-- 1.0 makes them identical. Below 1.0 a gym is still worth walking to, which is the point.

	maxdistance = 3.0, -- How far from the player the spot he asks for may be, in metres. The client
	-- picks it because only it knows where the floor is; this is what stops a modified one picking a
	-- spot on the other side of the map.

	maxspeed = 1.2 -- How fast he may still be moving when he starts, in metres per second. Walking
	-- is about 1.2, so this only stops somebody dropping into a set at a sprint.
}

-- ================================================================================================
--  7. CAMERAS
--
--  The player spends a set looking at the back of his own head. These are the other ways to watch
--  it, cycled with one key while he is on a machine.
--
--  The angles for each machine are in configs/cameras.lua. What is here is how the switch feels
--  and what to fall back on for a machine nobody has written angles for yet.
-- ================================================================================================

Config.ExerciseCameras = {
	enabled = true,

	blendms = 800, -- How long the move from one shot to the next takes. Under about 300 it cuts,
	-- over about 1500 it feels like the camera is arguing with you.

	-- AND HOW LONG THE MOVE BACK TO HIS OWN CAMERA TAKES. 0 is a cut, and 0 is the default.
	--
	-- Not the same number as above on purpose. Easing OUT of a scripted camera is what makes GTA
	-- render a green frame on a lot of builds -- it is the ease itself, nothing to do with what the
	-- script does around it. Moving between two of our own shots does not do it, which is why that
	-- one still blends.
	--
	-- A cut here costs nothing: the camera he lands on is already behind his head, which is where he
	-- was going to be looking anyway. Put a number in if your build does not show the green and you
	-- would rather have the move.
	blendbackms = 0,

	-- Used only by a machine that has no shots of its own in configs/cameras.lua -- a type somebody
	-- added and has not written angles for yet. These are in the PLAYER'S space, because a machine
	-- nobody has written shots for is also a machine nobody has told us which way faces.
	--
	-- The real ones are per machine, in configs/cameras.lua. A generic ring of angles around the
	-- player is exactly what looks pointed at random, because it is.
	fallback = {
		{id = "front", pos = vector3(0.00, 2.10, 0.30), look = vector3(0.00, 0.00, 0.25), fov = 45.0, space = "player"},
		{id = "side", pos = vector3(2.00, 0.30, 0.35), look = vector3(0.00, 0.00, 0.20), fov = 45.0, space = "player"},
		{id = "close", pos = vector3(0.75, 1.10, 0.55), look = vector3(0.00, 0.00, 0.45), fov = 32.0, space = "player"}
	}
}

Config.CameraCollision = {
	enabled = true, -- Pull workout cameras in when a wall or object blocks the view.
	padding = 0.10, -- Keep the camera this far in front of the obstacle, in metres.
	smooth = 8.0 -- Ease back out after the obstacle clears.
}

-- The gyms themselves used to sit here. They are in configs/defaultgyms.lua now -- a hundred lines
-- of coordinates in the middle of this file made everything after them hard to find, and almost
-- nobody edits them by hand anyway.


-- ================================================================================================
--  8. ADVANCED
--
--  Distances, timings and safety limits. These are set to sensible values and almost nobody needs
--  to change them. They are here rather than hidden in the code so that when you do need one, it
--  is where you can find it.
-- ================================================================================================

Config.DebugMode = true -- Prints what the resource is doing to the console. On while you set it up, off after.

Config.FreestyleAnchor = "prop_barbell_10kg" -- Freestyle spots have no machine of their own, but the
-- rest of the resource finds machines by looking for objects in the world. So a freestyle spot gets
-- one of these dropped on it, invisible and with its collision off. Nobody ever sees it or walks
-- into it -- it is only there so a spot on the floor can be treated like any other machine.
--
-- It MUST NOT be a model that any machine in configs/machines.lua uses, or the world scanner will
-- find every freestyle spot and turn it into that machine.

-- Distances, in metres
Config.MachineInteractDistance = 1.8 -- How close he has to be for the "use machine" prompt
Config.MachineScanDistance = 100.0 -- How far around the player the world is scanned for machines
Config.MachineRenderDistance = 100.0 -- How far away machines from Config.Gyms get spawned
Config.MachineClearance = 0.55 -- How big the ring the creator draws on the spot a player will stand
Config.DuplicateOffset = 1.20 -- How far to the side a duplicated machine lands from the original
Config.FreestyleMatchDistance = 1.5 -- How close an invisible freestyle anchor has to be to count as the same spot

Config.MachineHoldDistance = 9.0 -- How far a player already ON a machine may drift before he is let
-- go. Generous on purpose: he is attached to the machine and the camera can be metres away, so this
-- is nothing like Config.MachineInteractDistance.

Config.MachineHoldStrikes = 3 -- How many checks in a row have to agree before he is let go

-- Timings, in milliseconds
Config.ActionCooldown = 500 -- Cooldown between one player's machine actions
Config.MinPhaseDuration = 200 -- Shortest a one shot phase (getting on, starting) may be
Config.MaxPhaseDuration = 8000 -- Longest a one shot phase may be
Config.MaxRepDuration = 15000 -- Longest a single rep may be. Much higher than a phase because a
-- yoga move is a real animation and a slow one, and cutting it short is what makes a chain of poses
-- look like it is skipping.

Config.MsMachineScan = 1000 -- How often the world is scanned for machines
Config.MsMachineSpawn = 1000 -- How often config machines are spawned and removed by distance
Config.MsMachineSync = 250 -- How often the client re-checks that nearby machines look right
Config.MsMachineInteraction = 150 -- How often the closest machine is recalculated
Config.MsMachineReport = 60000 -- How often the client confirms a machine is still there. Has to be
-- lower than Config.MachineCleanupAfter below.

-- Housekeeping
Config.MachineCleanupAfter = 300 -- Seconds without being seen before a machine found in the world is
-- forgotten. Machines from Config.Gyms are never forgotten.
Config.MachineCleanupEveryMs = 60000 -- How often the server looks for machines it can forget

Config.MaxMachinesPerReport = 100 -- How many machines a client may register in one network message.
-- Purely a limit on message size. If you are here because you cannot add more machines to a gym,
-- this is the wrong setting -- that is Config.Gym.maxmachines in configs/gyms.lua.


-- ================================================================================================
--  NOTIFICATIONS
--
--  Replace the body of this function to send gym notifications through your own notify system.
-- ================================================================================================

function Notify(text, title, notifytype)
	--exports["rtx_notify"]:Notify(title, text, 5000, notifytype) -- if you get an error on this line it is because you do not use our notify system, buy it at  or replace this line with your own
	exports["dr_realistic_gym"]:ShowNotify({
		title   = title,
		text    = text,
		type    = notifytype,
		timeout = 5000
	})
end

-- interact prompts replace reception/owner floor markers, including saved gyms.
Config.KarmaPointMarkers = false
