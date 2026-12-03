Characters = {}
Slots = nil
PendingNuiMessage = nil
IsInCharacterSelect = false
characterCams = {}
activeCam = nil

local creationCam = nil
local uiSessionId = 0

function CloseCharacterUi()
    uiSessionId = uiSessionId + 1
    PendingNuiMessage = nil
    IsInCharacterSelect = false
    SendNUIMessage({ action = 'closeUI' })
    SetNuiFocus(false, false)
end

local CamMath = {}

function CamMath.Lerp(from, to, t)
    return from + (to - from) * t
end

function CamMath.EaseOutCubic(t)
    local inverted = 1 - t
    return 1 - (inverted * inverted * inverted)
end

function CamMath.EaseInOutCubic(t)
    if t < 0.5 then
        return 4 * t * t * t
    end

    return 1 - (math.pow(-2 * t + 2, 3) / 2)
end

local function IsQbFramework()
    return Config.FrameWork == 'qb' or Config.FrameWork == 'qbx'
end

local function LoadSceneAtCoords(x, y, z)
    SetFocusPosAndVel(x, y, z, 0.0, 0.0, 0.0)
    RequestCollisionAtCoord(x, y, z)

    local timeout = GetGameTimer() + 30000

    while not HasCollisionLoadedAroundEntity(PlayerPedId()) and GetGameTimer() < timeout do
        RequestCollisionAtCoord(x, y, z)
        Wait(0)
    end

    if NewLoadSceneStartSphere then
        NewLoadSceneStartSphere(x, y, z, 200.0, 0)
    else
        NewLoadSceneStart(x, y, z, x, y, z, 200.0, 0)
    end

    while not IsNewLoadSceneLoaded() and GetGameTimer() < timeout do
        Wait(0)
    end

    NewLoadSceneStop()

    local interior = GetInteriorAtCoords(x, y, z)
    if interior ~= 0 then
        LoadInterior(interior)

        while not IsInteriorReady(interior) and GetGameTimer() < timeout do
            Wait(0)
        end
    end

    Wait(500)
end

local function GetCharacterGender(character)
    -- Prefer saved appearance model so UI/ped gender stay in sync.
    if character.skin and character.skin.model ~= nil and PrismUtils and PrismUtils.IsMaleModel then
        local fromModel = PrismUtils.IsMaleModel(character.skin.model)
        if fromModel ~= nil then
            return fromModel and 0 or 1
        end
    end

    if IsQbFramework() then
        local charinfo = character.charinfo
        if type(charinfo) == 'string' then
            charinfo = PrismUtils.SafeJsonDecode(charinfo, {})
        end
        return PrismUtils.NormalizeGender(charinfo and charinfo.gender)
    end

    return PrismUtils.NormalizeGender(character.gender)
end

local function GetCharacterModelHash(skin, gender)
    if skin and skin.model then
        if type(skin.model) == 'string' then
            return joaat(skin.model)
        end

        return skin.model
    end

    local modelName = gender == 0 and 'mp_m_freemode_01' or 'mp_f_freemode_01'
    return GetHashKey(modelName)
end

local function GetCharacterIdentifier(character)
    if IsQbFramework() then
        return character.citizenid
    end

    return character.identifier
end

local function GetCharacterName(character)
    if IsQbFramework() then
        local charinfo = character.charinfo
        if type(charinfo) ~= 'table' then
            charinfo = PrismUtils.SafeJsonDecode(charinfo, {})
        end
        local first = charinfo.firstname or 'Unknown'
        local last = charinfo.lastname or ''
        return (first .. ' ' .. last):gsub('%s+$', '')
    end

    local first = character.firstname or 'Unknown'
    local last = character.lastname or ''
    return (first .. ' ' .. last):gsub('%s+$', '')
end

local function GetCharacterJob(character)
    if IsQbFramework() then
        local job = character.job
        if type(job) == 'string' and job ~= '' then
            return job
        end
        if type(job) == 'table' then
            return job.label or job.name or 'Unemployed'
        end
        return 'Unemployed'
    end

    if type(character.job) == 'string' and character.job ~= '' then
        return character.job
    end

    return 'Unemployed'
end

local function GetCharacterAge(character)
    if IsQbFramework() then
        return ConvertDateToAge(character.charinfo.birthdate)
    end

    return ConvertDateToAge(character.dateofbirth)
end

local function DecodeAccountsField(value)
    if type(value) == 'table' then
        return value
    end

    if type(value) ~= 'string' or value == '' then
        return {}
    end

    local ok, decoded = pcall(json.decode, value)
    if ok and type(decoded) == 'table' then
        return decoded
    end

    return {}
