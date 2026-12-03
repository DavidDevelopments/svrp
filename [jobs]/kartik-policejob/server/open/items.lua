CreateThread(function()
    -- 1. Tablet
    if Config.TabletItem then
        CreateUseableItem(Config.TabletItem, 'client', 'kartik-policejob:client:useTablet')
    end

    -- 1b. Officer Notebook
    if Config.NotebookItem then
        CreateUseableItem(Config.NotebookItem, 'client', 'kartik-policejob:client:useNotebook')
    end

    -- 2. Vision Goggles
    if Config.VisionItem then
        CreateUseableItem(Config.VisionItem, 'client', 'kartik-policejob:client:useVision')
    end

    -- 3. Megaphone
    local mega = Config.Megaphone or {}
    if mega.enabled ~= false then
        CreateUseableItem(mega.item or 'megaphone', 'client', 'kartik-policejob:client:useMegaphone')
    end

    -- 5. Ballistic Shield
    local shield = Config.Shield or {}
    if shield.enabled ~= false then
        CreateUseableItem(shield.item or 'ballistic_shield', 'client', 'kartik-policejob:client:useShield')
    end

    -- 6. GPS Tracker
    if Config.TrackerItem and GetResourceState('kartik-mdt') ~= 'started' and GetResourceState('kartik-mdt') ~= 'starting' then
        CreateUseableItem(Config.TrackerItem, 'client', 'kartik-policejob:client:useTracker')
    end

    -- 7. Taser Cartridge (skipped when the built-in taser system is disabled)
    if Config.TaserCartridgeItem and not (Config.Taser and Config.Taser.Enabled == false) then
        CreateUseableItem(Config.TaserCartridgeItem, 'server', function(source)
            ConsumeTaserCartridge(source)
        end)
    end

    local pepper = Config.PepperSpray or {}
    if pepper.Enabled ~= false then
        CreateUseableItem(pepper.Item or 'pepper_spray', 'client', 'kartik-policejob:client:usePepperSpray')
    end
    local ram = Config.DoorRam or {}
    if ram.Enabled ~= false then
        CreateUseableItem(ram.Item or 'door_ram', 'client', 'kartik-policejob:client:useDoorRam')
    end
    local hb = Config.HeartbeatSensor or {}
    if hb.Enabled ~= false then
        CreateUseableItem(hb.Item or 'heartbeat_sensor', 'client', 'kartik-policejob:client:useHeartbeat')
    end
    local bs = Config.BodyScanner or {}
    if bs.Enabled ~= false then
        CreateUseableItem(bs.Item or 'body_scanner', 'client', 'kartik-policejob:client:useBodyScanner')
    end
    local cam = Config.SpeedCamera or {}
    if cam.Enabled ~= false then
        CreateUseableItem(cam.Item or 'speed_camera', 'client', 'kartik-policejob:client:useSpeedCamera')
    end
    local trace = Config.CallTrace or {}
    if trace.Enabled ~= false then
        CreateUseableItem(trace.Item or 'trace_laptop', 'client', 'kartik-policejob:client:useTraceLaptop')
    end

    -- 8. Restraints
    if Config.CuffItem then
        CreateUseableItem(Config.CuffItem, 'client', 'kartik-policejob:client:useCuff')
    end
    if Config.ZiptieItem then
        CreateUseableItem(Config.ZiptieItem, 'client', 'kartik-policejob:client:useZiptie')
    end
    if Config.LockpickItem then
        CreateUseableItem(Config.LockpickItem, 'client', 'kartik-policejob:client:useLockpick')
    end
    if Config.CuffKeyItem then
        CreateUseableItem(Config.CuffKeyItem, 'client', 'kartik-policejob:client:useCuffKey')
    end
    if Config.ScissorsItem then
        if type(Config.ScissorsItem) == 'table' then
            for _, item in ipairs(Config.ScissorsItem) do
                CreateUseableItem(item, 'client', 'kartik-policejob:client:useScissors', item)
            end
        else
            CreateUseableItem(Config.ScissorsItem, 'client', 'kartik-policejob:client:useScissors', Config.ScissorsItem)
        end
    end
    if Config.Grapple and Config.Grapple.item then
        CreateUseableItem(Config.Grapple.item, 'client', 'kartik-policejob:client:useGrapple')
    end

    -- 9. Placer Item & Placeables
    if Config.PlacerItem then
        CreateUseableItem(Config.PlacerItem, 'client', 'kartik-policejob:client:usePlacer')
    end
    for _, p in ipairs(Config.Placeables or {}) do
        if p.item then
            CreateUseableItem(p.item, 'client', 'kartik-policejob:client:placeItem', p.model)
        end
    end

    -- 10. Handheld Metal Detector
    local md = Config.MetalDetector or {}
    if md.HandheldItem then
        CreateUseableItem(md.HandheldItem, 'client', 'kartik-policejob:client:useHandheldDetector')
    end

    -- 11. Helicam Remote
    if Config.HelicamItem then
        CreateUseableItem(Config.HelicamItem, 'client', 'kartik-policejob:client:useHelicam')
    end

    -- 12. GPS Dart Tracker
    local dart = Config.GPSDart or {}
    if dart.enabled ~= false then
        local itemName = dart.item or 'gps_dart'
        CreateUseableItem(itemName, 'client', 'kartik-policejob:client:useGPSTracker', itemName)
    end

    -- 13. Citation Receipt
    if Config.CitationItem then
        CreateUseableItem(Config.CitationItem, 'client', 'kartik-policejob:client:viewCitation')
    end

    -- 14. Drone Items
    local drone = Config.Drone or {}
    if drone.item then
        CreateUseableItem(drone.item, 'client', 'kartik-policejob:drone:useItem')
    end
    if drone.remoteItem then
        CreateUseableItem(drone.remoteItem, 'client', 'kartik-policejob:drone:useRemote')
    end

    -- 15. Lidar Gun
    if Config.LidarItem and Config.EnableLidar ~= false then
        CreateUseableItem(Config.LidarItem, 'client', 'kartik-policejob:client:useLidar')
    end

    -- 15b. Window Tint Checker
    if Config.TintCheckerItem then
        CreateUseableItem(Config.TintCheckerItem, 'client', 'kartik-policejob:client:useTintChecker')
    end

    -- 16. Badge Item
    if Config.BadgeItem then
        CreateUseableItem(Config.BadgeItem, 'client', 'kartik-policejob:client:useBadge')
    end

    -- 17. Bodycam Item
    if Config.BodycamItem and GetResourceState('kartik-mdt') ~= 'started' and GetResourceState('kartik-mdt') ~= 'starting' then
        CreateUseableItem(Config.BodycamItem, 'client', 'kartik-policejob:client:useBodycam')
    end

    -- 17b. K9 Whistle
    local k9 = Config.K9 or {}
    if k9.enabled ~= false and k9.item then
        CreateUseableItem(k9.item, 'client', 'kartik-policejob:client:useK9')
    end

    -- 18. Duty Belt Item
    if Config.DutyBeltItem then
        CreateUseableItem(Config.DutyBeltItem, 'server', function(source, itemName, itemData)
            local src = source
            local player = GetPlayerData(src)
            if not player then return end

            -- ESX passes (source, name, item); qbx/qb/ox pass (source, item).
            if type(itemName) == 'table' then itemData = itemName end
            if type(itemData) ~= 'table' then return end

            local metadata = itemData.metadata or itemData.info or {}
            local slot = itemData.slot

            if not metadata.belt_id then
                metadata.belt_id = 'BELT-' .. math.random(100000, 999999)
                metadata.description = "Serial: " .. metadata.belt_id
                SetMetadata(src, slot, metadata)
            end

            local stashId = 'dutybelt_' .. metadata.belt_id
            local stashLabel = 'Duty Belt (' .. metadata.belt_id .. ')'

            OpenDutyBelt(src, stashId, stashLabel, 6, 15000)
        end)
    end
end)
