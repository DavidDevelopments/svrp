if GetResourceState('17mov_CharacterSystem') ~= 'started' then return end
Bridge = Bridge or {}
if Bridge.Multicharacter then return end

local Multicharacter = { name = '17mov_CharacterSystem' }
Bridge.Multicharacter = Multicharacter

function Multicharacter.Logout(src)
    Bridge.Framework.UnloadCharacter(src)
    TriggerClientEvent('17mov_CharacterSystem:OpenSelector', src)
end
