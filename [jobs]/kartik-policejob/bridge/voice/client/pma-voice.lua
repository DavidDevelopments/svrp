-- pma-voice provider for VoiceBridge.
-- Loads only when pma-voice is running. Prefers the official
-- `overrideProximityRange` / `clearProximityOverride` exports (newer pma-voice).
-- Falls back to a Mumble native call if those exports aren't available, so
-- this still works on older pma-voice builds.

if GetResourceState('pma-voice') ~= 'started' then return end

VoiceBridge = VoiceBridge or {}

local function safeExport(name)
    local ok, fn = pcall(function() return exports['pma-voice'][name] end)
    if ok and type(fn) == 'function' then return fn end
end

local override = safeExport('overrideProximityRange')
local clear    = safeExport('clearProximityOverride')

local nativeOriginal

function VoiceBridge.SetProximity(range)
    range = range + 0.0
    if override then
        override(exports['pma-voice'], range)
    else
        if not nativeOriginal then nativeOriginal = MumbleGetTalkerProximity() end
        MumbleSetTalkerProximity(range)
    end
end

function VoiceBridge.ClearProximity()
    if clear then
        clear(exports['pma-voice'])
    elseif nativeOriginal then
        MumbleSetTalkerProximity(nativeOriginal)
        nativeOriginal = nil
    end
end
