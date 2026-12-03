Bridge = Bridge or {}

local keyAdapters = {
    p_vehiclekeys = function(vehicle, plate) TriggerServerEvent('p_vehiclekeys:givekeys', plate) end,
    qbx_vehiclekeys = function(vehicle, plate) TriggerServerEvent('kartik-ambulancejob:bridge:giveKeys', VehToNet(vehicle)) end, -- server side keys (bridge/vehicle/server)
    ['qb-vehiclekeys'] = function(vehicle, plate) TriggerEvent('vehiclekeys:client:SetOwner', plate) end,
    wasabi_carlock = function(vehicle, plate) exports.wasabi_carlock:GiveKey(plate) end,
    ['qs-vehiclekeys'] = function(vehicle, plate) exports['qs-vehiclekeys']:GiveKeys(plate, GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))) end,
    MrNewbVehicleKeys = function(vehicle, plate) exports.MrNewbVehicleKeys:GiveKeysByPlate(plate) end,
    ['Renewed-Vehiclekeys'] = function(vehicle, plate) exports['Renewed-Vehiclekeys']:addKey(plate) end,
    t1ger_keys = function(vehicle, plate) TriggerServerEvent('t1ger_keys:updateOwnedKeys', plate, true) end,
    ['jaksam-vehicles-keys'] = function(vehicle, plate) TriggerServerEvent('vehicles_keys:selfGiveVehicleKeys', plate) end,
    okokGarage = function(vehicle, plate) TriggerServerEvent('okokGarage:GiveKeys', plate) end,
}
local keyOrder = { 'p_vehiclekeys', 'qbx_vehiclekeys', 'qb-vehiclekeys', 'wasabi_carlock', 'qs-vehiclekeys', 'MrNewbVehicleKeys', 'Renewed-Vehiclekeys', 't1ger_keys', 'jaksam-vehicles-keys', 'okokGarage' }

local fuelAdapters = {
    ox_fuel = function(vehicle, level) Entity(vehicle).state.fuel = level end,
    LegacyFuel = function(vehicle, level) exports.LegacyFuel:SetFuel(vehicle, level) end,
    ['cdn-fuel'] = function(vehicle, level) exports['cdn-fuel']:SetFuel(vehicle, level) end,
    ['ps-fuel'] = function(vehicle, level) exports['ps-fuel']:SetFuel(vehicle, level) end,
    ['lj-fuel'] = function(vehicle, level) exports['lj-fuel']:SetFuel(vehicle, level) end,
    ['Renewed-Fuel'] = function(vehicle, level) exports['Renewed-Fuel']:SetFuel(vehicle, level) end,
    okokGasStation = function(vehicle, level) exports.okokGasStation:SetFuel(vehicle, level) end,
    ['qs-fuelstations'] = function(vehicle, level) exports['qs-fuelstations']:SetFuel(vehicle, level) end,
    rcore_fuel = function(vehicle, level) exports.rcore_fuel:SetVehicleFuel(vehicle, level) end,
    lc_fuel = function(vehicle, level) exports.lc_fuel:SetFuel(vehicle, level) end,
    native = function(vehicle, level) SetVehicleFuelLevel(vehicle, level + 0.0) end,
}
local fuelOrder = { 'ox_fuel', 'LegacyFuel', 'cdn-fuel', 'ps-fuel', 'lj-fuel', 'Renewed-Fuel', 'okokGasStation', 'qs-fuelstations', 'rcore_fuel', 'lc_fuel' }

local function resolve(adapters, order, fallback)
    for _, name in ipairs(order) do
        if GetResourceState(name) == 'started' then return adapters[name] end
    end
    return fallback
end

Bridge.Vehicle = {}

function Bridge.Vehicle.GiveKeys(vehicle)
    local adapter = resolve(keyAdapters, keyOrder)
    if adapter then pcall(adapter, vehicle, GetVehicleNumberPlateText(vehicle)) end
end

function Bridge.Vehicle.SetFuel(vehicle, level)
    local adapter = resolve(fuelAdapters, fuelOrder, fuelAdapters.native)
    pcall(adapter, vehicle, level)
end

local fuelGetters = {
    ox_fuel = function(vehicle) return Entity(vehicle).state.fuel end,
    LegacyFuel = function(vehicle) return exports.LegacyFuel:GetFuel(vehicle) end,
    ['cdn-fuel'] = function(vehicle) return exports['cdn-fuel']:GetFuel(vehicle) end,
    ['ps-fuel'] = function(vehicle) return exports['ps-fuel']:GetFuel(vehicle) end,
    ['lj-fuel'] = function(vehicle) return exports['lj-fuel']:GetFuel(vehicle) end,
    okokGasStation = function(vehicle) return exports.okokGasStation:GetFuel(vehicle) end,
    ['qs-fuelstations'] = function(vehicle) return exports['qs-fuelstations']:GetFuel(vehicle) end,
    lc_fuel = function(vehicle) return exports.lc_fuel:GetFuel(vehicle) end,
    native = function(vehicle) return GetVehicleFuelLevel(vehicle) end,
}

function Bridge.Vehicle.GetFuel(vehicle)
    local adapter = resolve(fuelGetters, fuelOrder, fuelGetters.native) or fuelGetters.native
    local ok, level = pcall(adapter, vehicle)
    return ok and tonumber(level) or GetVehicleFuelLevel(vehicle)
end
