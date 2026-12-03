if GetResourceState('qb-multicharacter') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Multicharacter then return end

local Multicharacter = { name = 'qb-multicharacter' }
Bridge.Multicharacter = Multicharacter

function Multicharacter.Logout(src)
    Bridge.Framework.UnloadCharacter(src)
    TriggerClientEvent('qb-multicharacter:client:chooseChar', src)
end
