function psExport(name, cb)
    AddEventHandler(('__cfx_export_ps-dispatch_%s'):format(name), function(setCB)
        setCB(cb)
    end)
end

---@param data table -- ps-dispatch style alert data
---@return AlertData
local function ConvertPSToKartikMDTAlert(data)
    if type(data) ~= "table" then
        print("^1[ERROR]^0 ConvertPSToKartikMDTAlert: 'data' is not a table")
        return false
    end
    local alert = type(data.alert) == "table" and data.alert or {}
    local coords = data.coords or vec3(0.0, 0.0, 0.0)
    local function normalizeJobs(raw)
        local jobs = {}
        raw = type(raw) == "table" and raw or { "police" }
        for _, job in pairs(raw) do
            if type(job) == "string" then
                local normalized = job == "leo" and "police" or job
                jobs[normalized] = true
            end
        end
        return jobs
    end

    return {
        coords = coords,
        title = data.message or "Unknown Code",
        code = data.code or data.dispatchCode or "Unknown Code",
        description = data.message or "No description available",
        sound = alert.sound or "dispatch",
        type = "Alert",

        person = (data.name and type(data.name) == "string") and {
            name = data.name,
            phone = data.phone or "",
            citizenid = data.citizenid or ""
        } or nil,

        weapon = data.automaticGunfire and {
            name = "Automatic Gunfire"
        } or nil,

        vehicle = (type(data.vehicle) == "table") and {
            model = data.vehicle.model or "Unknown Model",
            plate = data.plate or "Unknown Plate",
            color = data.color or "Unknown Color",
            doorCount = tonumber(data.doorCount) or 0,
            heading = data.heading or "Unknown"
        } or nil,

        blip = (data.alert or data.sprite) and {
            radius = tonumber(alert.radius or data.radius) or 0,
            sprite = tonumber(alert.sprite or data.sprite) or 0,
            color = tonumber(alert.color or data.color) or 0,
            scale = tonumber(alert.scale or data.scale) or 1.0,
            length = tonumber(alert.length or data.length) or 1
        } or nil,
        jobs = normalizeJobs(data.jobs)
    }
end

psExport('CustomAlert', function(data)
    if not data then
        print("Error: No data received for CustomAlert.")
        return
    end
    local convertedData = ConvertPSToKartikMDTAlert(data)
    if not convertedData then return end
    CustomAlert(convertedData)
end)


psExport('VehicleTheft', function()
    VehicleTheft()
end)

psExport('Shooting', function()
    shooting()
end)

psExport('Hunting', function()
    Hunting()
end)

psExport('VehicleShooting', function()
    VehicleShooting()
end)

psExport('SpeedingVehicle', function()
    SpeedingVehicle()
end)

psExport('PrisonBreak', function()
    PrisonBreak()
end)

psExport('StoreRobbery', function(camId)
    StoreRobbery(camId)
end)

psExport('FleecaBankRobbery', function(camId)
    FleecaBankRobbery(camId)
end)

psExport('PaletoBankRobbery', function(camId)
    PaletoBankRobbery(camId)
end)

psExport('PacificBankRobbery', function(camId)
    PacificBankRobbery(camId)
end)

psExport('VangelicoRobbery', function(camId)
    VangelicoRobbery(camId)
end)

psExport('HouseRobbery', function()
    HouseRobbery()
end)

psExport('YachtHeist', function()
    YachtHeist()
end)

psExport('DrugSale', function()
    DrugSale()
end)

psExport('SuspiciousActivity', function()
    SuspiciousActivity()
end)

psExport('CarJacking', function(vehicle)
    CarJacking(vehicle)
end)

psExport('InjuriedPerson', function()
    InjuriedPerson()
end)

psExport('DeceasedPerson', function()
    DeceasedPerson()
end)

psExport('OfficerDown', function()
    OfficerDown()
end)

RegisterNetEvent("ps-dispatch:client:officerdown", function() 
    OfficerDown()
end)

psExport('OfficerBackup', function()
    OfficerBackup()
end)

RegisterNetEvent("ps-dispatch:client:officerbackup", function() 
    OfficerBackup()
end)

psExport('OfficerInDistress', function()
    OfficerInDistress()
end)

psExport('EmsDown', function()
    EmsDown()
end)

psExport('Explosion', function()
    Explosion()
end)

psExport('ArtGalleryRobbery', function()
    ArtGalleryRobbery()
end)

psExport('HumaneRobbery', function()
    HumaneRobbery()
end)

psExport('TrainRobbery', function()
    TrainRobbery()
end)

psExport('VanRobbery', function()
    VanRobbery()
end)

psExport('UndergroundRobbery', function()
    UndergroundRobbery()
end)

psExport('DrugBoatRobbery', function()
    DrugBoatRobbery()
end)

psExport('UnionRobbery', function()
    UnionRobbery()
end)

psExport('CarBoosting', function(vehicle)
    CarBoosting(vehicle)
end)

psExport('SignRobbery', function()
    SignRobbery()
end)

psExport('BobcatSecurityHeist', function()
    BobcatSecurityHeist()
end)