end

local function GetCharacterCash(character)
    if IsQbFramework() then
        local money = DecodeAccountsField(character.money)
        return money.cash or 0
    end

    local accounts = DecodeAccountsField(character.accounts)
    return accounts.money or accounts.cash or 0
end

local function GetCharacterBank(character)
    if IsQbFramework() then
        local money = DecodeAccountsField(character.money)
        return money.bank or 0
    end

    local accounts = DecodeAccountsField(character.accounts)
    return accounts.bank or 0
end

local function GetCharacterGenderLabel(gender)
    if gender == 0 then
        return Config.Customization.texts.male
    end

    return Config.Customization.texts.female
end

function BuildCharacterDisplayList(characters)
    local displayList = {}

    for _, character in pairs(characters) do
        local gender = GetCharacterGender(character)

        displayList[#displayList + 1] = {
            cash = GetCharacterCash(character),
            bank = GetCharacterBank(character),
            name = GetCharacterName(character),
            gender = GetCharacterGenderLabel(gender),
            job = GetCharacterJob(character),
            age = GetCharacterAge(character),
            identifier = GetCharacterIdentifier(character),
            phone = Config.UsePhoneNumber.enable and character.number or nil,
            position = character.position,
        }
    end

    return displayList
end

local function WaitForModel(modelHash, timeoutMs)
    local timeout = GetGameTimer() + (timeoutMs or 10000)

    while not HasModelLoaded(modelHash) and GetGameTimer() < timeout do
        Wait(0)
    end
end

local function WaitForAnimDict(dict, timeoutMs)
    local timeout = GetGameTimer() + (timeoutMs or 10000)

    while not HasAnimDictLoaded(dict) and GetGameTimer() < timeout do
        Wait(0)
    end
end

function SetupPeds()
    local pedData = {}

    for slotIndex, animation in pairs(Config.Animations) do
        local character = Characters[slotIndex]
        if not character then
            goto continue
        end

        local gender = GetCharacterGender(character)
        local skin = character.skin
        local modelHash = GetCharacterModelHash(skin, gender)

        RequestModel(modelHash)

        if animation.anim then
            RequestAnimDict(animation.anim.dict)
        end

        if animation.Propanim then
            RequestModel(animation.Propanim.prop)
            RequestAnimDict(animation.Propanim.dict)
        end

        pedData[slotIndex] = {
            hash = modelHash,
            gender = gender,
            Skin = skin,
        }

        ::continue::
    end

    local loadTimeout = GetGameTimer() + 10000

    for slotIndex, animation in pairs(Config.Animations) do
        local data = pedData[slotIndex]
        if not data then
            goto continue_load
        end

        while not HasModelLoaded(data.hash) and GetGameTimer() < loadTimeout do
            Wait(0)
        end

        if animation.anim then
            WaitForAnimDict(animation.anim.dict, loadTimeout - GetGameTimer())
        end

        if animation.Propanim then
            WaitForModel(animation.Propanim.prop, loadTimeout - GetGameTimer())
            WaitForAnimDict(animation.Propanim.dict, loadTimeout - GetGameTimer())
        end

        ::continue_load::
    end

    for slotIndex, animation in pairs(Config.Animations) do
        local data = pedData[slotIndex]
        if not data then
            goto continue_spawn
        end

        local coords = animation.coords
        local ped = CreatePed(4, data.hash, coords.x, coords.y, coords.z, coords.w, false, true)

        SetEntityCollision(ped, false, false)
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)
        local isMale = true
        if PrismUtils and PrismUtils.IsMaleFromSkinOrGender then
            isMale = PrismUtils.IsMaleFromSkinOrGender(data.Skin, data.gender)
        else
            isMale = data.gender == 0
        end
        pcall(SetSkin, data.Skin, isMale, false, ped)

        animation.ped = ped

        if animation.anim then
            TaskPlayAnim(ped, animation.anim.dict, animation.anim.clip, 8.0, 8.0, -1, 1, 0, false, false, false)
        end

        if animation.scenario then
            TaskStartScenarioAtPosition(
                ped,
                animation.scenario.scenario,
                coords.x,
                coords.y,
                coords.z,
                coords.w,
                -1,
                false,
                false
            )
        end

        if animation.Propanim then
            local prop = CreateObject(
                animation.Propanim.prop,
                coords.x,
                coords.y,
                coords.z,
                false,
                false,
                false
            )

            animation.prop = prop

            AttachEntityToEntity(
                prop,
                ped,
                GetPedBoneIndex(ped, animation.Propanim.boneId),
                animation.Propanim.offSet.x,
                animation.Propanim.offSet.y,
                animation.Propanim.offSet.z,
                animation.Propanim.rot.x,
                animation.Propanim.rot.y,
                animation.Propanim.rot.z,
                true,
                true,
                false,
                true,
                2,
                true
            )

            TaskPlayAnim(
                ped,
                animation.Propanim.dict,
                animation.Propanim.clip,
                8.0,
                8.0,
                -1,
                1,
                0,
                false,
                false,
                false
            )
        end

        local pedCoords = GetEntityCoords(ped)
        local zOffset = animation.scenario and -1.0 or 0.0
        local camOffset = GetOffsetFromEntityInWorldCoords(ped, 0.0, 3.0, zOffset)

        local cameraPosition
        if animation.CameraCoordOffset then
            cameraPosition = vec3(
                camOffset.x + animation.CameraCoordOffset.x,
                camOffset.y + animation.CameraCoordOffset.y,
                camOffset.z + animation.CameraCoordOffset.z
            )
        else
            cameraPosition = vec3(camOffset.x, camOffset.y, camOffset.z + 0.5)
        end

        local focusPosition
        if animation.FocusCoordOffset then
            focusPosition = vec3(
                pedCoords.x + animation.FocusCoordOffset.x,
                pedCoords.y + animation.FocusCoordOffset.y,
                pedCoords.z + animation.FocusCoordOffset.z
            )
        else
            focusPosition = vec3(pedCoords.x, pedCoords.y, pedCoords.z + 0.5)
        end

        if animation.scenario then
            pedCoords = vector3(pedCoords.x, pedCoords.y, pedCoords.z - 1.0)
        end

        local cam = CreateCamWithParams(
            'DEFAULT_SCRIPTED_CAMERA',
            cameraPosition.x,
            cameraPosition.y,
            cameraPosition.z + 0.5,
            0.0,
            0.0,
            0.0,
            40.0
        )

        PointCamAtCoord(cam, focusPosition.x, focusPosition.y, focusPosition.z)
        characterCams[slotIndex] = cam
        SetCamActive(cam, false)

        ::continue_spawn::
    end
