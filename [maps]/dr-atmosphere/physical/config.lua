-- Physical cabin movement is off. Floor changes are a normal teleport from the wall panel.
AtmosphereElevators = {
    Enabled = false,
    Inspector = false, -- ACE: atmosphere.elevator.inspect
    UseDistance = 2.4,
    ServerUseDistance = 3.5,
    RenderDistance = 220.0,
    Elevators = {},
}

-- Actual interaction/teleport positions extracted from the original script.
-- NOT verified cabin pivots or shaft stops. In particular, lobby/roof XY differ.
AtmosphereElevatorLegacyLocations = {
    a = {
        { label = 'Lobby', x = 61.85, y = -346.59, z = 42.96, heading = 248.87 },
        { label = 'Floor 1', x = 49.7, y = -353.72, z = 48.7, heading = 248.87 },
        { label = 'Floor 2', x = 49.7, y = -353.72, z = 53.18, heading = 248.87 },
        { label = 'Floor 3', x = 49.7, y = -353.72, z = 57.4, heading = 248.87 },
        { label = 'Floor 4', x = 49.7, y = -353.72, z = 61.63, heading = 248.87 },
        { label = 'Floor 5', x = 49.7, y = -353.72, z = 65.86, heading = 248.87 },
        { label = 'Floor 6', x = 49.7, y = -353.72, z = 70.08, heading = 248.87 },
        { label = 'Floor 7', x = 49.7, y = -353.72, z = 74.31, heading = 248.87 },
        { label = 'Floor 8', x = 49.7, y = -353.72, z = 78.54, heading = 248.87 },
        { label = 'Floor 9', x = 49.7, y = -353.72, z = 82.76, heading = 248.87 },
        { label = 'Floor 10', x = 49.7, y = -353.72, z = 86.98, heading = 248.87 },
        { label = 'Floor 11', x = 50.48, y = -351.99, z = 91.51, heading = 248.87 },
        { label = 'Floor 12', x = 49.7, y = -353.72, z = 95.54, heading = 248.87 },
        { label = 'Floor 13', x = 49.7, y = -353.72, z = 100.17, heading = 248.87 },
        { label = 'Floor 14', x = 49.7, y = -353.72, z = 104.39, heading = 248.87 },
        { label = 'Floor 15', x = 49.7, y = -353.72, z = 108.62, heading = 248.87 },
        { label = 'Floor 16', x = 49.7, y = -353.72, z = 112.84, heading = 248.87 },
        { label = 'Floor 17', x = 49.7, y = -353.72, z = 117.07, heading = 248.87 },
        { label = 'Floor 18', x = 49.7, y = -353.72, z = 121.3, heading = 248.87 },
        { label = 'Floor 19', x = 49.7, y = -353.72, z = 125.52, heading = 248.87 },
        { label = 'Floor 20', x = 49.7, y = -353.72, z = 129.75, heading = 248.87 },
        { label = 'Roof', x = 51.0, y = -353.4, z = 135.5, heading = 248.87 },
    },
    b = {
        { label = 'Lobby', x = 110.87, y = -385.84, z = 42.96, heading = 69.44 },
        { label = 'Floor 1', x = 122.38, y = -380.677, z = 48.75, heading = 69.44 },
        { label = 'Floor 2', x = 122.38, y = -380.672, z = 53.23, heading = 69.44 },
        { label = 'Floor 3', x = 122.38, y = -380.673, z = 57.45, heading = 69.44 },
        { label = 'Floor 4', x = 122.38, y = -380.672, z = 61.68, heading = 69.44 },
        { label = 'Floor 5', x = 122.38, y = -380.67, z = 65.91, heading = 69.44 },
        { label = 'Floor 6', x = 122.38, y = -380.671, z = 70.13, heading = 69.44 },
        { label = 'Floor 7', x = 122.38, y = -380.677, z = 74.36, heading = 69.44 },
        { label = 'Floor 8', x = 122.38, y = -380.677, z = 78.58, heading = 69.44 },
        { label = 'Floor 9', x = 122.38, y = -380.67, z = 82.81, heading = 69.44 },
        { label = 'Floor 10', x = 122.38, y = -380.674, z = 87.04, heading = 69.44 },
        { label = 'Floor 11', x = 122.38, y = -380.67, z = 91.47, heading = 69.44 },
        { label = 'Floor 12', x = 122.38, y = -380.677, z = 95.99, heading = 69.44 },
        { label = 'Floor 13', x = 122.38, y = -380.67, z = 100.22, heading = 69.44 },
        { label = 'Floor 14', x = 122.38, y = -380.67, z = 104.44, heading = 69.44 },
        { label = 'Floor 15', x = 122.38, y = -380.67, z = 108.67, heading = 69.44 },
        { label = 'Floor 16', x = 122.38, y = -380.67, z = 112.9, heading = 69.44 },
        { label = 'Floor 17', x = 122.38, y = -380.67, z = 117.12, heading = 69.44 },
        { label = 'Floor 18', x = 122.38, y = -380.67, z = 121.35, heading = 69.44 },
        { label = 'Floor 19', x = 122.38, y = -380.67, z = 125.58, heading = 69.44 },
        { label = 'Floor 20', x = 122.38, y = -380.67, z = 129.8, heading = 69.44 },
        { label = 'Roof', x = 121.86, y = -379.47, z = 134.7, heading = 69.44 },
    },
}

