-- Retired: the teleport-only DUI panel owns elevator interactions.
do return end
local E, C = LiftEngine, AtmosphereElevators
local states, throttles = {}, {}
local function limited(src, kind, ms)
    local key = tostring(src)..':'..kind
    local now=GetGameTimer()
    if throttles[key] and now-throttles[key]<ms then return true end
    throttles[key]=now
    return false
end
local function broadcast(id)
    TriggerClientEvent('atmosphere:lift:state', -1, id, states[id])
end
if C.Enabled then
    assert(GetConvar('onesync','off')~='off', 'Physical elevators require OneSync')
    for id,c in pairs(C.Elevators) do
        local ok, err=pcall(E.validate,c)
        if ok then states[id]=E.new(c,GetGameTimer())
        else print(('^1[physical elevator] %s disabled: %s^7'):format(id,err)) end
    end
end
lib.callback.register('atmosphere:lift:snapshot',function(src)
    if limited(src,'snapshot',500) then return nil end
    return {now=GetGameTimer(), states=states, bucket=GetPlayerRoutingBucket(src)}
end)
lib.callback.register('atmosphere:lift:inspectAllowed',function(src)
    return C.Inspector and IsPlayerAceAllowed(src,'atmosphere.elevator.inspect')
end)
RegisterNetEvent('atmosphere:lift:request',function(id,floor,kind)
    local src=source
    if limited(src,'request',500) then return end
    if type(id)~='string' or type(floor)~='number' or floor%1~=0 then return end
    local c,s=C.Elevators[id],states[id]
    if not s or not c.floors[floor] or GetPlayerRoutingBucket(src)~=c.bucket then return end
    local ped=GetPlayerPed(src)
    if ped==0 then return end
    local p=GetEntityCoords(ped)
    if kind=='call' then
        if E.distance(p,c.floors[floor].call)>C.ServerUseDistance then return end
    elseif kind=='panel' then
        local pos=E.position(c,s,GetGameTimer())
        if not E.inside(p,pos,c.bounds,c.heading,0.3) then return end
    else return end
    if E.request(c,s,floor,GetGameTimer()) then
        broadcast(id)
        TriggerClientEvent('atmosphere:lift:notice',src,'Elevator request accepted.')
    end
end)
AddEventHandler('playerDropped',function()
    local prefix=tostring(source)..':'
    for key in pairs(throttles) do if key:sub(1,#prefix)==prefix then throttles[key]=nil end end
end)
CreateThread(function()
    while true do
        Wait(100)
        local now,players=GetGameTimer(),GetPlayers()
        for id,s in pairs(states) do
            local c,blocked=C.Elevators[id],false
            if s.phase=='open' or s.phase=='closing' then
                local origin=E.position(c,s,now)
                for _, player in ipairs(players) do
                    local src=tonumber(player)
                    local ped=GetPlayerPed(src)
                    if ped~=0 and GetPlayerRoutingBucket(src)==c.bucket
                        and E.inside(GetEntityCoords(ped),origin,c.threshold,c.heading,0.2) then
                        blocked=true
                        break
                    end
                end
            end
            if E.tick(c,s,now,blocked) then broadcast(id) end
        end
    end
end)
