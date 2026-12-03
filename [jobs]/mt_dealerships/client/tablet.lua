local tablet = nil
local isTabletActive = false

loadAnimDict = function(dict)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Citizen.Wait(0)
    end
end

createTablet = function()
    local playerPed = PlayerPedId()
    local x, y, z = table.unpack(GetEntityCoords(playerPed, true))
    tablet = CreateObject(GetHashKey("prop_cs_tablet"), x, y, z + 0.2, true, true, true)
    AttachEntityToEntity(tablet, playerPed, GetPedBoneIndex(playerPed, 57005), 0.15, 0.02, -0.05, 0.0, 0.0, 180.0, true, true, false, true, 1, true)
    return tablet
end

tabletAnim = function()
    if isTabletActive then return end
    loadAnimDict("amb@world_human_seat_wall_tablet@female@base")
    createTablet()
    TaskPlayAnim(cache.ped, "amb@world_human_seat_wall_tablet@female@base", "base", 8.0, -8.0, -1, 49, 0, false, false, false)
    isTabletActive = true
end

cancelTabletAnim = function()
    if not isTabletActive then return end
    ClearPedTasks(cache.ped)
    DeleteObject(tablet)
    tablet = nil
    isTabletActive = false
end