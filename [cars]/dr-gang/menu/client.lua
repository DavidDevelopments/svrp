local C = NexusConfig
local menus, busy, lastSpawn = {}, false, -5000
local function notify(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, false)
end
local function menu(depth, subtitle, build)
    if not menus[depth] then
        menus[depth] = MenuV:CreateMenu(C.Title, subtitle, 'topleft', 65, 90, 220, 'size-125', 'default', 'menuv', GetCurrentResourceName() .. depth, 'native')
    end
    local m = menus[depth]
    m:ClearItems() m:SetSubtitle(subtitle)
    build(m)
    if depth > 1 then
        local back = m:AddButton({label='Back'})
        back:On('select',function() MenuV:CloseMenu(m) end)
    end
    MenuV:OpenMenu(m)
end
local function button(m, label, description, action)
    local b=m:AddButton({label=label,description=description})
    b:On('select', action)
    return b
end
local function ownedDriver(vehicle)
    return DoesEntityExist(vehicle) and GetVehiclePedIsIn(PlayerPedId(),false)==vehicle
        and GetPedInVehicleSeat(vehicle,-1)==PlayerPedId()
end
local function allowed(vehicle)
    if not DoesEntityExist(vehicle) then return false end
    for _,entry in ipairs(C.Vehicles) do if GetEntityModel(vehicle)==joaat(entry.model) then return true end end
    return false
end
local function control(vehicle)
    if not ownedDriver(vehicle) then notify('Sit in the driver seat of this vehicle.') return false end
    local deadline=GetGameTimer()+1000
    while not NetworkHasControlOfEntity(vehicle) and GetGameTimer()<deadline do
        NetworkRequestControlOfEntity(vehicle) Wait(0)
    end
    return ownedDriver(vehicle) and NetworkHasControlOfEntity(vehicle)
end
local function enableExtras(vehicle)
    -- This convertible has overlapping optional geometry when all extras are forced on.
    -- Use its stock body without optional extras; all other models keep every extra.
    local stockBody = GetEntityModel(vehicle) == joaat('nexus_buccaneer2')
    for extra=0,255 do
        if DoesExtraExist(vehicle,extra) then SetVehicleExtra(vehicle,extra,stockBody) end
    end
    exports['legacy']:SetFuel(vehicle,100.0)
end
local function hasPassengers(vehicle)
    for seat=0,GetVehicleMaxNumberOfPassengers(vehicle)-1 do
        if not IsVehicleSeatFree(vehicle,seat) then return true end
    end
    return false
