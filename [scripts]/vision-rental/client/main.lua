-- ================= sync =================
RegisterNetEvent('vision-rental:client:sync', function(stations)
    Rental.Stations = stations or {}
    Capsule.Rebuild()
    if Tablet.station then
        Tablet.station = FindStation(Tablet.station.id)
        Tablet.idleFor = nil
        if not Tablet.station and Tablet.focused then Tablet.Exit() end
    end
end)

CreateThread(function()
    while not NetworkIsPlayerActive(PlayerId()) do Wait(500) end
    TriggerServerEvent('vision-rental:server:requestSync')
end)

-- ================= my rental status / HUD =================
local function applyStatus(status)
    Rental.Status = status or false
    local s = Rental.Status
    if not s then
        SendNUIMessage({ action = 'rentalTimer', data = { show = false } })
    elseif s.state == 'active' and s.lost then
        SendNUIMessage({ action = 'rentalTimer', data = { show = true, mode = 'lost', label = s.label, plate = s.plate, seconds = s.remaining } })
    elseif s.state == 'active' then
        SendNUIMessage({ action = 'rentalTimer', data = { show = true, mode = 'active', label = s.label, plate = s.plate, seconds = s.remaining } })
    else
        SendNUIMessage({ action = 'rentalTimer', data = { show = true, mode = 'pending', label = s.label, plate = s.stationName, seconds = s.remaining } })
    end
    Tablet.RefreshIdle()
end

RegisterNetEvent('vision-rental:client:rental', applyStatus)

CreateThread(function()
    while not NetworkIsPlayerActive(PlayerId()) do Wait(500) end
    Wait(5000)
    while true do
        local ok, status = pcall(TriggerCallback, 'myRental')
        if ok and status ~= nil and not Rental.Busy then applyStatus(status) end
        Wait(30000)
    end
end)

-- ================= pickup + return =================
local lastTry = 0

local function myVehicle()
    local s = Rental.Status
    if not s or not s.netId or not NetworkDoesNetworkIdExist(s.netId) then return nil end
    local veh = NetToVeh(s.netId)
    if veh ~= 0 and DoesEntityExist(veh) then return veh end
end

CreateThread(function()
    while true do
        local sleep = 1000
        local s = Rental.Status
        if s and not Rental.Busy and not Creator.Open and not Creator.Placing and not Tablet.focused then
            local ped = PlayerPedId()
            local pc = GetEntityCoords(ped)
            local st = FindStation(s.stationId)

            -- auto open the capsule when the reserved player arrives
            if s.state == 'pending' and st and st.capsule then
                local d = #(pc - V3(st.capsule))
                if d < 40.0 then sleep = 250 end
                if d <= Config.Capsule.TriggerRadius and not IsPedInAnyVehicle(ped, false) and GetGameTimer() - lastTry > 4000 then
                    lastTry = GetGameTimer()
                    Rental.Busy = true
                    local ok, res = TriggerCallback('deliver', st.id)
                    if ok then
                        Notify('Capsule opening — stand clear of the platform', 'info')
                        if not Capsule.Deliver(st, res) then
                            TriggerServerEvent('vision-rental:server:deliverFailed', res.plate)
                        end
                    elseif res == 'busy' then
                        Notify('Capsule is busy, please wait...', 'warning')
                    end
                    Rental.Busy = false
                end

            -- return: vehicle parked on any capsule, player out and beside the bay
            elseif s.state == 'active' and not s.lost then
                local veh = myVehicle()
                if veh then
                    local vc = GetEntityCoords(veh)
                    local shown = false
                    for _, station in ipairs(Rental.Stations) do
                        if station.enabled and station.capsule then
                            local dv = #(vc - V3(station.capsule))
                            if dv < 30.0 then sleep = 0 end
                            if dv <= Config.Capsule.ReturnRadius then
                                if IsPedInAnyVehicle(ped, false) then
                                    shown = true
                                    ShowPrompt('!', 'Step out to return the vehicle')
                                elseif #(pc - V3(station.capsule)) <= Config.Capsule.Radius + 5.0 then
                                    shown = true
                                    ShowPrompt('E', 'Return Vehicle to Capsule')
                                    if IsControlJustReleased(0, Config.InteractKey) then
                                        HidePrompt()
                                        Rental.Busy = true
                                        local ok, res = TriggerCallback('returnVehicle', station.id)
                                        if ok then
                                            Capsule.Sink(station, res)
                                        else
                                            Notify(res, 'error')
                                        end
                                        Rental.Busy = false
                                    end
                                end
                                break
                            end
                        end
                    end
                    Rental.ReturnPrompt = shown
                    if not shown and Rental.ReturnPromptWas then HidePrompt() end
                    Rental.ReturnPromptWas = shown
                end
            end
        end
        Wait(sleep)
    end
end)
