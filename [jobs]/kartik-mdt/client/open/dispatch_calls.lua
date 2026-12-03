inNoDispatchZone = false
timer = {}

function GetPlayerHeading()
    local heading = GetEntityHeading(cache.ped)
    if heading >= 315 or heading < 45 then
        return "North Bound"
    elseif heading >= 45 and heading < 135 then
        return "West Bound"
    elseif heading >= 135 and heading < 225 then
        return "South Bound"
    elseif heading >= 225 and heading < 315 then
        return "East Bound"
    end
end

function shouldTriggerNotification()
    if Config.Debug then
        return true
    end
    local currentJob = getCurrentJob()
    if not currentJob or not currentJob.job then
        return true
    end
    local department = Config.NoDispatchNotificationJobs[currentJob.job]
    if department then
        return false
    end
    return true
end

function getVehicleColor(vehicle)
    if not vehicle or not DoesEntityExist(vehicle) then return "Unknown" end
    local vehicleColor1, vehicleColor2 = GetVehicleColours(vehicle)
    local color1 = Config.Colors[tostring(vehicleColor1)]
    local color2 = Config.Colors[tostring(vehicleColor2)]

    if color1 and color2 then
        return color2 .. " on " .. color1
    elseif color1 then
        return color1
    elseif color2 then
        return color2
    else
        return "Unknown"
    end
end

function getVehicleDoors(vehicle)
    if not vehicle or not DoesEntityExist(vehicle) then return "unknown" end
    local doorCount = 0

    if GetEntityBoneIndexByName(vehicle, 'door_pside_f') ~= -1 then
        doorCount = doorCount + 1
    end
    if GetEntityBoneIndexByName(vehicle, 'door_pside_r') ~= -1 then
        doorCount = doorCount + 1
    end
    if GetEntityBoneIndexByName(vehicle, 'door_dside_f') ~= -1 then
        doorCount = doorCount + 1
    end
    if GetEntityBoneIndexByName(vehicle, 'door_dside_r') ~= -1 then
        doorCount = doorCount + 1
    end

    if doorCount == 2 then
        doorCount = "Two door"
    elseif doorCount == 3 then
        doorCount = "Three door"
    elseif doorCount == 4 then
        doorCount = "Four door"
    else
        doorCount = 'unknown'
    end

    return doorCount
end

function GetVehicleData(vehicle)
    if not vehicle or not DoesEntityExist(vehicle) then return nil end
    local data = {}

    local vehicleClass = {
        [0] = "Compact",
        [1] = "Sedan",
        [2] = "SUVs",
        [3] = "Coupes",
        [4] = "Muscle",
        [5] = "Sport Classic",
        [6] = "Sports",
        [7] = "Super",
        [8] = "Motorcycle",
        [9] = "Offroad",
        [10] = "Industrial",
        [11] = "Utility",
        [12] = "Van",
        [17] = "Service",
        [19] = "Military",
        [20] = "Truck"
    }

    data.class = vehicleClass[GetVehicleClass(vehicle)] or "Unknown"
    data.name = getVehicleDisplayName(GetEntityModel(vehicle))
    data.plate = GetVehicleNumberPlateText(vehicle)
    data.doors = getVehicleDoors(vehicle)
    data.color = getVehicleColor(vehicle)
    data.id = NetworkGetNetworkIdFromEntity(vehicle)
    data.heading = GetPlayerHeading()

    return data
end

function GetWeaponName()
    local currentWeapon = GetSelectedPedWeapon(cache.ped)
    return Config.weaponTable[currentWeapon] or getWeaponDisplayName(currentWeapon) or GetLabelText(currentWeapon) or "Unknown"
end

function WaitTimer(name, action, ...)
    if not Config.Alerts[name] then return end

    if not timer[name] then
        timer[name] = true
        action(...)
        Wait(10000)
        timer[name] = false
    end
end

function isPedAWitness(witnesses, ped)
    for k, v in pairs(witnesses) do
        if v == ped then
            return true
        end
    end
    return false
end

function disableAlerts(disable)
    if disable then
        inNoDispatchZone = true
    else
        inNoDispatchZone = false
    end
end

exports('disableAlerts', disableAlerts)

local alertBlockers = {}

