Config = {}

-- 'auto' | 'qb' | 'qbx' | 'esx' | 'standalone'
Config.Framework = 'auto'

-- Admin creator: /rentalcreator
Config.Command = 'rentalcreator'
Config.AdminAce = 'vision-rental.admin'      -- add_ace group.admin vision-rental.admin allow
Config.ESXAdminGroups = { 'admin', 'superadmin', 'owner' }

Config.InteractKey = 38                      -- E
Config.Currency = '$'
Config.PlatePrefix = 'RENT'                  -- max 4 letters

-- ================= Rental rules =================
-- Final price = vehicle base price * duration multiplier
-- Timer pickup ke time se start hota hai, payment ke time se nahi.
Config.Durations = {
    { label = '30 Min',  minutes = 30,  multiplier = 1.0 },
    { label = '1 Hour',  minutes = 60,  multiplier = 1.8 },
    { label = '2 Hours', minutes = 120, multiplier = 3.2 },
    { label = '6 Hours', minutes = 360, multiplier = 8.0 },
}
Config.DepositRefundMinHealth = 700.0        -- (engine + body) / 2 >= iske to deposit wapas
Config.WarnBeforeExpire = 5                  -- minutes
Config.RecoverFee = 250                      -- gaadi lost ho jaye to tablet se recover ki fee (0 = free)
Config.PendingTimeout = 30                   -- minutes: pay kiya par pickup nahi kiya -> refund + cancel

Config.Categories = { 'Compact', 'Sedan', 'SUV', 'Coupe', 'Sports', 'Muscle', 'Motorcycle', 'Offroad', 'Van', 'Other' }

-- Light strip colours jo creator me dikhte hain
Config.LightColors = { '#2fd5b8', '#19a3d8', '#a78bfa', '#ff5c7a', '#ffb547', '#7CFC00', '#ffffff' }
Config.DefaultBlip = { sprite = 225, color = 3, scale = 0.75 }

-- ================= Capsule =================
Config.Capsule = {
    -- Script khud futuristic platform + hatch doors + glass capsule draw karti hai.
    DrawPlatform = true,
    -- Optional: platform ke neeche koi GTA prop bhi chahiye to UsePlatformProp = true aur model do
    UsePlatformProp = false,
    PlatformProp = false,
    PlatformZOffset = 0.0,       -- prop zameen me dhasa/upar ho to adjust karo (e.g. 0.02)
    PlatformAutoScale = false,   -- true = prop ko Radius ke hisaab se chhota/bada karo, false = asli size
    PlatformSize = 1.1,          -- (AutoScale true ho tab) diameter = Radius * 2 * PlatformSize
    MatchPropRadius = true,      -- light ring + capsule prop ke size ke hisaab se
    Radius = 3.0,              -- platform ka radius (light ring + capsule walls)
    Height = 2.8,              -- capsule walls ki height
    Depth = 3.4,               -- gaadi zameen ke kitna neeche se uthegi
    TriggerRadius = 7.0,       -- reserved player itna paas aaye to capsule khud khulega
    ReturnRadius = 3.2,        -- gaadi capsule center se itni paas park ho to return
    MaxSlope = 0.35,           -- creator: isse zyada ground difference = reject
    GlassAlpha = 245,          -- capsule glass kitni dark (0-255). 255 = bilkul andar nahi dikhega
    GlassTint = { 6, 10, 16 }, -- glass ka color (dark navy)
    RiseTime = 7000,           -- ms (poori rise animation)
    SinkTime = 6000,           -- ms (poori sink animation)
    SpinVehicle = true,        -- uthte waqt gaadi turntable jaisa ghoome
    Sounds = {
        rise = { 'Hydraulics_Up', 'Lowrider_Super_Mod_Garage_Sounds' },
        door = { 'CHECKPOINT_PERFECT', 'HUD_MINI_GAME_SOUNDSET' },
        sink = { 'Hydraulics_Down', 'Lowrider_Super_Mod_Garage_Sounds' },
    },
    Smoke = { asset = 'core', name = 'exp_grd_grenade_smoke', scale = 0.6, time = 2500 },

    -- ============ Real capsule model (vision-rental/stream me included) ============
    -- true = DrawPoly wala nakli capsule + nakli kiosk band, asli animated capsule + kiosk spawn honge.
    -- Models isi resource ke stream/ folder se aate hain. Model load na ho to purana drawn capsule chalega.
    -- Animation: 600 frames @30fps (timings client/capsule.lua me).
    -- Tuning: capsule ke paas /rentalcapsule 300 (khula) | 0 (band) | screen (kiosk screen outline) | off
    Model = {
        Enabled = true,
        Side = 'left',                 -- 'left' = capsule kiosk ke right me, 'right' = ulta (customer kiosk ki taraf dekh raha ho)
        Kiosk = 'vision_capsule_kiosk_%s',            -- asli kiosk (rim + safety posts + collision isi me hai)
        Mech = 'vision_capsule_mech_%s',
        AnimDict = 'vision_capsule_anim_%s',
        AnimClip = 'capsule_cycle',
        Props = {},                                     -- extra props same origin pe (kiosk ke saath base_* ki zaroorat nahi)
        PlatformCollision = 'vision_capsule_platcol_%s', -- platform ke saath upar/neeche hota hai
        RoofCollision = 'vision_capsule_roofcol_%s',     -- chhat (capsule ke saath upar jaati hai)
        WallCollision = 'vision_capsule_wallcol_%s',     -- capsule ki walls (shutter khulne pe neeche)
        FrameCollision = 'vision_capsule_framecol_%s',   -- corner frame / posts
        KioskTexture = { dict = 'vision_capsule_kiosk_%s', name = 'ninelabs_dui_service' }, -- DUI yahan lagta hai
        -- kiosk ke upar ka sign board: station ka naam (station colour me). Enabled = false = model ka default board
        Sign = { Enabled = true, Texture = 'ninelabs_dui_header', Resolution = { 1024, 256 }, SubText = 'VEHICLE RENTAL' },
        -- bay ka centre model origin se (contract: capsuleCenter). Isko mat badlo.
        BayOffset = { left = { x = 1.90, y = 0.5406 }, right = { x = -1.90, y = 0.5406 } },
        HeadingOffset = 0.0,           -- poora layout ghumana ho to (90 / 180 / 270)
        ZOffset = 0.0,                 -- model zameen me dhasa/upar ho to adjust karo
        BayWidth = 3.6,
        Speed = 1.0,                   -- animation speed (1.0 = asli 20 sec cycle, 1.5 = tez)
        MaxSlope = 0.5,                -- creator: poore capsule+kiosk footprint me zameen ka max farak (m)
        CloseDelay = 0,               -- ms: 0 = bay khaali hone tak khula rahe, >0 = itne time baad zabardasti band
        -- kiosk screen (ninelabs_dui_service quad) - values kiosk ydr se exact nikali gayi hain, mat badlo.
        -- left/right = screen centre model origin se (local x, y), facing = customer kis taraf dekhta hai
        Screen = {
            left = { x = -3.1133, y = 1.652 }, right = { x = 1.5867, y = 1.652 },
            facing = 180.0,
            screenHeight = 1.60, size = { 0.50, 0.80 }, tilt = 0.0,
            drawQuad = false,          -- true = texture replace kaam na kare to DUI ko screen ke upar draw karo
            focus = 'world',           -- 'world' = Use Tablet pe camera kiosk ki screen pe zoom (UI kiosk me hi chalta hai)
                                       -- '2d' = tablet game screen ke beech me khulta hai
            camDistance = 1.15,        -- world focus: camera screen se kitna door (m)
            focusHeight = 0.86,        -- 2d tablet ki height (screen ka hissa, 0..1)
        },
    },
}

