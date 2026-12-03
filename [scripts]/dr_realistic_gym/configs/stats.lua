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

-- ------------------------------------------------------------------------------------------------
-- ENERGY
--
-- The one thing that stops somebody standing in a gym all day. Every go on a machine takes energy
-- off the player (the "energy" line on each exercise in configs/exercises.lua), and it only comes
-- back with time. Below `minimum` he cannot start at all, and the tireder he is the less every rep
-- is worth, so grinding a machine into the ground stops paying long before it stops being possible.
--
-- This is NOT the stamina bar. Stamina is one machine, it starts full every time and it is gone the
-- moment he steps off. Energy is the whole day and it follows him out of the gym.
-- ------------------------------------------------------------------------------------------------

Config.Energy = {
	enabled = true, -- Turn the whole thing off and the gym can be trained without limit

	max = 100, -- The cap. The player is always shown a percentage of this.
	start = 100, -- What a player who has never trained starts on

	regenperminute = 1.6, -- Energy given back every minute. At 1.6 an empty bar is full in about
	-- an hour, and one go on a heavy machine is back in eight minutes.
	regenwhiletraining = false, -- Whether the clock keeps running while he is actually on a machine.
	-- Off by default: standing on a treadmill is not resting.

	minimum = 12, -- He cannot start an exercise below this

	tiredat = 40, -- Below this the reps start being worth less
	tiredreward = 0.35, -- What a rep is worth at zero energy, as a share of the full value.
	-- Between `tiredat` and zero it slides from full down to this, so it gets worse gradually
	-- instead of falling off a cliff.

	item = "", -- Item that gives energy back, leave "" to disable. e.g. "energydrink"
	itemvalue = 25, -- How much energy one of those gives

	savedelayminutes = 5 -- How often energy gets written to the database
}

-- ------------------------------------------------------------------------------------------------
-- THE STAT SYSTEM ITSELF
--
-- Plenty of servers already have skills of their own, and most of those are a plain 0 to 100 number
-- with no levels behind it. So ours switches off.
-- ------------------------------------------------------------------------------------------------

Config.StatSystem = {
	-- false turns the stat system off completely: no levels, no /gymstats menu, nothing touching the
	-- GTA stats. The gyms, the passes, the minigames and the energy all keep working exactly as they
	-- are, and every finished exercise still fires this on the server:
	--
	--     AddEventHandler("rtx_gym:Global:ExerciseFinished", function(playersource, machinetypedata, data)
	--         -- data.reps, data.machineid, data.gymid, data.weight, data.speed, data.style,
	--         -- data.seconds and data.gives (what our stats WOULD have been given, per stat)
	--     end)
	--
	-- so your own system can listen for it and do whatever it likes with the workout.
	enabled = true,

	-- false keeps our levels and the menu but stops the resource touching GTA stats and multipliers,
	-- for servers that drive those themselves. What a stat does lives in ApplyGymStat() in
	-- client/other.lua either way.
	applyeffects = true
}

-- ------------------------------------------------------------------------------------------------
-- LOSING IT AGAIN
--
-- Somebody who trained for a week and then stopped for a month should not still be the strongest
-- man in the city. This is what takes it back off him.
--
-- The old gym had a version of this and it had two problems worth not repeating. It ran on a timer
-- while the player was online, so logging out was a way to freeze your stats -- the people who
-- cared least about the gym lost the least. And it took the same amount off every stat at once, so
-- there was no reason to train anything in particular.
--
-- This one works the way the energy does: nothing ticks. The time since a stat was last trained is
-- worked out the moment somebody asks, so a fortnight offline counts exactly as much as a fortnight
-- spent standing in the street. And every stat has its own clock -- train legs all week and your
-- lungs still go, which is the whole point of having five of them.
-- ------------------------------------------------------------------------------------------------

-- ------------------------------------------------------------------------------------------------
-- RUNNING LONGER
--
-- The one thing people actually want out of a gym, and the one thing the GTA stamina stat does not
-- reliably give them: a player who trains should be able to sprint further than one who does not.
--
-- The stat itself already makes him sprint FASTER (SetRunSprintMultiplierForPlayer, in
-- ApplyGymStat). This is the other half -- it puts stamina back into the bar, so the sprint lasts.
--
-- Both numbers below are what a player on a FULL condition stat gets. Somebody on nothing gets
-- nothing, and everybody in between gets their share of it, so this is a reward for training rather
-- than a gift to everybody on the server.
-- ------------------------------------------------------------------------------------------------

