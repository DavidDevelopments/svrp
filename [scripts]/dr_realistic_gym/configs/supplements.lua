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
-- SUPPLEMENTS
--
-- Everything the gym sells, and one thing it does not.
--
-- The rule here is that every item has to DO something. A supplement that only plays an animation
-- and empties a wallet is the thing players stop buying after the first week, so each one below
-- names its effects out loud and the resource reads exactly those lines -- there is no hidden
-- second list somewhere in the code.
--
-- An item is used out of the inventory like any other item. Instant effects land straight away,
-- timed ones start a clock the player can see in the gym HUD and in /gymstats, and they follow him
-- out of the door -- a pre workout does not stop working because he walked outside.
--
-- HOW TO ADD ONE
--   1. add a block here with the item name as the key
--   2. give it at least one effect, otherwise it is a drink with a price tag
--   3. put a picture at html/img/supplements/<item>.webp
--   4. make sure the item exists in your inventory
-- Nothing else. The store, the managment menu, the HUD and the database all read this file.
--
-- CHANGING THEM LATER
-- Gyms that already exist follow this file too, and they are brought back in line on every start:
--   added here     -> appears in every gym's store, switched on
--   deleted here   -> comes off every gym's shelf, so nothing sells an item you no longer have
--   renamed label  -> the new name shows everywhere at once
--   shop = false   -> same as deleting it, it just stops being sold
-- The two things that are NOT taken back are the price and the on/off switch in a gym somebody
-- owns, because those are his and not yours. A gym nobody has bought yet has no owner to have set
-- a price, so that one follows the price below as well.
--
-- Renaming the KEY -- protein to water, say -- is a delete and an add, not a rename. The old item
-- goes off the shelf and the new one goes on, which is what you want, but any owner who had priced
-- the old one is pricing a new item from scratch.
--
-- THE KEYS
--   label       = name shown in the store, the HUD and the notification
--   price       = what a NEW gym starts selling it for. Every owner sets his own price after that,
--                 this number is only the starting point.
--   shop        = false keeps it out of every store and out of the owner's managment menu for good.
--                 Use it for anything that is not supposed to be bought over a counter.
--   icon        = Font Awesome name, shown instead when there is no picture
--   image       = only when the file is not named after the item. Normally the store looks for
--                 html/img/supplements/<item>.webp on its own and needs nothing here.
--   description = the line under the name in the store. One sentence, what it is FOR -- a player
--                 who cannot tell one bottle from another buys the cheapest one and never buys
--                 again.
--   effect      = the long version, behind the info dot next to the name in the store. Say what it
--                 actually does and roughly by how much, in words, not multipliers -- nobody
--                 buying a drink wants to read "staminadrain = 0.60". Leave it out and the dot
--                 does not appear.
--   minutes     = how long the timed effects last. Leave it out for an item that only does
--                 something instantly.
--
--   use         = what the player looks like taking it
--     kind      = drink | pills | inject -- picks the animation
--     prop      = object in his hand, leave it out for no prop. Only three stock GTA props are
--                 used below, because those are the ones this server is known to have. If a prop
--                 name does not load the animation still plays, just without anything in his hand,
--                 and the console says which one it was -- so putting your own streamed prop here
--                 can never break the item.
--     seconds   = how long he is busy
--
--   effects     = what it actually does. Everything is optional, take what you need.
--
--     INSTANT, once, the moment he uses it
--       energy        = energy given back, out of 100
--       stamina       = stamina given back on the machine he is on right now. Only worth anything
--                       while he is actually training, and he is told so if he is not.
--
--     WHILE IT LASTS, every one of these is a multiplier where 1.0 means "no change"
--       xp            = stat xp from every rep
--       xpstat        = the same but for one named stat only, on top of xp
--                       e.g. xpstat = {strength = 1.30}
--       energyregen   = how fast energy comes back
--       energycost    = what starting an exercise costs. Below 1.0 is cheaper.
--       staminadrain  = how fast the stamina bar empties. Below 1.0 is easier.
--       window        = how big the target is in the minigame. Above 1.0 is easier.
--
--     WHILE IT LASTS, not a multiplier
--       weight        = extra kilos he is allowed to put on the bar, on top of the machine's own
--                       maximum. This is the one effect other players can see from across the room.
--
--   aftereffect = what he pays for it once the clock runs out. Same effect names, plus its own
--                 `minutes`. Leave it out and nothing happens when the item wears off.
--
-- Every multiplier is clamped to something sane before it is used, so a typo cannot make a machine
-- unwinnable or a rep worth a thousand levels.
-- ------------------------------------------------------------------------------------------------