-- ================= In-world tablet (DUI) =================
Config.MaxTabletDistance = 20.0   -- tablet capsule se max kitna door
Config.Tablet = {
    Resolution = { 640, 1000 },     -- portrait kiosk
    UseDistance = 1.6,            -- player screen ke kitna paas ho to "E Use Tablet"
    RenderDistance = 25.0,
    CamFov = 40.0,
    -- Tablet map (html/map.png). Pins galat jagah dikhein to ox/oy (shift) aur sx/sy (scale) adjust karo.
    -- pixel_x = ox + sx * worldX,  pixel_y = oy - sy * worldY
    Map = {
        image = 'map.webp', w = 4096, h = 4096,  -- GTA V atlas (4096 px)
        ox = 1876.8, sx = 0.33152, oy = 2764.8, sy = 0.328,
        minZoom = 0.18, maxZoom = 1.4, defaultZoom = 0.5,
    },
    Types = {
        kiosk = {
            label = 'Freestanding Tablet',
            -- prop = false: script khud kiosk banata hai (frame + glow + pole). Koi GTA prop chahiye to model name do.
            -- ATM props (prop_atm_*) mat use karna, banking scripts unhe ATM samajh leti hain.
            prop = false, propBack = 0.15, propHeading = 180.0,
            screenHeight = 1.36, size = { 0.50, 0.78 }, tilt = 8.0,   -- tilt = screen peeche kitna jhuke (degrees)
            frame = true, pole = true,
        },
        booth = {
            label = 'Booth + Clerk',
            -- desk ka front edge screen ke thoda aage, screen desk pe customer ki taraf
            desk = 'prop_office_desk_01', deskBack = 0.30, deskHeading = 180.0,
            chair = 'prop_off_chair_01', clerkBack = 1.05,
            clerkPed = 'a_f_y_business_02', clerkSeated = true,
            screenHeight = 1.07, size = { 0.30, 0.47 }, tilt = 18.0,
            frame = true, pole = false, stand = true,
        },
    },
}

-- ============ Keys & Fuel (client side, apne server ke hisaab se edit karo) ============
Config.GiveKeys = function(vehicle, plate)
    if GetResourceState('qb-vehiclekeys') == 'started' or GetResourceState('qbx_vehiclekeys') == 'started' then
        TriggerEvent('vehiclekeys:client:SetOwner', plate)
    elseif GetResourceState('wasabi_carlock') == 'started' then
        pcall(function() exports.wasabi_carlock:GiveKey(plate) end)
    elseif GetResourceState('qs-vehiclekeys') == 'started' then
        pcall(function() exports['qs-vehiclekeys']:GiveKeys(plate, GetEntityModel(vehicle), true) end)
    elseif GetResourceState('MrNewbVehicleKeys') == 'started' then
        pcall(function() exports.MrNewbVehicleKeys:GiveKeys(vehicle) end)
    end
end

Config.SetFuel = function(vehicle, amount)
    if GetResourceState('ox_fuel') == 'started' then
        Entity(vehicle).state:set('fuel', amount, true)
    elseif GetResourceState('LegacyFuel') == 'started' then
        pcall(function() exports.LegacyFuel:SetFuel(vehicle, amount) end)
    elseif GetResourceState('cdn-fuel') == 'started' then
        pcall(function() exports['cdn-fuel']:SetFuel(vehicle, amount) end)
    elseif GetResourceState('ps-fuel') == 'started' then
        pcall(function() exports['ps-fuel']:SetFuel(vehicle, amount) end)
    elseif GetResourceState('lc_fuel') == 'started' then
        pcall(function() exports.lc_fuel:SetFuel(vehicle, amount) end)
    else
        SetVehicleFuelLevel(vehicle, amount + 0.0)
    end
end
