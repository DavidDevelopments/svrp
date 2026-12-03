Config = Config or {}

Config.Animations = {
    -- Camera HUD activation animation
    ['camera'] = {
        dict = 'amb@world_human_paparazzi@male@base',
        clip = 'base',
        flag = 49
    },

    -- Restraints / cuff animations
    ['cuff_idle_standing'] = {
        dict = 'mp_arresting',
        clip = 'idle'
    },
    ['uncuffing'] = {
        dict = 'mp_arresting',
        clip = 'a_uncuff'
    },
    ['cuff_struggle'] = {
        dict = 'kpj_anim_cuffs',
        clip = 'struggle'
    },
    ['cuff_struggle_free'] = {
        dict = 'kpj_anim_cuffs',
        clip = 'slip_free'
    },
    ['hands_in_front_cuffed'] = {
        dict = 'anim@move_m@prisoner_cuffed',
        clip = 'idle'
    },
    ['hands_behind_cuffed_walk'] = {
        clipset = 'move_m@prisoner_cuffed'
    },
    ['paired_cuffing_scene'] = {
        dict = 'mp_arrest_paired',
        time = 2600
    },
    ['escort_cuffed'] = {
        dict = 'anim@move_m@prisoner_cuffed',
        clip = 'walk'
    },
    ['escort_uncuffed'] = {
        dict = 'misc@beta_walk',
        clip = 'walk'
    },

    -- K9 (Dog sitting, vehicle, and found alerts)
    ['k9_sit'] = {
        dict = 'creatures@rottweiler@amb@world_dog_sitting@base',
        clip = 'base'
    },
    ['k9_vehicle'] = {
        dict = 'creatures@rottweiler@incar@',
        clip = 'sit'
    },
    ['k9_found'] = {
        dict = 'creatures@retriever@amb@world_dog_barking@idle_a',
        clip = 'idle_b',
        duration = 6000
    },

    -- Search / Frisk animations
    ['frisk'] = {
        dict = 'amb@prop_human_seat_chair@male@elbows_on_knees@idle_a',
        clip = 'idle_a'
    },
    ['search'] = {
        dict = 'amb@prop_human_seat_chair@male@elbows_on_knees@idle_a',
        clip = 'idle_a'
    },

    -- Placer (Spike strip / light / scene objects deployment)
    ['deploy_object'] = {
        dict = 'pickup_object',
        clip = 'pickup_low'
    },

    -- Mugshot lineup pose
    ['mugshot_lineup'] = {
        dict = 'mp_character_creation@lineup@male_a',
        clip = 'loop_raised'
    },

    -- Metal Detector scanning wand animation
    ['metal_detector_scan'] = {
        dict = 'anim@heists@fleeca_bank@drilling',
        clip = 'drill_straight_idle'
    },

    -- Megaphone fallback animation
    ['megaphone_fallback'] = {
        dict = 'amb@world_human_paparazzi@male@base',
        clip = 'base'
    },

    -- LIDAR / Radar speed gun aiming pose
    ['lidar_hold'] = {
        dict = 'weapons@pistol@',
        clip = 'grip'
    },

    -- GPS Dart launcher
    ['gps_dart_throw'] = {
        dict = 'mp_safehousevagos@',
        clip = 'package_dropoff'
    },
    ['gps_dart_aim'] = {
        dict = 'weapons@pistol@',
        clip = 'aim'
    }
}
