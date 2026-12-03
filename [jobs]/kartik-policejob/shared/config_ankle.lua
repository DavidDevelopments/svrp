-- Ankle Monitor: officers attach a GPS ankle tracker to a person (target-based).
-- The wearer then appears as a live blip on all on-duty LEO maps until removed.
Config.AnkleTracker = {
    enabled        = true,
    item           = 'ankle_tracker',  -- item consumed when attaching (set requireItem=false to skip)
    requireItem    = false,             -- officer must carry `item` to attach
    perm           = 'ankletracker',   -- permission key required to attach/remove
    requireCuffed  = false,            -- if true, the target must be cuffed/zip-tied to attach

    attachDuration = 4000,             -- ms progress bar to attach
    removeDuration = 5000,             -- ms progress bar for an officer to remove
    interactDist   = 2.0,              -- target interaction distance

    durationMs     = 0,                -- how long the monitor stays live; 0 = until removed
    updateInterval = 2000,             -- ms between live position broadcasts to LEOs

    blipSprite     = 280,              -- person-style blip
    blipColor      = 40,               -- dark-ish red/grey; see FiveM blip colour list
    blipScale      = 0.85,
    blipFlash      = false,

    -- Let the wearer attempt to cut the monitor off themselves via a skill-check.
    allowSuspectRemoval = true,
    suspectRemoveDuration = 8000,      -- ms progress bar for the wearer
    suspectSkillCheck   = { 'easy', 'easy', 'medium' }, -- ox_lib skillCheck difficulty steps

    -- Dispatch alert with the last known location when the wearer cuts the monitor off.
    -- Sent to kartik-mdt when it is running, otherwise shown as a blip alert to on-duty LEOs.
    -- Other dispatch scripts: edit bridge/dispatch/server/ankle_tamper.lua
    tamperAlert = {
        enabled  = true,
        code     = '10-99',
        title    = 'Ankle Monitor Tampered',
        jobs     = nil,     -- e.g. { 'police', 'sheriff' }; nil = jobs of on-duty LEOs
        blipTime = 180,     -- seconds the last known location blip stays
        blip     = { sprite = 280, color = 1, scale = 1.0 },
        route    = true,    -- set a GPS route to the blip (built-in alert only)
        sound    = true,
    },
}
