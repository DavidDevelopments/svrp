# qb-core prompts and notifications → Bucky HUD

**Optional, recommended.**
**Affects:** `qb-core` client (`DrawText` prompts, `QBCore.Functions.Notify`) · `bucky-hud`

---

## Why

qb-core draws its "[E] - ..." prompt box and its notifications in its own NUI page, so no
other resource can restyle them. Bucky HUD has its own minimal prompt and notification
design. qb-core now hands both to Bucky HUD whenever it's running, so every QBCore script
(garages, jobs, shops, bucky-fuel...) gets the new look without touching those scripts.

When `bucky-hud` is stopped or missing, qb-core draws its stock UI exactly as before.

## Files changed

All under `resources/[qb]/qb-core/`:

| File | Change |
| --- | --- |
| `client/drawtext.lua` | `buckyHud()` helper; `drawText`, `changeText`, `hideText` and `keyPressed` forward to Bucky HUD when it's started. |
| `client/functions.lua` | `QBCore.Functions.Notify` forwards to Bucky HUD when it's started (covers the `QBCore:Notify` event too). |

The forward is a **local** event (`bucky-hud:client:prompt`, `:hidePrompt`, `:pressPrompt`,
`:notify`), checked with `GetResourceState` at call time, so restarting either resource is safe.

## ⚠ If prompts or notifications go back to the old look

Updating qb-core overwrites both files. Quick check that the patch is present:

```bash
grep -c "buckyHud()" client/drawtext.lua        # expect 5
grep -c "bucky-hud:client:notify" client/functions.lua  # expect 1
```

To re-apply, add these lines back (each is the first statement of its function):

```lua
-- drawtext.lua, above hideText()
local function buckyHud()
    return GetResourceState('bucky-hud') == 'started'
end
-- hideText()
if buckyHud() then return TriggerEvent('bucky-hud:client:hidePrompt') end
-- drawText() and changeText(), after the position default
if buckyHud() then return TriggerEvent('bucky-hud:client:prompt', text, position) end
-- keyPressed(), inside the thread instead of the KEY_PRESSED message
if buckyHud() then TriggerEvent('bucky-hud:client:pressPrompt') else SendNUIMessage({ action = 'KEY_PRESSED' }) end

-- functions.lua, first lines of QBCore.Functions.Notify
if GetResourceState('bucky-hud') == 'started' then
    TriggerEvent('bucky-hud:client:notify', text, texttype, length, icon)
    return
end
```

## Rollback

Delete the lines marked `-- bucky-hud:` in both files, or just stop `bucky-hud`.
Restart the server afterwards (qb-core client files need a full restart).
