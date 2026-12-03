if GetResourceState('qbx_core') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Multicharacter then return end

-- qbx_core's own character menu, off when useExternalCharacters is set
local ok, config = pcall(function() return load(LoadResourceFile('qbx_core', 'config/client.lua'))() end)
if not ok or type(config) ~= 'table' or (config.characters or {}).useExternalCharacters then return end

local Multicharacter = { name = 'qbx_core' }
Bridge.Multicharacter = Multicharacter

--- qbx_core reopens its menu on logout
function Multicharacter.Logout(src)
    Bridge.Framework.UnloadCharacter(src)
end
