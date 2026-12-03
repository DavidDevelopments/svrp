-- Instructor computer in the Vespucci City Hall training classroom.
-- MLO instance rotation is used directly (-50 degrees); unlike ordinary entities,
-- its quaternion must NOT be inverted. Computer is beside the printer and chair.
Config.Terminal = {
    enabled = true,
    coords = vector3(-1299.412595, -571.865720, 34.241956),
    model = 'prop_trailer_monitor_01',
    heading = 40.0, -- MLO rotation -50 degrees + inverted ordinary entity rotation 90 degrees.
    loadDistance = 18.0,
    unloadDistance = 24.0,
    interactDistance = 2.2,
    width = 1600,
    height = 900,
    cameraDistance = 0.65,
    cameraLift = 0.0,
    cameraLookDown = 0.0,
    cameraFov = 42.0,
    idleTimeout = 600000,
    -- Exact display mesh from the original prop_trailer_monitor_01 model.
    -- The calendar display and glass are separate from the bezel/keyboard.
    screenMesh = {
        tl = vector3(-0.29638671875, 0.0029296875, 0.43310546875),
        tr = vector3(0.29736328125, 0.0029296875, 0.43310546875),
        bl = vector3(-0.29638671875, -0.05517578125, 0.1044921875),
        br = vector3(0.29736328125, -0.05517578125, 0.1044921875),
        depthOffset = 0.007005750576983938, -- 0.5mm ahead of the model glass.
    },
}
Config.IdentityCard = { item = 'id_card', price = 500, validityYears = 5 }
Config.CardValidityYears = 5
Config.Menu.npcEnabled = false
Config.Menu.coords = vector4(-1298.680043, -572.295361, 33.3738, 40.0)
Config.NPCCamera.enabled = false
-- Existing practical routes, vehicles, hazards and prices are retained.
Config.Functions.onPracticalPassedServer = function(source, data)
    local issued, message = CivicIssueLicenseCard(source, data.licenseName)
    if not issued then
        TriggerClientEvent(
            'dr-drivingschool:client:notice',
            source,
            'Your license is recorded. Collect the card at the classroom computer. ' .. (message or ''),
            'inform'
        )
    end
end
Config.Functions.notify = function(first, second, third)
    if IsDuplicityVersion() then
        TriggerClientEvent('dr-drivingschool:client:notice', first, second, third or 'inform')
    elseif GetResourceState('dr-notify') == 'started' then
        exports['dr-notify']:Notify(second, first, 5000)
    else
        lib.notify({ title = 'San Andreas DMV', description = second, type = first or 'inform' })
    end
end