end
local function spawn(entry, callback)
    if busy or GetGameTimer()-lastSpawn<2000 then return end
    local ped=PlayerPedId()
    if IsEntityDead(ped) then return end
    local previous=GetVehiclePedIsIn(ped,false)
    if previous~=0 and (not ownedDriver(previous) or hasPassengers(previous)) then
        return notify('Drive the vehicle with no passengers to replace it.')
    end
    local hash=joaat(entry.model)
    if not IsModelInCdimage(hash) or not IsModelAVehicle(hash) then return notify('Vehicle is not loaded. Restart the pack and reconnect.') end
    busy=true
    CreateThread(function()
        local vehicle=0
        local ok,err=pcall(function()
            RequestModel(hash)
            local deadline=GetGameTimer()+10000
            while not HasModelLoaded(hash) and GetGameTimer()<deadline do Wait(50) end
            if not HasModelLoaded(hash) then notify('Vehicle loading timed out.') return end
            ped=PlayerPedId()
            local minimum,maximum=GetModelDimensions(hash)
            local radius=math.max(3.0,#(maximum-minimum)/2.0)
            local pos=GetOffsetFromEntityInWorldCoords(ped,0.0,radius+3.0,0.5)
            if IsEntityDead(ped) or GetVehiclePedIsIn(ped,false)~=previous then return end
            if previous~=0 and (hasPassengers(previous) or not control(previous)) then
                notify('Could not replace your current vehicle.') return
            end
            if IsAnyVehicleNearPoint(pos.x,pos.y,pos.z,radius) then
                notify('Move to an open area with space in front of you.') return
            end
            vehicle=CreateVehicle(hash,pos.x,pos.y,pos.z,GetEntityHeading(ped),true,false)
            if vehicle==0 then notify('Vehicle creation failed.') return end
            SetEntityAsMissionEntity(vehicle,true,true)
            SetVehicleOnGroundProperly(vehicle)
            enableExtras(vehicle)
            SetVehicleHasBeenOwnedByPlayer(vehicle,true)
            SetVehicleNeedsToBeHotwired(vehicle,false)
            SetVehicleDoorsLocked(vehicle,1)
            if previous~=0 then
                -- Keep the old vehicle until the replacement has successfully spawned.
                SetEntityAsMissionEntity(previous,true,true)
                DeleteVehicle(previous)
                local deleteDeadline=GetGameTimer()+1000
                while DoesEntityExist(previous) and GetGameTimer()<deleteDeadline do Wait(0) end
                if DoesEntityExist(previous) then
                    DeleteVehicle(vehicle)
                    vehicle=0
                    notify('Could not delete the current vehicle; replacement cancelled.')
                    return
                end
            end
            TaskWarpPedIntoVehicle(ped,vehicle,-1)
            Wait(500)
            if GetResourceState('qb-vehiclekeys')=='started' then
                TriggerEvent('vehiclekeys:client:SetOwner',(GetVehicleNumberPlateText(vehicle):gsub('^%s*(.-)%s*$','%1')))
            end
            SetVehicleEngineOn(vehicle,true,true,false)
            SetEntityAsNoLongerNeeded(vehicle)
            lastSpawn=GetGameTimer()
            notify(entry.label .. ' spawned. Choose a livery from the menu.')
        end)
        SetModelAsNoLongerNeeded(hash)
        busy=false
        if not ok then print('[nexus] '..tostring(err)) notify('Could not finish spawning; check the F8 console.') return end
        if vehicle~=0 and DoesEntityExist(vehicle) then callback(vehicle) end
    end)
end
local function liveries(vehicle, depth)
    if not allowed(vehicle) or not ownedDriver(vehicle) then return notify('Drive a vehicle from this Nexus pack first.') end
    SetVehicleModKit(vehicle,0)
    menu(depth,'Liveries - highlight to apply',function(m)
        local count=0
        local function add(kind,index,label)
            local function apply()
                if not control(vehicle) then return end
                SetVehicleModKit(vehicle,0)
                if kind=='mod' then
                    if index>=-1 and index<GetNumVehicleMods(vehicle,48) then SetVehicleMod(vehicle,48,index,false) end
                elseif index>=0 and index<GetVehicleLiveryCount(vehicle) then SetVehicleLivery(vehicle,index) end
            end
            local b=button(m,label,'Applies immediately when highlighted; no Apply submenu.',apply)
            b:On('enter',apply)
            count=count+1
        end
        local mods=GetNumVehicleMods(vehicle,48)
        if mods>0 then
            add('mod',-1,'Stock mod livery')
            for index=0,mods-1 do
                local key=GetModTextLabel(vehicle,48,index)
                local name=key and GetLabelText(key) or nil
                if not name or name=='' or name=='NULL' then name='Mod livery '..(index+1) end
                add('mod',index,name..' [mod '..index..']')
            end
        end
        for index=0,GetVehicleLiveryCount(vehicle)-1 do
            local key=GetLiveryName(vehicle,index)
            local name=key and GetLabelText(key) or nil
            if not name or name=='' or name=='NULL' then name='Livery '..(index+1) end
            add('native',index,name..' [standard '..index..']')
        end
        if count==0 then m:AddButton({label='No liveries available for this model',disabled=true}) end
    end)
end
local function vehicleMenu(entry)
    menu(2,entry.label,function(m)
        button(m,'Spawn vehicle','Spawn with all extras and stock tuning. Replaces the vehicle you are driving.',function()
            spawn(entry,function(vehicle) liveries(vehicle,3) end)
        end)
        button(m,'Liveries on my current '..entry.label,'Use the vehicle you are already driving.',function()
            local vehicle=GetVehiclePedIsIn(PlayerPedId(),false)
            if vehicle==0 or GetEntityModel(vehicle)~=joaat(entry.model) then return notify('You must be driving this model.') end
            liveries(vehicle,3)
        end)
    end)
end
local function open()
    MenuV:CloseAll()
    menu(1,'Vehicles and liveries',function(m)
        button(m,'Current vehicle liveries','Change liveries on your current vehicle from this pack.',function()
            liveries(GetVehiclePedIsIn(PlayerPedId(),false),2)
        end)
        for _,entry in ipairs(C.Vehicles) do
            button(m,entry.label,entry.model .. ' - spawn and browse all available liveries.',function() vehicleMenu(entry) end)
        end
        button(m,'Close','',function() MenuV:CloseAll() end)
    end)
end
RegisterCommand(C.Command,open,false)
RegisterCommand(C.Alias,open,false)
RegisterCommand(C.LiveryCommand,function()
    MenuV:CloseAll()
    liveries(GetVehiclePedIsIn(PlayerPedId(),false),1)
end,false)
CreateThread(function()
    for _,entry in ipairs(C.Vehicles) do AddTextEntry(entry.model,entry.label) end
    TriggerEvent('chat:addSuggestion','/'..C.Command,C.Title..' menu')
    TriggerEvent('chat:addSuggestion','/'..C.Alias,C.Title..' menu')
    TriggerEvent('chat:addSuggestion','/'..C.LiveryCommand,'Liveries for the current vehicle from this pack')
end)
AddEventHandler('onResourceStop',function(resource)
    if resource~=GetCurrentResourceName() then return end
    MenuV:CloseAll()
    for _,command in ipairs({C.Command,C.Alias,C.LiveryCommand}) do TriggerEvent('chat:removeSuggestion','/'..command) end
end)
