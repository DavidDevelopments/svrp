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

Config.Exercises = {}

-- Every machine type from configs/machines.lua gets an exercise here.
--
-- label     = name on the exercise card and in the HUD
--
-- family    = which minigame the player gets, this is what makes every machine feel different
--   press   = a marker sweeps across a bar, hit SPACE while it is inside the highlighted zone
--   lift    = hold SPACE to pull the weight up, release it inside the band at the top
--   tempo   = follow the tempo, hit the pad that lights up at each end of the bar
--   sync    = two sides close on the middle, catch each one with its own key AND land the two
--             presses together. This one is not a timing test with one answer: the two sides run
--             at different speeds and swap which of them is faster every rep, so you cannot learn
--             one beat and coast. Use it on anything the body pushes with both sides at once.
--   cardio  = keep tapping A and D to hold your pace inside the band, this one counts seconds
--   bag     = pure reaction, a side lights up and you have a short window to hit it
--   hold    = hold the pose and correct your balance with A and D before you tip over
--
-- variant   = an extra twist on top of the family, this is what makes two machines in the same
--             family play differently. Leave it out and the machine plays the plain version.
--   press family
--     double  = the rep is two halves, catch the bar on the way down and again on the way up
--     drift   = the zone slides around while you are chasing it
--     shrink  = the zone closes up as the marker walks towards it
--   lift family
--     lockout = getting the bar up is not enough, it has to be held in the band before you let go
--     grip    = the band does not sit still. From the moment he takes the weight it slides down out
--               of his hands, faster the heavier he set it, and if it reaches the floor he has lost
--               the bar and the rep with it. Turns the lift from "get there" into a race.
--   tempo family
--     pull    = the rep starts by pulling yourself up, so W comes first and S finishes it
--
-- control   = what the player may change before he starts
--   weight  = the weight steppers are shown
--   speed   = the speed steppers are shown
--   style   = the style buttons are shown (punching bag / body bag)
--   none    = nothing to change, he just starts training
--
-- weight    = weight he can pick, min / max / step / value (what it opens on) / unit
-- speed     = speed he can pick, same shape
-- styles    = styles he can pick, the first one is the default
-- styleeffort = how hard each of those styles is, 0 easy to 1 hard. Only for a machine whose
--             control is "style": there is no weight or speed to read the difficulty off, so it
--             comes from here instead. Leave it out and every style sits at 0.5.
--
-- reptail   = extra milliseconds the exercise animation is held on top of its own measured length.
--             Normally 0: the clip is measured and the rep lasts exactly that long. Some clips
--             need a moment more than the number the game reports -- the last of it is spent
--             blending back out, so the movement reads as cut short even though nothing cut it.
--             Add the shortfall here rather than lengthening every rep in the resource.
--
-- reps      = clean reps that finish the exercise (cardio and hold count seconds instead of reps)
--             There are no sets. The player does his reps, gets his stats and is done. If he wants
--             another go he presses the button and it starts again from the top.
--
-- energy    = what one whole go on this machine takes off the player's energy, out of 100.
--             Energy is the thing that stops somebody training all day: it only comes back with
--             time, and a tired player gets less out of every rep. See Config.Energy in
--             configs/stats.lua for the regen, the floor and how hard being tired hurts.
--
-- stamina   = what the exercise costs the player, all of it is on a 0 to 100 bar
--   perrep  = taken off on a clean rep
--   permiss = taken off on a failed rep
--   regen   = given back every second while the rep animation is playing
--
-- pace      = cardio only, how the pace bar feels on this machine. Every value is a multiplier
--             on the default, so 1.0 is "the same as everything else".
--   gain    = how much one step pushes the pace up
--   decay   = how fast the pace falls when you stop
--   window  = how wide the band is
--
-- bag       = bag only, same idea
--   gap     = how long the wait between two calls is
--   window  = how long you have to answer one
--   burst   = how many hits a combo asks for
--
-- gives     = stat xp for one clean rep, the keys are the stats from configs/stats.lua
--             A stat that is not listed is simply not trained by this exercise.
--
-- How hard the minigame is is NOT set here. It comes from the weight or the speed the player
-- picked, so somebody going heavy gets a smaller zone and a faster bar all by himself.