Config.SprintStamina = {
	enabled = true,

	stat = "condition", -- Which stat drives it. Change it if you renamed yours.

	-- Put back while he is SPRINTING, per second, as a share of the whole bar. This is the one that
	-- makes him run further: at 0.05 a maxed player gets about a twentieth of his bar back every
	-- second he runs, which roughly doubles how far he gets.
	--
	-- Keep it under about 0.12. Past that the bar refills faster than sprinting empties it and he
	-- can run for ever, which stops being a reward and starts being a different game.
	sprinting = 0.05,

	-- And while he is NOT sprinting, per second. GTA refills the bar on its own anyway, this only
	-- makes the gap between two sprints shorter. 0 leaves the game's own recovery alone.
	resting = 0.10,

	tickms = 200 -- How often it tops up. 200 is smooth and costs nothing; there is no reason to go
	-- lower, and much higher makes the refill visibly steppy.
}

-- ------------------------------------------------------------------------------------------------
-- TRAINING THAT IS NOT TRAINING
--
-- A gym is where you go to get fit on purpose. It is not the only way anybody gets fit, and a
-- server where the only road to condition is a treadmill has a strange sort of world in it: you can
-- run across Los Santos every night for a week and be exactly as out of breath at the end of it.
--
-- So: running builds condition, and swimming and diving build lungs. Same stats, same levels, same
-- bars -- just earned outside. Slowly, because it has to stay worth walking into a gym.
--
-- HOW MUCH SLOWER
--   A treadmill set is worth something like 40 xp in a couple of minutes. The numbers below are per
--   TICK, and a tick is `every` seconds -- so running at the defaults is about 6 xp a minute, and
--   an hour of it is worth roughly nine treadmill sets. That is a fair trade for an hour, and it is
--   nowhere near fast enough to make the gym pointless.
--
-- WHAT STOPS IT BEING FARMED
--   The client is the only thing that can see a player sprinting, so it is the client that says so
--   -- and a client saying so is not proof. Three things bound it, and none of them trust it:
--
--     mindistance  he has to have actually covered ground since the last tick. Running at a wall,
--                  or a modified client shouting "sprinting" from a chair, moves nobody.
--     every        the server ignores anything that arrives sooner, whatever the client claims.
--     maxperhour   a hard ceiling per stat per hour. Whatever gets past the first two, this is the
--                  most it can ever be worth.
--
--   Set maxperhour to 0 for no ceiling. Do not, on a public server.
--
-- ADDING YOUR OWN
--   Every entry here is just a name, a stat and a rate. What the name MEANS is one function --
--   GetGymActivityRTX in client/other.lua -- so a server that wants cycling, or climbing, or
--   hauling crates at the docks, adds a block here and a branch there. Nothing else needs to know.
-- ------------------------------------------------------------------------------------------------

-- ------------------------------------------------------------------------------------------------
-- TURNING THESE DOWN TO FILM
--   `every` down to 3 makes a gain land every few seconds instead of once in ten, which is what you
--   want for a trailer and nothing you want on a live server -- running across the city then pays
--   about three times what it is meant to. `mindistance` has to come down with it, or a three
--   second tick asks for ten seconds of ground and nothing pays at all.
--
--   The server prints a line in the console every start while any of them is below 10, for the
--   same reason repsmultiplier does: this is the setting that gets left in.
-- ------------------------------------------------------------------------------------------------

Config.Activities = {
	enabled = true, -- false and nothing outside a gym is worth anything, the old behaviour

	-- A SMALL CHIP IN THE CORNER EACH TIME A TICK LANDS.
	--
	-- On, because the other way round is a system nobody knows exists. Sprinting across the city
	-- paid into condition and said nothing, so unless somebody opened his record and compared two
	-- numbers he never found out it was happening at all -- and a reward nobody sees is not a
	-- reward, it is a database column.
	--
	-- It is a chip, not a notification: one line, a second and a bit, and gone. A tick is ten
	-- seconds apart, so at a flat sprint that is six an hour of screen time.
	showgains = true,

	notify = false, -- The FULL notification instead, the same box the rest of the resource uses.
	-- Off, because one of those every ten seconds while he crosses the city is not a reward, it is
	-- a nuisance -- showgains above is the quiet version of the same thing. Level ups are always
	-- announced whatever either of these says.

	running = {
		enabled = true,
		stat = "condition",

		xp = 1.0, -- Per tick.
		every = 10, -- Seconds a tick takes.
		mindistance = 14.0, -- Metres he must have covered in those seconds. It has to move with
		-- `every` -- halve the seconds and this has to come down with them, or a short tick asks
		-- for a long tick's worth of ground and nothing ever pays. It is here to catch standing
		-- still, not to time anybody.

		maxperhour = 300, -- Ceiling. Sprinting flat out for a whole hour is worth 360, so this
		-- bites at about fifty minutes of it -- which nobody does by accident and a script does
		-- all night.

		sprintonly = true -- true and only sprinting counts. false and jogging counts too, which is
		-- easier to do by accident while you are walking somewhere anyway.
	},

	swimming = {
		enabled = true,
		stat = "lungs",

		xp = 1.0,
		every = 10,
		mindistance = 8.0, -- Swimming is slower than running, so less ground for the same time.

		-- Shared with diving below: they both feed lungs, so between them they get one hour's
		-- worth and not two. Swimming on its own cannot reach it, which is right -- it is the
		-- slower of the two.
		maxperhour = 500
	},

	diving = {
		enabled = true,
		stat = "lungs",

		-- Worth more than swimming on the surface. Holding your breath is the thing this stat is
		-- actually about, and it is the harder way to spend ten seconds.
		xp = 2.0,
		every = 10,
		mindistance = 4.0, -- Slower again, and a diver hanging still on the bottom is doing the
		-- work even when he is not going anywhere.

		maxperhour = 500 -- The same hour swimming draws on. Diving flat out is worth 720, so this
		-- bites at about forty minutes of it and diving stays clearly the better of the two.
	}
}

