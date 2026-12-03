--       _                           _   _             _                   _             _                
--   ___| | ___  __ _ _ __   ___  __| | | |__  _   _  | |__  _ __ __ _  __| |_   _   ___| |_ ___ _ __     
--  / __| |/ _ \/ _` | '_ \ / _ \/ _` | | '_ \| | | | | '_ \| '__/ _` |/ _` | | | | / __| __/ _ \ '_ \    
-- | (__| |  __/ (_| | | | |  __/ (_| | | |_) | |_| | | |_) | | | (_| | (_| | |_| | \__ \ ||  __/ | | |   
--  \___|_|\___|\__,_|_| |_|\___|\__,_| |_.__/ \__, | |_.__/|_|  \__,_|\__,_|\__, | |___/\__\___|_| |_|   
--  / _(_)_  _____  __| | | |__  _   _  | |__  |___/ ___(_)_ __ ___   | |__  |___/_ __ _ __ ___ _ __ __ _ 
-- | |_| \ \/ / _ \/ _` | | '_ \| | | | | '_ \ / _` |_  / | '_ ` _ \  | '_ \ / _ \ '__| '__/ _ \ '__/ _` |
-- |  _| |>  <  __/ (_| | | |_) | |_| | | | | | (_| |/ /| | | | | | | | | | |  __/ |  | | |  __/ | | (_| |
-- |_| |_/_/\_\___|\__,_| |_.__/ \__, | |_| |_|\__,_/___|_|_| |_| |_| |_| |_|\___|_|  |_|  \___|_|  \__,_|
--                               |___/
--   

-- Initialisation de la variable globale si elle n'est pas déjà définie ailleurs
Config = Config or {}

-- Redirection des noms d'exercices
Config.MachineRenamed = {
    pushups = "mat",
    situps = "mat",
    yoga = "mat",
    squats = "mat",
    jumpingjack = "mat"
}

-- Configuration des machines et des exercices
Config.Machines = {
    mat = {
        label = "Exercise mat",
        model = "prop_yoga_mat_02",
        alsomodels = { "", "" },
        offers = { "pushups", "situps", "yoga", "squats", "jumpingjack" },
        anims = {
            pedDict = "",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = nil },
            idle = { ped = "", prop = "", flag = 1, attach = nil }
        }
    },
    
    legpress = {
        model = "rtx_leg_press_machine_back",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "leg_press_machine_back_enter", prop = "rtx_leg_press_machine_back_enter", flag = 0, attach = { pos = vector3(-0.87, -1.18, 1.0), rot = vector3(0.0, 0.0, -90.0) } },
            idle = { ped = "leg_press_machine_back_idle", prop = "rtx_leg_press_machine_back_idle", flag = 1, attach = { pos = vector3(-0.87, -1.18, 1.0), rot = vector3(0.0, 0.0, -90.0) } },
            base = { ped = "leg_press_machine_back_base", prop = "rtx_leg_press_machine_back_base", flag = 1, attach = { pos = vector3(-0.87, -1.18, 1.0), rot = vector3(0.0, 0.0, -90.0) } }
        }
    },

    pulldown = {
        model = "rtx_pulldown_machine",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "pulldown_machine_enter", prop = "rtx_pulldown_machine_enter", flag = 0, attach = { pos = vector3(0.0, -0.71, 1.01), rot = vector3(0.0, 0.0, 0.0) } },
            idle = { ped = "pulldown_machine_idle", prop = "rtx_pulldown_machine_idle", flag = 1, attach = { pos = vector3(0.0, -0.71, 1.01), rot = vector3(0.0, 0.0, 0.0) } },
            base = { ped = "pulldown_machine_base", prop = "rtx_pulldown_machine_base", flag = 1, attach = { pos = vector3(0.0, -0.71, 1.01), rot = vector3(0.0, 0.0, 0.0) } }
        }
    },

    cable = {
        front = { pos = vector3(0.0, 0.0, 0.0), heading = 180.0, clearance = 0.55 },
        model = "rtx_cable_machine",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "cabble_machine_enter", prop = "rtx_cable_machine_enter", flag = 0, attach = { pos = vector3(0.0, 0.0, 0.99), rot = vector3(0.0, 0.0, 180.0) } },
            idle = { ped = "cabble_machine_idle", prop = "rtx_cable_machine_idle", flag = 1, attach = { pos = vector3(0.0, 0.0, 0.99), rot = vector3(0.0, 0.0, 180.0) } },
            base = { ped = "cabble_machine_base", prop = "rtx_cable_machine_base", flag = 1, attach = { pos = vector3(0.0, 0.0, 0.99), rot = vector3(0.0, 0.0, 180.0) } }
        }
    },

    bike = {
        model = "rtx_exercise_bike",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "exercise_bike_enter", prop = "rtx_exercise_bike_enter", flag = 0, attach = { pos = vector3(-0.62, 0.2, 1.0), rot = vector3(0.0, 0.0, -90.0) } },
            idle = { ped = "exercise_bike_idle", prop = "rtx_exercise_bike_idle", flag = 1, attach = { pos = vector3(-0.62, 0.2, 1.0), rot = vector3(0.0, 0.0, -90.0) } },
            base = { ped = "exercise_bike_base", prop = "rtx_exercise_bike_base", flag = 1, attach = { pos = vector3(-0.62, 0.2, 1.0), rot = vector3(0.0, 0.0, -90.0) } }
        }
    },

    deadlift = {
        model = "rtx_dead_lift",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "dead_lift_enter", prop = "rtx_dead_lift_enter", flag = 0, attach = { pos = vector3(0.0, -0.52, 1.03), rot = vector3(0.0, 0.0, 0.0) } },
            idle = { ped = "dead_lift_idle", prop = "rtx_dead_lift_idle", flag = 1, attach = { pos = vector3(0.0, -0.52, 1.03), rot = vector3(0.0, 0.0, 0.0) } },
            base = { ped = "dead_lift_base", prop = "rtx_dead_lift_base", flag = 1, attach = { pos = vector3(0.0, -0.52, 1.03), rot = vector3(0.0, 0.0, 0.0) } }
        }
    },

    leg = {
        model = "rtx_leg_extension",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "leg_extension_enter", prop = "rtx_leg_extension_enter", flag = 0, attach = { pos = vector3(0.26, -1.08, 1.0), rot = vector3(0.0, 0.0, 0.0) } },
            idle = { ped = "leg_extension_idle", prop = "rtx_leg_extension_idle", flag = 1, attach = { pos = vector3(0.26, -1.08, 1.0), rot = vector3(0.0, 0.0, 0.0) } },
            base = { ped = "leg_extension_base", prop = "rtx_leg_extension_base", flag = 1, attach = { pos = vector3(0.26, -1.08, 1.0), rot = vector3(0.0, 0.0, 0.0) } }
        }
    },

    chestpress = {
        model = "rtx_chest_press",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "chest_press_enter", prop = "rtx_chest_press_enter", flag = 0, attach = { pos = vector3(0.0, -1.85, 1.0), rot = vector3(0.0, 0.0, 0.0) } },
            idle = { ped = "chest_press_idle", prop = "rtx_chest_press_idle", flag = 1, attach = { pos = vector3(0.0, -1.85, 1.0), rot = vector3(0.0, 0.0, 0.0) } },
            base = { ped = "chest_press_base", prop = "rtx_chest_press_base", flag = 1, attach = { pos = vector3(0.0, -1.85, 1.0), rot = vector3(0.0, 0.0, 0.0) } }
        }
    },

    rowing = {
        model = "rtx_rowing_machine",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "rowing_machine_enter", prop = "rtx_rowing_machine_enter", flag = 0, attach = { pos = vector3(-0.56, -0.11, 0.935), rot = vector3(0.0, 0.0, -90.0) } },
            idle = { ped = "rowing_machine_idle", prop = "rtx_rowing_machine_idle", flag = 1, attach = { pos = vector3(-0.56, -0.11, 0.935), rot = vector3(0.0, 0.0, -90.0) } },
            base = { ped = "rowing_machine_base", prop = "rtx_rowing_machine_base", flag = 1, attach = { pos = vector3(-0.56, -0.11, 0.935), rot = vector3(0.0, 0.0, -90.0) } }
        }
    },

    cardiostairs = {
        model = "rtx_cardio_stairs",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx_djn_stairs",
            enter = { ped = "cardio_stairs_enter", prop = "", flag = 0, attach = { pos = vector3(-0.000006, -0.987998, 0.975596), rot = vector3(0.0, 0.0, 0.0) } },
            idle = { ped = "cardio_stairs_idle", prop = "", flag = 1, attach = { pos = vector3(-0.000006, -0.987998, 0.975596), rot = vector3(0.0, 0.0, 0.0) } },
            base = { ped = "cardio_stairs_base", prop = "rtx_cardio_stairs", flag = 1, attach = { pos = vector3(-0.000006, -0.987998, 0.975596), rot = vector3(0.0, 0.0, 0.0) } }
        }
    },

    punchingbag = {
        front = { pos = vector3(0.0, -0.76, 0.0), heading = 0.0, clearance = 0.55 },
        model = "rtx_punching_bag",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.0, 0.76, 1.0), rot = vector3(0.0, 0.0, 180.0) } },
            idle = { ped = "training_mix_idle", prop = "rtx_punching_bag_idle", flag = 1, attach = { pos = vector3(0.0, 0.76, 1.0), rot = vector3(0.0, 0.0, 180.0) } },
            base = { ped = "training_mix_attack", prop = "rtx_punching_bag_mix_defence", flag = 1, attach = { pos = vector3(0.0, 0.76, 1.0), rot = vector3(0.0, 0.0, 180.0) } }
        },
        styles = {
            punches = {
                idle = { ped = "training_boxing_idle", prop = "rtx_punching_bag_idle" },
                base = { ped = "training_boxing_attack", prop = "rtx_punching_bag_boxing_defence" }
            },
            kicks = {
                idle = { ped = "training_kicks_idle", prop = "rtx_punching_bag_idle" },
                base = { ped = "training_kicks_attack", prop = "rtx_punching_bag_kicks_defence" }
            },
            combo = {
                idle = { ped = "training_mix_idle", prop = "rtx_punching_bag_idle" },
                base = { ped = "training_mix_attack", prop = "rtx_punching_bag_mix_defence" }
            }
        }
    },

    thread = {
        model = "rtx_treadmill",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx_treadmill_dict",
            enter = { ped = "treadmill_enter", prop = "", flag = 0, attach = { pos = vector3(0.0, -1.44, 1.0), rot = vector3(0.0, 0.0, 0.0) } },
            idle = { ped = "treadmill_idle", prop = "", flag = 1, attach = { pos = vector3(0.0, -1.44, 1.0), rot = vector3(0.0, 0.0, 0.0) } },
            base = { ped = "treadmill_base", prop = "rtx_treadmill", flag = 1, attach = { pos = vector3(0.0, -1.44, 1.0), rot = vector3(0.0, 0.0, 0.0) } }
        }
    },

    bob = {
        model = "rtx_bob",
        anims = {
            pedDict = "rtx@gym@ped",
            propDict = "rtx@gym@prop",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.0, 0.77, 1.0), rot = vector3(0.0, 0.0, 180.0) } },
            idle = { ped = "training_kicks_idle", prop = "rtx_bob_idle", flag = 1, attach = { pos = vector3(0.0, 0.77, 1.0), rot = vector3(0.0, 0.0, 180.0) } },
            base = { ped = "training_kicks_attack", prop = "rtx_bob_kicks_defence", flag = 1, attach = { pos = vector3(0.0, 0.77, 1.0), rot = vector3(0.0, 0.0, 180.0) } }
        },
        styles = {
            punches = {
                idle = { ped = "training_boxing_idle", prop = "rtx_bob_idle" },
                base = { ped = "training_boxing_attack", prop = "rtx_bob_boxing_defence" }
            },
            kicks = {
                idle = { ped = "training_kicks_idle", prop = "rtx_bob_idle" },
                base = { ped = "training_kicks_attack", prop = "rtx_bob_kicks_defence" }
            },
            combo = {
                idle = { ped = "training_mix_idle", prop = "rtx_bob_idle" },
                base = { ped = "training_mix_attack", prop = "rtx_bob_mix_defence" }
            }
        }
    },

    bench = {
        model = "rtx_djn_benchpress",
        carry = {
            hands = { { bone = 28422, pos = vector3(0.0, 0.0, 0.0), rot = vector3(0.0, 0.0, 0.0) } },
            resting = { model = "prop_barbell_60kg", offsets = { coords = vector3(0.0, 0.595, 1.113), rotation = vector3(0.0, 0.0, 0.0) } },
            tiers = {
                { kg = 10.0, model = "prop_barbell_10kg" }, { kg = 20.0, model = "prop_barbell_20kg" },
                { kg = 30.0, model = "prop_barbell_30kg" }, { kg = 40.0, model = "prop_barbell_40kg" },
                { kg = 50.0, model = "prop_barbell_50kg" }, { kg = 60.0, model = "prop_barbell_60kg" },
                { kg = 80.0, model = "prop_barbell_80kg" }, { kg = 100.0, model = "prop_barbell_100kg" }
            }
        },
        anims = {
            pedDict = "amb@prop_human_seat_muscle_bench_press@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.005, -0.235, 0.58), rot = vector3(0.0, 0.0, 180.25) } },
            idle = { ped = "base", prop = "", flag = 1, dict = "amb@prop_human_seat_muscle_bench_press@base", attach = { pos = vector3(0.005, -0.235, 0.58), rot = vector3(0.0, 0.0, 180.25) } },
            base = { ped = "idle_a", prop = "", flag = 1, stopat = 0.2, dict = "amb@prop_human_seat_muscle_bench_press@idle_a", attach = { pos = vector3(0.005, -0.235, 0.58), rot = vector3(0.0, 0.0, 180.25) } }
        }
    },

    barbell = {
        model = "rtx_djn_barbell_stand",
        carry = {
            hands = {
                { bone = 60309, pos = vector3(0.041, 0.032, 0.0), rot = vector3(64.95, -52.299, -40.5) },
                { bone = 28422, pos = vector3(-0.261, -0.007, -0.047), rot = vector3(-12.9, 134.75, -13.35) }
            },
            tiers = {
                { kg = 1.5, model = "rtx_djn_barbell_onehand_1_5kg" }, { kg = 2.0, model = "rtx_djn_barbell_onehand_2kg" },
                { kg = 5.0, model = "rtx_djn_barbell_onehand_5kg" }, { kg = 8.0, model = "rtx_djn_barbell_onehand_8kg" },
                { kg = 10.0, model = "rtx_djn_barbell_onehand_10kg" }, { kg = 15.0, model = "rtx_djn_barbell_onehand_15kg" },
                { kg = 20.0, model = "rtx_djn_barbell_onehand_20kg" }
            }
        },
        anims = {
            pedDict = "amb@world_human_muscle_free_weights@male@barbell@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.0, 1.28, 1.02), rot = vector3(0.0, 0.0, 181.25) } },
            idle = { ped = "idle_a", prop = "", flag = 1, dict = "amb@world_human_muscle_free_weights@male@barbell@idle_a", attach = { pos = vector3(0.0, 1.28, 1.02), rot = vector3(0.0, 0.0, 181.25) } },
            base = { ped = "base", prop = "", flag = 1, stopat = 0.4, dict = "amb@world_human_muscle_free_weights@male@barbell@base", attach = { pos = vector3(0.0, 1.28, 1.02), rot = vector3(0.0, 0.0, 181.25) } }
        }
    },

    curlbarbell = {
        model = "rtx_djn_curl_bar_stand",
        carry = {
            hands = { { bone = 28422, pos = vector3(0.0, 0.0, 0.0), rot = vector3(0.0, 0.0, 0.0) } },
            tiers = {
                { kg = 15.0, model = "prop_curl_bar_01" },
                { kg = 45.0, model = "rtx_djn_prop_curl_bar_02" },
                { kg = 80.0, model = "rtx_djn_prop_curl_bar_03" }
            }
        },
        anims = {
            pedDict = "amb@world_human_muscle_free_weights@male@barbell@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.0, 1.28, 1.02), rot = vector3(0.0, 0.0, 181.25) } },
            idle = { ped = "idle_a", prop = "", flag = 1, dict = "amb@world_human_muscle_free_weights@male@barbell@idle_a", attach = { pos = vector3(0.0, 1.28, 1.02), rot = vector3(0.0, 0.0, 181.25) } },
            base = { ped = "base", prop = "", flag = 1, stopat = 0.4, dict = "amb@world_human_muscle_free_weights@male@barbell@base", attach = { pos = vector3(0.0, 1.28, 1.02), rot = vector3(0.0, 0.0, 181.25) } }
        }
    },

    chinups = {
        front = { pos = vector3(0.0, -0.155, 0.0), heading = 0.0, clearance = 0.55 },
        model = "rtx_djn_chinup01",
        anims = {
            pedDict = "amb@prop_human_muscle_chin_ups@male@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.0, -0.155, 0.975), rot = vector3(0.0, 0.0, 0.0) } },
            idle = { ped = "idle_a", prop = "", flag = 1, dict = "amb@prop_human_muscle_chin_ups@male@idle_a", attach = { pos = vector3(0.0, -0.155, 0.975), rot = vector3(0.0, 0.0, 0.0) } },
            base = { ped = "base", prop = "", flag = 1, stopat = 0.22, dict = "amb@prop_human_muscle_chin_ups@male@base", attach = { pos = vector3(0.0, -0.155, 0.975), rot = vector3(0.0, 0.0, 0.0) } }
        }
    },

    jumprope = {
        model = "rtx_jump_rope_prop",
        stand = { offset = vector3(0.0, 0.0, -0.15) },
        anims = {
            pedDict = "rtx@dop_gym",
            propDict = "rtx@jump_rope_prop",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.0, 0.0, 1.15), rot = vector3(0.0, 0.0, 180.0) } },
            idle = { ped = "jump_rope_ped_idle", prop = "rtx_jump_rope_prop_idle", flag = 1, attach = { pos = vector3(0.0, 0.0, 1.15), rot = vector3(0.0, 0.0, 180.0) } },
            base = { ped = "jump_rope_ped_base", prop = "rtx_jump_rope_prop_base", flag = 1, attach = { pos = vector3(0.0, 0.0, 1.15), rot = vector3(0.0, 0.0, 180.0) } }
        },
        styles = {
            normal = {
                idle = { ped = "jump_rope_ped_idle", prop = "rtx_jump_rope_prop_idle" },
                base = { ped = "jump_rope_ped_base", prop = "rtx_jump_rope_prop_base" }
            },
            dance = {
                idle = { ped = "jump_rope_ped_idle", prop = "rtx_jump_rope_prop_idle" },
                base = { ped = "jump_rope_ped_dance", prop = "rtx_jump_rope_prop_dance" }
            }
        }
    },

    jumpingjack = {
        anywhere = true,
        model = "",
        front = { pos = vector3(0.0, 0.0, 0.0), heading = 0.0, clearance = 0.55 },
        anims = {
            pedDict = "rtx@dop_gym",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = nil },
            idle = { ped = "jumping_jack_idle", prop = "", flag = 1, attach = nil },
            base = { ped = "jumping_jack_base", prop = "", flag = 1, attach = nil }
        }
    },

    squats = {
        anywhere = true,
        model = "",
        front = { pos = vector3(0.0, 0.0, 0.0), heading = 0.0, clearance = 0.55 },
        anims = {
            pedDict = "rtx@dop_gym",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = nil },
            idle = { ped = "normal_squats_idle", prop = "", flag = 1, attach = nil },
            base = { ped = "normal_squats_base", prop = "", flag = 1, attach = nil }
        }
    },

    pushups = {
        anywhere = true,
        model = "",
        anims = {
            pedDict = "amb@world_human_push_ups@male@idle_a",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.0, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } },
            idle = { ped = "idle_a", prop = "", flag = 1, dict = "amb@world_human_push_ups@male@idle_a", attach = { pos = vector3(0.0, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } },
            base = { ped = "idle_d", prop = "", flag = 1, stopat = 0.18, dict = "amb@world_human_push_ups@male@idle_a", attach = { pos = vector3(0.0, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } }
        }
    },

    situps = {
        anywhere = true,
        model = "",
        anims = {
            pedDict = "amb@world_human_sit_ups@male@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(0.35, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } },
            idle = { ped = "idle_b", prop = "", flag = 1, dict = "amb@world_human_sit_ups@male@idle_a", attach = { pos = vector3(0.35, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } },
            base = { ped = "base", prop = "", flag = 1, stopat = 0.22, dict = "amb@world_human_sit_ups@male@base", attach = { pos = vector3(0.35, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } }
        }
    },

    yoga = {
        anywhere = true,
        model = "",
        anims = {
            pedDict = "missfam5_yoga",
            propDict = "",
            sequence = {
                { move = "start_to_c1", pose = "c1_pose", back = "c1_fail_to_start" },
                { move = "c1_to_c2", pose = "c2_pose", back = "c2_fail_to_start" },
                { move = "c2_to_c3", pose = "c3_pose", back = "c3_fail_to_start" },
                { move = "c3_to_c4", pose = "c4_pose", back = "c4_fail_to_start" },
                { move = "c4_to_c5", pose = "c5_pose", back = "c5_fail_to_start" },
                { move = "c5_to_c6", pose = "c6_pose", back = "c6_fail_to_start" },
                { move = "c6_to_c7", pose = "c7_pose", back = "c7_to_start" },
                { move = "c7_to_c8", pose = "c8_pose", back = "c8_to_start" },
                { move = "c8_to_start", pose = "start_pose", back = "" }
            },
            sequencestart = "start_pose",
            sequencestopat = 0.98,
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(-0.3, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } },
            idle = { ped = "start_pose", prop = "", flag = 1, attach = { pos = vector3(-0.3, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } },
            base = { ped = "start_to_c1", prop = "", flag = 0, attach = { pos = vector3(-0.3, 0.0, 1.03), rot = vector3(0.0, 0.0, 90.0) } }
        }
    },

    barbellfree = {
        model = "",
        freestyle = true,
        front = { pos = vector3(0.0, 0.0, 0.0), heading = 0.0, clearance = 0.55 },
        carry = {
            hands = {
                { bone = 60309, pos = vector3(0.041, 0.032, 0.0), rot = vector3(64.95, -52.299, -40.5) },
                { bone = 28422, pos = vector3(-0.261, -0.007, -0.047), rot = vector3(-12.9, 134.75, -13.35) }
            },
            tiers = {
                { kg = 1.5, model = "rtx_djn_barbell_onehand_1_5kg" }, { kg = 2.0, model = "rtx_djn_barbell_onehand_2kg" },
                { kg = 5.0, model = "rtx_djn_barbell_onehand_5kg" }, { kg = 8.0, model = "rtx_djn_barbell_onehand_8kg" },
                { kg = 10.0, model = "rtx_djn_barbell_onehand_10kg" }, { kg = 15.0, model = "rtx_djn_barbell_onehand_15kg" },
                { kg = 20.0, model = "rtx_djn_barbell_onehand_20kg" }
            }
        },
        anims = {
            pedDict = "amb@world_human_muscle_free_weights@male@barbell@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = nil },
            idle = { ped = "idle_a", prop = "", flag = 1, dict = "amb@world_human_muscle_free_weights@male@barbell@idle_a", attach = nil },
            base = { ped = "base", prop = "", flag = 1, stopat = 0.4, dict = "amb@world_human_muscle_free_weights@male@barbell@base", attach = nil }
        }
    },

    curlbarbellfree = {
        model = "",
        freestyle = true,
        front = { pos = vector3(0.0, 0.0, 0.0), heading = 0.0, clearance = 0.55 },
        carry = {
            hands = { { bone = 28422, pos = vector3(0.0, 0.0, 0.0), rot = vector3(0.0, 0.0, 0.0) } },
            tiers = {
                { kg = 15.0, model = "prop_curl_bar_01" },
                { kg = 45.0, model = "rtx_djn_prop_curl_bar_02" },
                { kg = 80.0, model = "rtx_djn_prop_curl_bar_03" }
            }
        },
        anims = {
            pedDict = "amb@world_human_muscle_free_weights@male@barbell@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = nil },
            idle = { ped = "idle_a", prop = "", flag = 1, dict = "amb@world_human_muscle_free_weights@male@barbell@idle_a", attach = nil },
            base = { ped = "base", prop = "", flag = 1, stopat = 0.4, dict = "amb@world_human_muscle_free_weights@male@barbell@base", attach = nil }
        }
    },

    chinupsmachine = {
        model = "rtx_djn_chinup02",
        anims = {
            pedDict = "amb@prop_human_muscle_chin_ups@male@base",
            propDict = "",
            enter = { ped = "", prop = "", flag = 0, attach = { pos = vector3(-0.05, 0.9, 0.98), rot = vector3(0.0, 0.0, 185.75) } },
            idle = { ped = "idle_a", prop = "", flag = 1, dict = "amb@prop_human_muscle_chin_ups@male@idle_a", attach = { pos = vector3(-0.05, 0.9, 0.98), rot = vector3(0.0, 0.0, 185.75) } },
            base = { ped = "base", prop = "", flag = 1, stopat = 0.22, dict = "amb@prop_human_muscle_chin_ups@male@base", attach = { pos = vector3(-0.05, 0.9, 0.98), rot = vector3(0.0, 0.0, 185.75) } }
        }
    }
}