Config.SupplementSettings = {
	enabled = true, -- false disables supplement effects and purchases from the gym store.

	maxactive = 3, -- How many different supplements may run at the same time. Taking a fourth tells
	-- him he has had enough rather than silently doing nothing.

	refresh = true, -- Taking one he is already on restarts its clock instead of stacking a second
	-- copy. false lets the time add up, which is how a player gets an hour of pre workout out of
	-- five bottles.

	keepondeath = false, -- Whether what he is on survives dying
	keeponlogout = true, -- Whether it survives a relog. The clock keeps running while he is away,
	-- so logging out is not a way to save a buff for later.

	hud = true, -- Show the chips with what is running in the gym HUD

	notifyend = true, -- Tell him when something wears off. Worth leaving on for anything with an
	-- aftereffect, otherwise the crash arrives out of nowhere.

	chargeminutes = 10 -- How long a CARRIED stamina refill waits to be needed, for an item that has
	-- no `minutes` of its own. Anything with a clock uses its own instead.
	--
	-- A stamina effect drunk away from a machine is not thrown away any more, it is carried: it
	-- spends itself the moment the bar would reach zero and end the set. That is the only way the
	-- effect can be reached at all, because there is no point in a set where a player can open an
	-- inventory -- the interface has the keyboard and the mouse.
}

