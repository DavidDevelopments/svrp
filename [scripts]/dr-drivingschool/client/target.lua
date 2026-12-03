function SetupNpcTarget(npcPed)
    local targetSystem = Config.TargetSystem

    if targetSystem == 'auto' then
        if GetResourceState('ox_target') == 'started' then
            targetSystem = 'ox-target'
        elseif GetResourceState('qb-target') == 'started' then
            targetSystem = 'qb-target'
        else
            return
        end
    end

    if targetSystem == 'qb-target' then
        exports['qb-target']:AddTargetEntity(npcPed, {
            options = {
                {
                    type = "client",
                    event = "vision-drivingschool:client:openNpcMenu",
                    icon = "fas fa-id-card",
                    label = _('npc_interact'),
                },
            },
            distance = 2.5
        })
    elseif targetSystem == 'ox-target' then
        exports.ox_target:addLocalEntity(npcPed, {
            {
                name = 'driveschool',
                icon = 'fa-solid fa-id-card',
                label = _('npc_interact'),
                onSelect = function()
                    TriggerEvent('vision-drivingschool:client:openNpcMenu')
                end
            }
        })
    else
        -- your code here
    end
end

-- Driving school NPC spawn
local schoolNpc = nil

local function SpawnSchoolNpc()
    if not Config.Menu.npcEnabled then
        return
    end

    local coords = Config.Menu.npcCoords or Config.Menu.coords
    local model = joaat(Config.Menu.model)

    RequestModel(model)
    local timeout = GetGameTimer() + 10000
    while not HasModelLoaded(model) do
        if GetGameTimer() > timeout then
            print(('[dr-drivingschool] NPC model %s failed to load'):format(Config.Menu.model))
            return
        end
        Wait(50)
    end

    -- Wait until the area is streamed so the ground check works
    RequestCollisionAtCoord(coords.x, coords.y, coords.z)
    local z = coords.z
    local found, groundZ = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z + 2.0, false)
    if found then
        z = groundZ
    end

    schoolNpc = CreatePed(4, model, coords.x, coords.y, z, coords.w, false, true)
    SetModelAsNoLongerNeeded(model)

    SetEntityHeading(schoolNpc, coords.w)
    SetEntityInvincible(schoolNpc, true)
    SetBlockingOfNonTemporaryEvents(schoolNpc, true)
    SetPedCanRagdoll(schoolNpc, false)
    SetPedDiesWhenInjured(schoolNpc, false)
    FreezeEntityPosition(schoolNpc, true)

    if Config.Menu.scenario then
        TaskStartScenarioInPlace(schoolNpc, Config.Menu.scenario, 0, true)
    end

    SetupNpcTarget(schoolNpc)
end

CreateThread(function()
    if not Config.Menu.npcEnabled then
        return
    end

    local coords = Config.Menu.npcCoords or Config.Menu.coords
    local spawnDistance = 60.0

    while true do
        local dist = #(GetEntityCoords(PlayerPedId()) - vector3(coords.x, coords.y, coords.z))

        if dist < spawnDistance and not (schoolNpc and DoesEntityExist(schoolNpc)) then
            SpawnSchoolNpc()
        elseif dist > spawnDistance + 10.0 and schoolNpc and DoesEntityExist(schoolNpc) then
            DeleteEntity(schoolNpc)
            schoolNpc = nil
        end

        Wait(1000)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() and schoolNpc and DoesEntityExist(schoolNpc) then
        DeleteEntity(schoolNpc)
    end
end)
