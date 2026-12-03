-- Retired: the teleport-only DUI panel owns elevator interactions.
do return end
local E,C=LiftEngine,AtmosphereElevators
local states,bindings,offset,bucket={}, {}, nil, -1
local rider, shown, nextBind = nil, false, 0
local function notice(text)
    lib.notify({title='Elevator',description=text,type='inform'})
end
RegisterNetEvent('atmosphere:lift:notice',function(text)
    if source~=65535 then return end
    notice(text)
end)
local function accept(id,s)
    if C.Elevators[id] and (not states[id] or s.revision>=states[id].revision) then states[id]=s end
end
RegisterNetEvent('atmosphere:lift:state',function(id,s)
    if source~=65535 then return end
    accept(id,s)
end)
-- Midpoint clock synchronization; snapshots also recover missed transitions/late joins.
CreateThread(function()
    local best=math.huge
    while true do
        local start=GetGameTimer()
        local data=lib.callback.await('atmosphere:lift:snapshot',false)
        local finish=GetGameTimer()
        if data then
            local rtt=finish-start
            if rtt<=best+10 then offset=data.now-(start+finish)/2; best=rtt end
            bucket=data.bucket
            for id,s in pairs(data.states) do accept(id,s) end
        end
        Wait(offset and 2000 or 1000)
    end
end)
local function xyz(p) return vector3(p.x,p.y,p.z) end
local function place(h,p)
    SetEntityCoordsNoOffset(h,p.x,p.y,p.z,false,false,false)
end
local function shifted(a,b,k)
    return {x=a.x+b.x*k,y=a.y+b.y*k,z=a.z+b.z*k}
end
local function bind(def)
    local cached=bindings[def]
    local model=type(def.model)=='string' and joaat(def.model) or def.model
    if cached and DoesEntityExist(cached.entity) and GetEntityModel(cached.entity)==model then return cached.entity end
    local p=def.search
    local h=0
    local closest=def.radius or 2.8
    for _,obj in ipairs(GetGamePool('CObject')) do
        if GetEntityModel(obj)==model and not NetworkGetEntityIsNetworked(obj) then
            local used=false
            for _,b in pairs(bindings) do if b.entity==obj then used=true break end end
            if not used then
                local d=#(GetEntityCoords(obj)-vector3(p.x,p.y,p.z))
                if d<closest then closest=d h=obj end
            end
        end
    end
    if h==0 and def.spawn then
        if not HasModelLoaded(model) then RequestModel(model) return nil end
        h=CreateObjectNoOffset(model,def.closed.x,def.closed.y,def.closed.z,false,false,false)
        if h==0 then return nil end
        SetModelAsNoLongerNeeded(model)
        bindings[def]={entity=h,spawned=true,position={x=def.closed.x,y=def.closed.y,z=def.closed.z},rotation=vector3(0,0,def.heading),frozen=true}
        SetEntityAsMissionEntity(h,true,true)
        FreezeEntityPosition(h,true)
        return h
    end
    if h==0 or NetworkGetEntityIsNetworked(h) then return nil end
    -- Never delete or hide the map cabin. Doors that are not placed are spawned from the existing door model.
    local orig=GetEntityCoords(h)
    bindings[def]={entity=h,position=orig,rotation=GetEntityRotation(h,2),frozen=IsEntityPositionFrozen(h)}
    SetEntityAsMissionEntity(h,true,true)
    FreezeEntityPosition(h,true)
    return h
end
local function handle(def)
    local b=bindings[def]
    if b and DoesEntityExist(b.entity) then return b.entity end
end
local function render(def,delta,amount)
    local h=handle(def)
    if not h then return false end
    local p=shifted(def.closed,delta,1)
    if def.openOffset then p=shifted(p,def.openOffset,amount) end
    place(h,p)
    if def.quat then
        SetEntityQuaternion(h,def.quat.x,def.quat.y,def.quat.z,def.quat.w)
    else
        SetEntityHeading(h,def.heading)
    end
    return true
end
local function releaseRider()
    if rider and DoesEntityExist(rider.ped) then
        FreezeEntityPosition(rider.ped,rider.wasFrozen)
    end
    rider=nil
