-- Configuration for 11th Floor Entity Sets
-- Only one option can be enabled per block at a time

Config = {
    Debug = false,
}

Floor11Config = {
    BlockA = {
        lounge = true,  -- Enable lounge props for Block A
        arcade = false, -- Disable arcade props for Block A
    },
    BlockB = {
        lounge = false, -- Disable lounge props for Block B
        arcade = true,  -- Enable arcade props for Block B
    }
}

-- Validation function to ensure only one option is enabled per block
local function validateConfig()
    for block, settings in pairs(Floor11Config) do
        local enabledCount = 0
        for option, enabled in pairs(settings) do
            if enabled then
                enabledCount = enabledCount + 1
            end
        end
        
        if Config.Debug then
            if enabledCount > 1 then
                print(string.format("WARNING: Multiple options enabled for %s. Only one should be enabled at a time.", block))
            elseif enabledCount == 0 then
                print(string.format("WARNING: No options enabled for %s. One option should be enabled.", block))
            end
        end
    end
end

validateConfig()
if Config.Debug then
    for block, settings in pairs(Floor11Config) do
        print(string.format("%s:", block))
        for option, enabled in pairs(settings) do
            print(string.format("  %s: %s", option, enabled and "ENABLED" or "DISABLED"))
        end
    end
end