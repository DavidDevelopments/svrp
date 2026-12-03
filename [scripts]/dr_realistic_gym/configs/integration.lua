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
--  TALKING TO THIS RESOURCE FROM ANOTHER ONE
--
--  Nothing in here has to be touched to run a gym. It is the wiring for a server that wants its own
--  HUD, phone app, job script or logger to know what people are doing in the gym -- or to open a
--  gym screen from somewhere else.
--
--  The COMMANDS are not here, they are in config.lua where they are useful to everybody.
--
--  There are also 19 client and 37 server exports. They are listed in fxmanifest.lua and written up
--
-- ================================================================================================

Config.Integration = Config.Integration or {}

Config.Integration.listen = {
	-- Events THIS resource waits for. Trigger them from anywhere -- a menu, a phone, an item.
	--
	--     TriggerEvent("rtx_gym:OpenStats")
	--
	openstats = "rtx_gym:OpenStats", -- client, opens the training record
	closeall = "rtx_gym:CloseAll" -- client, shuts every gym interface
}

Config.Integration.events = {
	-- Events this resource FIRES, for anything that wants to know what people are doing.
	-- All of these are server side except where it says otherwise, and all carry the player's
	-- server id first:
	--
	--     AddEventHandler("rtx_gym:ExerciseStart", function(playersource, datadata)
	--         print(playersource .. " started " .. datadata.type)
	--     end)
	--
	enabled = true, -- false and none of them are fired, whatever the names say

	-- On a machine. datadata = {machineid, type, gymid}
	machinestart = "rtx_gym:MachineStart", -- got on one
	machinestop = "rtx_gym:MachineStop", -- got off one

	-- Training. datadata carries the whole setup: type, gymid, machineid, weight, speed, style,
	-- reps, energy -- and for the finish, how it went.
	exercisestart = "rtx_gym:ExerciseStart",
	exercisefinish = "rtx_gym:ExerciseFinish",

	-- One clean rep. The busiest of them by a distance -- a full set fires it twenty times, so
	-- leave it "" unless something is really counting reps.
	exerciserep = "",

	-- A stat went up a level. datadata = {stat, label, level}
	levelup = "rtx_gym:LevelUp",

	-- Somebody took a supplement. datadata = {item, label, minutes}
	supplement = "rtx_gym:Supplement",

	-- The same three, on the CLIENT of the player they happened to, for HUDs and animations.
	-- These carry no player id, they are always about the local player.
	clientstart = "rtx_gym:Client:ExerciseStart",
	clientfinish = "rtx_gym:Client:ExerciseFinish",
	clientmachine = "rtx_gym:Client:Machine" -- (ondata, machinetype)
}
-- The older, fixed name for the finish event. It still fires alongside whatever
-- Config.Integration.events.exercisefinish is set to, so nothing written against it breaks.
--   AddEventHandler("rtx_gym:Global:ExerciseFinished", function(playersource, machinetype, data)