-- ------------------------------------------------------------------------------------------
-- Weight machines
-- ------------------------------------------------------------------------------------------

Config.Exercises["legpress"] = {
	label = "Leg press",
	family = "sync",
	control = "weight",

	weight = {min = 40, max = 320, step = 20, value = 120, unit = "kg"},

	reps = 12,
	energy = 9,

	stamina = {perrep = 6.5, permiss = 5.0, regen = 1.4},

	gives = {strength = 1.15, condition = 0.35}
}

Config.Exercises["chestpress"] = {
	label = "Chest press",
	family = "sync",
	control = "weight",

	weight = {min = 20, max = 180, step = 10, value = 60, unit = "kg"},

	reps = 12,
	energy = 8,

	stamina = {perrep = 6.0, permiss = 5.0, regen = 1.4},

	gives = {strength = 1.10, condition = 0.30}
}

Config.Exercises["pulldown"] = {
	label = "Lat pulldown",
	family = "press",
	variant = "drift",
	control = "weight",

	weight = {min = 20, max = 160, step = 10, value = 55, unit = "kg"},

	reps = 12,
	energy = 8,

	stamina = {perrep = 5.5, permiss = 4.5, regen = 1.5},

	gives = {strength = 1.00, condition = 0.35}
}

Config.Exercises["cable"] = {
	label = "Cable machine",
	family = "press",
	variant = "drift",
	control = "weight",

	weight = {min = 10, max = 120, step = 5, value = 35, unit = "kg"},

	reps = 14,
	energy = 7,

	stamina = {perrep = 4.5, permiss = 4.0, regen = 1.6},

	gives = {strength = 0.85, condition = 0.40, flexibility = 0.20}
}

Config.Exercises["leg"] = {
	label = "Leg extension",
	family = "press",
	variant = "shrink",
	control = "weight",

	weight = {min = 15, max = 140, step = 5, value = 45, unit = "kg"},

	reps = 14,
	energy = 9,

	stamina = {perrep = 5.0, permiss = 4.0, regen = 1.5},

	gives = {strength = 0.90, condition = 0.35}
}

Config.Exercises["bench"] = {
	label = "Bench press",
	family = "press",
	variant = "double",
	control = "weight",

	-- The bar props run 10 to 100 kg, so anything above that just keeps the biggest bar.
	weight = {min = 10, max = 120, step = 10, value = 60, unit = "kg"},

	reps = 14,
	energy = 10,

	stamina = {perrep = 7.5, permiss = 6.0, regen = 1.3},

	gives = {strength = 1.30, condition = 0.25}
}

-- ------------------------------------------------------------------------------------------
-- Free weights, the player pulls the bar up himself and has to stop it in the right place
-- ------------------------------------------------------------------------------------------

Config.Exercises["deadlift"] = {
	label = "Barbell squat",
	family = "lift",
	variant = "lockout",
	control = "weight",

	weight = {min = 40, max = 260, step = 20, value = 100, unit = "kg"},

	reps = 8,
	energy = 14,

	stamina = {perrep = 9.0, permiss = 7.0, regen = 1.2},

	gives = {strength = 1.45, condition = 0.30}
}

Config.Exercises["barbell"] = {
	label = "Dumbbell rack",
	family = "lift",
	variant = "grip",
	control = "weight",

	-- One dumbbell in each hand, so this is the weight of ONE of them. The props go from 1.5 to
	-- 20 kg, keep the range near that or everybody ends up holding the biggest one.
	weight = {min = 1, max = 20, step = 1, value = 10, unit = "kg"},

	reps = 10,
	energy = 12,

	stamina = {perrep = 7.0, permiss = 5.5, regen = 1.3},

	gives = {strength = 1.25, condition = 0.30}
}

