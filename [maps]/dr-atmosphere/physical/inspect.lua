-- Retired: the teleport-only DUI panel owns elevator interactions.
do return end
-- Read-only inspection: does not move, spawn, hide or delete anything.
local candidates={'subham_atmosphere_lift','v_ilev_tow_doorliftb'}
for i=0,21 do candidates[#candidates+1]=('subham_atmosphere_lift_floor_%02d'):format(i) end
local names={}
for _,name in ipairs(candidates) do names[joaat(name)]=name end
local function point(p) return {x=p.x,y=p.y,z=p.z} end
RegisterCommand('liftinspect',function(_,args)
    if not lib.callback.await('atmosphere:lift:inspectAllowed',false) then
        lib.notify({description='Requires atmosphere.elevator.inspect ACE permission.',type='error'})
        return
    end
    local radius=math.max(1,math.min(tonumber(args[1]) or 30,60))
    local ped=PlayerPedId()
    local origin=GetEntityCoords(ped)
    local result={version=2,player=point(origin),heading=GetEntityHeading(ped),interior=GetInteriorFromEntity(ped),objects={}}
    local seen={}
    local function collect(entity)
        if entity==0 or seen[entity] or not DoesEntityExist(entity) then return end
        seen[entity]=true
        local coords=GetEntityCoords(entity)
        local distance=#(coords-origin)
        local model=GetEntityModel(entity)
        local known=names[model]
        local lo,hi=GetModelDimensions(model)
        local door=model==-1225363909 or model==1219957182
        local large=hi.x-lo.x>1.4 and hi.y-lo.y>1.4 and hi.z-lo.z>1.8
        -- Known cabin pivots can be much farther away than the visible cabin.
        -- Exclude small furniture so copied captures do not drown the useful objects.
        if (known and distance<=200) or ((door or large) and distance<=radius) then
            result.objects[#result.objects+1]={
                kind=known and 'named_lift_asset' or door and 'door_candidate' or 'large_geometry_candidate',
                model=known or model,search=point(coords),
                heading=GetEntityHeading(entity),rotation=point(GetEntityRotation(entity,2)),
                bounds={min=point(lo),max=point(hi)},networked=NetworkGetEntityIsNetworked(entity),
                collisionLoaded=HasCollisionLoadedAroundEntity(entity),distance=distance
            }
        end
    end
    for _,entity in ipairs(GetGamePool('CObject')) do collect(entity) end
    -- Also query known map models directly, without creating or moving them.
    for hash in pairs(names) do
        collect(GetClosestObjectOfType(origin.x,origin.y,origin.z,200.0,hash,false,false,false))
    end
    table.sort(result.objects,function(a,b) return a.distance<b.distance end)
    local text=json.encode(result)
    print(('[Elevator inspection v2] %d relevant objects copied to clipboard. Paste with Ctrl+V; do not copy the F8 scrollback.'):format(#result.objects))
    lib.setClipboard(text)
    lib.notify({title='Elevator inspection',description=('%d relevant objects copied. Paste directly with Ctrl+V into a text file.'):format(#result.objects),type='success'})
end,false)
