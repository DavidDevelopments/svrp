local debugEnabled = false

local function debugPrint(...)
    if debugEnabled then
        print("[dr-gangs-assets]", ...)
    end
end

local overlay = {
    handle = 0,
    indices = {},
    tags = {},
}

local runtimeTxds = {}
local generation = 0
local jobs = {}
local workerBusy = false
local dui = nil
local duiWidth = 0
local duiHeight = 0
local textureSerial = 0

local ATLAS_TAG = "rzone_atlas"
local ATLAS_TXD = "rzt_atlas"

local function ensureOverlay()
    if overlay.handle ~= 0 then
        return
    end

    local handle = 0
    local attempts = 0
    while handle == 0 do
        handle = AddMinimapOverlay("MINIMAP_LOADER.gfx")
        if handle == 0 then
            attempts = attempts + 1
            if attempts % 20 == 0 then
                debugPrint("[dr-gangs-assets] waiting for MINIMAP_LOADER.gfx - ensure it is in this resource root and declared in files{}")
            end
            Wait(500)
        end
    end

    while not HasMinimapOverlayLoaded(handle) do
        Wait(0)
    end

    SetMinimapOverlayDisplay(handle, 0.0, 0.0, 100.0, 100.0, 100.0)
    overlay.handle = handle
    debugPrint(("[dr-gangs-assets] minimap overlay ready (handle %s)"):format(tostring(handle)))
end

CreateThread(ensureOverlay)

local hideOnRadar = false
local overlayShown = true

local function setOverlayShown(shown)
    if overlay.handle == 0 then
        return
    end
    if overlayShown == shown then
        return
    end

    overlayShown = shown
    local alpha = shown and 100.0 or 0.0
    SetMinimapOverlayDisplay(overlay.handle, 0.0, 0.0, 100.0, 100.0, alpha)
end

exports("SetHideOnRadar", function(hide)
    hideOnRadar = hide and true or false
    if not hideOnRadar then
        setOverlayShown(true)
    end
end)

CreateThread(function()
    while true do
        if hideOnRadar then
            if overlay.handle ~= 0 then
                local shown = IsBigmapActive()
                if not shown then
                    shown = IsPauseMenuActive()
                end
                setOverlayShown(shown)
                Wait(200)
            end
        else
            Wait(500)
        end
    end
end)

local function removeOverlayAt(index)
    CallMinimapScaleformFunction(overlay.handle, "REM_OVERLAY")
    ScaleformMovieMethodAddParamInt(index)
    EndScaleformMovieMethod()

    for tag, taggedIndex in pairs(overlay.tags) do
        if index < taggedIndex then
            overlay.tags[tag] = taggedIndex - 1
        end
    end

    for slot = 1, #overlay.indices do
        if overlay.indices[slot] == index then
            table.remove(overlay.indices, slot)
            break
        end
    end

    for slot = 1, #overlay.indices do
        if index < overlay.indices[slot] then
            overlay.indices[slot] = overlay.indices[slot] - 1
        end
    end
end

local function clearOverlays()
    if overlay.handle == 0 then
        return
    end

    for slot = #overlay.indices, 1, -1 do
        CallMinimapScaleformFunction(overlay.handle, "REM_OVERLAY")
        ScaleformMovieMethodAddParamInt(overlay.indices[slot])
        EndScaleformMovieMethod()
    end

    overlay.indices = {}
    overlay.tags = {}
end

local function addScaledOverlay(txd, txn, x, y, rotation, width, height, alpha, centered, tag)
    if overlay.handle == 0 then
        return false
    end

    alpha = math.floor(math.abs(alpha or 100))
    if centered == nil then
        centered = true
    end
    rotation = (rotation or 0.0) * 1.0

    if tag ~= nil then
        local key = tostring(tag)
        local previous = overlay.tags[key]
        if previous ~= nil then
            removeOverlayAt(previous)
            overlay.tags[key] = nil
        end
    end

    CallMinimapScaleformFunction(overlay.handle, "ADD_SCALED_OVERLAY")
    ScaleformMovieMethodAddParamTextureNameString(txd)
    ScaleformMovieMethodAddParamTextureNameString(txn)
    ScaleformMovieMethodAddParamFloat(x + 0.0)
    ScaleformMovieMethodAddParamFloat(y + 0.0)
    ScaleformMovieMethodAddParamFloat(rotation)
    ScaleformMovieMethodAddParamFloat(width + 0.0)
    ScaleformMovieMethodAddParamFloat(height + 0.0)
    ScaleformMovieMethodAddParamInt(alpha)
    ScaleformMovieMethodAddParamBool(centered)
    EndScaleformMovieMethod()

    local index = #overlay.indices
    table.insert(overlay.indices, index)
    if tag ~= nil then
        overlay.tags[tostring(tag)] = index
    end
    return true
end

local function ensureTextureDict(dict)
    if HasStreamedTextureDictLoaded(dict) then
        return
    end

    RequestStreamedTextureDict(dict, false)
    while not HasStreamedTextureDictLoaded(dict) do
        Wait(0)
    end
