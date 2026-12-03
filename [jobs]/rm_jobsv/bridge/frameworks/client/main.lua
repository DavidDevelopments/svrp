madCore = {}
madCore.identifier = nil
madCore.playerData = {}
madCore.scriptName = GetCurrentResourceName()
madCore.triggerCallback = lib.callback

madCore.debug = function(msg)
    if Config.framework.debug then
        print(("^1[%s]^0 --> %s"):format(madCore.scriptName, msg))
    end
end

madCore.getPhrase = function(str)
    return Strings[str] or ('locale not found: %s'):format(str)
end

madCore.inventory = nil
if GetResourceState('ox_inventory'):find('start') then madCore.inventory = "ox_inventory" end
if GetResourceState('qs-inventory'):find('start') then madCore.inventory = "qs-inventory" end
if GetResourceState('qb-inventory'):find('start') then madCore.inventory = "qb-inventory" end
if GetResourceState('origen_inventory'):find('start') then madCore.inventory = "origen_inventory" end

madCore.getItemLabel = function(itemName)
    if madCore.inventory == 'ox_inventory' then
        local items = exports.ox_inventory:Items()
        return (items[itemName] and items[itemName].label) or itemName
    elseif madCore.inventory == 'qs-inventory' then
        local ok, label = pcall(function() return exports['qs-inventory']:GetItemLabel(itemName) end)
        return (ok and label) or itemName
    end
    return itemName
end

madCore.showTextUI = function(msg)
    lib.showTextUI(msg)
end

madCore.hideTextUI = function()
    lib.hideTextUI()
end

madCore.requestModel = function(model)
    if HasModelLoaded(model) then return end

    local hash = type(model) == "string" and GetHashKey(model) or model
    if not IsModelInCdimage(hash) or not IsModelValid(hash) then
        madCore.debug(("[madCore] requestModel: invalid model %s (hash %s)"):format(tostring(model), tostring(hash)))
        return
    end

    RequestModel(hash)
    local deadline = GetGameTimer() + 5000
    while not HasModelLoaded(hash) do
        if GetGameTimer() > deadline then
            madCore.debug(("[madCore] requestModel: timeout loading %s"):format(tostring(model)))
            return
        end
        Wait(10)
    end
end

madCore.requestAnimDict = function(animDict)
    if HasAnimDictLoaded(animDict) then
        return
    end

    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do
        Wait(10)
    end
end

madCore.drawText = function(x, y, z, scale, text, color)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local px, py, pz = table.unpack(GetGameplayCamCoords())
    if onScreen then
        SetTextScale(scale, scale)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(0)
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
        local factor = (string.len(text)) / 490
    end
end

madCore.loadPtfxAsset = function(ptfx)
    while not HasNamedPtfxAssetLoaded(ptfx) do
        RequestNamedPtfxAsset(ptfx)
        Wait(50)
    end
end

madCore.progressBar = function(time, label)
    return lib.progressCircle({
        duration = time * 1000,
        position = 'bottom',
        label = label or 'Loading...',
        useWhileDead = true,
        allowRagdoll = true,
        canCancel = false,
        disable = {
            move = true,
            combat = true,
            car = true,
            sprint = true,
        },
    })
end

madCore.createBlip = function(data)
    local blip = AddBlipForCoord(data.coords.x, data.coords.y, data.coords.z)
    SetBlipSprite(blip, data.sprite or 1)
    SetBlipColour(blip, data.color or 5)
    SetBlipScale(blip, data.scale or 0.9)
    SetBlipAsShortRange(blip, data.shortRange ~= false)
    SetBlipDisplay(blip, 2)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentString(data.name)
    EndTextCommandSetBlipName(blip)
    return blip
end

local function strTrim(str)
    return string.gsub(str, '^%s*(.-)%s*$', '%1')
end

madCore.giveVehicleKey = function(vehicle)
    local plate = strTrim(GetVehicleNumberPlateText(vehicle))
    if madCore.giveVehicleKeys then
        madCore.giveVehicleKeys(vehicle, plate)
    end
    madCore.setVehicleFuel(vehicle)
end

madCore.removeVehicleKey = function(vehicle)
    local plate = strTrim(GetVehicleNumberPlateText(vehicle))
    if madCore.removeVehicleKeys then
        madCore.removeVehicleKeys(vehicle, plate)
    end
end

madCore.setVehicleFuel = function(vehicle)
    if not DoesEntityExist(vehicle) then return end
    if madCore.setFuel then
        madCore.setFuel(vehicle, 100.0)
    else
        SetVehicleFuelLevel(vehicle, 100.0)
    end
end

RegisterNetEvent(('%s:client:showNotification'):format(madCore.scriptName), function(notify)
    madCore.showNotify(notify)
end)

RegisterNetEvent(('%s:client:vehicleKey'):format(madCore.scriptName), function(netId)
    if type(netId) ~= "number" then return end
    local tries = 0
    while not NetworkDoesEntityExistWithNetworkId(netId) and tries < 50 do
        Wait(50)
        tries = tries + 1
    end
    if not NetworkDoesEntityExistWithNetworkId(netId) then return end
    madCore.giveVehicleKey(NetworkGetEntityFromNetworkId(netId))
end)

RegisterNetEvent(('%s:client:removeVehicleKey'):format(madCore.scriptName), function(netId, plate)
    if type(netId) == "number" and NetworkDoesEntityExistWithNetworkId(netId) then
        return madCore.removeVehicleKey(NetworkGetEntityFromNetworkId(netId))
    end
    if type(plate) == "string" and madCore.removeVehicleKeys then
        madCore.removeVehicleKeys(nil, strTrim(plate))
    end
end)