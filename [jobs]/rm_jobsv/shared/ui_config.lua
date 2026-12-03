while Config == nil do Wait(10) end


Config.bucketRetentionDays = 90 -- Payout buckets older than this (admin chart data) are deleted. 0 = never delete.

Config.webConfig = {
    -- UI theme colours. Any value left nil keeps the built-in default.
    -- Accept hex ("#f5b820") or rgb ("245, 184, 32"). The soft/glow/border tints
    colors = {
        accent = "#f5b820", -- Primary highlight: buttons, active states, XP bar, level text
        accentHover = "#ffc83c", -- Lighter accent used on hover
        accentDeep = "#b88812", -- Darker accent used in gradients
        accent2 = "#ffd166", -- Secondary accent tone in gradients

        background = "#0a0a0d", -- Page background
        panel = "#14141a", -- Card / panel background
        panel2 = "#1c1c24", -- Raised panel background
        panel3 = "#25252e", -- Highest panel background

        text = "#eef0f3", -- Primary text
        textDim = "#a8aab1", -- Secondary text
        muted = "#6b6d75", -- Muted / placeholder text

        line = "rgba(255, 255, 255, 0.05)", -- Default border colour
        lineStrong = "rgba(255, 255, 255, 0.10)", -- Stronger border colour

        success = "#6dd86d", -- Money / positive values
        warning = "#f5b820", -- Warning states
        danger = "#e8483a", -- Errors, destructive actions
    },
    locales = {
        -- TopBar
        ["topbar_brand_main"] = "Los Santos",
        ["topbar_brand_sub"] = "Job Center",

        -- CrewView
        ["crew_roster"] = "Crew Roster",
        ["crew_invites"] = "Invites",
        ["crew_no_invites"] = "No pending invites",
        ["crew_accept"] = "Accept",
        ["crew_decline"] = "Decline",

        -- CrewSlot
        ["crewslot_invite_player"] = "Invite Player",
        ["crewslot_leader"] = "Leader",
        ["crewslot_member"] = "Member",

        -- InvitePlayerModal
        ["invite_modal_title"] = "Invite Player",
        ["invite_modal_select"] = "Select nearby player",
        ["invite_modal_no_nearby"] = "No nearby players",
        ["invite_modal_btn"] = "Invite",
        ["invite_modal_cancel"] = "Cancel",
        ["crew_kick"] = "Kick",
        ["crew_leave"] = "Leave Crew",

        -- JobListView
        ["joblist_sort_label"] = "Sort",
        ["joblist_sort_name"] = "A-Z",
        ["joblist_sort_reqlevel"] = "Level",
        ["joblist_sort_reward"] = "Reward",
        ["joblist_sort_xp"] = "XP",
        ["joblist_sort_duration"] = "Duration",
        ["joblist_search_placeholder"] = "Search jobs...",
        ["joblist_no_match"] = "No jobs match your search",
        ["joblist_lvl_short"] = "LVL",
        ["joblist_stop"] = "Stop Work",
        ["joblist_start"] = "Start Work",
        ["joblist_details"] = "Full Briefing",
        ["joblist_title"] = "Available Work",
        ["joblist_subtitle"] = "Pick a contract, gear up, and clock in. Higher levels unlock heavier jobs.",
        ["joblist_badge_featured"] = "Featured Today",
        ["joblist_badge_beginner"] = "Beginner-friendly",
        ["joblist_promo_eyebrow"] = "Daily",
        ["joblist_promo_title"] = "Missions",
        ["joblist_promo_sub"] = "Earn bonus rewards",
        ["hud_editor_title"] = "HUD Editor",
        ["hud_editor_sub"] = "Drag HUD elements. Press F7 to save & exit.",
        ["hud_editor_reset"] = "Reset",
        ["hud_editor_save"] = "Save & Exit",
        ["daily_back_to_jobs"] = "Back to Jobs",
        ["pizza_baking_oven_title"] = "OVEN",
        ["pizza_baking_oven_empty"] = "Oven is empty",
        ["pizza_baking_ready_status"] = "READY",
        ["pizza_baking_ready_deliver"] = "ready to deliver",
        ["pizza_order_list_title"] = "ORDER LIST",
        ["electrician_terminal_secure_link"] = "secure link established // node",
        ["electrician_terminal_help_hint"] = "type 'help' to list available commands",
        ["electrician_terminal_title"] = "TRAFFIC CONTROLLER",
        ["electrician_terminal_hint_autocomplete"] = "Autocomplete",
        ["electrician_terminal_hint_run"] = "Run",
        ["electrician_minigame_title"] = "ELECTRICIAN",
        ["electrician_fuse_title"] = "FUSE BOX",
        ["electrician_fuse_subtitle"] = "Power every breaker each one flips its neighbours too",
        ["electrician_fuse_hint_flip"] = "Flip switch",
        ["electrician_scope_subtitle"] = "Scroll on each knob to match the green wave",
        ["electrician_scope_hint_adjust"] = "Adjust",
        ["electrician_probe_subtitle"] = "Probe each breaker trip the ones reading abnormal voltage",
        ["electrician_probe_hint_probe"] = "Probe",
        ["electrician_probe_hint_trip"] = "Trip switch",
        ["electrician_cable_subtitle"] = "Drag each cable to its matching color socket",
        ["electrician_cable_hint_connect"] = "Connect cables",
        ["electrician_fuse_panel"] = "FUSE PANEL",
        ["electrician_scope_sync"] = "SYNC",
        ["electrician_scope_knob_height"] = "HEIGHT",
        ["electrician_scope_knob_width"] = "WIDTH",
        ["electrician_probe_panel"] = "PANEL A",
        ["electrician_probe_panel_sub"] = "MAIN DISTRIBUTION",
        ["electrician_probe_multimeter"] = "MULTIMETER",
        ["electrician_probe_voltage"] = "VOLTAGE",
        ["electrician_probe_faults"] = "FAULTS TRIPPED",
        ["electrician_probe_probe"] = "PROBE",
        ["pizza_topping_sauce"] = "Tomato Sauce",
        ["common_hint_close"] = "Close",
        ["common_hint_cancel"] = "Cancel",
        ["prestige_button"] = "PRESTIGE",
        ["prestige_badge_title"] = "Prestige rank",
        ["details_locations"] = "Locations",
        ["joblist_placeholder_eyebrow"] = "Awaiting selection",
        ["topbar_crew"] = "Crew",
        ["topbar_admin"] = "Admin Panel",

        -- JobDetails
        ["details_back"] = "Back",
        ["details_objectives"] = "Objectives",
        ["details_no_objectives"] = "No specific objectives listed",
        ["details_rewards_info"] = "Rewards & Info",
        ["details_reward"] = "Reward",
        ["details_exp"] = "EXP",
        ["details_duration"] = "Duration",
        ["details_players"] = "Players",
        ["details_time_bonus_limit"] = "Complete within",
        ["details_time_bonus_reward"] = "Time bonus reward",
        ["details_featured_bonus"] = "Featured bonus",
        ["taskbar_daily_complete"] = "Task complete",
        ["taskbar_time_bonus"] = "Time Bonus",
        ["details_skill"] = "Your Skill",
        ["details_skill_max"] = "Max level reached",
        ["details_stop_job"] = "Stop Work",
        ["details_start_job"] = "Start Work",
        ["details_item_rewards"] = "Item Rewards",

        -- DailyTaskView
        ["daily_eyebrow"] = "Daily Missions",
        ["daily_today_mission"] = "Today's Mission",
        ["daily_progress"] = "Progress",
        ["daily_completed"] = "Task Completed",
        ["daily_other_tasks"] = "Other Tasks",

        -- JobComplete
        ["complete_badge"] = "Task Complete",
        ["complete_item_rewards"] = "Item Rewards",
        ["complete_continue"] = "Continue",
        ["complete_end"] = "End Job",
        ["complete_bonus"] = "Lv %level% skill bonus: +%pct%% applied at payout",
        ["complete_eyebrow"] = "Shift Complete",
        ["complete_payout"] = "Payout",
        ["complete_time_bonus"] = "Time Bonus",
        ["complete_featured_bonus"] = "Featured",
        ["complete_base_earnings"] = "base",

        -- TaskBar

        -- TowTruckControl
        ["towtruck_control_title"] = "Tow Controller",
        ["towtruck_control_rope"] = "ROPE METERS",
        ["towtruck_control_raise"] = "RAISE",
        ["towtruck_control_lower"] = "LOWER",
        ["towtruck_control_winch"] = "WINCH",
        ["towtruck_control_pull"] = "PULL",
        ["towtruck_control_release"] = "RELEASE",
        ["towtruck_control_ready"] = "READY",
        ["towtruck_control_hooked"] = "HOOKED",
        ["towtruck_control_drag_hint"] = "DRAG TO MOVE",

        -- NuiNotification
        ["notify_info"] = "Information",
        ["notify_success"] = "Success",
        ["notify_warning"] = "Warning",
        ["notify_error"] = "Error",

        -- ActionUI
        ["action_default_label"] = "Working",
        ["action_default_action"] = "Action",
        ["action_cancel"] = "Cancel",

        -- TaxiMeter
        ["taxi_meter_title"] = "Taxi Meter",
        ["taxi_meter_distance"] = "Distance",
        ["taxi_meter_fare"] = "Fare",
        ["taxi_meter_base"] = "Base",
        ["taxi_meter_per_km"] = "/km",
        ["taxi_meter_satisfaction"] = "Satisfaction",
        ["taxi_meter_status_idle"] = "Awaiting fare",
        ["taxi_meter_status_pickup"]= "Waiting for customer",
        ["taxi_meter_status_drive"] = "Driving customer",
        ["taxi_meter_edit_hint"] = "Drag to move — ESC to save",
        ["taxi_meter_pickup_timer"] = "Pickup",

        -- TaxiQuestion
        ["taxi_question_eyebrow"] = "Customer asks",

        -- AdminView
        ["admin_refresh_off"] = "Off",
        ["admin_refresh_auto"] = "Auto",
        ["admin_refresh_manual"] = "Manual",
        ["admin_refresh_hint_manual"] = "manual",
        ["admin_refresh_hint_auto"] = "auto",
        ["admin_subtab_dashboard"] = "Dashboard",
        ["admin_subtab_jobs"] = "Job Config",
        ["admin_subtab_lobbies"] = "Lobbies",
        ["admin_subtab_editor"] = "Job Editor",
        ["admin_editor_jobs"] = "Jobs",
        ["admin_editor_no_fields"] = "No fields defined for this job yet.",
        ["admin_range_today"] = "Today",
        ["admin_range_week"] = "Week",
        ["admin_range_month"] = "Month",
        ["admin_range_all"] = "All",
        ["admin_kpi_paid"] = "Paid in range",
        ["admin_kpi_active_lobbies"] = "Active lobbies",
        ["admin_kpi_active_players"] = "Active players",
        ["admin_money_paid"] = "Money paid out",
        ["admin_refresh_now"] = "Refresh now",
        ["admin_refresh_success"] = "Dashboard refreshed.",
        ["admin_refresh_failed"] = "Refresh failed.",
        ["admin_perjob"] = "Per-job performance",
        ["admin_perjob_sub"] = "Earned, completions, and average duration per job",
        ["admin_th_job"] = "Job",
        ["admin_th_earned"] = "Earned",
        ["admin_th_completions"] = "Completions",
        ["admin_th_avg_duration"] = "Avg duration",
        ["admin_jobs_title"] = "Job configuration",
        ["admin_jobs_sub"] = "Edit required level, payout, or disable a job",
        ["admin_field_req_level"] = "Req Level",
        ["admin_field_reward_min"] = "Reward Min",
        ["admin_field_reward_max"] = "Reward Max",
        ["admin_enabled"] = "Enabled",
        ["admin_disabled"] = "Disabled",
        ["admin_save"] = "Save",
        ["admin_min_max_error"] = "Min reward cannot be greater than max.",
        ["admin_save_success"] = "{name} saved.",
        ["admin_save_failed"] = "Save failed.",
        ["admin_lobbies_title"] = "Active lobbies",
        ["admin_lobbies_running"] = "running",
        ["admin_lobbies_players"] = "players",
        ["admin_lobbies_empty"] = "No active lobbies",
        ["admin_lobby_live"] = "live",
        ["admin_chart_no_data"] = "No data yet",

        -- JobEditor (admin sub-panel + in-game overlay)
        ["je_copy_lua"] = "Copy Lua",
        ["je_copied"] = "Copied",
        ["je_no_data"] = "no data",
        ["je_no_fields"] = "no fields",
        ["je_remove"] = "Remove",
        ["je_use_player_coords"] = "Use current player coords",
        ["je_add_zone"] = "Create zone",
        ["je_add_customer"] = "Create location",
        ["je_add_cleaner"] = "Create cleaning zone",
        ["je_add_dockhandler"] = "Create dock location",
        ["je_add_electrician"] = "Create electrician location",
        ["je_add_field"] = "Create field",
        ["je_add_firefighter"] = "Create fire location",
        ["je_add_gardener"] = "Create gardener location",
        ["je_add_locksmith"] = "Create locksmith location",
        ["je_add_picked_vec3"] = "Pick spots",
        ["je_add_picked_vec4"] = "Pick doors",
        ["je_add_vehicle_spots"] = "Pick vehicle spots",
        ["je_add_dropoffs"] = "Edit dropoffs",
        ["je_add_house_objects"] = "Edit house objects",
        ["je_add_default"] = "Add",
        ["je_model_input_placeholder"] = "prop_model_name",
        ["je_model_input_submit"] = "Spawn",
        ["je_model_input_cancel"] = "Cancel",
        ["je_overlay_exit_hint"] = "Hold ALT to exit",

        -- JobEditor field labels (read-only views)
        ["je_field_vehicle"] = "vehicle",
        ["je_field_ped"] = "ped",
        ["je_field_low"] = "low",
        ["je_field_medium"] = "medium",
        ["je_field_high"] = "high",
        ["je_field_spot"] = "spot",
        ["je_field_door"] = "door",
        ["je_field_npc"] = "npc",
        ["je_field_work_area"] = "work area",
        ["je_field_plants"] = "plants",
        ["je_field_area"] = "area",
        ["je_field_cat_coords"] = "cat coords",
        ["je_field_fire_count"] = "fire count",
        ["je_field_fire_extinguish_hits"] = "fire extinguish hits",
        ["je_field_cat_chance"] = "cat chance",
        ["je_field_corners"] = "corners",
        ["je_field_boxes"] = "boxes",
        ["je_field_connectors"] = "connectors",
        ["je_field_containers"] = "containers",
        ["je_field_trailers"] = "trailers",
        ["je_field_dirts"] = "dirts",
        ["je_field_mops"] = "mops",
        ["je_field_brooms"] = "brooms",
        ["je_field_cloths"] = "cloths",
        ["je_field_heading"] = "heading",
        ["je_count_corners"] = "corners",
        ["je_count_placed"] = "placed",
        ["je_count_spots"] = "spots",
        ["je_count_objects"] = "objects",
        ["je_count_poly"] = "poly",
        ["je_count_dropoffs"] = "dropoffs",
        ["je_corner_label"] = "Corner",
        ["je_front_only"] = "0 (front-only)",
    },
}

