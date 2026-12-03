# Bucky HUD

A dark, minimal HUD in the spirit of GTA VI. Compatible with **QBCore**, **ESX** (Legacy & Modern), and **Standalone** (`Config.Framework = 'auto'`). It replaces qb-hud/esx_hud and uses standard framework events, so seatbelt, cruise, nitrous, harness, stress, needs and money from other scripts keep working.
Features server logos, dirty money, hunger/thirst warnings with stomach growl audio, weapon ammo card, player ID & online server count, and `/togglehud` photo mode.
Every player can restyle and rearrange it from the menu (`/hud` or **I**). The full guide is in `DOCUMENTATION.md`.

- **Two looks** (menu > General > Look, or for new players in `/hudsettings`):
  - **Street** (the default): round status icons with a white ring under a framed, slightly raised map, voice first. It also has capsule notifications, a capsule objective pill, prompts that are a key badge and a label with no box, and the round **Street** speedometer (a red needle, the speed in the middle, the gear under it, a small fuel gauge beside it).
  - **Bucky:** the classic panels, coloured rings and per-class speedometers.

  Picking a look also sets the styles that go with it; any of them can still be changed one by one.

- **Speedometers:** eight styles for cars, EVs, motorbikes, trucks and boats:
  - **Pro:** rev ring, with fuel and engine arcs around it.
  - **Modern:** a speed ring with engine and fuel rings beside it.
  - **Bold:** big digits with unlit leading zeros.
  - **Digital:** an 80s-style glowing display.
  - **Analogue:** black dials with red needles.
  - **Classic:** chrome and cream gauges, backlit amber at night.
  - **Minimal:** a single pill.
  - **Street:** one round rev dial with the speed in its middle (what Auto picks in the Street look).

  **Auto** picks a style per vehicle class (`Config.AutoStyle`): classics get Classic, supercars Bold, work trucks Analogue, and so on. EVs show battery, power and regen instead of fuel and RPM.

  Players can switch off the housing around Analogue and Classic, and the dark backing panel behind the other styles. The menu can preview every vehicle type, even while driving.

  Dial numbers keep an even gap from the ticks at any scale, including 360 km/h. Analogue and Classic have a rolling drum odometer set into the speedo face. With the engine off, every style goes dark as if its backlight were off, then lights back up with a gauge sweep when the engine starts.
- **Extras under the speedometer:** truck air brake pressure and trailer health, motorbike lean angle, boat heading and depth, nitrous, harness.
- **Aircraft:**
  - **Analogue:** heading, attitude, altimeter, airspeed and a fuel gauge, with ENG, LIGHT, FUEL, GEAR/ROTOR and STALL warning lights.
  - **Digital:** numeric readouts.
  - **Display:** a flight display.
- **Indicator bar:** indicators, hazards, low and high beam, cruise, seatbelt, check engine and handbrake. With the Analogue and Classic styles it switches to jewel lamps. There is an optional indicator relay tick and a seatbelt chime. Both are synthesised in the browser, so no audio files are shipped.
- **Status:** health, armour, hunger, thirst, stress, stamina/oxygen and voice. The **Disc** style (the Street default) fills each disc with its value, and the icon turns dark where the fill covers it. In the Street look the discs sit in a capsule that notifications take over for a few seconds; a big health change while a message covers them pops up beside the capsule.
  - Four styles: ring, percent, fill or bars.
  - Two shapes: circle or rounded square.
  - Each icon can be set to Always, Auto (only when it needs attention) or Off.
- **Map:**
  - GTA's own radar with **rounded corners** (or the classic shape). Players can **move and resize** it in the layout editor, and it follows the frame live while dragging.
  - A day/night tint that follows the in-game clock.
  - A street card above the map, and the waypoint distance. When the map hides (leaving a vehicle), the status icons and street card glide into its place.
  - A speed limit sign (US or EU) that flashes when you're speeding. Limits come from street names (`Config.SpeedLimits`).
