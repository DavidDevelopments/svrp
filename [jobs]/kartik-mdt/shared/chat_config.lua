Config = Config or {}

Config.Chat = {
    Enabled = true,
    -- Official rooms are automatically created and users are synced based on job
    OfficialRooms = {
        {
            id = 'official_police',
            name = 'Police Department',
            jobs = { 'police' },
            minGrade = 0
        },
        {
            id = 'official_ems',
            name = 'Emergency Medical Services',
            jobs = { 'ambulance' },
            minGrade = 0
        },
        {
            id = 'official_dispatch',
            name = 'Dispatch Center',
            jobs = { 'police', 'ambulance' },
            minGrade = 0
        }
    },
    MaxMessageLength = 500,
    HistoryLimit = 50, -- Messages to load initially
    TypingTimeout = 3000 -- How long until "typing" status expires
}
