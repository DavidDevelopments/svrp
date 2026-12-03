if (GetResourceState('kartik-garages') ~= "started") then return end

-- kartik-garages keeps its impound flags on the framework's vehicle table.
local isEsx = GetResourceState('es_extended') == 'started'
local VEHICLE_TABLE = isEsx and 'owned_vehicles' or 'player_vehicles'
local STATE_COLUMN = isEsx and 'stored' or 'state'

function ImpoundVehicleGarages(plate, isSeized, fee, reason, officerName)
    local lot = (Config and Config.GaragesImpoundLot) or 'impound'
    if exports['kartik-garages'] then
        if exports['kartik-garages'].ImpoundVehicle then
            return exports['kartik-garages']:ImpoundVehicle(plate, lot, reason, fee, isSeized, officerName)
        elseif exports['kartik-garages'].impoundVehicle then
            return exports['kartik-garages']:impoundVehicle(plate, lot, reason, fee, isSeized, officerName)
        end
    end
    return false
end

-- Map of cleaned plate -> true (still in the garages impound) / false (already
-- collected). Plates that aren't player-owned are left out (unknown).
function GetGaragesImpoundStates(plates)
    local rows = MySQL.query.await(
        ("SELECT plate, impound FROM `%s` WHERE REPLACE(UPPER(plate), ' ', '') IN (?)"):format(VEHICLE_TABLE),
        { plates }) or {}
    local states = {}
    for _, r in ipairs(rows) do
        states[cleanPlate(r.plate)] = tonumber(r.impound) == 1
    end
    return states
end

-- Police released the car at the lot: it is now out in the world, so clear the
-- impound flags and mark it out (0) rather than stored.
function ReleaseVehicleGarages(plate)
    return MySQL.update.await(([[
        UPDATE `%s`
        SET `%s` = 0, impound = 0, impound_retrievable = 0, impound_paid = 0, impound_data = '{}'
        WHERE REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')
    ]]):format(VEHICLE_TABLE, STATE_COLUMN), { plate })
end

exports('ImpoundVehicleGarages', ImpoundVehicleGarages)
exports('GetGaragesImpoundStates', GetGaragesImpoundStates)
exports('ReleaseVehicleGarages', ReleaseVehicleGarages)
