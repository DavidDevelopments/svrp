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
-- ENGLISH
--
-- One file per language, and every one of them holds the same keys. This is the one the resource
-- falls back to: a key missing from another language is read from here rather than showing up as
-- nothing at all, so a translation that is behind is still a working translation.
--
-- Config.Language in config.lua picks which of them is used. The name there is the name below.
--
-- The interface has its own copies in html/languages/<code>.json -- the same eighteen languages,
-- and the resource tells the interface which one to draw when it starts.
--
-- ADDING YOUR OWN
--   1. copy this file to language/<code>.lua
--   2. change the name on the Language line to whatever you want to write in Config.Language
--   3. translate the right hand side of every line and nothing else
--
-- What must survive translation, in any language:
--   %s and %d          filled in by the resource -- a name, a number. Keep them, keep their order.
--   <span ...> </span> the key cap in a prompt. Translate around it, not through it.
--   ~INPUT_CONTEXT~    the game draws the player's own key here.
--   ~b~ and ~s~        the game's own colour codes.
--   .. Config.Keys ..  Lua, not text. Leave those pieces exactly as they are.
-- ------------------------------------------------------------------------------------------------

Language = Language or {}

Language["English"] = {
	["gym"] = "Gym",
	["machine"] = "Use Machine",
	["exercise"] = "Exercise",
	["stopexercise"] = "Stop Exercise",
	["pressformachine-normal"] = "Press <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> to use the machine",
	["pressformachine-3d"] = "Press ["..Config.Keys.machineuse.."] to use the machine",
	["pressformachine-classic"] = "Press ~INPUT_CONTEXT~ to use the machine",
	["pressformachine-float"] = "Press ~b~["..Config.Keys.machineuse.."]~s~ to use the machine",
	-- Interaction style 5. The -prompt line is the sentence, without the key: the key is drawn as
	-- its own cap, so rebinding it never pushes the text around. The -prompticon is optional and
	-- empty on purpose -- an icon on every prompt is noise. Put a Font Awesome name in one
	-- ("fa-dumbbell", "fa-door-open") and that prompt gets a small icon, the rest stay clean.
	["pressformachine-prompt"] = "Use the machine",
	["pressformachine-prompticon"] = "",
	["machinetaken"] = "This machine is already being used.",
	["machinetoofar"] = "You are too far away from the machine.",
	["wait"] = "You have to wait a moment.",
	["statlevelup"] = "Your %s is now level %d.",
	["tootired"] = "You are too tired to keep training.",
	["notraining"] = "That is only worth something while you are training.",
	["exercisedone"] = "Nice work, that is the whole session done.",

	["gymuse"] = "Use Gym Point",
	["pressforentry"] = "Press <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> to open the gym",
	["pressforentry-normal"] = "Press <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> to open the gym",
	["pressforentry-3d"] = "Press ["..Config.Keys.machineuse.."] to open the gym",
	["pressforentry-classic"] = "Press ~INPUT_CONTEXT~ to open the gym",
	["pressforentry-float"] = "Press ~b~["..Config.Keys.machineuse.."]~s~ to open the gym",
	["pressforentry-prompt"] = "Open the gym",
	["pressforentry-prompticon"] = "",
	["pressforbuy-normal"] = "Press <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> to look at this gym",
	["pressforbuy-3d"] = "Press ["..Config.Keys.machineuse.."] to look at this gym",
	["pressforbuy-classic"] = "Press ~INPUT_CONTEXT~ to look at this gym",
	["pressforbuy-float"] = "Press ~b~["..Config.Keys.machineuse.."]~s~ to look at this gym",
	["pressforbuy-prompt"] = "Look at this gym",
	["pressforbuy-prompticon"] = "",
	["pressformanagment-normal"] = "Press <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> to manage the gym",
	["pressformanagment-3d"] = "Press ["..Config.Keys.machineuse.."] to manage the gym",
	["pressformanagment-classic"] = "Press ~INPUT_CONTEXT~ to manage the gym",
	["pressformanagment-float"] = "Press ~b~["..Config.Keys.machineuse.."]~s~ to manage the gym",
	["pressformanagment-prompt"] = "Manage the gym",
	["pressformanagment-prompticon"] = "",
	["pressforstore-normal"] = "Press <span id='infobindcolor'>"..Config.Keys.machineuse.."</span> to open the supplement store",
	["pressforstore-3d"] = "Press ["..Config.Keys.machineuse.."] to open the supplement store",
	["pressforstore-classic"] = "Press ~INPUT_CONTEXT~ to open the supplement store",
	["pressforstore-float"] = "Press ~b~["..Config.Keys.machineuse.."]~s~ to open the supplement store",
	["pressforstore-prompt"] = "Supplement store",
	["pressforstore-prompticon"] = "",

	["accessowner"] = "Your gym",
	["accessownertext"] = "train whenever you want",
	["accessfree"] = "Free gym",
	["accessfreetext"] = "nothing to pay here",
	["accesspass"] = "%d day pass",
	["accesspasstext"] = "%d days left",
	["accessentry"] = "One time entry",
	["accessentrytext"] = "%d of %d minutes left",

	["gymclosed"] = "This gym is closed right now.",
	["noaccess"] = "You have to pay your way in before you can train here.",
	["notwhitelisted"] = "This gym is not open to you.",
	["nomoney"] = "You cannot afford that.",
	["noroom"] = "You cannot carry that.",
	["notforsale"] = "This gym is not for sale.",
	["notowner"] = "You do not own this gym.",
	["nopassitem"] = "You do not have a gym pass on you.",
	["passnothere"] = "You have to be standing at the gym this pass belongs to.",
	["nothingtowithdraw"] = "There is nothing to withdraw.",
	["playergone"] = "That player is not next to you anymore.",
	["nocreator"] = "You are not allowed to use the gym creator. The server console says why.",
	["noaction"] = "You are not allowed to do that in the gym creator.",
	["noownertoremove"] = "This gym does not have an owner.",
	["ownerremoved"] = "%s is back on the market, it was owned by %s.",

	["boughtentry"] = "You paid for %d minute(s) of training.",
	["boughtpass"] = "You bought a %d day pass.",
	["boughtitem"] = "You bought %dx %s.",
	["boughtgym"] = "The gym is yours now.",
	["usedpass"] = "Your pass is active for %d more day(s).",
	["withdrew"] = "You took $%d out of the gym.",
	["transferred"] = "The gym belongs to %s now.",
	["gotgym"] = "You are the new owner of this gym.",
	["soldgym"] = "You sold the gym for $%d.",
	["pricingsaved"] = "Pricing saved.",
	["shopsaved"] = "Supplement store saved.",
	["sellnote"] = "You get %d%% of what the gym is worth, plus whatever is still in the till.",

	["needname"] = "The gym needs a name.",
	["needentry"] = "The gym needs an entry point.",
	["machinelimit"] = "This gym is full. %s machine(s) were not saved -- the limit is %s.",
	["gymsaved"] = "%s has been saved.",
	["gymremoved"] = "%s has been removed.",
	["keyselect"] = "Select position",
	["keyplace"] = "Place it here",
	["keymove"] = "Move point",
	["keyrotate"] = "Rotate",
	["keyheight"] = "Move up/down",
	["keycancel"] = "Cancel",
	["keygizmomode"] = "Move or turn",
	["keyspacelocal"] = "Object axes",
	["keyspaceworld"] = "World axes",
	["keyplacemode"] = "Gizmo or point at it",
	["keyendpreview"] = "Back to the creator",
	["pointentry"] = "Gym Entry Point",
	["pointmanagment"] = "Gym Managment Point",
	["pointstore"] = "Supplement Store Point",
	["pointped"] = "Reception Ped",
	["nopermission"] = "You are not allowed to do that.",
	["exercisetoosoon"] = "Catch your breath first.",
	["statsloading"] = "One second, still finding your training record.",

	-- Training on the floor, see Config.AnywhereExercises.
	["alreadytraining"] = "You are already training.",
	["anywhereoff"] = "Training on the floor is turned off here.",
	["anywhereonlygym"] = "You have to be inside a gym to train here.",
	["anywherenotready"] = "Stand still on the ground first.",
	["anywhereunknown"] = "You cannot do %s on the floor.",
	["anywherelist"] = "On the floor you can do: %s",
	["anywherehow"] = "Use /%s <exercise>",
	["gymworkoutkey"] = "Train on the floor",
	["placingcancelled"] = "Placing cancelled.",
	["previewing"] = "Looking around the gym",
	["pedmodelbad"] = "The ped %s will not load on this server, using %s instead.",
	["placemachinesub"] = "F switches between the gizmo and pointing at it. Numbers can always be typed.",
	["energytootired"] = "You are too worn out to train. Give it some time.",
	["cardfailed"] = "Something went wrong opening that. You are off the machine, try again.",
	["statdecay"] = "You have not trained %s in a while. Level %s down to %s.",
	["activityxp"] = "%s, +%s xp.",

	["cameraskey"] = "Switch camera while training",
	["camgame"] = "Your own camera",
	["camfront"] = "From the front",
	["camside"] = "From the side",
	["camclose"] = "Close up",
	["camlow"] = "Low angle",
	["camtop"] = "From above",
	["camhead"] = "Over the head",
	["camsled"] = "Along the sled",
	["cambar"] = "On the bar",
	["camfeet"] = "On the feet",
	["camhigh"] = "High angle",
	["camwide"] = "Wide shot",
	["camback"] = "From behind",
	["camlegs"] = "On the legs",
	["camrail"] = "Down the rail",
	["camshoulder"] = "Over the shoulder",
	["camface"] = "Face on",
	["energyback"] = "That helps, you have some energy back.",

	["supplementon"] = "%s. You can feel it.",
	["supplementoff"] = "%s has worn off.",
	["supplementcrash"] = "The %s is wearing off and it is taking you with it.",
	["supplementmax"] = "You have had enough for now. Let something wear off first.",
	["supplementnotraining"] = "That is only worth taking on a machine.",
	["supplementcarried"] = "Saved. %s will pick you up the moment you run out.",
	["supplementfull"] = "You are not tired enough for that yet.",

	["specaddress"] = "Address",
	["specmachines"] = "Machines",
	["specpasses"] = "Active passes",
	["specbalance"] = "In the till",
	["specstore"] = "Supplement store",
	["yes"] = "Yes",
	["no"] = "No",
}
