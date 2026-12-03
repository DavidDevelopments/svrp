Config.Compliance = {
    enabled = true,
    command = 'comply',
    -- Surrender/hands-up anims are self-applied, so civilians get them by default.
    -- Set false to make them police-only.
    AllowCivilians = false,

    anims = {
        { id = 'handsup',   label = 'Hands Up',           dict = 'random@mugging3',            anim = 'handsup_standing_base',  flag = 49 },
        { id = 'kneel',     label = 'Kneel',              dict = 'random@arrests@busted',      anim = 'idle_a',                 flag = 1  },
        { id = 'prone',     label = 'Prone (face down)',  dict = 'amb@world_human_sunbathe@male@front@idle_a', anim = 'idle_a', flag = 1  },
        { id = 'behind',    label = 'Hands Behind Head',  dict = 'random@arrests@busted',             anim = 'idle_c',        flag = 49 },
        { id = 'surrender', label = 'Surrender',          dict = 'random@mugging3',            anim = 'handsup_standing_base',  flag = 49 },
        { id = 'detained',  label = 'Seated Detention',   dict = 'mp_arresting',               anim = 'idle',                   flag = 49 },
    },
}
