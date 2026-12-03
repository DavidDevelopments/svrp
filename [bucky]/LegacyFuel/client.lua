-- ==================== LegacyFuel -> bucky-fuel ==================== --
-- qb-hud and the QBCore job scripts call exports['LegacyFuel']:GetFuel / SetFuel.
-- This real resource forwards each call to bucky-fuel at call time, so FiveM's export
-- cache for bucky-fuel is dropped normally when bucky-fuel restarts. Falls back to the
-- game's own fuel level while bucky-fuel is stopped.

local function GetFuel(vehicle)
    if GetResourceState('bucky-fuel') == 'started' then
        local ok, fuel = pcall(function() return exports['bucky-fuel']:GetFuel(vehicle) end)
        if ok and fuel then return fuel end
    end
    if not DoesEntityExist(vehicle) then return 0.0 end
    return GetVehicleFuelLevel(vehicle)
end

local function SetFuel(vehicle, fuel)
    if GetResourceState('bucky-fuel') == 'started' then
        local ok = pcall(function() exports['bucky-fuel']:SetFuel(vehicle, fuel) end)
        if ok then return end
    end
    if DoesEntityExist(vehicle) then
        SetVehicleFuelLevel(vehicle, (tonumber(fuel) or 0) + 0.0)
    end
end

exports('GetFuel', GetFuel)
exports('SetFuel', SetFuel)
