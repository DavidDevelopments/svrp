if GetResourceState('jg-advancedgarages') ~= 'started' then return end
if GetResourceState('kartik-garages') == 'started' then return end

local isEsx = GetResourceState('es_extended') == 'started'
local VEHICLE_TABLE = isEsx and 'owned_vehicles' or 'player_vehicles'
local JG = exports['jg-advancedgarages']

local ready
local function jgColumns()
    if ready ~= nil then return ready end
    local found = MySQL.query.await([[SELECT COLUMN_NAME FROM information_schema.columns
        WHERE table_schema = DATABASE() AND table_name = ?
        AND COLUMN_NAME IN ('impound', 'impound_retrievable', 'impound_data', 'in_garage', 'garage_id')]],
        { VEHICLE_TABLE }) or {}
    ready = #found == 5
    if not ready then
        print(('^3[kartik-policejob] jg-advancedgarages: impound columns not found on %s, using the police lot only^7'):format(VEHICLE_TABLE))
    end
    return ready
end

local function impoundLot()
    local lot = Config and Config.JGImpoundLot
    if lot and lot ~= '' then return lot end
    local ok, garages = pcall(function() return JG:getAllGarages() end)
    if ok and type(garages) == 'table' then
        for key, g in pairs(garages) do
            if type(g) == 'table' and (g.type == 'impound' or g.garageType == 'impound') then
                return g.name or g.id or (type(key) == 'string' and key) or nil
            end
        end
    end
end

local function samePlate()
    return "REPLACE(UPPER(plate), ' ', '') = REPLACE(UPPER(?), ' ', '')"
end

function ImpoundVehicleGarages(plate, isSeized, fee, reason, officerName)
    if not plate or not jgColumns() then return false end
    pcall(function() JG:deleteOutsideVehicle(plate) end)

    local data = json.encode({
        retrieval_date = os.date('%a %b %d %Y %H:%M:%S %Z', os.time()),
        retrieval_unix = os.time(),
        retrieval_cost = tonumber(fee) or 0,
        charname = officerName or 'Police Department',
        reason = reason or 'Impounded by police',
    })
    local lot = impoundLot()
    local sets = 'impound = 1, impound_retrievable = ?, impound_data = ?, in_garage = 0'
    local params = { isSeized and 0 or 1, data }
    if lot then
        sets = sets .. ', garage_id = ?'
        params[#params + 1] = lot
    end
    params[#params + 1] = plate
    return MySQL.update.await(('UPDATE `%s` SET %s WHERE %s'):format(VEHICLE_TABLE, sets, samePlate()), params) > 0
end

function GetGaragesImpoundStates(plates)
    if not jgColumns() then return {} end
    local rows = MySQL.query.await(
        ("SELECT plate, impound FROM `%s` WHERE REPLACE(UPPER(plate), ' ', '') IN (?)"):format(VEHICLE_TABLE),
        { plates }) or {}
    local states = {}
    for _, r in ipairs(rows) do
        states[cleanPlate(r.plate)] = tonumber(r.impound) == 1
    end
    return states
end

function ReleaseVehicleGarages(plate, netId)
    if not plate or not jgColumns() then return false end
    local changed = MySQL.update.await(([[UPDATE `%s`
        SET impound = 0, impound_retrievable = 0, impound_data = NULL, in_garage = 0
        WHERE %s]]):format(VEHICLE_TABLE, samePlate()), { plate })
    if netId and netId ~= 0 then
        pcall(function() JG:registerVehicleOutside(plate, netId) end)
    end
    return changed
end

exports('ImpoundVehicleGarages', ImpoundVehicleGarages)
exports('GetGaragesImpoundStates', GetGaragesImpoundStates)
exports('ReleaseVehicleGarages', ReleaseVehicleGarages)
