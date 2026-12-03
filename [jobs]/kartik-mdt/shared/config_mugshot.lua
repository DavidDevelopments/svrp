Config = Config or {}

Config.Mugshot = {
    -- Maximum distance (in meters) allowed between the officer and the suspect to trigger a mugshot
    maxDistance = 20.0,

    -- true: pick the suspect from a list of nearby players (closest first). false: type the player ID
    selectNearby = true,

    -- Mugshot Lineup Locations
    Locations = {
        {
            -- 1. Setup the physical standing spot of the suspect:
            MugShotCoords = vec3(475.1168, -1003.7251, 25.2733),
            MugShotHeading = 0.0, -- Heading direction the suspect faces

            -- 2. Setup the target interaction box (e.g. on the lineup camera or wall):
            TargetCoords = vec3(477.7651, -1001.4969, 26.2733),
            size = vec3(1.0, 1.0, 1.0),
            rotation = 0.0,

            -- OPTIONAL: Camera Positioning (Automatic Auto-Framing if omitted!)
            -- If you leave 'CameraPos' nil/empty, the script mathematically aligns a perfect
            -- headshot/shoulders camera 3.0 meters directly in front of the suspect's face!
            CameraDistance = 2.0,     -- (Optional) Camera distance in front of suspect
            -- CameraHeightOffset = 0.55, -- (Optional) Camera height offset from ground
            
            -- CameraPos = {
            --     pos = vec3(473.4552, -1004.2139, 26.8157),
            --     rotation = vec3(0.0, 0.0, 90.0),
            -- },

            -- Authorized job(s) to use this lineup zone. Supports:
            -- 1. Single string: group = 'police'
            -- 2. Array table:  group = { 'police', 'sheriff' }
            -- 3. Dict table:   group = { ['police'] = 0, ['sheriff'] = 0 }
            group = 'police' 
        }
    }
}
