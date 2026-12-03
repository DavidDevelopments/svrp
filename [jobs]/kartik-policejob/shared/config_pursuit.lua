Config = Config or {}

Config.PursuitMode = {
    -- Authorized jobs allowed to use Pursuit Mode
    AuthorizedJobs = {
        ['police'] = true,
        ['bcso'] = true,
        ['sasp'] = true,
    },

    -- If true, any emergency class vehicle (Class 18) can use pursuit mode.
    -- If false, only models in WhitelistedVehicles are allowed.
    AllowAllEmergency = true,

    -- Specific vehicle models that can use pursuit mode (strings or hashes)
    WhitelistedVehicles = {
        ['police'] = true,
        ['police2'] = true,
        ['police3'] = true,
        ['police4'] = true,
        ['policeb'] = true,
        ['policet'] = true,
    },

    -- Keybind & command settings
    Command = 'pursuitmode',
    Keybind = 'CAPITAL', -- CAPITAL = CapsLock by default. Custom keybind can be changed in GTA settings.

    -- Cooldown in milliseconds between switches
    Cooldown = 1500,

    -- Audio settings
    Sound = {
        Enabled = true,
        Activate = {
            Name = 'Remote_Control_Activate',
            Dict = 'DLC_HEISTS_GENERIC_SOUNDS',
        },
        Deactivate = {
            Name = 'Remote_Control_Deactivate',
            Dict = 'DLC_HEISTS_GENERIC_SOUNDS',
        }
    },

    -- Configurable Pursuit Mode Stages (cycles through in order: Disabled -> A -> S -> S+ -> Disabled)
    -- You can add, remove, or rename stages as desired.
    Stages = {
        {
            name = 'A',
            label = 'Pursuit Mode: Class A',
            Performance = {
                EnginePowerMultiplier = 1.15,
                TorqueMultiplier = 1.10,
                Handling = {
                    fInitialDriveForceMultiplier = 1.12,
                    fDriveInertiaMultiplier = 1.10,
                    fInitialDriveMaxFlatVelMultiplier = 1.05,
                }
            }
        },
        {
            name = 'S',
            label = 'Pursuit Mode: Class S',
            Performance = {
                EnginePowerMultiplier = 1.30,
                TorqueMultiplier = 1.20,
                Handling = {
                    fInitialDriveForceMultiplier = 1.25,
                    fDriveInertiaMultiplier = 1.20,
                    fInitialDriveMaxFlatVelMultiplier = 1.12,
                }
            }
        },
        {
            name = 'S+',
            label = 'Pursuit Mode: Class S+',
            Performance = {
                EnginePowerMultiplier = 1.50,
                TorqueMultiplier = 1.35,
                Handling = {
                    fInitialDriveForceMultiplier = 1.40,
                    fDriveInertiaMultiplier = 1.35,
                    fInitialDriveMaxFlatVelMultiplier = 1.20,
                }
            }
        }
    }
}