Config.Exercises["curlbarbell"] = {
	label = "Barbell curl",
	family = "lift",
	control = "weight",

	weight = {min = 10, max = 100, step = 5, value = 30, unit = "kg"},

	reps = 12,
	energy = 7,

	stamina = {perrep = 5.5, permiss = 4.5, regen = 1.5},

	gives = {strength = 1.05, condition = 0.30}
}

-- The same two, but not tied to a rack. They are their own machine types so a gym can have both,
-- and so the weights, the reps and what they train can be tuned apart if you want to.

Config.Exercises["barbellfree"] = {
	label = "Dumbbells",
	family = "lift",
	variant = "grip",
	control = "weight",

	-- Per dumbbell, same as the rack version above.
	weight = {min = 1, max = 20, step = 1, value = 8, unit = "kg"},

	reps = 12,
	energy = 10,

	stamina = {perrep = 6.0, permiss = 5.0, regen = 1.4},

	gives = {strength = 1.10, condition = 0.35}
}

Config.Exercises["curlbarbellfree"] = {
	label = "Free barbell curl",
	family = "lift",
	control = "weight",

	weight = {min = 10, max = 100, step = 5, value = 30, unit = "kg"},

	reps = 12,
	energy = 7,

	stamina = {perrep = 5.5, permiss = 4.5, regen = 1.5},

	gives = {strength = 1.05, condition = 0.30}
}

-- ------------------------------------------------------------------------------------------
-- Bodyweight, nothing to set up, the player just has to keep the tempo
-- ------------------------------------------------------------------------------------------

-- ------------------------------------------------------------------------------------------
-- Body weight and rope
-- ------------------------------------------------------------------------------------------

Config.Exercises["jumprope"] = {
	label = "Jump rope",
	family = "cardio",
	control = "style",

	styles = {"normal", "dance"},

	-- A rope is not a machine with a dial, so the style is the difficulty. Straight skipping is an
	-- easy rhythm to hold; the fancy one is not.
	styleeffort = {normal = 0.40, dance = 0.75},

	reps = 40, -- cardio counts seconds, not reps
	energy = 10,

	pace = {gain = 1.15, decay = 1.10, window = 0.95}, -- quick and unforgiving, a rope does not coast

	stamina = {perrep = 1.8, permiss = 3.2, regen = 1.5},

	gives = {condition = 1.25, lungs = 0.70, flexibility = 0.25, combat = 0.10}
}

Config.Exercises["jumpingjack"] = {
	label = "Jumping jacks",
	family = "tempo",
	control = "none",

	-- One clip is two whole jacks, arms up and down twice, and the last of it was going to the blend
	-- out -- so the second jack never finished. Half a second covers it.
	reptail = 500,

	reps = 8,
	energy = 7,

	stamina = {perrep = 3.6, permiss = 4.2, regen = 1.8},

	gives = {condition = 0.95, lungs = 0.45, flexibility = 0.25}
}

Config.Exercises["squats"] = {
	label = "Squats",
	family = "tempo",
	control = "none",

	reps = 8,
	energy = 8,

	stamina = {perrep = 4.5, permiss = 4.8, regen = 1.6},

	gives = {strength = 0.95, condition = 0.55, flexibility = 0.20}
}

Config.Exercises["pushups"] = {
	label = "Push-ups",
	family = "tempo",
	control = "none",

	reps = 8,
	energy = 7,

	stamina = {perrep = 4.0, permiss = 4.5, regen = 1.7},

	gives = {strength = 0.75, condition = 0.75, combat = 0.15}
}

Config.Exercises["situps"] = {
	label = "Sit-ups",
	family = "tempo",
	control = "none",

	reps = 8,
	energy = 6,

	stamina = {perrep = 3.5, permiss = 4.0, regen = 1.8},

	gives = {strength = 0.55, condition = 0.85, flexibility = 0.20}
}

