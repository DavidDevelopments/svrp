--[[ First-run walkthrough: what a player sees the first time each part of the script happens to them ]]
Config = Config or {}

Config.Tutorial = {
    enabled = true,
    command = 'tutorial',    -- replays every track for the player who runs it (false = no command)

    -- each track fires once per character, the first time that situation happens
    tracks = {
        death = true,        -- the first time they go down: what is happening and what their options are
        patient = true,      -- the first time they open a hospital check-in desk
        medic = true,        -- the first time an on-duty medic opens the tablet: a tour of the sidebar
        care = true,         -- the first time they open a patient chart: a tour of how to actually treat
    },

    deathHintSeconds = 25,   -- the death panel fades out after this long (0 = stays until they respawn)
}