Config.Supplements = {
	-- --------------------------------------------------------------------------------------------
	-- The shelf. Every one of these can be sold by a gym.
	-- --------------------------------------------------------------------------------------------

	water = {
		label = "Water",
		price = 50,
		icon = "fa-bottle-water",
		description = "Drink before a set for a stamina refill when you first run out.",
		effect = "For eight minutes, stamina drains more slowly. When it would first reach zero, the stored refill restores stamina so you can continue.",
		minutes = 8,

		use = {kind = "drink", prop = "prop_ld_flow_bottle", seconds = 3},

		-- The cheap one, and the one everybody actually needs. It is the only thing that puts the
		-- stamina bar back up in the middle of a set.
		--
		-- `stamina` used to mean "only works on a machine", which made this item unreachable: there
		-- is no point in a set where a player can open an inventory, because the interface holds the
		-- keyboard and the mouse for the whole of it. So it is CARRIED now. Drunk away from a
		-- machine it waits, and spends itself the moment the bar would hit zero and end the set.
		effects = {
			stamina = 45,
			staminadrain = 0.90
		}
	},

	energydrink = {
		label = "Energy drink",
		price = 200,
		icon = "fa-bolt",
		description = "Helps you complete another set when you start getting tired.",
		effect = "Restores 25 energy immediately and speeds up energy recovery for ten minutes.",
		minutes = 10,

		-- Stock GTA has no energy can, so this is the sports bottle. Swap it for a can if your
		-- server streams one.
		use = {kind = "drink", prop = "prop_ld_flow_bottle", seconds = 3},

		-- Buys him another go on a machine when the day is nearly spent.
		effects = {
			energy = 25,
			energyregen = 1.40
		}
	},

	proteinshake = {
		label = "Protein shake",
		price = 250,
		icon = "fa-blender",
		description = "Ideal for strength training, with no bonus to other stats.",
		effect = "Increases Strength gains by about a third for fifteen minutes. Does not boost endurance, lungs, or other stats.",
		minutes = 15,

		use = {kind = "drink", prop = "prop_ld_flow_bottle", seconds = 4},

		-- Strength only. Drinking it before a cardio machine is money thrown away, and that is the
		-- point -- what you take should depend on what you came in to train.
		effects = {
			xpstat = {strength = 1.30}
		}
	},

	proteinbar = {
		label = "Protein bar",
		price = 150,
		icon = "fa-cookie-bite",
		description = "A small, all-round boost for your workout.",
		effect = "Restores 15 energy and slightly increases all stat gains for ten minutes.",
		minutes = 10,

		use = {kind = "drink", prop = "prop_choc_ego", seconds = 3},

		-- The small one. A bit of everything, nothing worth planning around.
		effects = {
			energy = 15,
			xp = 1.10
		}
	},

	creatine = {
		label = "Creatine",
		price = 600,
		icon = "fa-capsules",
		description = "Lift heavier and earn more from sets, at a higher energy cost.",
		effect = "For twenty minutes, reps earn about a third more and you can lift 10 kg above the normal limit. Sets use more energy.",
		minutes = 20,

		use = {kind = "pills", prop = "prop_cs_pills", seconds = 3},

		-- The heavy lifter's one. More out of every rep and heavier bars than the machine normally
		-- allows, but every go costs more energy, so it shortens the day it improves.
		effects = {
			xp = 1.35,
			weight = 10,
			energycost = 1.15
		}
	},

	preworkout = {
		label = "Pre-workout",
		price = 450,
		icon = "fa-fire",
		description = "Makes exercises easier without directly increasing rewards.",
		effect = "For twelve minutes, success zones are wider and stamina drains about a third more slowly.",
		minutes = 12,

		use = {kind = "pills", prop = "prop_cs_pills", seconds = 3},

		-- This one does not make him stronger, it makes the minigame easier to read. Wider targets
		-- and a bar that empties slower, which is what "focus" should feel like.
		effects = {
			window = 1.30,
			staminadrain = 0.70
		}
	},

	bcaa = {
		label = "BCAA",
		price = 400,
		icon = "fa-flask",
		description = "Fifteen minutes of reduced fatigue.",
		effect = "Stamina drains much more slowly and energy recovers faster for fifteen minutes.",
		minutes = 15,

		use = {kind = "pills", prop = "prop_cs_pills", seconds = 3},

		-- Endurance. Nothing flashy, it just lets him keep going.
		effects = {
			staminadrain = 0.60,
			energyregen = 1.25
		}
	},

	vitamins = {
		label = "Vitamins",
		price = 300,
		icon = "fa-pills",
		description = "A steady boost that lasts longer.",
		effect = "For thirty minutes, energy recovers much faster and each set uses slightly less.",
		minutes = 30,

		use = {kind = "pills", prop = "prop_cs_pills", seconds = 3},

		-- The long boring one. Half an hour of energy coming back faster, which is worth more over
		-- an evening than any of the short ones.
		effects = {
			energyregen = 1.60,
			energycost = 0.90
		}
	},

	-- --------------------------------------------------------------------------------------------
	-- Not on the shelf.
	--
	-- `shop = false` keeps this out of every store and out of the owner's managment menu, so there
	-- is no counter anywhere that sells it. Where it comes from is your server's business -- a
	-- dealer, a heist, an admin. From another resource:
	--
	--     exports['dr_realistic_gym']:GiveGymSupplement(source, "testosterone", 1)
	--
	-- --------------------------------------------------------------------------------------------

	testosterone = {
		label = "Testosterone",
		price = 0,
		shop = false,
		icon = "fa-syringe",
		description = "Fifteen minutes of strong boosts, followed by a crash.",
		effect = "For fifteen minutes, reps earn much more, maximum weight increases by 25 kg, and stamina drains very slowly. A twenty-minute crash then reduces recovery and rewards.",
		minutes = 15,

		-- A syringe is not a stock GTA prop. If your server does not stream one the injection
		-- animation still plays, he just has nothing in his hand.
		use = {kind = "inject", prop = "prop_syringe_01", seconds = 5},

		-- Nothing else in the gym comes close, and it is not supposed to. Fifteen minutes where
		-- every rep is worth two and a half, the bar takes twenty five kilos more than the machine
		-- was built for, and the stamina bar barely moves.
		effects = {
			xp = 2.50,
			weight = 25,
			staminadrain = 0.50,
			window = 1.15
		},

		-- And then the bill. For twenty minutes afterwards energy comes back at a quarter speed and
		-- every rep is worth just over half, so back to back doses leave him worse off than if he
		-- had trained clean. That is the whole design: it is the best thing in the gym exactly once.
		aftereffect = {
			minutes = 20,
			energyregen = 0.25,
			xp = 0.60,
			energycost = 1.25
		}
	}
}
