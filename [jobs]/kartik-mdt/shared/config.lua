Config = {}

lib.locale()

-- Duty log entries shorter than this many minutes will be discarded on clock-out
-- (covers brief mistaken clock-ins, reconnects, character swaps, etc.). Set to 0 to keep every record.
Config.MinDutyMinutes = 10

-- Allow officers with 'edit_citizen' permission to manually edit DNA & Fingerprint in Citizen Profiles
-- Set to false to disable manual editing (e.g. if you only want automated forensic sync)
Config.AllowEditBiometrics = false

-- Gang intel from kartik-gangs (Gangs page, affiliation on citizen profiles, raid button).
-- Hidden automatically when kartik-gangs is not running.
Config.GangIntel = {
    Enabled = true,
    Permission = 'view_citizen',
}

Config.Permissions = {
    -- Citizens Category
    { id = 'view_citizen', label = 'View Citizen Records', category = 'Citizens', subcategory = 'Directory' },
    { id = 'edit_citizen', label = 'Modify Citizen Info', category = 'Citizens', subcategory = 'Management' },
    { id = 'delete_citizen', label = 'Remove Citizen History', category = 'Citizens', subcategory = 'Management' },
    
    -- Reports Category
    { id = 'view_reports', label = 'Search Reports', category = 'Reports', subcategory = 'Records' },
    { id = 'create_reports', label = 'File New Reports', category = 'Reports', subcategory = 'Actions' },
    { id = 'edit_reports', label = 'Update Existing Reports', category = 'Reports', subcategory = 'Actions' },
    { id = 'delete_reports', label = 'Purge Report Records', category = 'Reports', subcategory = 'Management' },
    -- Report individual tab permissions
    { id = 'report_tab_subjects', label = 'View Subjects Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_vehicles', label = 'View Vehicles Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_weapons', label = 'View Weapons Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_patient', label = 'View Patient Info Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_medical', label = 'View Medical Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_treatment', label = 'View Treatment Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_transport', label = 'View Transport Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_prescriptions', label = 'View Prescriptions Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_evidence', label = 'View Evidence Tab', category = 'Reports', subcategory = 'Report Tabs' },
    { id = 'report_tab_security', label = 'View Security Tab', category = 'Reports', subcategory = 'Report Tabs' },
    
    -- Enforcement Category
    { id = 'view_warrants', label = 'Search Active Warrants', category = 'Enforcement', subcategory = 'Warrants' },
    { id = 'manage_warrants', label = 'Issue/Revoke Warrants', category = 'Enforcement', subcategory = 'Warrants' },
    { id = 'delete_warrants', label = 'Purge Warrant History', category = 'Enforcement', subcategory = 'Warrants' },
    { id = 'view_incidents', label = 'Access Case Files', category = 'Enforcement', subcategory = 'Incidents' },
    { id = 'manage_incidents', label = 'Create/Edit Case Files', category = 'Enforcement', subcategory = 'Incidents' },
    { id = 'view_criminal_records', label = 'View Judicial History', category = 'Enforcement', subcategory = 'Judicial' },
    { id = 'jail_suspect', label = 'Jail Suspects from Incidents', category = 'Enforcement', subcategory = 'Judicial' },
    { id = 'fine_suspect', label = 'Fine Suspects from Incidents', category = 'Enforcement', subcategory = 'Judicial' },
    -- Incident individual tab permissions
    { id = 'incident_tab_subjects', label = 'View Subjects Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_vehicles', label = 'View Vehicles Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_weapons', label = 'View Weapons Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_patient', label = 'View Patient Info Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_medical', label = 'View Medical Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_treatment', label = 'View Treatment Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_transport', label = 'View Transport Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_prescriptions', label = 'View Prescriptions Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_evidence', label = 'View Evidence Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'incident_tab_security', label = 'View Security Tab in Incidents', category = 'Enforcement', subcategory = 'Incident Tabs' },
    { id = 'view_cctv', label = 'Access CCTV Network', category = 'Enforcement', subcategory = 'Surveillance' },
    { id = 'view_bodycam', label = 'Access Bodycam Network', category = 'Enforcement', subcategory = 'Surveillance' },
    { id = 'view_tracker', label = 'Access Department Tracker', category = 'Enforcement', subcategory = 'Surveillance' },
    { id = 'access_dispatch', label = 'Access Dispatch System', category = 'Enforcement', subcategory = 'Dispatch' },
    
    -- Vehicles Category
    { id = 'view_vehicles', label = 'Search DMV Database', category = 'Vehicles', subcategory = 'Directory' },
    { id = 'edit_vehicles', label = 'Modify Vehicle Info', category = 'Vehicles', subcategory = 'Management' },
    
    -- Weapons Category
    { id = 'view_weapons', label = 'Search Weapon Registry', category = 'Weapons', subcategory = 'Directory' },
    { id = 'edit_weapons', label = 'Modify Weapon Records', category = 'Weapons', subcategory = 'Management' },
    { id = 'delete_weapons', label = 'Delete Weapon Records', category = 'Weapons', subcategory = 'Management' },

    -- Medical Category
    { id = 'view_medical', label = 'Access Health Records', category = 'Medical', subcategory = 'Directory' },
    { id = 'edit_medical', label = 'Update Medical History', category = 'Medical', subcategory = 'Management' },
    
    -- Judicial Category
    { id = 'view_penal_code', label = 'View Judicial Statutes', category = 'Judicial', subcategory = 'Statutes' },
    { id = 'manage_penal_code', label = 'Modify Penal Statutes', category = 'Judicial', subcategory = 'Statutes' },
    { id = 'view_court_cases', label = 'View Judiciary Docket', category = 'Judicial', subcategory = 'Dockets' },
    { id = 'manage_court_cases', label = 'Manage Court Cases', category = 'Judicial', subcategory = 'Dockets' },

    -- Evidence Category
    { id = 'view_gallery', label = 'View Evidence Gallery', category = 'Evidence', subcategory = 'Evidence Room' },
    { id = 'manage_gallery', label = 'Purge Evidence Records', category = 'Evidence', subcategory = 'Evidence Room' },

    -- System Category
    { id = 'view_messages', label = 'Access Communication Hub', category = 'System', subcategory = 'Communication' },
    { id = 'view_announcements', label = 'View Announcements', category = 'System', subcategory = 'Communication' },
    { id = 'manage_announcements', label = 'Post/Delete Announcements', category = 'System', subcategory = 'Communication' },
    { id = 'manager_access', label = 'Department Command Access', category = 'System', subcategory = 'Clearance' },
    { id = 'view_fto', label = 'View FTO Records', category = 'System', subcategory = 'Training' },
    { id = 'manage_fto', label = 'Manage FTO/Instructors', category = 'System', subcategory = 'Training' },
    { id = 'take_fto_exam', label = 'Take FTO Exam (Trainee)', category = 'System', subcategory = 'Training' },
    { id = 'view_interviews', label = 'View Interview Records', category = 'System', subcategory = 'Recruitment' },
    { id = 'manage_interviews', label = 'Conduct Interviews', category = 'System', subcategory = 'Recruitment' },
    { id = 'view_recruitment', label = 'View Job Applications', category = 'System', subcategory = 'Recruitment' },
    { id = 'manage_recruitment', label = 'Manage Job Openings', category = 'System', subcategory = 'Recruitment' },
    { id = 'view_roster', label = 'Access External Roster', category = 'System', subcategory = 'Department Info' },
    { id = 'view_sop', label = 'Access Department SOP', category = 'System', subcategory = 'Department Info' },
    { id = 'manage_custom_pages', label = 'Create/Edit Custom Pages', category = 'System', subcategory = 'Department Info' },
    { id = 'view_logs', label = 'Access Audit Trail', category = 'System', subcategory = 'Security Audit' },
    { id = 'view_apparatus_check', label = 'Access Apparatus Log', category = 'System', subcategory = 'Maintenance' },
    
    -- Civilian Category
    { id = 'civ_view_recruitment', label = 'View Job Openings', category = 'Civilian', subcategory = 'General' },
    { id = 'civ_view_registry', label = 'View Citizen Registry', category = 'Civilian', subcategory = 'General' },
    { id = 'civ_view_properties', label = 'View Real Estate Registry', category = 'Civilian', subcategory = 'General' },

    -- Management Category
    { id = 'manage_tags', label = 'Add/Remove Profile Tags', category = 'Management', subcategory = 'Settings' },
    { id = 'manage_reports', label = 'Design Report Templates', category = 'Management', subcategory = 'Design' },
    { id = 'manage_incidents', label = 'Design Incident Templates', category = 'Management', subcategory = 'Design' },

    -- Citizen Profile Tabs
    { id = 'citizen_tab_assets', label = 'View Assets Tab', category = 'Citizens', subcategory = 'Profile Tabs' },
    { id = 'citizen_tab_licenses', label = 'View Licenses Tab', category = 'Citizens', subcategory = 'Profile Tabs' },
    { id = 'citizen_tab_police', label = 'View Police Tab', category = 'Citizens', subcategory = 'Profile Tabs' },
    { id = 'citizen_tab_ems', label = 'View EMS Tab', category = 'Citizens', subcategory = 'Profile Tabs' },
    { id = 'citizen_tab_notes', label = 'View Notes Tab', category = 'Citizens', subcategory = 'Profile Tabs' },
    { id = 'citizen_tab_gallery', label = 'View Gallery Tab', category = 'Citizens', subcategory = 'Profile Tabs' },

    -- Vehicle Profile Tabs
    { id = 'vehicle_tab_records', label = 'View Records Tab', category = 'Vehicles', subcategory = 'Profile Tabs' },
    { id = 'vehicle_tab_notes', label = 'View Notes Tab', category = 'Vehicles', subcategory = 'Profile Tabs' },

    -- Weapon Profile Tabs
    { id = 'weapon_tab_ledger', label = 'View Ledger Tab', category = 'Weapons', subcategory = 'Profile Tabs' },
    { id = 'weapon_tab_history', label = 'View History Tab', category = 'Weapons', subcategory = 'Profile Tabs' },

    -- Court Case Tabs
    { id = 'case_tab_evidence', label = 'View Case Evidence Tab', category = 'Judicial', subcategory = 'Case Tabs' },
    { id = 'case_tab_personnel', label = 'View Case Personnel Tab', category = 'Judicial', subcategory = 'Case Tabs' },

    -- Management Page Tabs
    { id = 'mgmt_tab_roster', label = 'View Roster Tab', category = 'Management', subcategory = 'Page Tabs' },
    { id = 'mgmt_tab_duty', label = 'View Duty Logs Tab', category = 'Management', subcategory = 'Page Tabs' },
    { id = 'mgmt_tab_tasks', label = 'View Tasks Tab', category = 'Management', subcategory = 'Page Tabs' },

    -- Employee Profile Tabs
    { id = 'employee_tab_directives', label = 'View Employee Directives Tab', category = 'Management', subcategory = 'Employee Tabs' },
    { id = 'employee_tab_history', label = 'View Employee History Tab', category = 'Management', subcategory = 'Employee Tabs' },

    -- FTO Tabs
    { id = 'fto_tab_stats', label = 'View FTO Stats Tab', category = 'System', subcategory = 'FTO Tabs' },
    { id = 'fto_tab_assignments', label = 'View FTO Assignments Tab', category = 'System', subcategory = 'FTO Tabs' },
    { id = 'fto_tab_exams', label = 'View FTO Exams Tab', category = 'System', subcategory = 'FTO Tabs' },
    { id = 'fto_tab_history', label = 'View FTO History Tab', category = 'System', subcategory = 'FTO Tabs' },

    -- Interview Tabs
    { id = 'interview_tab_records', label = 'View Interview Records Tab', category = 'System', subcategory = 'Interview Tabs' },
    { id = 'interview_tab_conduct', label = 'View Interview Conduct Tab', category = 'System', subcategory = 'Interview Tabs' },

    -- Recruitment Tabs
    { id = 'recruit_tab_interviews', label = 'View Recruitment Interviews Tab', category = 'System', subcategory = 'Recruitment Tabs' },
    { id = 'recruit_tab_recruitment', label = 'View Recruitment Openings Tab', category = 'System', subcategory = 'Recruitment Tabs' },

    -- Bodycam Tabs
    { id = 'bodycam_tab_live', label = 'View Bodycam Live Tab', category = 'Enforcement', subcategory = 'Bodycam Tabs' },
    { id = 'bodycam_tab_recordings', label = 'View Bodycam Recordings Tab', category = 'Enforcement', subcategory = 'Bodycam Tabs' }
}

Config.Gallery = {
    MaxPhotos = 50,
    CameraFOV = 50.0,
    ZoomMin = 10.0,
    ZoomMax = 70.0,
}

Config.Animations = {
    ['camera'] = {
        dict = "amb@world_human_paparazzi@male@base",
        clip = "base",
        flag = 49
    }
}

-- Target / Interaction Locations
-- Note: 'group' supports a single string (e.g. 'police'), array list (e.g. {'police', 'sheriff'}), or dictionary (e.g. {['police'] = 0}).
Config.Evidence = {
    { coords = vec3(475.46, -1013.9, 26.27), size = vec3(1.0, 1.0, 1.0), rotation = 0.0, group = 'police' }
}

Config.CivilianMDTLocations = {
    -- City Hall Public Registry Lobby
    { coords = vec3(-543.8679, -202.8697, 38.2151), size = vec3(1.2, 1.2, 1.2), rotation = 0.0, minZ = 37.0, maxZ = 40.0 },
    -- Mission Row PD Lobby
    { coords = vec3(441.13, -978.82, 30.69), size = vec3(1.2, 1.2, 1.2), rotation = 0.0, minZ = 29.5, maxZ = 32.5 },
    -- Sandy Shores Sheriff's Station Lobby
    { coords = vec3(1852.12, 3687.89, 34.27), size = vec3(1.2, 1.2, 1.2), rotation = 30.0, minZ = 33.0, maxZ = 36.0 },
    -- Paleto Bay Sheriff's Station Lobby
    { coords = vec3(-448.15, 6012.33, 31.72), size = vec3(1.2, 1.2, 1.2), rotation = 45.0, minZ = 30.5, maxZ = 33.5 }
}

Config.Utils = {
    mdt = {
        command = "mdt",
        useByCommand = true,
        itemRequired = false,
        item = "mdt",
        enableKeybind = false,
        keybind = "F5"
    },
    bodycam = {
        command = "bodycam",
        useByCommand = true,
        itemRequired = true,
        item = "bodycam",
        enableKeybind = false,
        keybind = "F6",
        record = {
            enabled = true,
            command = "bodycamrecord",
            keybind = "",
            maxSeconds = 60
        }
    },
    dispatch = {
        command = "opendispatch",
        useByCommand = true,
        itemRequired = false,
        item = "dispatch",
        enableKeybind = false,
        keybind = "F7"
    },
    sideDispatch = {
        command = "side-dispatch",
        useByCommand = true,
        enableKeybind = true,
        keybind = "I"
    },
    onFootDispatch = {
        command = "onfootdispatch",
        useByCommand = true,
        enableKeybind = true,
        keybind = "Y",
        scrollPrev = {
            command = "onfootdispatch_prev",
            enableKeybind = true,
            keybind = "LEFT"
        },
        scrollNext = {
            command = "onfootdispatch_next",
            enableKeybind = true,
            keybind = "RIGHT"
        },
        respond = {
            command = "onfootdispatch_respond",
            enableKeybind = true,
            keybind = "G"
        },
        close = {
            command = "onfootdispatch_close",
            enableKeybind = true,
            keybind = "BACK"
        }
    },
    tracker = {
        item = "tracker",
        disableBlips = false -- Set to true to disable showing on-duty tracker blips on the in-game map
    }
}

-- Interview scoring. When enabled, the interviewer can record a numeric score
-- (e.g. 0-100) when conducting an interview. Set `enabled` to false to hide
-- the field entirely from the conduct form and from existing records' UI.
Config.Interview = {
    scoringEnabled = true,
    scoreMin = 0,
    scoreMax = 100,
}

Config.Sprites = {
    Vehicle = {
        ['car'] = 225,
        ['bike'] = 348,
        ['boat'] = 427,
        ['heli'] = 422,
        ['plane'] = 423,
        ['other'] = 1
    }
}

Config.UpdateInterval = 2000

-- Tracker sharing groups. Each entry is a list of classifications (Primary
-- Department IDs) whose active trackers are merged into a single shared view.
-- Departments in the same group see each other's units on the tracker.
-- A classification not listed here only sees its own units.
Config.TrackerShareGroups = {
    -- { 'police', 'ems', 'fire' },
}

Config.Licenses = {
    { id = 'driver', label = 'Drivers License' },
    { id = 'weapon', label = 'Firearms Permit' },
    { id = 'pilot', label = 'Pilots License' },
    { id = 'hunting', label = 'Hunting License' },
    { id = 'business', label = 'Business License' },
    { id = 'truck', label = 'Commercial License' }
}

Config.Statuses = {
    { id = 'available', label = 'Available', color = '#22c55e', code = '10-8' },
    { id = 'busy', label = 'Busy', color = '#ef4444', code = '10-6' },
    { id = 'enroute', label = 'En Route', color = '#f59e0b', code = '10-97' },
    { id = 'onscene', label = 'On Scene', color = '#3b82f6', code = '10-23' },
    { id = 'traffic', label = 'In Traffic', color = '#8b5cf6', code = '10-38' },
    { id = 'unavailable', label = 'Off Duty', color = '#64748b', code = '10-7' },
}

-- Strike point decay (expiry).
-- A citizen or vehicle that has not gained new strikes for `min_idle_days`
-- starts losing `amount` strike points every `interval_days`. Set `enabled`
-- to false to disable expiry entirely.
Config.StrikeDecay = {
    enabled       = true,             -- master switch
    min_idle_days = 7,                -- inactivity required before any decay begins
    interval_days = 7,                -- minimum days between decay ticks per row
    amount        = 1,                -- strike points removed per tick
    sweep_ms      = 60 * 60 * 1000,   -- how often the sweeper scans (ms) - does not change rate
}

-- Vehicle forfeiture: once a vehicle reaches `strikes` strike points it is taken
-- from its owner (removed from their vehicles) and marked Forfeited in the MDT.
Config.VehicleForfeiture = {
    enabled = false,
    strikes = 10,      -- strike points that trigger forfeiture
    despawn = true,    -- delete the vehicle from the world if it is out
    notify  = true,    -- tell the owner if they are online
}

-- Officer discipline: command can give lower ranks disciplinary records from the
-- employee profile in Management. Rename `label` / `labelPlural` (e.g. 'Shot' / 'Shots').
Config.OfficerDiscipline = {
    enabled     = true,
    label       = 'Strike',
    labelPlural = 'Strikes',
    limit       = 3,      -- points shown as the limit, 0 = no limit
    expireDays  = 0,      -- points stop counting after this many days, 0 = never
    sameRank    = false,  -- true = command can also discipline officers of their own rank
    types = {
        { id = 'verbal',  label = 'Verbal Warning',  points = 0 },
        { id = 'written', label = 'Written Warning', points = 1 },
        { id = 'strike',  label = 'Strike',          points = 1 },
    },
}
