Config.Cuffs = {
    enabled           = true,
    doubleLockEnabled = true,
    Persist = {
        Enabled = false,
        ApplyDelayMs = 4000,
        MaxAgeHours = 0,
    },
    Struggle = {
        Animation = true,
        Sound = true,
        SoundRange = 12.0,
        SoundVolume = 0.6,
        PingIntervalMs = 900,
        AlertOfficer = true,
        AlertRange = 10.0,
        AlertCooldownMs = 8000,
        Emote = true,
        EmoteCancelKey = 73,
    },
    Worn = {
        Enabled = true,
        Cuff = 'kpj_cuff',
        OpenCuff = 'kpj_cuff_open',
        Link = 'kpj_cuff_link',
        Range = 60.0,
        Wrists = {
            left = { bone = 18905, pos = vec3(-0.025, -0.009, 0.0), rot = vec3(-25.0, 0.0, 0.0) },
            right = { bone = 57005, pos = vec3(-0.025, -0.009, 0.0), rot = vec3(25.0, 0.0, 0.0) },
        },
        Eye = vec3(0.0, -0.004, -0.076),
        LinkLength = 0.016,
        MaxLinks = 10,
    },
    Props = {
        handcuff = 'p_cs_cuffs_02_s',          -- Handcuff prop model attached to suspect
        ziptie   = 'hei_prop_zip_tie_positioned', -- Ziptie prop model attached to suspect
    },
    -- Attachment bone offsets (SKEL_R_Hand bone 60309)
    PropOffsets = {
        ziptie = {
            front = { pos = vec3(0.005, 0.015, 0.045), rot = vec3(340.0, 95.0, 120.0) },
            back  = { pos = vec3(-0.012, 0.0, 0.08),   rot = vec3(340.0, 95.0, 120.0) },
        },
        handcuffs = {
            front = { pos = vec3(-0.015, 0.015, 0.06), rot = vec3(340.0, 95.0, 120.0) },
            back  = { pos = vec3(-0.035, 0.015, 0.04), rot = vec3(320.0, 95.0, 120.0) },
        },
    },
    transferRange     = 2.5,
    transferCommand   = 'cufftransfer',
    doubleLockCommand = 'doublelock',
    AllowCivilians    = false,
    -- Can a civilian lockpick someone else's cuffs? Set false to make it police-only.
    AllowCivilianLockpick = true,
    LockpickMinigame  = true,
    DoubleLockMinigame = true,
    ConsumeScissors   = false,
    ConsumeCuffKey    = false,
    ConsumeCuffs      = true,
    ReturnCuffsOnEscape = true,
    AllowEscortWithoutCuff = true, -- If true, allows players to be escorted and put in vehicles without cuffs
    PrioritizeBackseats    = true, -- Fill rear seats before the front passenger seat
    PullOutUncuffed        = true, -- Officers can pull anyone out of a stopped vehicle, cuffed or not
    AllowBreakFree         = true, -- Set to false to disable suspects struggling/breaking free from zip ties entirely
    ShowBreakFreeNotify    = true, -- Set to false to hide the "[G] Struggle free of the zip tie" TextUI popup

    -- Handcuffs and zip ties are separate restraints:
    --   handcuffs (/cuff, handcuffs item) go on soft — the suspect can still struggle.
    --     /doublelock (or the target option) makes them hard; removing it makes them soft again.
    --     Removed with the handcuff key or a lockpick.
    --   zip ties (/ziptie, /softcuff, ziptie item) are always soft and are cut off with scissors.

    -- Ziptie struggle. Each press adds ProgressPerPress, progress decays every
    -- frame in between. Lower gain / higher decay = harder. Defaults ≈ 25 presses.
    BreakFreeDifficulty = {
        RequiredProgress   = 100.0,
        ProgressPerPress   = 4.0,
        DecayPerFrame      = 0.15,
        ShowProgressBar    = true, -- bar under the struggle TextUI
        StartDelayMs       = 0,    -- grace period before struggling can start
        AllowWhileEscorted = true,
        AllowInVehicle     = true,
    },

    BreakFreeMode = 'mash',
    BreakFreeMinigame = {
        Difficulty   = { 'easy', 'medium', 'medium' },
        Keys         = { 'w', 'a', 's', 'd' },
        RetryDelayMs = 5000,
    },

    -- ===== Officer cuffing scene animations =====
    -- These play on the *officer's* client when they cuff someone.
    -- dict/clip can be swapped for any valid GTA anim dict + clip name.
    -- 'back' is used when the officer is standing behind the suspect,
    -- 'front' is used when standing in front.
    HardCuffAnim = {
        dict     = 'mp_arrest_paired',
        back     = 'cop_p2_back_right',   -- officer behind  → standard metal-cuff arrest
        front    = 'cop_p2_fwd_right',    -- officer in front
        duration = 2600,                  -- ms to hold the anim before clearing
    },
    SoftCuffAnim = {
        dict     = 'mp_arresting',
        back     = 'a_uncuff',            -- quick grab/wrap motion from behind (zip-tie feel)
        front    = 'a_uncuff',            -- same clip works from the front too
        duration = 1800,
    },

    -- ===== Sound effects =====
    -- File names (without extension) from this resource's sounds/ folder.
    -- Set any value to false to silence that event.
    Sounds = {
        hardCuffOn  = 'handcuff_on',      -- played on both officer and suspect when hard-cuffed
        softCuffOn  = 'handcuff_on',      -- played when zip-tied (same clank sound works fine)
        uncuff      = 'handcuff_remove',  -- played when released via key or scissors
        breakFree   = 'handcuff_break',   -- played when suspect breaks a zip-tie
        struggle    = 'handcuff_on',
        volume      = 0.4,
    },
}