end
local function panel(c,pos)
    local r=math.rad(c.heading)
    local p=c.panelOffset
    return {x=pos.x+p.x*math.cos(r)-p.y*math.sin(r),y=pos.y+p.x*math.sin(r)+p.y*math.cos(r),z=pos.z+p.z}
end
local function menu(id,c,s)
    local options={}
    for i,f in ipairs(c.floors) do
        local floor=i
        options[#options+1]={title=f.label,description=i==s.floor and s.phase~='moving' and 'Current floor' or 'Request stop',onSelect=function()
            TriggerServerEvent('atmosphere:lift:request',id,floor,'panel')
        end}
    end
    lib.registerContext({id='atmosphere_physical_lift',title=c.label,options=options})
    lib.showContext('atmosphere_physical_lift')
end
CreateThread(function()
    Wait(1000)
    for id,c in pairs(C.Elevators) do
        if not states[id] then states[id]=E.new(c,GetGameTimer()) end
    end
end)
CreateThread(function()
    while true do
        local sleep,prompt,action=500,nil,nil
        local ped=PlayerPedId()
        local p=GetEntityCoords(ped)
        local now=GetGameTimer()+(offset or 0)
        local scan=GetGameTimer()>=nextBind
        if scan then nextBind=GetGameTimer()+1000 end
        for id,s in pairs(states) do
            local c=C.Elevators[id]
            local pos=E.position(c,s,now)
            local nearCall=false
            for _,f in ipairs(c.floors) do
                if E.distance(p,f.call)<8.0 then nearCall=true break end
            end
            if (bucket<0 or c.bucket==bucket) and (nearCall or E.distance(p,pos)<C.RenderDistance) then
                sleep=0
                if scan then
                    if LoadAtmosphereFloor and c.block then
                        local requested={c.home,s.floor,s.destination or s.floor}
                        for _,i in ipairs(requested) do
                            local f=c.floors[i]
                            if f.mapFloor and f.mapFloor>0 and f.mapFloor<21 then LoadAtmosphereFloor(c.block,f.mapFloor) end
                        end
                    end
                    for _,f in ipairs(c.floors) do for _,d in ipairs(f.landingDoors) do bind(d) end end
                end
                local home=c.floors[c.home].position
                local delta={x=pos.x-home.x,y=pos.y-home.y,z=pos.z-home.z}
                local door=E.door(s,now)
                local ready=true
                for i,f in ipairs(c.floors) do
                    for _,d in ipairs(f.landingDoors) do
                        local exists=render(d,{x=0,y=0,z=0},i==s.floor and door or 0)
                        if i==s.floor and s.phase~='moving' and not exists then ready=false end
                    end
                end
                if rider then releaseRider() end
                RequestCollisionAtCoord(pos.x,pos.y,pos.z)
                local openHere=(s.phase=='open' or s.phase=='opening') and E.inside(p,pos,c.bounds,c.heading,0.6)
                if openHere then
                    prompt='[E] Select floor'
                    action=function() menu(id,c,s) end
                else
                    for i,f in ipairs(c.floors) do
                        if E.distance(p,f.call)<C.UseDistance then
                            local floor=i
                            prompt='[E] Call elevator'
                            action=function() TriggerServerEvent('atmosphere:lift:request',id,floor,'call') end
                            break
                        end
                    end
                end
            end
        end
        if rider then
            local c=C.Elevators[rider.id]
            if bucket~=c.bucket then releaseRider() end
        end
        if prompt then
            if shown~=prompt then lib.showTextUI(prompt); shown=prompt end
            if IsControlJustReleased(0,38) then action() end
        elseif shown then lib.hideTextUI(); shown=false end
        Wait(sleep)
    end
end)
AddEventHandler('onResourceStop',function(resource)
    if resource~=GetCurrentResourceName() then return end
    releaseRider()
    if shown then lib.hideTextUI() end
    for _,b in pairs(bindings) do
        if DoesEntityExist(b.entity) then
            if b.spawned then
                DeleteEntity(b.entity)
            else
                place(b.entity,b.position)
                SetEntityRotation(b.entity,b.rotation.x,b.rotation.y,b.rotation.z,2,true)
                FreezeEntityPosition(b.entity,b.frozen)
                SetEntityAsNoLongerNeeded(b.entity)
            end
        end
    end
end)
