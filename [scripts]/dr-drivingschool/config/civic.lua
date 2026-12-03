-- Instructor computer in the Vespucci City Hall training classroom.
-- DISABLED: everything runs from the driving school NPC (Config.Menu.npcCoords) instead.
-- MLO instance rotation is used directly (-50 degrees); unlike ordinary entities,
-- its quaternion must NOT be inverted. Computer is beside the printer and chair.
Config.Terminal = {
    enabled = false,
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
-- cad-identity link: ID and licence cards are given as cad-identity items and open its card UI.
-- Set enabled = false to go back to the driving school's own cards.
Config.CadIdentity = {
    enabled = true,
    idItem = 'idcard', -- ID card sold from the NPC menu
    licenseItems = { -- licence -> cad-identity card; classes sharing a card are listed together ("A / B / C E")
        drive_b = 'drivinglicense',
        drive_a = 'drivinglicense',
        drive_c = 'drivinglicense',
        drive_boat = 'drivinglicense',
        drive_h = 'flyinglicense',
        drive_plane = 'flyinglicense',
    },
}
Config.Menu.npcEnabled = true
-- Driving school NPC position (x, y, z, heading). Z is ground level; the ped is snapped to the ground.
Config.Menu.npcCoords = vector4(-646.56, -2242.2, 4.84, 352.41)
-- Blip location and where the player is returned after the practical exam (just in front of the NPC, facing it)
Config.Menu.coords = vector4(-646.35, -2240.71, 5.84, 172.41)
Config.NPCCamera.enabled = false
-- Existing practical routes, vehicles, hazards and prices are retained.
Config.Functions.onPracticalPassedServer = function(source, data)
    local issued, message = CivicIssueLicenseCard(source, data.licenseName)
    if not issued then
        TriggerClientEvent(
            'vision-drivingschool:client:notice',
            source,
            'Your license is recorded. Get the card from the driving school instructor (Replace card). ' .. (message or ''),
            'inform'
        )
    end
end
Config.Functions.notify = function(first, second, third)
    if IsDuplicityVersion() then
        TriggerClientEvent('vision-drivingschool:client:notice', first, second, third or 'inform')
    elseif GetResourceState('dr-notify') == 'started' then
        exports['dr-notify']:Notify(second, first, 5000)
    else
        lib.notify({ title = 'San Andreas DMV', description = second, type = first or 'inform' })
    end
end
