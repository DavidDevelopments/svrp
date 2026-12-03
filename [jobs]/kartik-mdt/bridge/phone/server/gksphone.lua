if (GetResourceState('gksphone') ~= "started") then return end
local sdShim = IsSdPhoneShim and IsSdPhoneShim('gksphone')
if not sdShim then print("^2[MDT Bridge]^7 Detected Phone: ^5gksphone^7") end

local function gksPhoneNumber(citizenId, source)
    if source then
        local ok, number = pcall(function() return exports.gksphone:GetPhoneBySource(source) end)
        if ok and number and number ~= '' then return tostring(number) end
    end

    local uniqueID = MySQL.Sync.fetchScalar([[
        SELECT
            unique_id
        FROM
            gksphone_settings
        WHERE
            setup_owner = ?
    ]], {citizenId})

    if not uniqueID then
        return nil
    end

    local phoneNumber = MySQL.Sync.fetchScalar([[
        SELECT
            phone_number
        FROM
            gksphone_esim
        WHERE
            phone_id = ? AND is_active = 1
    ]], {uniqueID})

    return phoneNumber
end

if not sdShim then
    GetPhoneNumber = gksPhoneNumber
end

local lastReport = {}

AddEventHandler('gksphone:services:newReport', function(report)
    if Config.PhoneReportsToDispatch == false or Config.UseInbuiltDispatch == false then return end
    if type(report) ~= 'table' then return end

    local src = tonumber(report.source)
    local netSrc = tonumber(source)
    if netSrc and netSrc > 0 and netSrc ~= src then return end
    if not src or not GetPlayerName(src) then return end

    local job = report.job
    if type(job) ~= 'string' or not (IsRegisteredDeptJob and IsRegisteredDeptJob(job)) then return end

    local message = tostring(report.message or '')
    local now = os.time()
    local last = lastReport[src]
    if last and now - last.time < 5 and last.message == message then return end
    lastReport[src] = { time = now, message = message }

    local ped = GetPlayerPed(src)
    if not ped or ped == 0 then return end
    local coords = GetEntityCoords(ped)

    local anonymous = report.isAnonymous == true
    local name = 'Anonymous'
    if not anonymous then
        local pData = GetPlayerData and GetPlayerData(src)
        name = pData and pData.name or 'Unknown'
    end

    CreateDispatchCall({
        title = anonymous and 'Anonymous Call' or 'Call',
        description = message ~= '' and message or 'No description provided',
        coords = coords,
        job = job,
        type = 'Call',
        sound = 'dispatch',
        photo = (type(report.reportPhoto) == 'string' and report.reportPhoto ~= '') and report.reportPhoto or nil,
        person = {
            name = name,
            phone = anonymous and 'Private Number' or tostring(report.phoneNumber or 'No Number'),
        },
        blip = { radius = 2.0, sprite = 480, color = 1, scale = 1.5, length = 2 },
    }, src)
end)

AddEventHandler('playerDropped', function()
    lastReport[source] = nil
end)