function AddAlertBlocker(fn)
    alertBlockers[#alertBlockers + 1] = fn
end

function AlertsBlocked()
    for i = 1, #alertBlockers do
        local ok, blocked = pcall(alertBlockers[i])
        if ok and blocked then return true end
    end
    return false
end

function BlacklistedWeapon(ped)
	for i = 1, #Config.WeaponWhitelist do
		local weaponHash = joaat(Config.WeaponWhitelist[i])
		if GetSelectedPedWeapon(ped) == weaponHash then
			return true -- Is a whitelisted weapon
		end
	end
	return false -- Is not a whitelisted weapon
end

function createZones()
    for k, v in pairs(Config.inNoDispatchZone) do
        local box = lib.zones.box({
            coords = v.coords,
            size = v.size,
            rotation = v.rotation,
            debug = false,
            inside = inside,
            onEnter = function()
                inNoDispatchZone = true
            end,
            onExit = function()
                inNoDispatchZone = false
            end,
        })
    end

end

if Config.UseInbuiltDispatch == false then return end

AddEventHandler('CEventGunShot', function(witnesses, ped)
    if IsPedCurrentWeaponSilenced(cache.ped) then return end
    if inNoDispatchZone then return end
    if BlacklistedWeapon(cache.ped) then return end

    WaitTimer('Shooting', function()
        if cache.ped ~= ped then return end 
     
        if not shouldTriggerNotification() then return end

        if witnesses and not isPedAWitness(witnesses, ped) then return end
        if cache.vehicle then
            VehicleShooting()
        else
            Shooting()
        end
    end)
end)

AddEventHandler('CEventShockingSeenMeleeAction', function(witnesses, ped)
    WaitTimer('Melee', function()
        if cache.ped ~= ped then return end
        if witnesses and not isPedAWitness(witnesses, ped) then return end
        if not IsPedInMeleeCombat(ped) then return end

        Fight()
    end)
end)

AddEventHandler('CEventPedJackingMyVehicle', function(_, ped)
    WaitTimer('Autotheft', function()
        if cache.ped ~= ped then return end
        local vehicle = GetVehiclePedIsUsing(ped, true)
        CarJacking(vehicle)
    end)
end)

AddEventHandler('CEventShockingCarAlarm', function(_, ped)
    WaitTimer('Autotheft', function()
        if cache.ped ~= ped then return end
        local vehicle = GetVehiclePedIsUsing(ped, true)
        VehicleTheft(vehicle)
    end)
end)

AddEventHandler('CEventExplosionHeard', function(witnesses, ped)
    if witnesses and not isPedAWitness(witnesses, ped) then return end
    WaitTimer('Explosion', function()
        Explosion()
    end)
end)

SpeedTrigger = 0

AddEventHandler('CEventShockingCarChase', function(witnesses, ped)
    WaitTimer('Speeding', function()
        local currentTime = GetGameTimer()
        if currentTime - SpeedTrigger < 10000 then
            return
        end
        if cache.ped ~= ped then return end
        if not shouldTriggerNotification() then return end
    
        local vehicleClass = GetVehicleClass(cache.vehicle)
        if Config.SpeedCamClassBlacklist[vehicleClass] then return end

        if GetEntitySpeed(cache.vehicle) * 3.6 < (Config.SpeedingConfig.minSpeed + math.random(0, 20)) then return end

        if cache.ped ~= GetPedInVehicleSeat(cache.vehicle, -1) then return end

        SpeedingVehicle()
        SpeedTrigger = GetGameTimer()
    end)
end)

AddEventHandler('CEventShockingDrivingOnPavement', function(witnesses, ped)
    WaitTimer('Speeding', function()
        local currentTime = GetGameTimer()
        if currentTime - SpeedTrigger < 10000 then
            return
        end
        if cache.ped ~= ped then return end
        if not shouldTriggerNotification() then return end

        local vehicleClass = GetVehicleClass(cache.vehicle)
        if Config.SpeedCamClassBlacklist[vehicleClass] then return end

        if GetEntitySpeed(cache.vehicle) * 3.6 < (Config.SpeedingConfig.minSpeed + math.random(0, 20)) then return end

        if cache.ped ~= GetPedInVehicleSeat(cache.vehicle, -1) then return end

        SpeedingVehicle()
        SpeedTrigger = GetGameTimer()
    end)
end)

AddEventHandler('CEventShockingBicycleOnPavement', function(witnesses, ped)
    WaitTimer('Speeding', function()
        local currentTime = GetGameTimer()
        if currentTime - SpeedTrigger < 10000 then
            return
        end
        if cache.ped ~= ped then return end
        if not shouldTriggerNotification() then return end

        local vehicleClass = GetVehicleClass(cache.vehicle)
        if Config.SpeedCamClassBlacklist[vehicleClass] then return end

        if GetEntitySpeed(cache.vehicle) * 3.6 < (Config.SpeedingConfig.minSpeed + math.random(0, 20)) then return end

        if cache.ped ~= GetPedInVehicleSeat(cache.vehicle, -1) then return end

        SpeedingVehicle()
        SpeedTrigger = GetGameTimer()
    end)
end)

AddEventHandler('CEventShockingMadDriverBicycle', function(witnesses, ped)
    WaitTimer('Speeding', function()
        local currentTime = GetGameTimer()
        if currentTime - SpeedTrigger < 10000 then
            return
        end
        if cache.ped ~= ped then return end
        if not shouldTriggerNotification() then return end

        local vehicleClass = GetVehicleClass(cache.vehicle)
        if Config.SpeedCamClassBlacklist[vehicleClass] then return end

        if GetEntitySpeed(cache.vehicle) * 3.6 < (Config.SpeedingConfig.minSpeed + math.random(0, 20)) then return end

        if cache.ped ~= GetPedInVehicleSeat(cache.vehicle, -1) then return end

        SpeedingVehicle()
        SpeedTrigger = GetGameTimer()
    end)
end)

AddEventHandler('CEventShockingMadDriverExtreme', function(witnesses, ped)
    WaitTimer('Speeding', function()
        local currentTime = GetGameTimer()
        if currentTime - SpeedTrigger < 10000 then
            return
        end
        if cache.ped ~= ped then return end
        if not shouldTriggerNotification() then return end

        local vehicleClass = GetVehicleClass(cache.vehicle)
        if Config.SpeedCamClassBlacklist[vehicleClass] then return end
        if GetEntitySpeed(cache.vehicle) * 3.6 < (Config.SpeedingConfig.minSpeed + math.random(0, 20)) then return end

        if cache.ped ~= GetPedInVehicleSeat(cache.vehicle, -1) then return end

        SpeedingVehicle()
        SpeedTrigger = GetGameTimer()
    end)
end)

AddEventHandler('CEventShockingEngineRevved', function(witnesses, ped)
    WaitTimer('Speeding', function()
        local currentTime = GetGameTimer()
        if currentTime - SpeedTrigger < 10000 then
            return
        end
        if cache.ped ~= ped then return end
        if not shouldTriggerNotification() then return end

        local vehicleClass = GetVehicleClass(cache.vehicle)
        if Config.SpeedCamClassBlacklist[vehicleClass] then return end

        if GetEntitySpeed(cache.vehicle) * 3.6 < (Config.SpeedingConfig.minSpeed + math.random(0, 20)) then return end

        if cache.ped ~= GetPedInVehicleSeat(cache.vehicle, -1) then return end

        SpeedingVehicle()
        SpeedTrigger = GetGameTimer()
    end)
end)

AddEventHandler('CEventShockingInDangerousVehicle', function(witnesses, ped)
    WaitTimer('Speeding', function()
        local currentTime = GetGameTimer()
        if currentTime - SpeedTrigger < 10000 then
            return
        end
        if cache.ped ~= ped then return end
        if not shouldTriggerNotification() then return end

        local vehicleClass = GetVehicleClass(cache.vehicle)
        if Config.SpeedCamClassBlacklist[vehicleClass] then return end

        if GetEntitySpeed(cache.vehicle) * 3.6 < (Config.SpeedingConfig.minSpeed + math.random(0, 20)) then return end

        if cache.ped ~= GetPedInVehicleSeat(cache.vehicle, -1) then return end

        SpeedingVehicle()
        SpeedTrigger = GetGameTimer()
    end)
end)

AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= 'CEventNetworkEntityDamage' then return end
    local victim = args[1]
    local isDead = args[6] == 1
    if not victim or victim ~= cache.ped then return end
    if not isDead then return end
    WaitTimer('PlayerDowned', function()
        if inNoDispatchZone then return end
        local currentJob = getCurrentJob()
        local currentJob = getCurrentJob()
        if not currentJob or not currentJob.job then
            return
        end
        if currentJob.job == 'police' or currentJob.job == "bcso" then
            OfficerDown()
        elseif currentJob.job == 'ambulance' then
            EmsDown()
        else
            InjuriedPerson()
        end
    end)
    forceCloseUI()
end)