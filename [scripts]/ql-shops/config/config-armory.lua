-----------------------------------------------------------
-- ARMORY CONFIGURATION
-- Police Armory, EMS Supply, Mechanic Tools
-- Custom locations for job-specific shops
-----------------------------------------------------------

ConfigArmory = {}

ConfigArmory.Shops = {
    -----------------------------------------------------------
    -- POLICE ARMORY
    -----------------------------------------------------------
    ['police_armory_mrpd'] = {
        label = 'LSPD Armory',
        job = 'police',  -- Required job to access
        categories = { 'police_weapons', 'police_equipment' },
        ped = {
            model = 's_m_y_cop_01',
            coords = vector4(452.6, -980.0, 30.68, 90.0)  -- Mission Row PD
        },
        blip = {
            sprite = 110,
            color = 29,
            scale = 0.0,  -- Hidden blip (only for police)
            label = 'LSPD Armory'
        },
    },

    ['police_armory_sandy'] = {
        label = 'Sandy Shores PD Armory',
        job = 'police',  -- Required job to access
        categories = { 'police_weapons', 'police_equipment' },
        ped = {
            model = 's_m_y_cop_01',
            coords = vector4(1842.13, 3691.07, 34.27, 210.0)  -- Sandy Shores PD
        },
        blip = {
            sprite = 110,
            color = 29,
            scale = 0.0,
            label = 'Sandy Shores PD Armory'
        },
    },

    ['police_armory_paleto'] = {
        label = 'Paleto Bay PD Armory',
        job = 'police',  -- Required job to access
        categories = { 'police_weapons', 'police_equipment' },
        ped = {
            model = 's_m_y_cop_01',
            coords = vector4(-448.8, 6013.45, 31.71, 315.0)  -- Paleto Bay PD
        },
        blip = {
            sprite = 110,
            color = 29,
            scale = 0.0,
            label = 'Paleto Bay PD Armory'
        },
    },

    -----------------------------------------------------------
    -- EMS SUPPLY
    -----------------------------------------------------------
    ['ems_supply_pillbox'] = {
        label = 'Pillbox Medical Supply',
        job = 'ambulance',  -- Required job to access
        categories = { 'medical', 'ems_equipment' },
        ped = {
            model = 's_m_m_doctor_01',
            coords = vector4(306.0, -601.4, 43.28, 340.0)  -- Pillbox Hill Medical
        },
        blip = {
            sprite = 403,
            color = 2,
            scale = 0.0,
            label = 'Medical Supply'
        },
    },

    ['ems_supply_sandy'] = {
        label = 'Sandy Shores Medical Supply',
        job = 'ambulance',  -- Required job to access
        categories = { 'medical', 'ems_equipment' },
        ped = {
            model = 's_m_m_doctor_01',
            coords = vector4(1839.0, 3672.0, 34.27, 210.0)  -- Sandy Shores Medical
        },
        blip = {
            sprite = 403,
            color = 2,
            scale = 0.0,
            label = 'Medical Supply'
        },
    },

    -----------------------------------------------------------
    -- MECHANIC TOOLS
    -----------------------------------------------------------
    -- ['mechanic_tools_ls'] = {
    --     label = 'LS Customs Tools',
    --     job = 'mechanic',  -- Required job to access
    --     categories = { 'tools', 'mechanic_parts' },
    --     ped = {
    --         model = 's_m_y_xmech_01',
    --         coords = vector4(-337.0, -136.0, 39.0, 340.0)  -- LS Customs
    --     },
    --     blip = {
    --         sprite = 402,
    --         color = 5,
    --         scale = 0.0,
    --         label = 'Mechanic Tools'
    --     },
    -- },
    -- ['pharmacy_pillbox'] = {
    --     label = 'Pharmacy',
    --     categories = { 'medical' },
    --     ped   = { model = 's_m_m_doctor_01', coords = vec4(305.18, -598.26, 43.29, 63.92) },
    --     blip  = { sprite = 403, color = 2, scale = 0.7, label = 'Pharmacy' },
    -- },
    -- ['pharmacy_sandy'] = {
    --     label = 'Pharmacy',
    --     categories = { 'medical' },
    --     ped   = { model = 's_m_m_doctor_01', coords = vector4(1840.97, 3672.90, 34.28, 200.0) },
    --     blip  = { sprite = 403, color = 2, scale = 0.7, label = 'Pharmacy' },
    -- },
}
