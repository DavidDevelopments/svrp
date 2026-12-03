-- VoiceBridge: tiny abstraction over the active voice resource.
-- Implementations live next to this file (one per provider) and override the
-- no-op defaults below. Add a sibling file (e.g. saltychat.lua, mumble.lua) to
-- support a different voice resource — the same two functions are all you need.
--
--   VoiceBridge.SetProximity(range)   -- temporarily broadcast at `range` metres
--   VoiceBridge.ClearProximity()      -- restore normal proximity
--
-- The active provider is whichever sibling file finds its target resource
-- `started` at load time. If none match, the megaphone falls back to a native
-- Mumble call so PA still works on a barebones server.

VoiceBridge = VoiceBridge or {}

local nativeOriginal

function VoiceBridge.SetProximity(range)
    if not nativeOriginal then nativeOriginal = MumbleGetTalkerProximity() end
    MumbleSetTalkerProximity(range + 0.0)
end

function VoiceBridge.ClearProximity()
    if nativeOriginal then
        MumbleSetTalkerProximity(nativeOriginal)
        nativeOriginal = nil
    end
end
