Bridge = Bridge or {}

local function mdtDepartment(report)
    local jobs = { report.medicJob }
    for _, job in ipairs(AJ.GetEmsJobs()) do jobs[#jobs + 1] = job end
    for _, job in ipairs(jobs) do
        local dept = MySQL.scalar.await("SELECT department_id FROM mdt_department_configs WHERE job_name = ? AND department_id <> '' ORDER BY is_primary DESC LIMIT 1", { job })
        if dept then return dept end
    end
    error(('no kartik-mdt department is assigned to job %s, assign one in the MDT admin panel'):format(report.medicJob or AJ.PrimaryJob()))
end

local adapters = {
    ['kartik-mdt'] = function(report)
        local department = mdtDepartment(report)
        local reportId
        for _ = 1, 5 do
            local candidate = ('MED-%d'):format(math.random(100000, 999999))
            if not MySQL.scalar.await('SELECT 1 FROM mdt_reports WHERE report_id = ?', { candidate }) then reportId = candidate break end
        end
        if not reportId then error('no free report id') end
        local summary = tostring(report.summary or '')
        MySQL.insert.await([[INSERT INTO mdt_reports (report_id, title, author_cid, author_name, department, description, data, is_locked)
            VALUES (?, ?, ?, ?, ?, ?, ?, 0)]], {
            reportId,
            ('EMS Report - %s'):format(report.patientName or '?'),
            report.medicIdentifier or 'ems',
            report.medicName or 'EMS',
            department,
            summary:gsub('&', '&amp;'):gsub('<', '&lt;'):gsub('>', '&gt;'):gsub('\n', '<br>'),
            json.encode({
                report_type = 'Medical',
                location = report.hospital,
                patientName = report.patientName,
                patientCid = report.identifier,
                suspects = report.identifier and { { citizenid = report.identifier, name = report.patientName } } or {},
                evidence = {},
                access_list = {},
            }),
        })
    end,
    ['ps-mdt'] = function(report)
        MySQL.insert('INSERT INTO mdt_reports (author, title, type, details, tags, officersinvolved, civsinvolved, time, jobtype) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)', {
            report.medicName, ('EMS Report - %s'):format(report.patientName), 'Medical Report', (report.summary:gsub('\n', '<br>')),
            json.encode({ 'EMS' }), json.encode({ report.medicName }), json.encode({ report.patientName }), os.time() * 1000, 'ems',
        })
    end,
    ['lb-tablet'] = function(report)
        pcall(function()
            exports['lb-tablet']:AddReport({
                title = ('EMS Report - %s'):format(report.patientName),
                description = report.summary,
                author = report.medicIdentifier,
                job = AJ.PrimaryJob(),
            })
        end)
    end,
}

local order = { 'kartik-mdt', 'lb-tablet', 'ps-mdt' }

local function resolve()
    for _, name in ipairs(order) do
        if GetResourceState(name) == 'started' then return adapters[name] end
    end
end

Bridge.MDT = {}

function Bridge.MDT.PushReport(report)
    local adapter = resolve()
    if adapter then
        local ok, err = pcall(adapter, report)
        if not ok then print(('^3[kartik-ambulancejob] MDT push failed: %s^7'):format(err)) end
    end
    TriggerEvent('kartik-ambulancejob:medicalReportCreated', report)
end
