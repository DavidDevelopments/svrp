Config = Config or {}

-- Seat-based vehicle PD storage ("gunrack").
-- Gated to on-duty PD officers sitting in configured seats of allowed vehicles.
Config.Gunrack = {
    Enabled       = true,

    -- Keybind opens the gunrack when sitting inside a configured seat.
    Keybind       = '',           -- e.g. 'H'; blank = unbound
    Command       = 'gunrack',

    -- Config of vehicles, their seats, slots and storage maxWeight.
    -- Seat indexes: Driver = -1, Front Passenger = 0, Rear Left = 1, Rear Right = 2, etc.
    Vehicles = {
        ['police'] = {
            [-1] = { slots = 5, maxWeight = 10000 }, -- Driver
            [0]  = { slots = 5, maxWeight = 10000 }, -- Passenger
            [1]  = { slots = 10, maxWeight = 20000 }, -- Rear Left
            [2]  = { slots = 10, maxWeight = 20000 }, -- Rear Right
        },
        ['police2'] = {
            [-1] = { slots = 5, maxWeight = 10000 },
            [0]  = { slots = 5, maxWeight = 10000 },
            [1]  = { slots = 10, maxWeight = 20000 },
            [2]  = { slots = 10, maxWeight = 20000 },
        },
        ['police3'] = {
            [-1] = { slots = 5, maxWeight = 10000 },
            [0]  = { slots = 5, maxWeight = 10000 },
            [1]  = { slots = 15, maxWeight = 30000 },
            [2]  = { slots = 15, maxWeight = 30000 },
        },
        ['police4'] = {
            [-1] = { slots = 5, maxWeight = 10000 },
            [0]  = { slots = 5, maxWeight = 10000 },
            [1]  = { slots = 10, maxWeight = 20000 },
            [2]  = { slots = 10, maxWeight = 20000 },
        },
        ['sheriff'] = {
            [-1] = { slots = 5, maxWeight = 10000 },
            [0]  = { slots = 5, maxWeight = 10000 },
            [1]  = { slots = 10, maxWeight = 20000 },
            [2]  = { slots = 10, maxWeight = 20000 },
        },
        ['sheriff2'] = {
            [-1] = { slots = 5, maxWeight = 10000 },
            [0]  = { slots = 5, maxWeight = 10000 },
            [1]  = { slots = 10, maxWeight = 20000 },
            [2]  = { slots = 10, maxWeight = 20000 },
        },
    }
}

