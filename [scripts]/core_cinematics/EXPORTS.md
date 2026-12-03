# Core Cinematics — Scripting API

Play any saved Core Cinematics project as an in-game cutscene from your own
scripts: an intro on first spawn, a scene when a player walks into a zone, a
reward cinematic after a mission.

The cutscene uses the same playback engine as the editor's Play button, so
camera moves, effects, transitions, 3D text and images, scene entities, and
recorded peds and vehicles look the same as they do in the editor. The player
does not need editor access, and the editor never opens.

---

## Before you start

- **Save the project in the editor first.** Cutscenes play the saved files in
  `core_cinematics/projects/`. Changes you haven't saved yet won't appear.
- **Use the Project ID.** To find it, open the project's **Settings** (gear
  icon) and look under **Use in scripts**. That section also has copy-ready
  calls. You can pass the project's display name instead (case-insensitive),
  but the ID stays the same when you rename the project, so it's the safer
  choice.
- A project needs **at least two camera keyframes** to play.

---

## Client exports

### `PlayProject(nameOrId, opts)`

```lua
local ok, reason = exports.core_cinematics:PlayProject('my-intro', {
    skippable = true,
    onEnd = function(projectId, reason)
        print('cutscene ended:', projectId, reason)
    end,
})
```

This plays the project for the local player. The client asks the server for
the project, so this call returns before the cutscene starts.

| Returns | Meaning |
|---|---|
| `true` | Request accepted. `onEnd` and the `cutsceneEnded` event always fire later, even if the project turns out not to exist. |
| `false, 'editor_open'` | The Core Cinematics editor is open on this client. |
| `false, 'busy'` | A cutscene, playback or recording is already running, or a request is still waiting for its project data. |
| `false, 'not_found'` | `nameOrId` is not a string or number. |

If the project doesn't exist, `onEnd` fires with `'not_found'`.

### `StopProject()`

This ends the running cutscene through its normal exit: fade out, then put
everything back. It also cancels a request that is still waiting for its
project data. It returns `true`, or `false, 'not_playing'`.

### `IsProjectPlaying()`

Returns `true` from the moment `PlayProject` accepts a request until the
cutscene has fully ended.

---

## Server exports

### `PlayProjectForPlayer(source, nameOrId, opts)`

```lua
local ok, reason = exports.core_cinematics:PlayProjectForPlayer(source, 'my-intro', {
    onEnd = function(src, projectId, reason)
        -- src is the player it played for
    end,
})
```

The server reads the project and streams it to that player.

| Returns | Meaning |
|---|---|
| `true` | Sent to the player. `onEnd` and the server `cutsceneEnded` event fire when the cutscene ends, or when the client refuses it (`'busy'`, `'editor_open'`, `'invalid'`). |
| `false, 'not_found'` | No saved project with that ID or name. |
| `false, 'busy'` | A cutscene started from the server is already running for this player. |
| `false, 'invalid_player'` | `source` is not a connected player. |

### `StopProjectForPlayer(source)`

This stops a cutscene that `PlayProjectForPlayer` started for this player. It
returns `true`, or `false, 'not_playing'`. The end is reported as usual, with
reason `'stopped'`.

---

## Options (`opts`)

All fields are optional.

| Field | Default | Effect |
|---|---|---|
| `fade` | `true` | Fades to black on the way in and out. `false` turns fading off. A number sets the fade length in milliseconds (the default is 500). |
| `freezePlayer` | `true` | Freezes the player in place. If they are driving, the vehicle is frozen too. |
| `invincible` | `true` | Makes the player invincible during the cutscene. |
| `invisible` | `false` | Hides the player from everyone during the cutscene. |
| `skippable` | `false` | **ESC** or **BACKSPACE** skips the cutscene, and a small hint is shown on screen. |
| `onEnd` | — | `function(projectId, reason)` on the client, `function(src, projectId, reason)` on the server. Exports only: a function can't travel inside an event. |

The HUD and minimap are always hidden during a cutscene, and controls are
disabled.

---

## Events

| Event | Side | Arguments |
|---|---|---|
| `core_cinematics:cutsceneStarted` | client | `projectId` |
| `core_cinematics:cutsceneEnded` | client | `projectId, reason` |
| `core_cinematics:cutsceneEnded` | server | `src, projectId, reason` (only for cutscenes started with `PlayProjectForPlayer`) |

You can also start and stop cutscenes with events instead of exports. These
events can't carry `onEnd`, so listen to `cutsceneEnded` instead.