Config.Exercises["chinups"] = {
	label = "Chin-ups",
	family = "tempo",
	variant = "pull",
	control = "none",

	reps = 8,
	energy = 11,

	stamina = {perrep = 6.5, permiss = 5.5, regen = 1.4},

	gives = {strength = 1.10, condition = 0.60}
}

Config.Exercises["chinupsmachine"] = {
	label = "Assisted chin-ups",
	family = "tempo",
	variant = "pull",
	control = "none",

	reps = 14,
	energy = 9,

	stamina = {perrep = 5.0, permiss = 4.5, regen = 1.6},

	gives = {strength = 0.95, condition = 0.55}
}

-- ------------------------------------------------------------------------------------------
-- Cardio, these count seconds instead of reps, one second at the right pace is one "rep"
-- ------------------------------------------------------------------------------------------

Config.Exercises["thread"] = {
	label = "Treadmill",
	family = "cardio",
	control = "speed",

	speed = {min = 4, max = 20, step = 1, value = 9, unit = "km/h"},

	reps = 45,
	energy = 12,

	pace = {gain = 1.00, decay = 1.00, window = 1.00}, -- an even, steady jog

	stamina = {perrep = 1.6, permiss = 3.0, regen = 1.6},

	gives = {condition = 1.30, lungs = 0.80, strength = 0.10}
}

Config.Exercises["cardiostairs"] = {
	label = "Stair climber",
	family = "cardio",
	control = "speed",

	speed = {min = 20, max = 120, step = 5, value = 50, unit = "spm"},

	reps = 40,
	energy = 13,

	pace = {gain = 1.15, decay = 1.30, window = 0.95}, -- every step is bigger, but you cannot coast

	stamina = {perrep = 1.8, permiss = 3.0, regen = 1.5},

	gives = {condition = 1.25, lungs = 0.65, strength = 0.25}
}

Config.Exercises["bike"] = {
	label = "Exercise bike",
	family = "cardio",
	control = "speed",

	speed = {min = 10, max = 45, step = 5, value = 25, unit = "km/h"},

	reps = 50,
	energy = 10,

	pace = {gain = 0.85, decay = 0.70, window = 1.15}, -- the wheel carries you, so it forgives more

	stamina = {perrep = 1.4, permiss = 2.5, regen = 1.7},

	gives = {condition = 1.20, lungs = 0.70, strength = 0.15}
}

Config.Exercises["rowing"] = {
	label = "Rowing machine",
	family = "cardio",
	control = "speed",

	speed = {min = 16, max = 40, step = 2, value = 24, unit = "spm"},

	reps = 40,
	energy = 12,

	pace = {gain = 1.45, decay = 1.35, window = 0.90}, -- long heavy strokes, slower and more deliberate

	stamina = {perrep = 1.9, permiss = 3.0, regen = 1.5},

	gives = {condition = 1.10, lungs = 0.60, strength = 0.45}
}

-- ------------------------------------------------------------------------------------------
-- Bag work, the player picks how he wants to train and then it is all reaction
-- ------------------------------------------------------------------------------------------

Config.Exercises["punchingbag"] = {
	label = "Punching bag",
	family = "bag",
	control = "style",

	styles = {"punches", "kicks", "combo"},
	styleeffort = {punches = 0.44, kicks = 0.44, combo = 0.78}, -- a combo asks for more than one hit

	reps = 4,
	energy = 10,

	bag = {gap = 1.00, window = 1.00, burst = 1.00}, -- a hanging bag gives you a moment

	stamina = {perrep = 4.0, permiss = 4.5, regen = 1.6},

	gives = {combat = 1.30, condition = 0.70, strength = 0.35}
}

Config.Exercises["bob"] = {
	label = "Standing punching bag",
	family = "bag",
	control = "style",

	styles = {"punches", "kicks", "combo"},
	styleeffort = {punches = 0.44, kicks = 0.44, combo = 0.78}, -- a combo asks for more than one hit

	reps = 4,
	energy = 11,

	bag = {gap = 0.78, window = 0.88, burst = 1.34}, -- the body bag comes back at you quicker

	stamina = {perrep = 4.2, permiss = 4.5, regen = 1.6},

	gives = {combat = 1.40, condition = 0.60, strength = 0.40}
}

