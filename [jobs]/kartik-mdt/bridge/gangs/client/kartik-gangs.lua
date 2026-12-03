RegisterNUICallback('fetchGangIntelList', function(_, cb)
    cb(lib.callback.await('kartik-mdt:server:fetchGangIntelList', false) or false)
end)

RegisterNUICallback('fetchGangIntel', function(data, cb)
    cb(lib.callback.await('kartik-mdt:server:fetchGangIntel', false, data) or false)
end)

RegisterNUICallback('startGangRaid', function(data, cb)
    cb(lib.callback.await('kartik-mdt:server:startGangRaid', false, data) or { ok = false })
end)

RegisterNUICallback('setGangWaypoint', function(data, cb)
    if type(data) == 'table' and tonumber(data.x) and tonumber(data.y) then
        SetNewWaypoint(tonumber(data.x) + 0.0, tonumber(data.y) + 0.0)
    end
    cb('ok')
end)