| Event | Side | Arguments |
|---|---|---|
| `core_cinematics:playProject` | client (trigger it locally, or from the server with `TriggerClientEvent`) | `nameOrId, opts` |
| `core_cinematics:stopProject` | client | — |
| `core_cinematics:playProjectForPlayer` | server (`TriggerEvent` only, so clients can't fire it) | `src, nameOrId, opts` |
| `core_cinematics:stopProjectForPlayer` | server (`TriggerEvent` only) | `src` |

### End reasons

| Reason | When |
|---|---|
| `finished` | The cutscene played to its last keyframe. |
| `stopped` | `StopProject` or `StopProjectForPlayer` was called. |
| `skipped` | The player skipped it (only when `skippable`). |
| `death` | The player died during the cutscene. |
| `error` | Playback stopped responding and was shut down safely. |
| `resource_stop` | `core_cinematics` was stopped or restarted. |
| `not_found` | No saved project with that ID or name. |
| `invalid` | The project has fewer than two camera keyframes or can't be read. |
| `busy` / `editor_open` | Refused, for the reasons listed in the return-value tables. |
| `dropped` | (server only) The player disconnected. |

---

## Examples

### Client: play a cutscene when a player enters a zone

```lua
local zone, played = vector3(-75.0, -818.0, 326.0), false

CreateThread(function()
    while true do
        Wait(500)
        if not played and #(GetEntityCoords(PlayerPedId()) - zone) < 5.0 then
            played = exports.core_cinematics:PlayProject('rooftop-reveal', { skippable = true })
        end
    end
end)
```

### Server: intro on a player's first spawn

```lua
RegisterNetEvent('myserver:firstSpawn', function()
    local src = source
    exports.core_cinematics:PlayProjectForPlayer(src, 'city-intro', {
        skippable = true,
        onEnd = function(player, projectId, reason)
            TriggerClientEvent('myserver:openCharacterCreator', player)
        end,
    })
end)
```

### Chaining two cutscenes

```lua
exports.core_cinematics:PlayProject('part-1', {
    onEnd = function(_, reason)
        if reason == 'finished' then
            exports.core_cinematics:PlayProject('part-2')
        end
    end,
})
```

### Server: react to any cutscene ending

```lua
AddEventHandler('core_cinematics:cutsceneEnded', function(src, projectId, reason)
    print(('player %d finished %s (%s)'):format(src, projectId, reason))
end)
```

---

## How a cutscene behaves

- **Entities are local.** Recorded peds and vehicles, scene entities, and 3D
  text are spawned only on the watching player's client, are not networked,
  and are deleted when the cutscene ends. Other players don't see them. If you
  want a group to watch together, play the cutscene for each player.
- **The player is put back.** When the cutscene ends, the player returns to
  where they stood (and to their vehicle seat, if they were taken out of it).
  The game waits for collision to load there, then restores freeze,
  collision, visibility, invincibility, HUD and minimap to what they were
  before. Every end reason goes through this same restore: finish, stop,
  skip, death, error and resource restart.
- **Projects with recordings.** To keep recorded vehicles physically
  simulated, the player is moved along with the camera, so they are always
  hidden during these cutscenes. A player sitting in a vehicle is taken out
  for the duration and put back into the same seat afterwards.
- **Weather and time.** If the project sets weather, rain, wind, blackout or
  time of day, it applies only during the cutscene and is then handed back.
  If the server runs qb-weathersync (or a fork of it) or ReactorCore, the
  sync is paused during the cutscene and resumes when it ends.
- **Death.** If the player dies, the cutscene ends with reason `death` and
  your death or respawn system takes over from the player's original
  position.
- **Disconnect.** Nothing is left behind on the server. Server-side `onEnd`
  and `cutsceneEnded` fire with reason `dropped`.
- **The editor is protected.** A cutscene can't start while the editor is
  open. If the player is an editor user with a project loaded, that project
  is set aside and restored untouched afterwards.
- **External keyframe markers** (`Config.ExternalKeyframes`) fire during
  cutscenes as they do in the editor. Their `clientEvent` and `export`
  actions run for the watching player. Their `serverEvent` and `serverExport`
  actions only run for players who have editor access.
- **Project visibility** (shared / locked / admin) controls who can edit a
  project in the editor. It does not limit cutscene playback.
- **Large recordings take time to arrive.** Project data streams to the
  client at the same rate the editor uses, so a project with a large
  recording can take several seconds before it starts. `IsProjectPlaying()`
  is already `true` during that wait.
- **End reasons come from the client.** They're fine for sequencing (what to
  do next), but don't treat `finished` as proof that the player watched the
  whole cutscene.