-- ------------------------------------------------------------------------------------------
-- Held poses, one "rep" is one second of holding the pose without tipping over
-- ------------------------------------------------------------------------------------------

Config.Exercises["yoga"] = {
	label = "Yoga",
	-- Yoga walks through a chain of poses and one clean rep is one move into the next, so it has to
	-- be an exercise that counts reps -- the hold family counts seconds and would never move the
	-- routine on.
	--
	-- The two pads are what it wants: down and up is a breath, and a breath is what a yoga move is.
	-- Hold and release read as effort, which this is not.
	family = "tempo",
	control = "none",

	-- The routine is nine poses long, so this is a bit over two times round it.
	reps = 8,
	energy = 5,

	stamina = {perrep = 1.5, permiss = 3.0, regen = 1.8},

	gives = {flexibility = 1.40, lungs = 0.55, condition = 0.35}
}

Config.ExerciseDefaults = {
	-- Used for a machine type that has no entry above, so a machine never ends up without an
	-- exercise just because somebody added a new type and forgot this file.
	label = "",
	family = "press",
	control = "weight",

	weight = {min = 10, max = 120, step = 5, value = 40, unit = "kg"},
	speed = {min = 4, max = 20, step = 1, value = 9, unit = "km/h"},
	styles = {"punches", "kicks", "combo"},

	reps = 12,
	energy = 8,

	stamina = {perrep = 5.0, permiss = 4.5, regen = 1.5},

	gives = {strength = 0.80, condition = 0.30},

	repms = 1200 -- Fallback rep length in ms, only used when the machine has no base animation to measure
}

