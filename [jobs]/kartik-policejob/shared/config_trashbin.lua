Config = Config or {}

-- Contraband/Trash spots configuration
Config.TrashBins = {
    Prop = 'prop_bin_01a', -- Model of trash bin prop to spawn (set to false or nil to use zones without props)
    AutoDelete = true,     -- Automatically delete items placed in the bin when the stash is closed (real trash bin behavior)
    PublicAccess = true,   -- Allow civilians to use the bins. Set false to make them police-only.
    Bins = {
        {
            coords = vec3(441.5, -973.8, 30.69), -- Coordinates near the Mission Row front entry gate
            heading = 90.0,
            label = "Security Trash Bin",
            slots = 30,
            weight = 100000, -- 100kg capacity
            spawnProp = true,
        }
    }
}
