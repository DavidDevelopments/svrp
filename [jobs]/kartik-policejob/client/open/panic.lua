RegisterCommand('police_panic', function()
    local pData = GetPlayerData()
    if not pData or not pData.jobData then return end
    
    if pData.jobData.onDuty and MyPerms and next(MyPerms) ~= nil then
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        
        -- Get street name details
        local street, crossing = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
        local streetName = GetStreetNameFromHashKey(street)
        if crossing ~= 0 then
            streetName = streetName .. " / " .. GetStreetNameFromHashKey(crossing)
        end

        if TriggerPanicAlert then
            local departments = lib.callback.await('kartik-policejob:getDepartments', false) or {'police'}
            TriggerPanicAlert(coords, streetName, departments)
        end
    else
        if SendNotification then
            SendNotification('Panic System', 'You must be on-duty to use the panic button.', 'error')
        end
    end
end, false)

-- NO Key bind set for now
RegisterKeyMapping('police_panic', 'Police: Trigger Emergency Panic Button', 'keyboard', (Config.Keybinds and Config.Keybinds.panic and Config.Keybinds.panic.key) or '')