- **Cash, bank and job:** shown always, on change, or off, with animated +/− amounts. `/cash` and `/bank` still work. Under them, the player's job, grade and duty (on duty in green), shown always, along with the cash, or off. Five looks: **Chips** (a pill per row), **Panel** (one glass card with labelled rows), **Classic** (floating numbers like the game's own), **Compact** (one small pill, with the bank shortened to $1.20M) and **Card** (a bank card in the player's accent colour, the job printed as the card holder).
- **Player ID:** the player's server ID in a small chip at the top right, so they can read their own at a glance. The cash steps down under it. Can be turned off or moved.
- **Chat:** replaces the default chat resource and answers all of its events and exports, so every script that writes to the chat keeps working (templates, `^1` colour codes, suggestions, modes). Five looks: **Glass** (one dark panel), **Bubbles** (like a phone, your own lines on the right in your colour), **Stripe** (cards with a colour bar and the name as a caption), **Minimal** (just the text, like the game's feed) and **Terminal** (a cyan dispatch console with timestamps). Messages fade and fold away after a few seconds, always show, or only show while typing (`/toggleChat` still works). Command suggestions with argument help, Tab to complete, arrow-key history, Page Up/Down scrolling. Movable and resizable in the layout editor.
- **Prompts and notifications:** key-cap prompts, plus notifications where repeats stack as ×2, ×3. Every QBCore script uses them once qb-core is patched (below).
- **Accent colour:** each player picks one. It colours redlines, active lights and their GPS route.
- **Smooth load-in:** the HUD stays hidden through the loading screen, character select and spawn picker. Once the player is really in the world it lays itself out again (settings, radar mask and position, cash, job, status) and comes in part by part, each gliding in from its side of the screen and fading up, with the radar appearing alongside. `/resethud` replays it.
- **Layout editor:** drag the minimap, speedometer, indicator bar, status icons, player ID, cash, street card and chat anywhere. Resize by dragging a corner handle or scrolling over a part (50 to 200%). Settings and positions are saved on each player's PC.
- **Stays on screen:** nothing ever hangs off the edge. After a resolution or aspect change, a bigger HUD size, or a wider speedometer, each part is pulled back inside the screen, and it returns to the player's exact spot once it fits again. Parts in their default spots step aside instead of covering each other: the status icons pick the side of the map with room, and the speedometer moves up past a map moved into its corner. Parts the player placed stay exactly where they were put, even overlapping.
- **Profiles:** players save their whole setup (colours, styles, sizes and layout) under a name in the menu's Profiles page, up to `Config.Profiles.Max`. They load a profile with one click, or switch with `/hudprofile`.

## Install

1. Keep `bucky-hud` in `[bucky-scripts]` (started by `ensure [bucky-scripts]`, after qb-core).
2. Don't run qb-hud at the same time. Stop it and move it out of your started folders (for example to `resources/[disabled]/qb-hud`).
3. After adding or updating Bucky HUD's files on a running server, run `refresh` before `restart bucky-hud`. The server only notices new files on refresh.
4. Bucky HUD's chat replaces the default one: comment out `ensure chat` in server.cfg and set `resources_useSystemChat` to `false` (otherwise FiveM starts its built-in chat by itself; Bucky HUD then stops it, `Config.Chat.StopDefault`). While the default chat runs, Bucky chat stays off (the console says so). `Config.Chat.Enabled = false` keeps the default chat instead.
5. A small patch in qb-core's `client/drawtext.lua` and `client/functions.lua` hands its prompts and notifications to Bucky HUD. See `patches/qb-core-prompts-to-bucky-hud.md`. Without the patch everything else still works; prompts and notifications just keep the stock qb-core look.

## Commands

| Command | |
| --- | --- |
| `/hud` (key **I**) | Settings menu and layout editor |
| `/togglehud` | Toggle HUD off/on for clean screenshots and photo mode |
| `/cash`, `/bank` | Show cash or bank balance |
| `/blackmoney`, `/dirty` | Show dirty / black money balance |
| **T** | Type in the chat |
| `/toggleChat` | Chat messages: fade, always, or only while typing |
| `/cinematic` | Letterbox bars, no HUD |
| `/resethud` | Reload the HUD and play its intro again |
| `/hudmapdebug` | Outline where the HUD thinks the minimap is (for `Config.Map.Nudge`), and print the radar's shape, mask and position to the F8 console |
| `/hudmapfix` | Rebuild the minimap's rounded corners if they ever come back square |
| `/hudbars` | Show or hide the game's health and armour bars under the radar |
| `/hudprofile [name]` | Switch to a saved HUD profile; with no name, go to the next one (bindable: `bind keyboard J hudprofile`) |
| `/hudsettings` | Admins: server settings for every player (see below) |

## Server settings (`/hudsettings`)

Admins change settings for the whole server in game, with no restart:

- **HUD**: weapon card, dirty money, players online, logo, hunger and thirst alerts, turn by turn, auto indicators, notification side.
- **Stress**: on or off (off also removes the stress icon for everyone), and the speeds and shooting chance that add it.
- **New players**: the look a new player starts with. **Give everyone these** sets it for every player now.
- **Vehicles**: shown when bucky-vehiclecontrol runs: whether the engine needs its key, and nitrous.

`config.lua` is where everything starts. A change made in the window is kept and wins over the file, until
**Back to config.lua** on that tab. Every change is printed in the server console with the admin's name.
Who may open it is set in `Config.Admin`: the `bucky.hudsettings` ace, the `command` ace, QBCore `admin` / `god`, or an ESX admin group.

## Minimap

Bucky HUD keeps GTA's own radar, so blips, the GPS route, interiors and fog of war all work as usual.
- **Rounded or classic corners:** the radar mask (`radarmasksm`) is swapped once for one drawn at runtime, so nothing is streamed. It uses the game's own frame with a crisp edge, for both shapes: the game's own mask has a soft glow that lets the map bleed past its frame once it's moved or resized. Switching shape redraws only the mask's corners, because swapping the mask out and back in doesn't always take on GTA V Enhanced. `Config.Map.Radius` sets the rounded corner size. The F8 console prints `Radar mask: rounded` or `classic` when it applies.
- **Blips stay inside:** the game pins off-map blips (police calls, the north marker) with their middle near its own frame line, so half of each normally hangs outside. At the bottom that line even sits in the old health bar strip. The map is drawn a little past the frame, so the mask shows more of it on each side (`Config.Map.EdgeRoom`: 8 px top, 16 bottom, 10 left and right), and those blips sit inside the map.
- **Alert rings:** a big ring blip that marks an area, like the pulsing red ring qb-policejob puts around a call, is drawn over the radar's mask. So it always spills over the map's edge: pinned there while the call is off the map, or crossing it when the call is near it. By default rings only show on the pause map (`Config.Map.RingMode = 'map'`); the call's own blip still shows on the radar. `'near'` keeps them on the radar while their spot is on it, and `false` leaves them alone.
- **No health or armour bars** under the radar (`Config.Map.HideBars`). `/hudbars` shows or hides them for the session. The frame ends where the map does, with no empty strip where the bars were.
- **Moving and resizing:** the minimap, its mask and its backdrop are moved and scaled together from the map's top-left corner, starting from the game's own layout (`Config.Map.Components`, copied from `frontend.xml`).
- The radar only gets touched when the shape or position changes. Every time it's shown again it gets refreshed, because on GTA V Enhanced it otherwise stays blank until the pause menu opens.

## For other scripts

```lua
exports['bucky-hud']:ShowPrompt('[E] Refuel', 'left')   -- 'left', 'right', 'top', 'bottom'
exports['bucky-hud']:ShowPrompt({ { key = 'E', label = 'Refuel' }, { key = 'G', label = 'Pay by card' } })
exports['bucky-hud']:ShowPrompt('[R] Repair Sultan', 'left', veh)   -- with a spot (coords or entity) it shows in 3D there, through bucky-target
exports['bucky-hud']:PressPrompt()                       -- key press animation, then hides
exports['bucky-hud']:HidePrompt()
exports['bucky-hud']:Notify('Saved', 'success', 5000)    -- or { text = '', caption = '' }

-- The objective pill, top right (missions, jobs, scenes). /hudobjective shows a sample.
exports['bucky-hud']:SetObjective('Return the truck to The Billabong', "Don't get seen by the police", 'flag')
exports['bucky-hud']:CompleteObjective('Truck returned')  -- ticks it off, then it goes away
exports['bucky-hud']:ClearObjective()
-- icons: pin, flag, target, box, clock, car, cash, badge, warn, check; 4th argument { length = ms }
-- from the server: TriggerClientEvent('bucky-hud:client:objective', src, title, subtitle, icon)
```

The chat answers the default chat's events and exports under the same names: `chat:addMessage`, `chatMessage`, `chat:addSuggestion(s)`, `chat:removeSuggestion`, `chat:addTemplate`, `chat:clear`, `chat:addMode`; client exports `addMessage`, `addSuggestion`, `isChatOpen`; server exports `addMessage`, `registerMessageHook`, `registerMode` (as `exports['bucky-hud']`).

Notification types: `primary`, `success`, `warning`, `error`, `info`, `police`, `ambulance`.

**Events it listens to (qb-hud names):**
- Client: `hud:client:UpdateNeeds`, `hud:client:UpdateStress`, `hud:client:OnMoneyChange`, `hud:client:ShowAccounts`, `seatbelt:client:ToggleSeatbelt`, `seatbelt:client:ToggleCruise`, `hud:client:UpdateNitrous`, `hud:client:UpdateHarness`, `qb-admin:client:ToggleDevmode`.
- Server: `hud:server:GainStress`, `hud:server:RelieveStress`.

Fuel is read from bucky-fuel first, then LegacyFuel, then the `fuel` state bag, then the game.

## Performance

**Update rates** (set in `Config.Tick`):
- Status: every 250 ms.
- Vehicle dashboards: every 80 ms (aircraft every 50 ms).
- Street names, speed limit and waypoint distance: every second.

The interface is only sent values that changed.

**Per-frame work:**
- One small per-frame call while the radar is showing: it keeps the game's health and armour bars hidden, because the game resets that every frame. The same loop hides the game's vehicle name for a few seconds after getting in.
- The radar mask is drawn once per session, over a few frames, with batches that shrink if the frame rate drops. Changing its shape redraws only the corners.
- While driving, only the dashboard values that changed are sent to the interface. Needle shadows are drawn as flat shapes, so moving needles never redraw a blur filter.
- The indicator ticker and seatbelt chime timers only exist while they're active.
- The chat has no per-frame loop: T is a key mapping, and pause and loading screens are checked four times a second.
- Stress from shooting is counted from the ammo total every 250 ms instead of every frame.
