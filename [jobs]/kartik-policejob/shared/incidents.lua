Config.Incidents = {
    Enabled = true,
    IdleMinutes = 30,
    BackupRange = 50.0,
    MaxEvents = 250,
    ReviewPerm = 'incidents_review',
    AlertReviewers = true,
    Opens = {
        cuffed = true, ziptied = true, taser = true, taser_drive = true, pepper = true,
        tackle = true, plate_hit = true, search = true, citation = true, door_ram = true,
        manual = true, k9_bite = true,
    },
    Force = {
        taser = true, taser_drive = true, taser_cycle = true, pepper = true, tackle = true, k9_bite = true,
    },
}
