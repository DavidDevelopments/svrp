if GetResourceState('ZSX_Multicharacter') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Multicharacter then return end

local Multicharacter = { name = 'ZSX_Multicharacter' }
Bridge.Multicharacter = Multicharacter

--- ZSX unloads the character itself before its menu opens
function Multicharacter.Logout(src)
    exports.ZSX_Multicharacter:Logout(src)
end
