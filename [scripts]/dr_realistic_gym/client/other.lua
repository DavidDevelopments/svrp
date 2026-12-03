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

function AllowedInteraction()
	-- Everything in the resource that could talk to the player goes through here first. Add your own
	-- conditions if your server has more places where a prompt would be in the way.
	local allowed = true

	if IsPedInAnyVehicle(PlayerPedId(), false) == true
		or IsPlayerDownRTX()
		or IsPauseMenuActive()
		or LocalPlayer.state.invOpen == true
	then
		allowed = false
	end

	if GymCreatorBusy ~= nil and GymCreatorBusy() == true then
		-- Building a gym. Nothing in the world may prompt him while he is placing things, including
		-- anything a target system would have offered.
		allowed = false
	end

	return allowed
end

function ShowGtaClassicInteraction(textdata)
	AddTextEntry("gtavclassicinteractionrtxaireastery", textdata)
	BeginTextCommandDisplayHelp("gtavclassicinteractionrtxaireastery")
	EndTextCommandDisplayHelp(0, false, true, -1)
end

function showHelp(text, coords)
    AddTextEntry('floatingHelpNotification' .. GetGameTimer()//10000, "<FONT SIZE='8'>" .. text)
    SetFloatingHelpTextWorldPosition(1, coords)
    SetFloatingHelpTextStyle(1, 1, 2, -1, 3, 0) 
    BeginTextCommandDisplayHelp('floatingHelpNotification' .. GetGameTimer()//10000)
    EndTextCommandDisplayHelp(2, false, false, 0)
end


function GetPlayerGender()
    local ped = PlayerPedId()
    local model = GetEntityModel(ped)

    if model == GetHashKey("mp_m_freemode_01") then
        return "male"
    elseif model == GetHashKey("mp_f_freemode_01") then
        return "female"
    end

    return "unknown"
end



function DrawText3D(x, y, z, text)
	local onScreen,_x,_y=World3dToScreen2d(x,y,z)
	local px,py,pz=table.unpack(GetGameplayCamCoords()) 
	if onScreen then
		SetTextScale(0.35, 0.35)
		SetTextFont(4)
		SetTextProportional(1)
		SetTextColour(255, 255, 255, 255)
		SetTextEntry("STRING")
		SetTextCentre(1)
		AddTextComponentString(text)
        DrawText(_x,_y)
        local factor = (string.len(text)) / 240
		DrawRect(_x, _y + 0.0125, 0.015 + factor, 0.03, 0, 0, 0, 150)
	end
end

function ShowInteraction(textdata, coordsdata)
	if Config.GymInteractionSystem == 1 then
		GymSendUI({
			message = "infonotifyshow",
			infonotifytext = Language[Config.Language][textdata.."-normal"]
		})	
		Citizen.Wait(500)
	elseif Config.GymInteractionSystem == 2 then
		DrawText3D(coordsdata.x, coordsdata.y, coordsdata.z, Language[Config.Language][textdata.."-3d"])	
	elseif Config.GymInteractionSystem == 3 then	
		ShowGtaClassicInteraction(Language[Config.Language][textdata.."-classic"])
	elseif Config.GymInteractionSystem == 4 then	
		showHelp(Language[Config.Language][textdata.."-float"], coordsdata)
	elseif Config.GymInteractionSystem == 5 then
		-- The RTX prompt. The key is not written into the sentence, it is drawn as its own cap, so
		-- it stays readable whatever anybody rebinds it to and it matches the rest of the interface.
		GymSendUI({
			message = "GymPromptShow",
			text = Language[Config.Language][textdata.."-prompt"] or Language[Config.Language][textdata.."-3d"],
			icon = Language[Config.Language][textdata.."-prompticon"] or "fa-dumbbell",
			key = Config.Keys.machineuse
		})

		Citizen.Wait(500)
	end
end

function HideInteraction()
	if Config.GymInteractionSystem == 1 then
		GymSendUI({ message = "hidenotify" })
	elseif Config.GymInteractionSystem == 5 then
		GymSendUI({ message = "GymPromptHide" })
	end
end
-- ================================================================================================
--
--  TARGET SYSTEMS
--
--  Everything the resource offers through a target system is registered from here, and this file is
--  open source so a system that is not one of the three below is one branch to add.
--
--  Three kinds of zone, and the difference matters:
--
--    "model"   every object of a model, anywhere. This is what a MACHINE uses -- one registration
--              for "bench press" and every bench in the city answers to it, including the ones
--              inside an MLO that this resource never spawned and whose handles it never holds.
--              Which of them was looked at is not lost: the target system hands the ENTITY to the
--              action, and the entity is the machine.
--    "coords"  a box on a spot on the floor. The front desk, the office, the supplement counter.
--    "entity"  one specific object, by handle. Registered per object, so it only ever covers the
--              ones this resource spawned itself and only while that handle is alive. Nothing uses
--              it now -- machines were registered this way first and it found nothing, because a
--              machine standing in an MLO is not an object this client ever created.
--
--  targetevent is either the name of an event or a function, and targetcheck the same. Both are
--  handed the entity, which is the only thing that says which bench out of eight is being looked
--  at -- three target systems each pass their action a different set of arguments, and a function
--  is what makes that one shape.
--
-- ================================================================================================

GymTargetZones = {}
GymTargetFailed = {}

local function GymTargetFire(targeteventdata, entitydata)
	if type(targeteventdata) == "function" then
		targeteventdata(entitydata)
	elseif type(targeteventdata) == "string" and targeteventdata ~= "" then
		TriggerEvent(targeteventdata, entitydata)
	end
end

local function GymTargetAllowed(targetcheckdata, entitydata)
	-- AllowedInteraction is asked on every zone, always. It is the one place this resource decides
	-- whether it should be talking to the player at all -- in a car, dead, in the pause menu, or
	-- building a gym in the creator -- and a target option is exactly as unwelcome in those moments
	-- as a prompt would be.
	if AllowedInteraction() == false then
		return false
	end

	-- The entity is handed on, because a zone registered by MODEL is one registration standing for
	-- every object of that model in the world -- and the only thing that says which of them is
	-- being looked at is the entity the target system found.
	if type(targetcheckdata) == "function" then
		return targetcheckdata(entitydata) == true
	end

	return true
end

function AddTargetZone(targettypedata, targetnamedata, targetdata, targetheadingdata, targetdistancedata, targetlabeldata, targeticondata, targeteventdata, targetcheckdata)
	if Config.Target == nil or Config.Target.enabled ~= true then
		return
	end

	if targetnamedata == nil or targetnamedata == "" then
		return
	end

	if GymTargetZones[targetnamedata] ~= nil then
		-- Registered already. Every target system happily takes the same name twice and then shows
		-- the option twice, which is how a machine ends up offering "Use the machine" three times.
		return
	end

	local systemdata = Config.Target.system
	local resourcedata = Config.Target.resources[systemdata]

	if resourcedata == nil or GetResourceState(resourcedata) == "missing" then
		return
	end

	if targettypedata == "entity" and (targetdata == nil or DoesEntityExist(targetdata) == false) then
		return
	end

	local okdata, errdata = pcall(function()
		if systemdata == "interact" then
			local options = {{name = targetnamedata, label = targetlabeldata,
				action = function(entity) GymTargetFire(targeteventdata, entity) end,
				canInteract = function(entity) return GymTargetAllowed(targetcheckdata, entity) end}}
			local interaction = {name = targetnamedata, distance = math.max(8.0, targetdistancedata),
				interactDst = math.min(targetdistancedata, 2.5), options = options}
			local id
			if targettypedata == "entity" then
				interaction.entity = targetdata
				interaction.offset = vec3(0.0, 0.0, 0.4)
				id = exports[resourcedata]:AddLocalEntityInteraction(interaction)
			elseif targettypedata == "model" then
				error("interact requires an entity registration for removable machine targets")
			else
				interaction.coords = vec3(targetdata.x, targetdata.y, targetdata.z + 0.35)
				id = exports[resourcedata]:AddInteraction(interaction)
			end
			if id == nil then error("interact did not return an interaction id") end
			GymTargetZones[targetnamedata] = {kind = "interact", id = id}
		elseif systemdata == "oxtarget" then
			local optiondata = {
				{
					name = targetnamedata,
					icon = targeticondata,
					label = targetlabeldata,
					distance = targetdistancedata,
					onSelect = function(datadata)
						GymTargetFire(targeteventdata, datadata ~= nil and datadata.entity or nil)
					end,
					canInteract = function(entitydata, distancedata, coordsdata, namedata)
						return GymTargetAllowed(targetcheckdata, entitydata)
					end
				}
			}

			if targettypedata == "entity" then
				exports[resourcedata]:addLocalEntity(targetdata, optiondata)
				GymTargetZones[targetnamedata] = {kind = "entity", entity = targetdata}
			elseif targettypedata == "model" then
				exports[resourcedata]:addModel(GetHashKey(targetdata), optiondata)
				GymTargetZones[targetnamedata] = {kind = "model", model = targetdata}
			else
				local zonedata = exports[resourcedata]:addBoxZone({
					name = targetnamedata,
					coords = vector3(targetdata.x, targetdata.y, targetdata.z + 0.5),
					size = vec3(2.0, 2.0, 2.0),
					rotation = targetheadingdata or 0.0,
					options = optiondata
				})

				GymTargetZones[targetnamedata] = {kind = "zone", zone = zonedata}
			end
		elseif systemdata == "qbtarget" or systemdata == "qtarget" then
			local optiondata = {
				{
					name = targetnamedata,
					icon = targeticondata,
					label = targetlabeldata,
					action = function(entitydata)
						GymTargetFire(targeteventdata, entitydata)
					end,
					canInteract = function(entitydata, distancedata, datadata)
						return GymTargetAllowed(targetcheckdata, entitydata)
					end
				}
			}

			if targettypedata == "entity" then
				exports[resourcedata]:AddTargetEntity(targetdata, {options = optiondata, distance = targetdistancedata})
				GymTargetZones[targetnamedata] = {kind = "entity", entity = targetdata}
			elseif targettypedata == "model" then
				exports[resourcedata]:AddTargetModel({GetHashKey(targetdata)}, {options = optiondata, distance = targetdistancedata})
				GymTargetZones[targetnamedata] = {kind = "model", model = targetdata}
			else
				local zonecoords = vector3(targetdata.x, targetdata.y, targetdata.z + 0.5)

				exports[resourcedata]:AddBoxZone(targetnamedata, zonecoords, 2.0, 2.0, {
					name = targetnamedata,
					heading = targetheadingdata or 0.0,
					debugPoly = false,
					minZ = zonecoords.z - 1.5,
					maxZ = zonecoords.z + 1.5
				}, {options = optiondata, distance = targetdistancedata})

				GymTargetZones[targetnamedata] = {kind = "zone", zone = targetnamedata}
			end
		end
	end)

	if okdata == false and GymTargetFailed[targetnamedata] == nil then
		-- Once per zone. The reconciler comes back every second, so without this a target system
		-- that answers with an error fills the console faster than anything can be read in it.
		GymTargetFailed[targetnamedata] = true

		print("[RTX GYM] ^1" .. tostring(Config.Target.system) .. " refused the target zone "
			.. tostring(targetnamedata) .. ": " .. tostring(errdata) .. "^0")
		print("[RTX GYM] ^1That is the target resource saying no, not this one. Check that "
			.. tostring(resourcedata) .. " is the version its exports below were written against.^0")
	end
end

function RemoveTargetZone(targetnamedata)
	if Config.Target == nil or Config.Target.enabled ~= true then
		return
	end

	local zonehandler = GymTargetZones[targetnamedata]

	if zonehandler == nil then
		return
	end

	-- Forgotten first, whatever happens below. A zone that failed to come off is still gone as far
	-- as this resource is concerned, and leaving it in the list would stop it ever being registered
	-- again on the same name.
	GymTargetZones[targetnamedata] = nil

	local systemdata = Config.Target.system
	local resourcedata = Config.Target.resources[systemdata]

	if resourcedata == nil or GetResourceState(resourcedata) == "missing" then
		return
	end

	local okdata, errdata = pcall(function()
		if systemdata == "interact" then
			exports[resourcedata]:RemoveInteraction(zonehandler.id)
		elseif systemdata == "oxtarget" then
			if zonehandler.kind == "entity" then
				-- The object it was on is usually already deleted by the time this runs -- that is
				-- what took the machine away. ox wants the handle anyway and does not mind.
				exports[resourcedata]:removeLocalEntity(zonehandler.entity, targetnamedata)
			elseif zonehandler.kind == "model" then
				exports[resourcedata]:removeModel(GetHashKey(zonehandler.model), targetnamedata)
			else
				exports[resourcedata]:removeZone(zonehandler.zone)
			end
		elseif systemdata == "qbtarget" or systemdata == "qtarget" then
			if zonehandler.kind == "entity" then
				exports[resourcedata]:RemoveTargetEntity(zonehandler.entity, targetnamedata)
			elseif zonehandler.kind == "model" then
				exports[resourcedata]:RemoveTargetModel({GetHashKey(zonehandler.model)}, targetnamedata)
			else
				exports[resourcedata]:RemoveZone(zonehandler.zone)
			end
		end
	end)

	if okdata == false then
		print("[RTX GYM] ^1Could not remove the target zone " .. tostring(targetnamedata) .. ": " .. tostring(errdata) .. "^0")
	end
end

function ClearTargetZones()
	for targetnamedata, zonehandler in pairs(GymTargetZones) do
		RemoveTargetZone(targetnamedata)
	end

	GymTargetZones = {}
	GymTargetFailed = {}
end

progressPromise = nil

RegisterNUICallback("rtxProgressStart", function(_, cb)
    
    cb({})
end)

RegisterNUICallback("rtxProgressDone", function(data, cb)
    if progressPromise then
        progressPromise:resolve(true)
        progressPromise = nil
    end
    cb({})
end)

RegisterNUICallback("rtxProgressCancel", function(_, cb)
    if progressPromise then
        progressPromise:resolve(false)
        progressPromise = nil
    end
    cb({})
end)

function StartProgress(opts)
    if progressPromise then return false end

    progressPromise = promise.new()
    GymSendUI({
        message   = "RTX_PROGRESS_START",
        title     = opts.title or "Progress",
        label     = opts.label or "",
        icon      = opts.icon or "fa-solid fa-spinner",
        timeMs    = opts.time or 5000,
        canCancel = opts.canCancel ~= false
    })

    return Citizen.Await(progressPromise)
end

local HelpNotify = {}

function HelpNotify.Show(opts)
    opts = opts or {}

    GymSendUI({
        message    = "HelpNotifyShow",
        title      = opts.title or "Help",
        text       = opts.text or "",
        tagline    = opts.tagline or nil,
        icon       = opts.icon or "fa-circle-info",
        keys       = opts.keys or nil,
        autoHideMs = opts.autoHideMs or 0
    })
end

function HelpNotify.Hide()
    GymSendUI({
        message = "HelpNotifyHide"
    })
end

exports("ShowHelpNotify", HelpNotify.Show)
exports("HideHelpNotify", HelpNotify.Hide)


local Notify = {}
local notifyIdCounter = 0

function Notify.Show(opts)
    opts = opts or {}
    notifyIdCounter = notifyIdCounter + 1
    local id = notifyIdCounter

    exports['dr-notify']:Notify(opts.text ~= "" and (opts.text or opts.title) or opts.title,
        opts.type or "inform", opts.timeout or 5000)
    return id
end


function Notify.Hide(id)
    if not id then return end

    GymSendUI({
        message = "NotifyHide",
        id      = id
    })
end

function Notify.HideAll()
    GymSendUI({
        message = "NotifyHide"
    })
end
exports("ShowNotify",     Notify.Show)
exports("HideNotify",     Notify.Hide)
exports("HideAllNotify",  Notify.HideAll)


-- ------------------------------------------------------------------------------------------
-- RUNNING LONGER
--
-- Config.SprintStamina in configs/stats.lua turns this on and sets the two rates. It is in here,
-- in the open file, because how a server wants sprinting to feel is not something a gym should
-- decide for it -- swap the whole thread if you have your own stamina system.
--
-- RestorePlayerStamina takes a share of the whole bar, 0.0 to 1.0, and adds it. Small amounts,
-- often, is what makes it look like the player simply has more in him rather than like something
-- is topping him up.
-- ------------------------------------------------------------------------------------------

local GymSprintShare = 0.0

function SetGymSprintShare(percentdata)
	-- Called from ApplyGymStat below whenever the condition stat moves. Kept as its own function so
	-- a server that drives the stat from somewhere else can feed this directly.
	GymSprintShare = math.max(0.0, math.min(1.0, tonumber(percentdata) or 0.0))
end

Citizen.CreateThread(function()
	while true do
		local sleepdata = 500

		if Config.SprintStamina ~= nil and Config.SprintStamina.enabled == true and GymSprintShare > 0.0 then
			sleepdata = math.max(50, math.floor(tonumber(Config.SprintStamina.tickms) or 200))

			local peddata = PlayerPedId()

			if IsPlayerDownRTX() == false and DoesEntityExist(peddata) then
				local sprintingdata = IsPedSprinting(peddata)
				local ratedata = sprintingdata == true
					and (tonumber(Config.SprintStamina.sprinting) or 0.0)
					or (tonumber(Config.SprintStamina.resting) or 0.0)

				if ratedata > 0.0 then
					-- Scaled by how trained he is, so an untrained player gets nothing at all and
					-- the bar behaves exactly as GTA meant it to.
					local amountdata = ratedata * GymSprintShare * (sleepdata / 1000.0)

					RestorePlayerStamina(PlayerId(), amountdata)
				end
			end
		end

		Citizen.Wait(sleepdata)
	end
end)

-- ------------------------------------------------------------------------------------------
-- IS THE PLAYER DOWN?
--
-- Everything in the gym that has to let go of the player asks this: the machine he is on, the card
-- on his screen, the prompt at his feet, and training on the floor. Getting shot in the middle of a
-- set has to take him off the machine, or he lies there bleeding while the animation carries on.
--
-- IsEntityDead is only half the answer on most servers. An ambulance script usually puts a downed
-- player in a "last stand" -- health above zero, ped very much not dead as far as the game is
-- concerned -- and the gym would happily keep him training through it.
--
-- So this is here for you to change. Two of the common ones:
--
--     return IsEntityDead(PlayerPedId()) or LocalPlayer.state.isDead == true          -- qbx / ox
--     return IsEntityDead(PlayerPedId()) or exports["esx_ambulancejob"]:IsDead()      -- esx
-- ------------------------------------------------------------------------------------------

function IsPlayerDownRTX()
	local state = LocalPlayer and LocalPlayer.state
	return IsEntityDead(PlayerPedId()) or (state ~= nil
		and (state.isDead == true or state.inLaststand == true))
end

function GetGymActivityRTX()
	-- WHAT THE PLAYER IS DOING RIGHT NOW, IF IT IS WORTH ANYTHING.
	--
	-- Returns the name of an entry in Config.Activities, or nil for "nothing that counts". Called
	-- once a second, so keep it cheap.
	--
	-- This is the whole of it. A server that wants cycling to build condition, or hauling crates at
	-- the docks to build strength, adds a block to Config.Activities and a branch here -- and
	-- nothing else in the resource needs to know it happened.
	--
	-- The order matters: diving is also swimming, so it is asked first.
	local peddata = PlayerPedId()

	if IsPedInAnyVehicle(peddata, false) then
		-- Being driven across the map is not exercise, however fast it is going.
		return nil
	end

	if IsPedSwimmingUnderWater ~= nil and IsPedSwimmingUnderWater(peddata) then
		return "diving"
	end

	if IsPedSwimming(peddata) then
		return "swimming"
	end

	local runninghandler = Config.Activities ~= nil and Config.Activities.running or nil

	if IsPedSprinting(peddata) then
		return "running"
	end

	if runninghandler ~= nil and runninghandler.sprintonly == false and IsPedRunning(peddata) then
		-- Jogging, for a server that would rather the walk home counted for something.
		return "running"
	end

	return nil
end

Citizen.CreateThread(function()
	local closedOnDeath = false

	while true do
		if IsPlayerDownRTX() == true then
			if closedOnDeath == false then
				closedOnDeath = true
				HideInteraction()
			end

			Citizen.Wait(300)
		else
			closedOnDeath = false
			Citizen.Wait(500)
		end
	end
end)

function SendInterfaceData()
	GymSendUI({
		message = "updateinterfacedata",
		gymresourcenamedata = GetCurrentResourceName(),
		interfacecolordata = Config.InterfaceColor,
		hudsidedata = Config.ExerciseHudSide,
		currencydata = Config.Currency,
		currencysuffixdata = Config.CurrencySuffix,
		languagedata = Config.Language
	})
end

Citizen.CreateThread(function()
	Citizen.Wait(500)

	SendInterfaceData()
end)

-- ------------------------------------------------------------------------------------------
-- What a gym stat actually does in game.
--
-- This runs every time one of the player's stats changes and every time he loads in. It is the
-- one place you have to touch if you want a stat to do something on your server, and it is meant
-- to be edited, nothing else in the resource depends on what you write here.
--
-- statnamedata = the stat key from configs/stats.lua
-- leveldata    = the level the player is on right now
-- maxdata      = the level cap for this stat
-- percentdata  = leveldata / maxdata as 0.0 to 1.0, handy for scaling anything
--
-- Add a new stat in configs/stats.lua, give it to a few exercises in configs/exercises.lua, then
-- add a branch for it here. Nothing else needs changing.
--
-- Two switches in configs/stats.lua decide whether this ever runs:
--   Config.StatSystem.applyeffects = false  keeps the levels and the menu but never calls this
--   Config.StatSystem.enabled      = false  turns the whole stat system off, for a server that has
--                                           its own. The gyms and the minigames carry on, and every
--                                           finished exercise fires rtx_gym:Global:ExerciseFinished
--                                           on the server for your system to pick up.
--
-- Reading these stats from another resource does not need this file at all, the exports are listed
-- at the top of client/main.lua and in server/other.lua.
-- ------------------------------------------------------------------------------------------

function ApplyGymStat(statnamedata, leveldata, maxdata, percentdata)
	local playerid = PlayerId()

	if statnamedata == "strength" then
		-- Moves the GTA strength stat, which is what melee damage and climbing speed read from.
		StatSetInt(GetHashKey(GymStatPrefix() .. "STRENGTH"), math.floor(percentdata * 100), true)

		return
	end

	if statnamedata == "condition" then
		-- Two halves. This one is how FAST he sprints.
		StatSetInt(GetHashKey(GymStatPrefix() .. "STAMINA"), math.floor(percentdata * 100), true)
		SetRunSprintMultiplierForPlayer(playerid, 1.0 + (percentdata * 0.15))

		-- And this one is how LONG. The GTA stamina stat on its own does not reliably give a
		-- FiveM server a longer sprint, which is the thing players actually ask for -- so the bar
		-- is topped up instead, by the thread at the top of this file.
		SetGymSprintShare(percentdata)

		return
	end

	if statnamedata == "lungs" then
		-- Longer breath under water and a better swimmer.
		StatSetInt(GetHashKey(GymStatPrefix() .. "LUNG_CAPACITY"), math.floor(percentdata * 100), true)
		SetPedMaxTimeUnderwater(PlayerPedId(), 20.0 + (percentdata * 40.0))
		SetSwimMultiplierForPlayer(playerid, 1.0 + (percentdata * 0.4))

		return
	end

	if statnamedata == "combat" then
		-- Harder punches and kicks.
		SetPlayerMeleeWeaponDamageModifier(playerid, 1.0 + (percentdata * 0.6))

		return
	end

	if statnamedata == "flexibility" then
		-- Gets health back quicker after a fight or a fall.
		SetPlayerHealthRechargeMultiplier(playerid, 1.0 + (percentdata * 0.5))

		return
	end

	-- Any stat you add yourself lands here, do whatever you want with it.
end

function GymStatPrefix()
	-- GTA keeps two sets of player stats, story mode and online. Most servers run the online set.
	if NetworkIsGameInProgress() then
		return "MP0_"
	end

	return "SP0_"
end

-- ------------------------------------------------------------------------------------------
-- Placing things in the world.
--
-- Same system as the property creator in rtx_housing: a ray out of the player's head, a hex pad
-- under the spot he is looking at, an arrow when the thing has a facing, and the keys on screen
-- the whole time. Everything here is yours to restyle.
-- ------------------------------------------------------------------------------------------

function RotationToDirection(rotation)
	local adjustedRotation = {
		x = math.rad(rotation.x),
		y = math.rad(rotation.y),
		z = math.rad(rotation.z)
	}

	local direction = vector3(
		-math.sin(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
		math.cos(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
		math.sin(adjustedRotation.x)
	)

	return direction
end

function GetLookPosition()
	local playerhandler = PlayerPedId()
	local playercoords = GetEntityCoords(playerhandler)

	local camRot = GetGameplayCamRot(2)
	local direction = RotationToDirection(camRot)

	local headCoords = GetPedBoneCoords(playerhandler, 0x796E, 0.0, 0.0, 0.0)

	local start = headCoords + direction * 0.5
	local target = headCoords + direction * 7.0

	local rayHandle = StartShapeTestRay(
		start.x, start.y, start.z,
		target.x, target.y, target.z,
		1, playerhandler, 0
	)

	local _, hit, hitCoords = GetShapeTestResult(rayHandle)

	if hit and hitCoords and hitCoords.x and hitCoords.y and hitCoords.z then
		local dist = #(playercoords - hitCoords)

		if dist > 50.0 then
			return false, playercoords
		else
			return true, hitCoords
		end
	else
		return false, playercoords
	end
end

function DrawTriBothSides(a, b, c, r, g, b2, a2)
	DrawPoly(a.x, a.y, a.z, b.x, b.y, b.z, c.x, c.y, c.z, r, g, b2, a2)
	DrawPoly(c.x, c.y, c.z, b.x, b.y, b.z, a.x, a.y, a.z, r, g, b2, a2)
end

function LocalToWorld(origin, forward, right, x, y, zOff)
	return vector3(
		origin.x + forward.x * x + right.x * y,
		origin.y + forward.y * x + right.y * y,
		origin.z + zOff
	)
end

function GymDraw3DText(pos, text)
	if not text or text == "" then
		return
	end

	SetDrawOrigin(pos.x, pos.y, pos.z, 0)
	SetTextScale(0.35, 0.35)
	SetTextFont(4)
	SetTextProportional(1)
	SetTextCentre(true)
	SetTextColour(255, 255, 255, 220)
	BeginTextCommandDisplayText("STRING")
	AddTextComponentString(text)
	EndTextCommandDisplayText(0.0, 0.0)
	ClearDrawOrigin()
end

function GymPlacementColor()
	-- The pad and the arrow follow Config.InterfaceColor, so the creator matches the interface.
	local cleandata = tostring(Config.InterfaceColor or "#ff66ff"):gsub("#", "")

	if #cleandata ~= 6 then
		return 255, 102, 255
	end

	return tonumber(cleandata:sub(1, 2), 16) or 255,
		tonumber(cleandata:sub(3, 4), 16) or 102,
		tonumber(cleandata:sub(5, 6), 16) or 255
end

function DrawHexPad(origin)
	local outerR = 0.55
	local innerR = 0.42

	local zOuter = origin.z + 0.02
	local zInner = origin.z + 0.021

	local outer = {}
	local inner = {}

	for i = 0, 5 do
		local ang = (i / 6.0) * 2.0 * math.pi

		outer[#outer + 1] = vector3(origin.x + math.cos(ang) * outerR, origin.y + math.sin(ang) * outerR, zOuter)
		inner[#inner + 1] = vector3(origin.x + math.cos(ang) * innerR, origin.y + math.sin(ang) * innerR, zInner)
	end

	local centerOuter = vector3(origin.x, origin.y, zOuter)
	local centerInner = vector3(origin.x, origin.y, zInner)

	local pr, pg, pb = GymPlacementColor()

	for i = 1, 6 do
		local n = (i % 6) + 1

		DrawTriBothSides(centerOuter, outer[i], outer[n], pr, pg, pb, 200)
	end

	for i = 1, 6 do
		local n = (i % 6) + 1

		DrawTriBothSides(centerInner, inner[i], inner[n], 0, 0, 0, 235)
	end
end

function DrawCenteredArrow(origin, heading)
	local rad = math.rad(heading)
	local forward = vector3(math.cos(rad), math.sin(rad), 0.0)
	local right = vector3(-forward.y, forward.x, 0.0)

	local zOff = 0.024

	local backX = -0.20
	local neckX = 0.00
	local tipX = 0.20

	local bodyWidth = 0.12
	local headWidth = 0.28

	local halfBodyW = bodyWidth / 2.0
	local halfHeadW = headWidth / 2.0

	local bl = LocalToWorld(origin, forward, right, backX, -halfBodyW, zOff)
	local br = LocalToWorld(origin, forward, right, backX, halfBodyW, zOff)
	local tl = LocalToWorld(origin, forward, right, neckX, -halfBodyW, zOff)
	local tr = LocalToWorld(origin, forward, right, neckX, halfBodyW, zOff)

	local hl = LocalToWorld(origin, forward, right, neckX, -halfHeadW, zOff)
	local hr = LocalToWorld(origin, forward, right, neckX, halfHeadW, zOff)
	local tip = LocalToWorld(origin, forward, right, tipX, 0.0, zOff)

	local R, G, B = GymPlacementColor()

	DrawTriBothSides(bl, br, tl, R, G, B, 255)
	DrawTriBothSides(br, tr, tl, R, G, B, 255)
	DrawTriBothSides(hl, hr, tip, R, G, B, 255)
end

function DrawPlacement(origin, heading, labelText, showArrow)
	DrawHexPad(origin)

	if showArrow then
		DrawCenteredArrow(origin, heading)
	end

	if labelText and labelText ~= "" then
		GymDraw3DText(vector3(origin.x, origin.y, origin.z + 0.35), labelText)
	end
end

function ShowKeymap(actionlabeldata, icondata, keysdata)
	GymSendUI({
		message = "showKeymap",
		actionLabel = actionlabeldata,
		actionIcon = icondata or "fa-location-dot pcui-keymap-icon",
		keys = keysdata or {}
	})
end

function HideKeymap()
	GymSendUI({message = "hideKeymap"})
end

------------------------------------------------------------------------------------------------
--
-- WHERE THE PLAYER STANDS
--
-- A ring on the floor on the spot the player will end up standing in, drawn in the creator while
-- you place a machine.
--
-- A punching bag turned round looks perfectly fine as an object. What you cannot see is that the
-- player stands three quarters of a metre off its front, so a bag backed onto a wall leaves him
-- swinging inside it. The ring is where he goes, and that is the whole thing.
--
------------------------------------------------------------------------------------------------

function DrawFrontPad(origin, radius)
	local segments = 24
	local outer = radius
	local inner = radius - 0.08

	if inner < 0.05 then
		inner = radius * 0.6
	end

	local r, g, b = 90, 220, 130
	local zpos = origin.z + 0.03

	for i = 0, segments - 1 do
		local a1 = (i / segments) * 2.0 * math.pi
		local a2 = ((i + 1) / segments) * 2.0 * math.pi

		local o1 = vector3(origin.x + math.cos(a1) * outer, origin.y + math.sin(a1) * outer, zpos)
		local o2 = vector3(origin.x + math.cos(a2) * outer, origin.y + math.sin(a2) * outer, zpos)
		local i1 = vector3(origin.x + math.cos(a1) * inner, origin.y + math.sin(a1) * inner, zpos)
		local i2 = vector3(origin.x + math.cos(a2) * inner, origin.y + math.sin(a2) * inner, zpos)

		DrawTriBothSides(o1, o2, i1, r, g, b, 190)
		DrawTriBothSides(o2, i2, i1, r, g, b, 190)
	end
end

function DrawFrontArrow(origin, forward, radius)
	-- Which way he will be facing, drawn from the middle of the ring out through its edge. A ring on
	-- its own says where he stands and nothing about which way he is turned, and on a chin up bar or
	-- a cable machine that is the half that matters.
	local r, g, b = 90, 220, 130

	local right = vector3(-forward.y, forward.x, 0.0)
	local zpos = origin.z + 0.035

	local taildata = vector3(origin.x - forward.x * radius * 0.55, origin.y - forward.y * radius * 0.55, zpos)
	local neckdata = vector3(origin.x + forward.x * radius * 0.35, origin.y + forward.y * radius * 0.35, zpos)
	local tipdata = vector3(origin.x + forward.x * (radius + 0.42), origin.y + forward.y * (radius + 0.42), zpos)

	local halfdata = radius * 0.16

	-- The shaft.
	local t1 = vector3(taildata.x - right.x * halfdata, taildata.y - right.y * halfdata, zpos)
	local t2 = vector3(taildata.x + right.x * halfdata, taildata.y + right.y * halfdata, zpos)
	local n1 = vector3(neckdata.x - right.x * halfdata, neckdata.y - right.y * halfdata, zpos)
	local n2 = vector3(neckdata.x + right.x * halfdata, neckdata.y + right.y * halfdata, zpos)

	DrawTriBothSides(t1, t2, n1, r, g, b, 220)
	DrawTriBothSides(t2, n2, n1, r, g, b, 220)

	-- The head, sticking out past the ring so it reads from across the room.
	local headhalf = radius * 0.40

	local h1 = vector3(neckdata.x - right.x * headhalf, neckdata.y - right.y * headhalf, zpos)
	local h2 = vector3(neckdata.x + right.x * headhalf, neckdata.y + right.y * headhalf, zpos)

	DrawTriBothSides(h1, h2, tipdata, r, g, b, 235)
end

function DrawMachineFront(entitydata, machinetypedata)
	-- The entity does the maths. The offset is in its own space, so this never has to work out how a
	-- heading turns into a direction, which is how a marker ends up drawn on the wrong side.
	if entitydata == nil or not DoesEntityExist(entitydata) then
		return
	end

	local frontdata = GetMachineFront(machinetypedata)

	if frontdata == nil then
		return
	end

	local spotdata = GetOffsetFromEntityInWorldCoords(
		entitydata,
		frontdata.pos.x,
		frontdata.pos.y,
		frontdata.pos.z
	)

	local grounddata = spotdata.z
	local foundground, groundz = GetGroundZFor_3dCoord(spotdata.x, spotdata.y, spotdata.z + 1.0, false)

	if foundground then
		grounddata = groundz
	end

	local origin = vector3(spotdata.x, spotdata.y, grounddata)
	local radius = frontdata.clearance or 0.55

	DrawFrontPad(origin, radius)

	-- Where he is looking. GTA headings run anticlockwise from north, so this is the direction the
	-- ped will actually be facing once he is on the machine.
	local headingdata = math.rad(GetEntityHeading(entitydata) + (frontdata.heading or 0.0))
	local forward = vector3(-math.sin(headingdata), math.cos(headingdata), 0.0)

	DrawFrontArrow(origin, forward, radius)

	-- A thin line back to the machine, so with a row of bags it is obvious which ring belongs to
	-- which one.
	local machinecoords = GetEntityCoords(entitydata)

	DrawLine(
		machinecoords.x, machinecoords.y, machinecoords.z,
		origin.x, origin.y, origin.z + 0.05,
		90, 220, 130, 120
	)
end
