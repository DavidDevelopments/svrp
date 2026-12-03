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
                    event = "dr-drivingschool:client:showMenu",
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
                    TriggerEvent('dr-drivingschool:client:showMenu')
                end
            }
        })
    else
        -- your code here
    end
end