end

local function destroyDui()
    if not dui then
        return
    end

    DestroyDui(dui)
    dui = nil
    duiWidth = 0
    duiHeight = 0
end

local function ensureDui(width, height)
    if dui and duiWidth == width and duiHeight == height then
        return dui
    end

    destroyDui()

    local url = ("nui://%s/zonehtml/zone.html?atlas=1&_=%s"):format(
        GetCurrentResourceName(),
        tostring(GetGameTimer())
    )
    dui = CreateDui(url, width, height)
    duiWidth = width
    duiHeight = height

    local spins = 0
    while not IsDuiAvailable(dui) and spins < 500 do
        Wait(10)
        spins = spins + 1
    end
    return dui
end

exports("IsReady", function()
    return overlay.handle ~= 0
end)

exports("IsWorkerBusy", function()
    if workerBusy then
        return workerBusy
    end
    return #jobs > 0
end)

local function clearZones()
    generation = generation + 1
    jobs = {}
    clearOverlays()
    destroyDui()
end

exports("ClearZones", clearZones)
exports("ClearAll", clearZones)

exports("CancelPendingJobs", function()
    generation = generation + 1
    jobs = {}
end)

exports("ClearZone", function(_zoneName)
    local index = overlay.tags[ATLAS_TAG]
    if index == nil then
        return
    end
    removeOverlayAt(index)
    overlay.tags[ATLAS_TAG] = nil
end)

local function drawAtlasJob(job)
    if overlay.handle == 0 or job.gen ~= generation then
        return
    end
    if type(job.polys) ~= "table" or #job.polys == 0 then
        return
    end

    local duiObject = ensureDui(job.duiW, job.duiH)
    if not duiObject or not IsDuiAvailable(duiObject) then
        debugPrint("DrawAtlas: DUI unavailable")
        return
    end
    if job.gen ~= generation then
        return
    end

    SendDuiMessage(duiObject, json.encode({
        action = "paint",
        w = job.duiW,
        h = job.duiH,
        polys = job.polys,
    }))
    Wait(350)
    if job.gen ~= generation then
        return
    end

    if not runtimeTxds[ATLAS_TXD] then
        runtimeTxds[ATLAS_TXD] = CreateRuntimeTxd(ATLAS_TXD)
    end

    textureSerial = textureSerial + 1
    local txn = ("rzn_a_%d"):format(textureSerial)
    local duiHandle = GetDuiHandle(duiObject)
    local ready = false
    local texW, texH

    for _ = 1, 80 do
        CreateRuntimeTextureFromDuiHandle(runtimeTxds[ATLAS_TXD], txn, duiHandle)
        ensureTextureDict(ATLAS_TXD)
        local resolution = GetTextureResolution(ATLAS_TXD, txn)
        if resolution then
            texW, texH = resolution.x, resolution.y
        else
            texW, texH = nil, nil
        end
        if texW and texH and texW >= 32 and texH >= 32 then
            ready = true
            break
        end
        Wait(200)
    end

    if not ready then
        debugPrint(("DrawAtlas: FAILED texture resolution (tw=%s th=%s dui=%sx%s)"):format(
            tostring(texW),
            tostring(texH),
            tostring(job.duiW),
            tostring(job.duiH)
        ))
        return
    end
    if job.gen ~= generation then
        return
    end

    local scaleX = (job.width / job.duiW) * 100.0
    local scaleY = (job.height / job.duiH) * 100.0
    local placed = addScaledOverlay(ATLAS_TXD, txn, job.posX, job.posY, 0.0, scaleX, scaleY, 100, true, ATLAS_TAG)
    debugPrint(("DrawAtlas: polys=%d dui=%sx%s tex=%sx%s scale=%.2f,%.2f -> %s"):format(
        #job.polys,
        tostring(job.duiW),
        tostring(job.duiH),
        tostring(texW),
        tostring(texH),
        scaleX,
        scaleY,
        tostring(placed)
    ))
end

local function startWorker()
    if workerBusy then
        return
    end

    workerBusy = true
    CreateThread(function()
        while overlay.handle == 0 do
            Wait(100)
        end

        while #jobs > 0 do
            local job = table.remove(jobs, 1)
            if job.gen == generation then
                drawAtlasJob(job)
            end
        end

        workerBusy = false
    end)
end

exports("DrawAtlas", function(posX, posY, width, height, duiW, duiH, polys)
    generation = generation + 1
    jobs = {
        {
            posX = posX,
            posY = posY,
            width = width,
            height = height,
            duiW = duiW,
            duiH = duiH,
            polys = polys,
            gen = generation,
        },
    }
    startWorker()
    return true
end)

exports("DrawZone", function()
    debugPrint("DrawZone: ignored (atlas mode). Use DrawAtlas.")
    return false
end)

AddEventHandler("onResourceStop", function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end
    clearOverlays()
    destroyDui()
end)
