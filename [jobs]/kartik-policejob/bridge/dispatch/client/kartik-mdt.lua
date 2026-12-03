if GetResourceState('kartik-mdt') ~= 'started' then return end

function TriggerPanicAlert(coords, streetName, departments)
    TriggerServerEvent('kartik-mdt:server:createDispatchCall', {
        title = 'OFFICER DOWN / PANIC',
        description = 'An officer has activated their panic signal! Urgent assistance required.',
        coords = coords,
        isPanic = true,
        job = departments,
        street = streetName,
        type = 'panic'
    })
end
