Perms = {
    { key = 'duty',          label = 'Go On/Off Duty',   category = 'General',    icon = 'clock',
      desc = 'Toggle duty status from the tablet or front desk.' },
    { key = 'frontdesk',     label = 'Front Desk',       category = 'General',    icon = 'bell',
      desc = 'Use the front desk: duty, call PD, notify PD.' },
    { key = 'cuff',          label = 'Restrain Suspects', category = 'General',   icon = 'lock',
      desc = 'Cuff, ziptie, escort and transport suspects.' },
    { key = 'frisk',         label = 'Frisk Suspects',    category = 'General',   icon = 'fingerprint',
      desc = 'Quickly frisk suspects for weapons or contraband.' },
    { key = 'search',        label = 'Search Suspects',   category = 'General',   icon = 'magnifying-glass',
      desc = 'Thoroughly search restrained/complying suspects.' },

    { key = 'garage',        label = 'Police Garage',    category = 'Vehicles',   icon = 'car',
      desc = 'Spawn and store department vehicles by rank.' },
    { key = 'impound',       label = 'Impound / Seize',  category = 'Vehicles',   icon = 'wrench',
      desc = 'Seize vehicles and run the public impound lot.' },

    { key = 'armoury',       label = 'Armoury Access',   category = 'Armoury',    icon = 'shield',
      desc = 'Use the armoury. Which items each rank can take is set per item.' },
    { key = 'armoury_loadout', label = 'Manage Rank Loadouts', category = 'Armoury', icon = 'list-check',
      desc = 'Save department-wide loadout presets for any rank (up to your own).' },
    { key = 'supply',        label = 'Order Supplies',    category = 'Armoury',    icon = 'truck',
      desc = 'Order armoury restocks and send the supply truck.' },
    { key = 'stash',         label = 'Stash Access',      category = 'Storage',    icon = 'boxes',
      desc = 'Open department / evidence stashes.' },

    { key = 'fines',         label = 'Issue Fines',      category = 'Management', icon = 'receipt',
      desc = 'Issue fines to citizens from the catalog.' },
    { key = 'licenses',      label = 'Manage Licenses',  category = 'Management', icon = 'id-card',
      desc = 'Grant and revoke citizen licenses (driver, firearms, pilot...).' },
    { key = 'financials',    label = 'Financials',       category = 'Management', icon = 'trending-up',
      desc = 'View ledger, society balance and payouts.' },
    { key = 'pricing',       label = 'Pricing',          category = 'Management', icon = 'dollar',
      desc = 'Edit the fine / pricing catalog.' },
    { key = 'personnel',     label = 'Personnel',        category = 'Management', icon = 'users',
      desc = 'Hire, fire, promote and demote members.' },
    { key = 'access',        label = 'Manage Access',    category = 'Management', icon = 'key',
      desc = 'Edit which permissions each rank has.' },

    { key = 'detection', label = 'Detection Gear',    category = 'Gear', icon = 'radar',
      desc = 'Radar, LIDAR and plate reader.' },
    { key = 'vision',    label = 'Vision Goggles',    category = 'Gear', icon = 'eye',
      desc = 'Night-vision and heat-vision goggles.' },
    { key = 'placer',    label = 'Object Placer',     category = 'Gear', icon = 'cone',
      desc = 'Place cones, barriers and spike strips.' },
    { key = 'helicam',   label = 'Helicopter Camera', category = 'Gear', icon = 'video', hidden = true,
      desc = 'Use the helicopter camera and themes.' },
    { key = 'bodycam',   label = 'Bodycam',           category = 'Gear', icon = 'video',
      desc = 'Wear and live-broadcast a department bodycam.' },
    { key = 'dashcam',   label = 'Dashcam',           category = 'Gear', icon = 'video',
      desc = 'Activate the dashcam while seated in a police vehicle.' },
    { key = 'tracker',   label = 'GPS Tracker',       category = 'Gear', icon = 'map-pin',
      desc = 'Broadcast your live position to on-duty teammates.' },
    { key = 'ankletracker', label = 'Ankle Monitor',  category = 'Gear', icon = 'map-pin',
      desc = 'Attach a GPS ankle monitor to a person and track them live on the map.' },
    { key = 'drone',     label = 'Drone',             category = 'Gear', icon = 'drone',
      desc = 'Deploy the companion drone (FPV, storage, spotlight).' },
    { key = 'k9',        label = 'K9 Unit',           category = 'Gear', icon = 'dog',
      desc = 'Spawn and command the K9.' },

    { key = 'tackle',    label = 'Tackle Suspects',   category = 'Gear', icon = 'zap',
      desc = 'Tackle fleeing suspects.' },
    { key = 'megaphone', label = 'Megaphone / PA',    category = 'Gear', icon = 'megaphone',
      desc = 'Use the megaphone and vehicle PA.' },
    { key = 'shield',    label = 'Ballistic Shield',  category = 'Gear', icon = 'shield-check',
      desc = 'Equip the ballistic shield.' },
    { key = 'compliance',label = 'Compliance Anims',  category = 'Gear', icon = 'user',
      desc = 'Play compliance / surrender animations.' },
    { key = 'traffic',   label = 'Traffic Control',   category = 'Gear', icon = 'traffic-cone',
      desc = 'Deploy flares, scene lights and closure signs.' },
    { key = 'grapple',   label = 'Grapple Gun',       category = 'Gear', icon = 'anchor',
      desc = 'Aim and fire a grapple to a chosen landing point. Heli fast-rope supported.' },
    { key = 'rappel',    label = 'Wall Rappel',       category = 'Gear', icon = 'arrow-down',
      desc = 'Stand on an edge and rappel down the wall to the ground below.' },
    { key = 'fastrope',  label = 'Helicopter Fast-Rope', category = 'Gear', icon = 'arrow-down-to-line',
      desc = 'Throw ropes from the back of a hovering helicopter and fast-rope to the ground.' },
    { key = 'veh_grapple', label = 'Vehicle Grappler', category = 'Gear', icon = 'link',
      desc = 'Fire a tethered hook from the police vehicle to drag a fleeing car to a stop.' },
    { key = 'veh_builder', label = 'Vehicle Builder', category = 'Vehicles', icon = 'wrench',
      desc = 'Fit extras, liveries, paint and parts to department cars and save builds for the garage.' },

    -- explicit = true: never granted implicitly by '*' or boss grades; must be ticked per grade.
    { key = 'admin_builder', label = 'World Builder',    category = 'Admin',      icon = 'hammer', explicit = true,
      desc = 'Place and edit zones and standing peds in-game.' },

    { key = 'academy',   label = 'Academy Instructor', category = 'Management', icon = 'graduation-cap',
      desc = 'Run cadet training: shooting range, driving course and classroom certifications.' },
    { key = 'academy_admin', label = 'Academy Administrator', category = 'Management', icon = 'graduation-cap',
      desc = 'Create, edit, and delete Academy courses/tracks.' },
    { key = 'shift_logs',    label = 'Review Shift Logs', category = 'Management', icon = 'clipboard-list',
      desc = 'Review all officer shift logs, total duty hours, and notes.' },
    { key = 'complaints_view', label = 'Civilian Complaints', category = 'Management', icon = 'file-text',
      desc = 'View and review civilian complaints submitted against officers.' },
    { key = 'complaints_ia',   label = 'Internal Affairs (IA)', category = 'Management', icon = 'shield-alert',
      desc = 'Access internal officer-on-officer misconduct complaints.' },
    { key = 'lockers_manage', label = 'Manage Uniforms', category = 'Management', icon = 'shirt',
      desc = 'Save and delete uniforms in the locker room.' },
    { key = 'incidents_review', label = 'Review Incidents', category = 'Management', icon = 'file-search',
      desc = 'See all incident reports and the use of force log.' },
    { key = 'patrol_calls',  label = 'Patrol Calls',      category = 'General',    icon = 'siren',
      desc = 'Receive NPC side-job calls (shoplifting, shots fired, stolen vehicles) during quiet periods.' },
    { key = 'designer',      label = 'Designer',          category = 'General',    icon = 'palette',
      desc = 'Use the Designer app to create documents and carry or issue badges.' },
}

PermKeys = {}
ImplicitPermKeys = {} -- perms granted by '*' / boss grades (excludes explicit-only perms)
for _, p in ipairs(Perms) do
    PermKeys[p.key] = true
    if not p.explicit then ImplicitPermKeys[p.key] = true end
end

function ExpandPerms(stored)
    local out = {}
    if not stored then return out end
    for _, key in ipairs(stored) do
        if key == '*' then
            for k in pairs(ImplicitPermKeys) do out[k] = true end
        elseif PermKeys[key] then
            out[key] = true
        end
    end
    return out
end