Config.ExerciseSettings = {
	staminaitem = "", -- Item the player can use mid set to get stamina back (leave "" to disable), e.g. "water"
	staminaitemvalue = 45, -- How much stamina one of those items gives back. The item is only
	-- consumed while the player is actually training, otherwise he is told it is worth nothing.

	minrepms = 700, -- Shortest a single rep animation may take (ms)
	maxrepms = 4000, -- Longest a single rep animation may take (ms)

	repserverdelay = 120, -- Extra ms added to the rep animation before the ped goes back to resting

	streakbonus = 0.02, -- Extra stat xp per rep in the current clean streak (0.02 = +2% per rep)
	streakbonusmax = 0.60, -- Cap for the streak bonus

	sessionbonus = 60, -- Bonus for finishing all the reps, only paid for reps the server actually counted

	maxrepsperminute = 140, -- Anti cheat, reps above this rate in one session get ignored
	maxsessionminutes = 45, -- Anti cheat, a session longer than this gets closed by the server
	minsessionseconds = 6, -- Anti cheat, a session cannot be restarted faster than this

	saveeveryreps = 10, -- How often progress gets written to the database during a session

	-- HOW HARD AN ANIMATION STOPS.
	--
	-- The ped and the object he is holding are stopped by two different natives with two different
	-- ideas of what a number means, and when they disagree you see it. On a skipping rope you see
	-- it very clearly: the man stops skipping and the rope carries on turning by itself for a
	-- moment, because his animation was replaced instantly and the rope's was eased out.
	--
	-- Higher is harder. If a prop still winds down after the ped has stopped, raise propstop; if
	-- something now snaps in a way that looks cheap, lower it. These are the two numbers to play
	-- with, and they are here rather than buried in the code because which value looks right is
	-- something you can see and nobody else can.
	-- SHORTER SETS, FOR FILMING AND TESTING.
	--
	-- Multiplies the reps of EVERY exercise. 1.0 is the real thing. 0.2 makes a twelve rep bench
	-- into two and a forty five rep treadmill into nine -- short enough to record without sitting
	-- through a whole set, and it keeps the long exercises longer than the short ones, so a video
	-- still shows what each machine is like.
	--
	-- Nothing else changes: the xp, the energy and the stats are all still per rep, so a shortened
	-- set is worth proportionally less. It is a shorter set, not a cheaper one.
	--
	-- ANYTHING BUT 1.0 PRINTS A WARNING IN THE CONSOLE EVERY TIME THE RESOURCE STARTS. That is on
	-- purpose. The way this setting goes wrong is not somebody misusing it -- it is somebody
	-- filming a trailer on a Tuesday and shipping it at 0.2 on the Friday.
	repsmultiplier = 1.0,

	propstop = 1000.0, -- How hard an object's animation is stopped (StopEntityAnim)
	pedstop = 8.0, -- How hard the ped's own animation is stopped (StopAnimTask)

	-- THE MOUSE WHILE A SET IS RUNNING.
	--
	-- false, and the interface holds the keyboard but the mouse stays with the game, so the player
	-- can still look around at himself while he trains. That is the whole reason to have cameras.
	--
	-- true puts a cursor on screen instead. Everything on the HUD becomes clickable -- and mouse
	-- look is gone for the length of the set, because the mouse cannot be a cursor and a camera at
	-- the same time. There is nothing on the HUD that needs clicking: the key that ends a set is
	-- printed on it and works either way.
	--
	-- SetNuiFocusKeepInput is on in both. That one is about the GAME still getting keys, which it
	-- must -- it is not what decides whether there is a cursor. That is the second argument of
	-- SetNuiFocus, and this is it.
	mousewhiletraining = false,

	-- HOW OFTEN THE GAINS SHOW THEMSELVES DURING A SET, IN SECONDS.
	--
	-- Every rep earns something, and every stat the machine trains earns it at once, so showing
	-- each one as it lands is a bubble blinking away in the corner every second and a half for the
	-- whole set -- next to a minigame the player is trying to keep time with. They are collected
	-- instead and shown together once every this many seconds: quiet, one short group, quiet.
	--
	-- Raise it for something calmer still. 0 turns them off completely -- the totals are on the
	-- card at the end of the set either way, which is when anybody actually reads them.
	gainpopevery = 8,

	-- HOW LONG THE CLIENT WAITS FOR A MACHINE THAT WILL NEVER BE READY, IN MILLISECONDS.
	--
	-- Getting on a machine ends with the server saying it is resting, and the exercise card goes up
	-- the moment it does. Once in a long while that answer never comes, and then the player is
	-- standing on a machine watching nothing happen with no way to know why.
	--
	-- After this long the client says so in the console, asks the server once to put the machine on
	-- its feet, and if that does not work either it takes him off and tells him. Six seconds is
	-- comfortably longer than any enter animation in the resource -- the longest is under two.
	--
	-- 0 turns the watchdog off and goes back to waiting for ever. There is no good reason to.
	stuckafterms = 6000,

	-- HOW LONG A MENU MAY BE MISSING BEFORE THE GAME STOPS BELIEVING IN IT, IN MILLISECONDS.
	--
	-- The setting above is for a machine that never becomes ready. This one is for the opposite and
	-- nastier case: the machine is ready, the game is sure a screen is on the player's monitor, and
	-- there is nothing there. He stands on the machine in the resting animation with no menu, and
	-- the key that would normally bring it back does nothing, because it asks the same flag.
	--
	-- The interface reports what it is really drawing once a second. When that disagrees with the
	-- game for longer than this, the game is the one that is wrong: the menu is put back and he
	-- carries on. Three times in one visit to one machine and he is taken off it and told instead,
	-- because at that point it is not going to start working.
	--
	-- Four seconds is deliberately longer than the beat and longer than any of the open-and-confirm
	-- timers, so a menu that is simply on its way is never mistaken for one that is missing.
	--
	-- 0 turns it off. Then a flag is believed for ever again, which is exactly the bug.
	desyncafterms = 4000
}