end

function ConvertDateToAge(dateString)
    if not dateString or dateString == '' then
        return nil
    end

    local day, month, year

    if string.match(dateString, '%d+/%d+/%d+') or string.match(dateString, '%d+%-%d+%-%d+') then
        local parts = {}
        for part in string.gmatch(dateString, '%d+') do
            parts[#parts + 1] = tonumber(part)
        end

        if #parts == 3 then
            day, month, year = parts[1], parts[2], parts[3]
        end
    end

    if not day or not month or not year then
        return nil
    end

    if day < 1 or day > 31 or month < 1 or month > 12 or year < 1900 then
        return nil
    end

    local currentYear, currentMonth, currentDay = GetLocalTime()
    local age = currentYear - year

    if month > currentMonth or (month == currentMonth and day > currentDay) then
        age = age - 1
    end

    return age
end

function DeleteCharacter(data)
    local targetIdentifier = data.identifier

    for index, character in pairs(Characters) do
        local characterId = GetCharacterIdentifier(character)

        if characterId == targetIdentifier or (Config.FrameWork == 'esx' and character.identifier == targetIdentifier) then
            table.remove(Characters, index)
            CleanupPeds()
            Wait(100)

            if #Characters > 0 then
                SetupPeds()
                Wait(100)
                SwitchToCharacterCam(1)
            end

            break
        end
    end
end

function SwitchToCharacterCam(index)
    local cam = characterCams[index]
    if not cam then
        return
    end

    if activeCam then
        SetCamActiveWithInterp(cam, activeCam, 1000, true, true)
    else
        SetCamActive(cam, true)
        RenderScriptCams(true, true, 1000, true, true)
    end

    activeCam = cam
    ShakeCam(cam, 'HAND_SHAKE', 0.15)
end

function CleanupPeds()
    for slotIndex, animation in pairs(Config.Animations) do
        if animation.ped then
            DeleteEntity(animation.ped)
            animation.ped = nil
        end

        if animation.prop then
            DeleteEntity(animation.prop)
            animation.prop = nil
        end

        local cam = characterCams[slotIndex]
        if cam then
            if activeCam == cam then
                RenderScriptCams(false, true, 500, true, true)
                activeCam = nil
            end

            DestroyCam(cam, true)
            characterCams[slotIndex] = nil
        end
    end
end

function SetupCharacterCreationCam()
    DisplayHud(false)
    DisplayRadar(false)

    local ped = PlayerPedId()
    FreezeEntityPosition(ped, true)
    SetEntityVisible(ped, false, false)

    local camSettings = Config.CamSettings
    SetEntityCoords(ped, camSettings.camCoords.x, camSettings.camCoords.y, camSettings.camCoords.z, false, false, false, true)
    LoadSceneAtCoords(camSettings.camCoords.x, camSettings.camCoords.y, camSettings.camCoords.z)

    if creationCam then
        DestroyCam(creationCam, false)
    end

    local startX = camSettings.camCoords.x - 8.0
    local startY = camSettings.camCoords.y - 6.0
    local startZ = camSettings.camCoords.z + 4.0

    creationCam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    SetCamCoord(creationCam, startX, startY, startZ)
    SetCamRot(creationCam, -15.0, camSettings.camRot.y, camSettings.camRot.z + 10.0, 2)
    SetCamFov(creationCam, 60.0)
    SetCamActive(creationCam, true)
    RenderScriptCams(true, false, 0, true, true)

    CreateThread(function()
        local startTime = GetGameTimer()
        local duration = 2500

        while GetGameTimer() - startTime < duration do
            local progress = CamMath.EaseOutCubic((GetGameTimer() - startTime) / duration)

            SetCamCoord(
                creationCam,
                CamMath.Lerp(startX, camSettings.camCoords.x, progress),
                CamMath.Lerp(startY, camSettings.camCoords.y, progress),
                CamMath.Lerp(startZ, camSettings.camCoords.z, progress)
            )

            SetCamRot(
                creationCam,
                CamMath.Lerp(-15.0, camSettings.camRot.x, progress),
                camSettings.camRot.y,
                CamMath.Lerp(camSettings.camRot.z + 10.0, camSettings.camRot.z, progress),
                2
            )

            SetCamFov(
                creationCam,
                CamMath.Lerp(60.0, camSettings.camFov or 30.0, progress)
            )

            Wait(0)
        end

        SetCamCoord(creationCam, camSettings.camCoords.x, camSettings.camCoords.y, camSettings.camCoords.z)
        SetCamRot(creationCam, camSettings.camRot.x, camSettings.camRot.y, camSettings.camRot.z, 2)
        SetCamFov(creationCam, camSettings.camFov or 30.0)
    end)
end

function DestroyCharacterCreationCam()
    if creationCam then
        DestroyCam(creationCam, false)
        creationCam = nil
    end
end

local function NormalizeSpawnPosition(position)
    if position == nil then
        return nil
    end

    if type(position.x) == 'number' and type(position.y) == 'number' and type(position.z) == 'number' then
        return position
    end

    local x = position.x or position[1]
    local y = position.y or position[2]
    local z = position.z or position[3]
    local w = position.w or position[4] or 0.0

    if type(x) == 'number' and type(y) == 'number' and type(z) == 'number' then
        return vec4(x, y, z, w)
    end

    return nil
end

function PlayCharacter(identifier, position, genderLabel)
    DoScreenFadeOut(500)
    CleanupPeds()
    ClearFocus()

    while not IsScreenFadedOut() do
        Wait(0)
    end

    local skin = AwaitServerCallback('prism-multicharacter:server:getSkin', identifier)
    local isMale = genderLabel == Config.Customization.texts.male

    SetSkin(skin, isMale, true)
    SetEntityInvincible(PlayerPedId(), false)
    SetEntityVisible(PlayerPedId(), true, false)
    FreezeEntityPosition(PlayerPedId(), false)
    Wait(500)

    AwaitServerCallback('prism-multicharacter:server:loadCharacter', identifier)
    TriggerEvent('prism-multicharacter:client:ToggleBucket', false)
    DoScreenFadeIn(500)

    while not IsScreenFadedIn() do
        Wait(0)
    end

    local spawnPosition = NormalizeSpawnPosition(position)

    if Config.UseSpawnSelector then
        TriggerSpawnSelector(spawnPosition or Config.DefaultSpawn)
        return
    end

    spawnPosition = spawnPosition or Config.DefaultSpawn
    local ped = PlayerPedId()

    SetEntityCoords(ped, spawnPosition.x, spawnPosition.y, spawnPosition.z, false, false, false, false)
    SetEntityHeading(ped, spawnPosition.w or 0.0)
    DisplayHud(true)
    DisplayRadar(true)
    TriggerEvent('prism-multicharacter:client:onPlayerSpawned')
end

function CreateCharacter(firstName, lastName, gender, birthdate, nationality)
    CloseCharacterUi()

    local cid = #Characters + 1

    AwaitServerCallback('prism-multicharacter:server:createCharacter', {
        firstname = firstName,
        lastname = lastName,
        gender = gender,
        birthdate = birthdate,
        nationality = nationality,
        cid = cid,
    })

    TriggerEvent('prism-multicharacter:client:handlespawn', gender)
    DestroyCharacterCreationCam()
end

function BuildSelectionScene()
    local coords = Config.Animations[1].coords
    local ped = PlayerPedId()

    FreezeEntityPosition(ped, true)
    SetEntityCoords(ped, coords.x, coords.y, coords.z, false, false, false, true)
    SetEntityVisible(ped, true, false)
    LoadSceneAtCoords(coords.x, coords.y, coords.z)

    CleanupPeds()
    SetupPeds()
    SetEntityVisible(PlayerPedId(), false, false)

    local cam = characterCams[1]
    SetCamActive(cam, true)
    RenderScriptCams(true, true, 1000, true, true)
    activeCam = cam
    ShakeCam(activeCam, 'HAND_SHAKE', 0.15)
end

local function HidePlayerPed()
    while IsEntityVisible(PlayerPedId()) do
        Wait(0)
        SetEntityVisible(PlayerPedId(), false, false)
    end
end

local function PushCharacterUi(message)
    uiSessionId = uiSessionId + 1
    local sessionId = uiSessionId
    PendingNuiMessage = message
    IsInCharacterSelect = true

    local function showUi()
        if not IsInCharacterSelect or sessionId ~= uiSessionId then
            return
        end

        SendNUIMessage(message)
        SetNuiFocus(true, true)
    end

    showUi()

    CreateThread(function()
        Wait(1000)
        showUi()

        Wait(2000)
        showUi()
    end)
end

local function OpenCreationUi(isFirstCharacter)
    PushCharacterUi({
        action = 'openCreation',
        data = {
            isFirst = isFirstCharacter,
            customization = Config.Customization,
            logo = Config.LogoUrl,
            imageSize = Config.ImageSize,
            nationalities = Config.Nationalities,
        },
    })
end

local function OpenSelectionUi(displayCharacters)
    PushCharacterUi({
        action = 'openSelection',
        data = {
            characters = displayCharacters,
            Slots = Slots,
            customization = Config.Customization,
            logo = Config.LogoUrl,
            imageSize = Config.ImageSize,
            enableDeleteButton = Config.EnableDeleteButton,
            nationalities = Config.Nationalities,
        },
    })
end

function ChooseCharacter()
    local ok, err = pcall(function()
        local response = AwaitServerCallback('prism-multicharacter:server:getAllchars')

        if not response then
            Wait(2000)
            response = AwaitServerCallback('prism-multicharacter:server:getAllchars')
        end

        if not response then
            error('failed to load characters from server')
        end

        Characters = response[1] or {}
        Slots = response[2] or Config.FreeSlots

        local isFirstCharacter = #Characters == 0
        DisplayRadar(false)

        if Config.UseBuckets.enabled then
            TriggerServerEvent('prism-multicharacter:server:ToggleBucket', true)
        end

        if isFirstCharacter and not IsIplActive('sf_fixeroffice_kt1_05') then
            RequestIpl('sf_fixeroffice_kt1_05')
        end

        DoScreenFadeOut(100)
        while not IsScreenFadedOut() do
            Wait(0)
        end

        ShutdownLoadingScreen()
        ShutdownLoadingScreenNui()

        if isFirstCharacter then
            FreezeEntityPosition(PlayerPedId(), true)
            HidePlayerPed()

            local camCoords = Config.CamSettings.camCoords
            SetEntityCoords(PlayerPedId(), camCoords.x, camCoords.y, camCoords.z, false, false, false, true)
            LoadSceneAtCoords(camCoords.x, camCoords.y, camCoords.z)

            DoScreenFadeIn(100)
            while not IsScreenFadedIn() do
                Wait(0)
            end

            OpenCreationUi(true)
            return
        end

        BuildSelectionScene()
        HidePlayerPed()

        DoScreenFadeIn(250)
        while not IsScreenFadedIn() do
            Wait(0)
        end

        OpenSelectionUi(BuildCharacterDisplayList(Characters))
    end)

    if not ok then
        print(('[prism-multicharacter] ChooseCharacter failed: %s'):format(tostring(err)))
    end
end

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end

    if creationCam then
        DestroyCam(creationCam, false)
    end

    DisplayHud(true)
    DisplayRadar(true)
    CleanupPeds()
    ClearFocus()

    local ped = PlayerPedId()
    if DoesEntityExist(ped) then
        FreezeEntityPosition(ped, false)
        SetEntityVisible(ped, true, false)
    end
end)