Config.StatDecay = {
	enabled = false, -- Off by default. Turning it on takes levels off people who already have them,
	-- so it is a decision a server makes on purpose rather than one that arrives with an update.

	gracehours = 48, -- How long a stat is left alone after its last session. Two days means a
	-- weekend away costs nothing, and it is the difference between a system that rewards training
	-- and one that punishes having a life.

	floorlevel = 5, -- No stat ever falls below this. What somebody learned first, he keeps.

	-- How much of a level is lost per day once the grace period is up, per stat. These are shares of
	-- a level, so 0.5 is half a level a day -- about a fortnight to lose a level you spent a week
	-- getting, which is roughly the rate real training goes at.
	--
	-- A stat left out of this list never decays at all.
	perday = {
		strength = 0.50, -- goes first and comes back fastest
		condition = 0.60, -- the one that really does go in a fortnight
		lungs = 0.45,
		combat = 0.35, -- technique sticks longer than fitness
		flexibility = 0.55
	},

	maxdays = 30, -- Nothing is lost for time beyond this, however long he has been away. Without it
	-- a player back after a year opens his menu to every stat sitting on the floor, which reads as a
	-- wipe rather than as rust.

	notify = true -- Tell him what he lost when he logs in. Silent decay looks like a bug, and the
	-- first thing anybody does about a bug is ask for their levels back.
}

Config.Stats = {
	-- Player stats the gym trains. Adding a stat is just adding a block here and giving it to a
	-- few exercises in configs/exercises.lua, the interface and the database pick it up on their own.
	--
	-- label       = name shown in the stats menu
	-- description = the line under the name, what the stat is
	-- effect      = the tooltip on hover, what the stat actually does for the player in game.
	--               Change this when you change ApplyGymStat() in client/other.lua, it is the only
	--               place the player ever finds out what he is training for.
	-- icon        = Font Awesome icon name
	-- order       = where it sits in the menu, lowest first
	-- max         = level cap
	-- xpperlevel  = xp the first level costs
	-- curve       = how much more expensive every next level is (1.0 = every level costs the same)
	--
	-- What a stat DOES in game is not set here, it lives in ApplyGymStat() in client/other.lua so
	-- you can wire it into your own systems without touching anything else.

	strength = {
		label = "Strength",
		description = "How much you can lift and how long you can hold it.",
		effect = "Your melee attacks hit harder and you climb faster. This also improves GTA strength. Build it with weights and strength exercises.",
		icon = "fa-dumbbell",
		order = 1,
		max = 100,
		xpperlevel = 130,
		curve = 1.06
	},

	condition = {
		label = "Endurance",
		description = "How long you can keep going before you need a break.",
		effect = "Sprint longer before running out of breath. This also improves GTA stamina. Build it with cardio and running around the city.",
		icon = "fa-heart-pulse",
		order = 2,
		max = 100,
		xpperlevel = 120,
		curve = 1.05
	},

	lungs = {
		label = "Lung capacity",
		description = "How long you can hold your breath and recover.",
		effect = "Stay underwater longer and swim faster. This also improves GTA lung capacity. Build it with swimming and diving.",
		icon = "fa-wind",
		order = 3,
		max = 100,
		xpperlevel = 140,
		curve = 1.06
	},

	combat = {
		label = "Combat",
		description = "The power behind your strikes.",
		effect = "Your punches and kicks deal more damage. Build this stat with punching bags and training dummies.",
		icon = "fa-hand-fist",
		order = 4,
		max = 100,
		xpperlevel = 150,
		curve = 1.07
	},

	flexibility = {
		label = "Flexibility",
		description = "Your mobility and recovery speed.",
		effect = "Recover health faster after a fight or a fall. Build this stat with floor exercises.",
		icon = "fa-spa",
		order = 5,
		max = 100,
		xpperlevel = 110,
		curve = 1.05
	}
}
