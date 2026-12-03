# Bucky HUD (`bucky-hud`)
## Status, minimap, cash & job, chat, prompts, notifications and per-vehicle dashboards
### Version 1.2.0 — Installation, Player Guide and Configuration Manual

---

## Contents

1. [Overview](#1-overview)
2. [Installation](#2-installation)
3. [The HUD menu](#3-the-hud-menu)
4. [Speedometers and dashboards](#4-speedometers-and-dashboards)
5. [Minimap](#5-minimap)
6. [Status icons](#6-status-icons)
7. [Cash, bank and job](#7-cash-bank-and-job)
8. [Prompts and notifications](#8-prompts-and-notifications)
9. [Chat](#9-chat)
10. [Layout editor and screen fence](#10-layout-editor-and-screen-fence)
11. [Profiles](#11-profiles)
12. [Commands and keys](#12-commands-and-keys)
13. [Configuration reference](#13-configuration-reference)
14. [For developers](#14-for-developers)
15. [The Bucky Ecosystem](#15-the-bucky-ecosystem)
16. [Performance](#16-performance)
17. [Troubleshooting](#17-troubleshooting)
18. [Files](#18-files)
19. [Changelog](#19-changelog)

---

## 1. Overview

Bucky HUD is a complete heads-up display for **QBCore**, **ESX** (Legacy & Modern), and **Standalone**
servers on FiveM and FiveM for GTA V Enhanced. It auto-detects your framework (`Config.Framework = 'auto'`),
replaces qb-hud and esx_hud, and listens to standard events so seatbelt, cruise, nitrous, harness, stress,
needs and money from other scripts keep working without changes.

Every player can restyle and rearrange it for themselves from an in-game menu. Their settings,
layout and saved profiles are stored on their own PC, so nothing touches your database.

| Module | What it shows |
| --- | --- |
| **Dashboards** | 7 road speedometer styles and 3 aircraft instrument sets, picked per vehicle class, with extras for trucks, bikes and boats |
| **Minimap** | GTA's own radar with rounded or square corners, movable and resizable, with no health bars and blips kept inside |
| **Status** | Health, armour, hunger, thirst, stress, stamina/oxygen and voice, in 4 styles and 2 shapes |
| **Cash, bank & job** | Balances with animated +/− amounts, dirty/black money row, plus job, grade and duty, in 5 looks |
| **Street card** | Street, cross street, area and compass heading |
| **Player ID & Count** | Your server ID and online players / server slots in a chip at the top right |
| **Weapon card** | Weapon name, clip ammo and reserve ammo counter while holding a weapon |
| **Server logo** | Community logo on screen, customizable, toggleable and movable in the layout editor |
| **Photo mode** | `/togglehud` command to hide all HUD elements and radar for clean photography |
| **Speed limit** | A US or EU sign on the map that flashes when you speed |
| **Indicator bar** | Indicators, hazards, beams, cruise, seatbelt, check engine and handbrake |
| **Chat** | Replaces the default chat in 5 looks, with command suggestions, history and fading messages |
| **Prompts & notifications** | Key-cap prompts and stacking notifications for every framework script |
| **Layout editor** | Drag and resize every part; nothing can end up off screen |
| **Profiles** | Save whole setups by name and switch between them |
| **Load-in** | The HUD waits for the player to be in the world, then glides in part by part |

---

## 2. Installation

### Step 1: Place the resource

Put `bucky-hud` in your resources, for example in `[bucky-scripts]`, and make sure it starts
after `qb-core`:

```cfg
ensure qb-core
# ...
ensure [bucky-scripts]      # or: ensure bucky-hud
```

`fxmanifest.lua` declares `dependency 'qb-core'`.

### Step 2: Remove qb-hud

Bucky HUD replaces qb-hud. Stop it and move it out of your started folders (for example to
`resources/[disabled]/qb-hud`). If qb-hud is still running, the server console prints a
warning on start.

### Step 3: Patch qb-core's prompts and notifications (recommended)

qb-core draws its `[E]` prompts and its notifications in its own page, so no other resource can
restyle them. A small patch in `qb-core/client/drawtext.lua` and `qb-core/client/functions.lua`
hands both to Bucky HUD whenever it is running, and falls back to the stock look when it isn't.
The exact changes are in `patches/qb-core-prompts-to-bucky-hud.md`.

Without the patch everything else works; prompts and notifications just keep qb-core's look.

### Step 4: Replace the default chat

Bucky HUD's chat replaces the default `chat` resource. In `server.cfg`, remove (or comment out)
`ensure chat`, and turn off FiveM's built-in chat, which otherwise starts by itself on every boot:

```cfg
# ensure chat
set resources_useSystemChat false
```

If the built-in chat starts anyway, Bucky HUD stops it and takes over (`Config.Chat.StopDefault`).

While the default chat is running, Bucky chat stays off so nothing shows twice, and the server
console says so on start. To keep the default chat instead, set `Config.Chat.Enabled = false`.

### Step 5: Restart

On a running server, new files are only noticed after a refresh:

```
refresh
restart bucky-hud
```

On first start the F8 console prints `Radar mask: rounded` once the radar has its new corners.

---

## 3. The HUD menu

Players open it with **`/hud`** or the **I** key (`Config.MenuKey`; players can rebind it under
*Settings → Key Bindings → FiveM*). Every change applies live and is saved straight away.

| Page | Options |
| --- | --- |
| **General** | Accent colour (8 swatches) · HUD size 80–130% · Speed in MPH or KM/H · Street card: Always / In vehicle / Off · Player ID: Show / Off · Cinematic bars |
| **Map** | Corners: Rounded / Classic · Day/night tint · Show on foot · Speed limit sign: US / EU / Off · Flash when speeding |
| **Status** | Style: Ring / Percent / Fill / Bars · Shape: Circle / Rounded square · Each icon: Always / Auto / Off |
| **Cash & job** | Cash & bank: Always / On change / Off · Job & duty: Always / With cash / Off · Look: Chips / Panel / Classic / Compact / Card. The widget shows while this page is open, so each look can be compared live. |
| **Chat** | Look: Glass / Bubbles / Stripe / Minimal / Terminal · Messages: Fade / Always / While typing · Fade after 4–30 s · Timestamps. The chat shows with sample lines while this page is open. |
| **Vehicles** | Speedometer style (Auto or any of the 7) · Preview a car, EV, motorbike, truck or boat · Gauge housing · Panel background · Indicator bar |
| **Aircraft** | Instruments (Auto, Analogue, Digital, Display) · Preview a plane or helicopter · Panel background |
| **Sound** | Indicator ticking · Seatbelt chime · Volume, with a Test button |
| **Profiles** | Save the current setup by name, load, replace or delete saved ones |

The header has **Reset** (back to the server's defaults) and **Edit layout**.

The accent colour colours redlines, active lights, the selected menu items, the Card look and
the player's GPS route on the map (`Config.Map.RouteColor = 'accent'`).

---

## 4. Speedometers and dashboards

### Road styles

| Style | Look |
| --- | --- |
| **Pro** | A disc with the rev ring, gear badge and speed in the middle; fuel and engine arcs outside |
| **Modern** | A speed ring with a thin rev ring, and round engine and fuel gauges beside it |
| **Bold** | Big digits with unlit leading zeros, a rev bar with a redline zone, fuel and engine bars |
| **Digital** | An 80s vacuum-fluorescent display: 7-segment digits, a rev bar graph, glowing tiles |
| **Analogue** | Black-faced dials with red needles in a moulded binnacle: tach, fuel, temperature and speedo |
| **Classic** | Chrome bezels and cream faces in a 70s wood-grain case, PRND indicator, the car's name on the tach; backlit amber at night |
| **Minimal** | One pill with gear and speed, and slim fuel and engine bars |

Analogue and Classic have a **rolling drum odometer** set into the speedo face; the digits roll
into each other like a real one, with the tenths drum in contrasting colours.

**Auto** picks the style by vehicle class (`Config.AutoStyle`): compacts and sedans get Modern,
muscle and classics Classic, supercars and motorbikes Bold, off-road and work vehicles
Analogue, vans Minimal, and so on. `Config.ModelStyle` sets a style for single models.

### Vehicle kinds

The dashboard adapts to what you're in (`Config.ClassDash`, `Config.ModelDash`):

| Kind | What changes |
| --- | --- |
| **Car** | Tachometer ×1000 RPM, redline from the engine |
| **EV** (`Config.ElectricModels`) | Battery instead of fuel; a power gauge with CHG / ECO / PWR zones instead of RPM, showing regen while braking |
| **Motorbike** | 14,000 RPM tach, lean angle |
| **Truck** (industrial, commercial, trains) | ×100 RPM tach, air brake pressure that drops while braking and refills with the engine, trailer health |
| **Boat** | Knots, compass heading and water depth |
| **Plane / Heli** | Aircraft instruments (below) |
| **Cycle** | Speed only |

### Aircraft

| Set | Instruments |
| --- | --- |
| **Analogue** | Heading, attitude, two-needle altimeter and airspeed dials, a fuel gauge, and ENG / LIGHT / FUEL / GEAR (ROTOR on helicopters) / STALL warning lights |
| **Digital** | Pitch, roll, heading, fuel, altitude and airspeed readouts with the same warning lights |
| **Display** | A flight display: artificial horizon with pitch ladder, speed and altitude tapes, vertical speed, heading, landing gear or rotor health, height above ground and fuel. STALL and PULL UP warnings flash when needed. |

### Details

- **Gear:** R when reversing, N when stopped, D on EVs, P with the engine off.
  With **bucky-driving**'s manual gearbox running, the dial shows the gear the player selected
  (N, R, 1, 2 …, even when stalled) and the gearbox's engine RPM, instead of the game's own gear.
- **Engine off:** every style goes dark as if its backlight were off (markings fade to unlit
  grey, displays drop to faint ghosts, lamps go out) and lights back up when the engine starts.
  Most styles sweep their gauges to full and back on start, like a real cluster.
- **Dial scales** fit the vehicle's top speed: 80 to 260 mph or 120 to 400 km/h. Numbers keep
  the same gap from the ticks at every scale, and three-digit scales get a smaller face.
- **Extras under the speedometer:** nitrous level (glowing while active), harness uses, truck
  air and trailer, bike lean, boat heading and depth. Chips only appear when they apply.
- **Indicator bar:** indicators, hazards, low and high beam, cruise, seatbelt, check engine and
  handbrake. With Analogue and Classic it becomes a row of jewel lamps.
- **Sounds:** an indicator relay tick and a seatbelt chime (four chimes when you pull away
  unbuckled, then one every ten seconds). Both are synthesised in the browser; no audio files.
- **Housing and background:** players can switch off the case around Analogue and Classic, and
  the dark panel behind the other styles, for a cleaner look over the road.

---

## 5. Minimap

Bucky HUD keeps **GTA's own radar**, so blips, the GPS route, interiors and fog of war work as
usual. It changes how the radar looks and where it sits:

- **Rounded or classic corners.** The radar's mask is swapped once for one drawn at runtime
  (nothing is streamed) with a crisp edge. The game's own mask has a soft glow that lets the map
  bleed past its frame once it's moved. Switching shape redraws only the mask's corners, which
  also works reliably on GTA V Enhanced. `Config.Map.Radius` sets the rounded corner size.
- **Move and resize.** In the layout editor the radar follows its frame live while dragging.
  The minimap, its mask and its backdrop move and scale together from the map's top-left corner.
- **No health or armour bars** under the radar (`Config.Map.HideBars`; `/hudbars` toggles them
  for the session). The frame ends where the map ends.
- **Blips stay inside.** The game pins off-map blips (police calls, the north marker) to the edge
  of its own frame, half outside. The mask shows a little more map on each side
  (`Config.Map.EdgeRoom`), so those blips sit inside the map.
- **Alert rings.** A big pulsing ring blip (like the one qb-policejob draws around a call) is
  drawn over the radar's mask and always spills past its edge. By default rings only show on the
  pause map; the call's own blip still shows on the radar (`Config.Map.RingMode`).
- **Day/night tint** that follows the in-game clock (`Config.Map.DayStart`, `DayEnd`).
- **Waypoint distance** in the map's top-left corner, in miles/feet or km/metres.
- **Speed limit sign** in the top-right corner, US rectangle or EU disc. GTA has no speed limits,
  so they come from street names (`Config.SpeedLimits`). The sign flashes red when you go over
  the limit plus `Tolerance`.
- **Street card** above the map: street, cross street, area and a compass letter. When the map
  hides (leaving a vehicle), the status icons and street card glide into its place.
- **Turn by turn.** With a waypoint set, a banner slides in over the map and the street card
  glides up above it: *Turn right · 300 ft*, *Sharp left*, *Continue straight*, *Recalculating*,
  *Arriving*. Under 25 m it reads *Now* and the arrow nudges toward the turn. It comes from the
  game's own GPS, so it follows the same route the radar draws. Distances follow the Units
  setting (feet and miles, or metres and km). Players can switch it off in the menu (Map).
- **Auto indicators.** For the driver, the indicator comes on 45 m before a GPS turn
  (`Config.Nav.IndicatorDistance`) and cancels once the car has turned, like a real car's
  self-cancelling stalk. Switching the indicator or hazards yourself always wins. Players can
  switch it off in the menu (Map).

### 3D map (racing style)

Players can pick **Map > View > 3D** in the HUD menu, and admins can make it the default for new
players in `/hudsettings` (New players > Minimap). The game's radar is hidden and Bucky HUD draws
its own map in the same frame:

- **Tilted back like a racing game**, turning with the camera, with your arrow lying on the road.
- **Zooms out with speed**: `Near` metres to the frame's side when standing still, `Far` at full
  speed (`FarSpeed`), easing in between.
- **Blips stand upright** over their spot (shops, garages, fuel, police and so on get an icon,
  others a coloured dot), in their own blip colour. Moving blips glide.
- **The GPS route** is drawn in your accent colour (the waypoint's route, or a mission blip's).
- **The waypoint** is a bigger accent-coloured pin with a slow pulse. It and any blip with a GPS
  route stay on the edge of the map, pointing the way, while they're off it.
- **Dark or Colour** map (Map > 3D map colours).
- **Indoors** it switches back to the game's radar, which has the floor plans
  (`GameMapIndoors`).

Good to know: it draws the standard GTA V map (a sharp 8192 px atlas near you), so a custom map
pack (lsminimap and the like) only shows on the flat radar.
It reads blips about twice a second and sends your position ten times a second; the page fills in
the frames between.

---

## 6. Status icons

Health, armour, hunger, thirst, stress, stamina and voice.

- **Styles:** Ring (a progress circle), Percent (the number under the icon), Fill (the icon's tile
  fills up) or Bars (two rows of icon and bar). **Shapes:** circle or rounded square.
- **Visibility per icon:** Always, Auto or Off. Auto only shows an icon when it needs attention,
  using `Config.Auto`: health below 100, hunger and thirst below 40, stress above 15, stamina
  while it's being used, armour while you have any.
- Stamina turns into **oxygen** underwater.
- **Voice** shows the proximity range, lights up in the accent colour while talking, turns blue
  on the radio and shows the radio channel.
- Icons pulse when critical, and a **DEV** tag shows in qb-admin dev mode.

Stress follows qb-hud's rules and events (`Config.Stress`): shooting and fast driving add stress,
whitelisted jobs and weapons don't, and high stress blurs the screen now and then.

---

## 7. Cash, bank and job

**Cash and bank** show always, for a few seconds after they change, or never. Changes pop up
under them as green `+ $250` or red `− $80` lines, labelled with the account. `/cash` and
`/bank` show the balance even when it's switched off.

**Job and duty** show under them: job name, grade and **On duty** (with a green light) or
**Off duty**. Players choose Always, With cash (only while the cash shows) or Off.

Five looks:

| Look | Description |
| --- | --- |
| **Chips** | A pill per row with coloured icon tiles; the job tile carries the duty light |
| **Panel** | One glass card with labelled rows: CASH, BANK, JOB |
| **Classic** | Floating numbers like the game's own: green cash, white bank, the job in small capitals |
| **Compact** | One small pill with cash and bank side by side, the bank shortened ($1.20M), the job underneath |
| **Card** | A bank card in the player's accent colour, with a chip and a sheen: the balance large, cash under it, the job printed as the card holder |

The job updates the moment it changes: a new job, a promotion, or going on or off duty.

---

## 8. Prompts and notifications

**Prompts** show as key caps next to their text, on the left, right, top or bottom of the screen,
with a press animation. They understand qb-core's formats: `[E] - Open garage`,
`E - Open garage`, `Press [E] to open`, and several lines separated by `<br>`.

**Notifications** slide in on the right (or left, `Config.Notify.Position`), with an icon and
colour per type, an optional caption, and a bar that runs down. Repeats of the same message stack
as ×2, ×3 instead of filling the screen. At most `Config.Notify.Max` show at once.

Types: `primary`, `success`, `warning`, `error`, `info`, `police`, `ambulance`.

With the qb-core patch (section 2), every QBCore script's `DrawText` prompts and
`QBCore.Functions.Notify` calls use these automatically.

---

## 9. Chat

Bucky HUD brings its own chat, drawn in the HUD's style and the player's accent colour. It
**replaces the default `chat` resource** and answers all of its events and exports, so qb-core,
qb-adminmenu, qb-inventory, ox_lib and every other script that writes to the chat work unchanged:
`chat:addMessage`, `chatMessage`, suggestions, templates, `^1` colour codes and modes.

**Five looks** (menu → Chat):

| Look | Description |
| --- | --- |
| **Glass** | One dark panel around the feed; names in colour, your own lines tinted in your accent |
| **Bubbles** | A bubble per message like a phone; yours sit on the right in your accent colour, join and system lines are centred pills |
| **Stripe** | A card per message with a glowing colour bar, the name as a small caption above the text |
| **Minimal** | Just the text with a shadow, like the game's own feed; the input is an underline |
| **Terminal** | A dispatch console in the digital speedometer's cyan: monospace, `[time]` stamps, `<name>` tags and scanlines |

**Showing messages:**

- **Fade** (default): new messages show for a while (4–30 s, `Fade after`), then fade out and fold
  away, so the corner of the screen stays clear. Opening the chat shows them all again.
- **Always**: the feed stays up.
- **While typing**: the feed only shows while the input is open.
- `/toggleChat` cycles the three (the default chat's command, kept for players' binds), or
  `/toggleChat whenactive | visible | hidden`. `Config.Chat.ToggleKey` can put it on a key.
- **Timestamps** can be switched on for every look; Terminal always shows them.
- The chat hides on the pause menu and while the screen is faded out, and in cinematic mode
  unless you're typing.

**Typing** (**T**, `Config.Chat.OpenKey`; players can rebind it in GTA's key bindings):

- **Command suggestions** appear as soon as you type `/`: the best matches with their help text.
  **Tab** completes the highlighted one, **↑ ↓** move through them. Once a command is typed, its
  arguments show with the one you're on highlighted and its help underneath.
- **History:** with no suggestions open, **↑ ↓** go through what you sent.
- **Page Up / Page Down** scroll the feed; older lines fade softly at the top instead of being cut.
- A counter appears near the length limit (`Config.Chat.MaxLength`).
- **Enter** sends, **Esc** closes.

**Colours:** names without a colour of their own get one of eight, the same one every time, so
people are easy to tell apart. Colours scripts send (`color = { r, g, b }`) are used, and ones too
dark to read on the dark looks are lifted. `^0`–`^9`, `^*` bold, `^_` underline, `^~` strike and
`^r` work in names and text.

**Templates** from other scripts (qb-adminmenu announcements, qb-inventory ID cards, qb-drugs
dealer lists, anything using `template =` or `chat:addTemplate`) keep their layout. Their common
classes (`chat-message`, `advert`, `server`, `emergency`...) are restyled to match each look.

**Safe by design:** what players type is always shown as text, never read as HTML, and only the
HUD's own page can send chat or run commands (`nui_callback_strict_mode`).

The chat can be **moved and resized in Edit layout** like every other part, and the menu page and
the layout editor show it with sample lines so each look can be judged.

---

## 10. Layout editor and screen fence

**Edit layout** (in the menu header) turns the HUD into a canvas:

- **Drag** the minimap, speedometer, indicator bar, status icons, player ID, cash & job, street
  card and chat anywhere.
- **Resize** from 50% to 200% by dragging a corner handle (the opposite corner stays put) or by
  scrolling over a part. A badge shows the size.
- Parts that are usually hidden (the speedometer on foot, the minimap, cash, the job) show with
  sample data while editing.
- **Reset layout** puts everything back; **Done** or Esc saves and returns to the menu.

Positions are stored as fractions of the screen, so a layout carries over to other resolutions.

**The screen fence** keeps the HUD on screen and tidy, without taking control away from players:

- **Nothing hangs off the screen.** After a resolution or aspect change, a bigger HUD size or a
  wider speedometer, each part is pulled back inside the edges. That is only an offset: the saved
  spot is kept, and the part returns there once it fits again. A moved minimap is clamped and
  saved, because the game's radar has to move with it.
- **Default spots never collide.** The status icons go under the map when there's room and
  otherwise beside it, on whichever side has space. The street card goes above the map, or under
  it when the map is at the top. Any part still in its default spot steps aside (up, or down for
  parts hanging from the top) instead of covering another part.
- **Players stay in charge.** Parts a player placed are never moved to avoid others, so players
  can overlap things on purpose.
- Resizing stops at the screen edge.

---

## 11. Profiles

Players save their **whole setup** (colours, styles, sizes and layout) under a name on the
Profiles page: type a name and press Save or Enter. Using an existing name replaces that profile
after a confirmation.

- **Load** applies a profile. The profile matching the current setup is marked **In use**.
- The save icon puts the current setup into a profile; the bin deletes one. Both ask once more.
- Each profile shows its accent colour, speedometer and status style, size and how many parts
  it moves.
- `/hudprofile Street` switches by name; `/hudprofile` alone goes to the next profile, so it can
  sit on a key: `bind keyboard J hudprofile`.
- Up to `Config.Profiles.Max` profiles (8), stored on the player's PC. Loading one starts from
  the defaults, so profiles saved before an update still load cleanly.

---

## 12. Commands and keys

| Command | What it does |
| --- | --- |
| `/hud` (key **I**) | Open the HUD menu |
| `/cash`, `/bank` | Show the balance for a few seconds |
| `/cinematic` | Letterbox bars and no HUD, for screenshots and scenes |
| `/hudprofile [name]` | Switch to a saved profile, or to the next one |
| `/resethud` | Reload the HUD and play its intro again (if something looks stuck) |
| `/hudmapfix` | Rebuild the minimap's rounded corners if they ever come back square |
| `/hudnav` | Print the raw GPS direction code and junction distance to F8 (to check `Config.Nav`) |
| `/hudbars` | Show or hide the game's health and armour bars under the radar |
| **T** | Type in the chat |
| `/toggleChat [whenactive/visible/hidden]` | Chat messages: fade, always or only while typing |
| `/say <text>` | Say something in the chat (also from the server console) |
| `/hudmapdebug` | Outline the minimap frame and print the radar's shape, mask and position to F8 |

---

## 13. Configuration reference

Everything is in `config.lua`.

### `Config.MenuKey`
Default key for the menu (`'I'`). Players can rebind it in GTA's key bindings.

### `Config.Defaults` — starting settings for every player
Players change these in the menu; their choices are saved on their PC.

| Key | Default | Values |
| --- | --- | --- |
| `accent` | `'#ff4f9a'` | Any `#rrggbb`; the menu offers 8 swatches |
| `scale` | `100` | HUD size, 80–130 |
| `units` | `'mph'` | `'mph'` (mph, miles, feet) or `'kmh'` (km/h, km, metres), for speeds and every distance (boats use knots, aircraft knots and feet) |
| `nav` | `true` | Turn-by-turn banner while a waypoint is set |
| `navIndicators` | `true` | Indicator on before a GPS turn, off after it |
| `money` | `'change'` | `'always'`, `'change'`, `'off'` |
| `moneyStyle` | `'pills'` | `'pills'`, `'panel'`, `'classic'`, `'compact'`, `'card'`, `'minimal'`, `'ledger'`, `'inline'` |
| `pidStyle` | `'chips'` | Player ID look: `'chips'` or `'minimal'` |
| `crosshair` | `'original'` | `'original'` (GTA's own), `'dot'`, `'cross'`, `'tcross'`, `'plus'`, `'circle'`, `'chevron'` or `'off'` |
| `crossColor` | `'white'` | `'white'`, `'accent'`, `'green'`, `'yellow'`, `'cyan'`, `'red'` |
| `crossSize` | `100` | Crosshair size in percent (60 - 160) |
| `crossShow` | `'aim'` | Custom crosshair while aiming (`'aim'`) or whenever a gun is out (`'armed'`) |
| `crossOutline` | `true` | Thin dark edge around the crosshair |
| `weaponStyle` | `'minimal'` | `'minimal'`, `'magazine'`, `'bold'`, `'compact'`, `'card'` |
| `job` | `'money'` | `'always'`, `'money'` (with the cash), `'off'` |
| `location` | `'vehicle'` | Street card: `'always'`, `'vehicle'`, `'off'` |
| `serverId` | `'always'` | Player ID chip, top right: `'always'`, `'off'` |
| `cinematic` | `false` | Letterbox bars |
| `mapShape` | `'rounded'` | `'rounded'`, `'classic'` |
| `mapTint` | `false` | Day/night tint on the radar |
| `mapOnFoot` | `false` | Show the minimap on foot |
| `speedLimit` | `'us'` | `'us'`, `'eu'`, `'off'` |
| `limitFlash` | `true` | Flash the sign when speeding |
| `statusStyle` | `'ring'` | `'ring'`, `'percent'`, `'fill'`, `'bars'`, `'line'`, `'numeric'`, `'pips'` |
| `statusShape` | `'circle'` | `'circle'`, `'square'` |
| `health` … `voice` | see file | Each icon: `'always'`, `'auto'`, `'off'` |
| `roadStyle` | `'auto'` | `'auto'`, `'pro'`, `'modern'`, `'bold'`, `'digital'`, `'analogue'`, `'classic'`, `'minimal'` |
| `airStyle` | `'auto'` | `'auto'`, `'analogue'`, `'digital'`, `'display'` |
| `indicators` | `true` | Indicator bar |
| `dashCase` | `true` | Housing around Analogue and Classic |
| `dashBg` | `true` | Dark panel behind the other styles |
| `tickSound`, `beltSound` | `true` | Indicator tick, seatbelt chime |
| `volume` | `60` | 0–100 |
| `chatStyle` | `'glass'` | `'glass'`, `'bubbles'`, `'stripe'`, `'minimal'`, `'terminal'` |
| `chatShow` | `'fade'` | `'fade'`, `'always'`, `'hidden'` (only while typing) |
| `chatFade` | `10` | Seconds a message stays up with fade, 4–30 |
| `chatTime` | `false` | Timestamps (Terminal always shows them) |
| `layout` | `{}` | Set by the layout editor |

### `Config.Profiles`
| Key | Default | |
| --- | --- | --- |
| `Max` | `8` | Most profiles a player can keep |

### `Config.Chat`
| Key | Default | |
| --- | --- | --- |
| `Enabled` | `true` | Use Bucky chat. Remove `ensure chat` from server.cfg; while the default chat runs, this one stays off |
| `StopDefault` | `true` | Stop FiveM's built-in chat if it starts anyway (it does while `resources_useSystemChat` is true) |
| `OpenKey` | `'T'` | Default key to type (players can rebind it) |
| `ToggleKey` | `''` | Optional key for `/toggleChat`, e.g. `'L'` |
| `Cursor` | `false` | Show the mouse while typing, to scroll and click suggestions |
| `MaxMessages` | `100` | Messages kept in the feed |
| `MaxLength` | `256` | Longest message a player can send |
| `History` | `50` | Sent messages kept for the arrow keys |
| `ShowJoins`, `ShowQuits` | `true` | "\* name joined." and "\* name left (reason)" (the `chat_showJoins` / `chat_showQuits` convars also work) |

### `Config.Map`
| Key | Default | |
| --- | --- | --- |
| `DayStart`, `DayEnd` | `7`, `19` | In-game hours for the day/night tint |
| `RouteColor` | `'accent'` | GPS route colour: `'accent'`, `{ r, g, b }`, or `false` for the game's purple |
| `Radius` | `20` | Rounded corner radius, px at 1080p |
| `EdgeRoom` | `{ top = 8, bottom = 16, left = 10, right = 10 }` | Extra map shown past the game's frame so edge blips sit inside (0–22). Raise a side if blips poke out there; lower it if a thin empty line shows along that edge. Past 16, the bottom shows the line where the game stops drawing the radar. |
| `RingMode` | `'map'` | Alert rings: `'map'` (pause map only), `'near'` (on the radar while their spot is on it), `false` (untouched) |
| `RingSprites` | `{ 161 }` | Blip sprites that count as rings |
| `HideBars` | `true` | Hide the health and armour bars under the radar |
| `Nudge` | `{ x = 0, y = 0, w = 0, h = 0 }` | Fine-tune the HUD frame over the radar, px at 1080p |
| `Components` | from `frontend.xml` | The game's radar layout; only change if a game update moves the radar |
| `Race.Tilt` | `55` | 3D map: degrees it leans back |
| `Race.Ahead` | `0.70` | 3D map: where the player sits, from the top of the frame |
| `Race.Near`, `Race.Far` | `170`, `420` | 3D map: metres to the frame's side standing still and at full speed |
| `Race.FarSpeed` | `45` | 3D map: m/s that counts as full speed |
| `Race.Perspective` | `2.2` | 3D map: depth (lower = stronger perspective) |
| `Race.BlipRange` | `1500` | 3D map: blips further away than this (m) aren't shown |
| `Race.Rate` | `100` | 3D map: ms between position updates |
| `Race.Route` | `true` | Draw the GPS route |
| `Race.RouteLength`, `Race.RouteStep` | `1500`, `25` | Metres of route drawn ahead, and between its points |
| `Race.GameMapIndoors` | `true` | Switch to the game's radar inside interiors |

### `Config.Nav`
| Key | Default | |
| --- | --- | --- |
| `Enabled` | `true` | Turn-by-turn banner and auto indicators for the whole server |
| `Tick` | `300` | ms between GPS reads while driving to a waypoint |
| `AutoIndicator` | `true` | Allow auto indicators (players can still turn them off) |
| `IndicatorDistance` | `45` | Metres before the turn the indicator comes on |
| `IndicatorTimeout` | `20000` | ms: switched off after this even if the turn never came |
| `ArriveDistance` | `50` | Metres of route left that count as arriving |
| `DistScale` | `'auto'` | The GPS junction distance is metres or tenths of a metre depending on the game build; `'auto'` works it out while driving, or set `1` / `0.1` |
| `Directions` | game codes | Direction code to instruction; `/hudnav` prints the code the game gives right now |

### `Config.Auto`
When Auto icons appear: `health = 100` (below), `hunger = 40`, `thirst = 40` (below),
`stress = 15` (above), `stamina = 95` (below, while in use).

### `Config.SpeedLimits`
| Key | Default | |
| --- | --- | --- |
| `City` | `35` | mph on city streets that match nothing else |
| `Country` | `50` | mph out in the county |
| `Tolerance` | `3` | mph over the limit before the sign flashes |
| `Patterns` | Fwy/Freeway 65, Hwy/Highway/Route 55, Blvd/Boulevard 40 | Matched in order against the street name |
| `Streets` | `{}` | Exact street names, checked first, e.g. `['Vespucci Blvd'] = 35` |

### `Config.Currency`
Symbol in front of amounts (`'$'`).

### Dashboards
| Key | |
| --- | --- |
| `Config.ClassDash` | Dashboard kind per vehicle class (anything not listed is a car) |
| `Config.AutoStyle` | Speedometer Auto picks per vehicle class |
| `Config.AutoStyleEV` | Speedometer for electric vehicles on Auto (`'pro'`) |
| `Config.AutoAirStyle` | Instruments on Auto: `{ plane = 'analogue', heli = 'display' }` |
| `Config.ModelStyle` | Speedometer per model, e.g. `` [`voltic`] = 'digital' `` |
| `Config.ModelDash` | Dashboard kind per model, e.g. `` [`phantom`] = 'truck' `` |
| `Config.ElectricModels` | Model names that get the EV dashboard |

### `Config.Stress`
Same rules and events as qb-hud: `Enabled`, `Chance` per shot, `SpeedBuckled` / `SpeedUnbuckled`
(mph), `MinimumForEffects`, `WhitelistedJobs`, `WhitelistedWeapons`, `NoStressClasses`, and the
blur `Effects` per stress level.

### `Config.Notify`
`Position = 'right'` (or `'left'`), `Length = 5000` ms, `Max = 4`.

### `Config.Tick`
Update rates in ms: `Status = 250`, `Vehicle = 80`, `Air = 50`, `World = 1000`.

---

## 14. For developers

### Exports (client)

```lua
exports['bucky-hud']:ShowPrompt('[E] Refuel', 'left')   -- 'left', 'right', 'top', 'bottom'
exports['bucky-hud']:ShowPrompt({ { key = 'E', label = 'Refuel' }, { key = 'G', label = 'Pay by card' } })
exports['bucky-hud']:PressPrompt()                       -- key press animation, then hides
exports['bucky-hud']:HidePrompt()
exports['bucky-hud']:Notify('Saved', 'success', 5000)    -- or { text = '...', caption = '...' }
```

The same four are available as local client events: `bucky-hud:client:prompt`,
`bucky-hud:client:hidePrompt`, `bucky-hud:client:pressPrompt`, `bucky-hud:client:notify`.

### Chat

Bucky chat answers everything the default chat resource does, under the same names:

| Side | Event / export | |
| --- | --- | --- |
| Client | `chat:addMessage` / `exports['bucky-hud']:addMessage(msg)` | `{ args = { 'Name', 'text' }, color = { r, g, b }, template = '...', params = {...} }` or a plain string |
| Client | `chatMessage` | `(author, { r, g, b }, text)` (old style) |
| Client | `chat:addSuggestion` / `exports['bucky-hud']:addSuggestion(name, help, params)` | `params = { { name = 'id', help = 'Player ID' } }` |
| Client | `chat:addSuggestions`, `chat:removeSuggestion` | A list, or a name |
| Client | `chat:addTemplate`, `chat:clear`, `chat:addMode`, `chat:removeMode` | |
| Client | `exports['bucky-hud']:isChatOpen()` | `true` while the player is typing |
| Server | `exports['bucky-hud']:addMessage([target,] msg)` | To one player or everyone (`-1`) |
| Server | `exports['bucky-hud']:registerMessageHook(fn)` | `fn(source, outMessage, hookRef)`: change, re-route (`setRouting`, `setSeObject`) or `cancel()` a message before it goes out |
| Server | `exports['bucky-hud']:registerMode({ name, displayName, color, seObject, cb })` | A channel players switch to with Tab (on an empty line) or by clicking its chip |
| Server | `chatMessage` (server event) | `(source, author, text)`; cancel it to stop a message (qb-core drops `/commands` this way) |

Scripts that call `exports.chat:...` directly need `exports['bucky-hud']:...` instead; none of the
QBCore resources do.

### Events it listens to (qb-hud names)

| Side | Event | |
| --- | --- | --- |
| Client | `hud:client:UpdateNeeds` | `(hunger, thirst)` |
| Client | `hud:client:UpdateStress` | `(stress)` |
| Client | `hud:client:OnMoneyChange` | `(type, amount, isMinus)`: the +/− lines |
| Client | `hud:client:ShowAccounts` | `('cash' or 'bank')` |
| Client | `seatbelt:client:ToggleSeatbelt`, `seatbelt:client:ToggleCruise` | `(state)` or no argument to toggle |
| Client | `hud:client:UpdateNitrous` | `(level, active)` |
| Client | `hud:client:UpdateHarness` | `(uses)` |
| Client | `qb-admin:client:ToggleDevmode` | |
| Client | `pma-voice:radioActive` | `(talking)` |
| Client | `QBCore:Client:OnPlayerUpdated`, `OnJobUpdate`, `SetDuty` | Money, needs, job and duty |
| Server | `hud:server:GainStress`, `hud:server:RelieveStress` | `(amount)` |

### Fuel

Fuel is read from `bucky-fuel` first, then `LegacyFuel` (`exports[res]:GetFuel(vehicle)`), then
the vehicle's `fuel` state bag, then the game.

---

## 15. The Bucky Ecosystem

Bucky HUD is part of the **Bucky Ecosystem**: scripts that each work on their own and plug into
each other when installed together, running a closed-loop economy where nothing spawns from thin
air. Every product takes labour, raw materials and a supply chain, and every dollar moves through
a central reserve.

| Script | Status | How it meets the HUD |
| --- | --- | --- |
| **Bucky RBI** — central reserve | Live | Government payroll, loans, taxes and fees land in players' accounts and show up as the HUD's +/− bank lines. Public-sector salaries are paid only on duty, and the job line shows duty at a glance. |
| **Bucky Fuel** — 26 player-owned stations | Live | The dashboards read fuel from Bucky Fuel first; its pumps, jerry cans and tankers use the HUD's prompts and notifications. |
| **Bucky HUD** | Live | The shared interface every Bucky script talks through. |
| **Bucky Driving** — manual gearbox | Coming | A mouse-driven gear selector, clutch stalls and rollback on hills. |
| **Supply chain** — farms, warehouses, kitchens | Vision | Player-driven trucks and trains moving goods between them. |

Every Bucky script is built to the same standard: ready for FiveM and FiveM for GTA V Enhanced,
light on the client, heavy work on timers rather than per-frame loops, and no money created from
nothing.

---

## 16. Performance

Bucky HUD is built to stay out of the frame budget:

- **Timers, not frames.** Status every 250 ms, vehicle dashboards every 80 ms (aircraft 50 ms)
  only while seated, street names and waypoint every second (`Config.Tick`).
- **Only changes are sent.** The client compares every value with the last one sent; the
  interface only receives what changed and only redraws what changed.
- **The chat has no per-frame loop.** T is a key mapping; pause and loading screens are checked
  four times a second. Each message is one small DOM node, and the feed keeps the last
  `Config.Chat.MaxMessages`.
- **One small per-frame call** while the radar is showing, to keep the game's health bars hidden
  (the game resets them every frame).
- **The radar mask** is drawn once per session over a few frames, in batches that shrink if the
  frame rate drops. Changing shape redraws only its corners.
- **Light interface.** Needle shadows are flat shapes instead of blur filters, the dial shadow
  doesn't depend on the needles, and sound timers only exist while they're playing.

To check it on your server, open the F8 console and run `resmon 1` and look at the `bucky-hud`
line, on foot and while driving. It is designed to stay well under 0.1 ms.

---

## 17. Troubleshooting

**The minimap is blank or grey.**
Open and close the pause menu once. If it happens every time, run `/hudmapdebug` and check the
F8 line. The radar is refreshed each time it's shown, which fixes the GTA V Enhanced blank radar.

**The minimap is blank with a satellite / custom map pack (lsminimap, atlas maps).**
These packs only stream the zoomed-out tiles, so the radar must stay zoomed out. Set
`Config.Map.Satellite.Enabled = true` (or keep `'auto'` and add the pack to `Resources`; `lsminimap` is
already listed). The F8 console prints `Satellite minimap mode: on`. Remove any `SetRadarZoom` / `SetMapZoomDataLevel`
code from the map pack's own client script (Bucky HUD now holds the zoom).

**The corners don't change when I switch Rounded / Classic.**
The F8 console should print `Radar mask: rounded` or `classic`. If you restarted the resource
many times in one session, reconnect once.

**Blips or a thin line show at a minimap edge.**
Tune `Config.Map.EdgeRoom` for that side: raise it if blips poke out, lower it if a thin empty
line shows.

**Police alert rings spill over the map.**
That's `Config.Map.RingMode = false` or `'near'`. `'map'` (the default) keeps them off the radar.

**Prompts and notifications have the old qb-core look.**
The qb-core patch isn't applied, or qb-core was updated and the patch was lost. See section 2.

**The HUD frame is offset from the radar.**
Use `Config.Map.Nudge` (px at 1080p). `/hudmapdebug` outlines where the HUD thinks the radar is.

**Parts moved after changing resolution.**
That's the screen fence pulling them back on screen. They return to their saved spot when they
fit again; a moved minimap is re-saved inside the screen.

**Messages show twice, or T opens the old chat.**
The default chat is still running. Remove `ensure chat` and set `resources_useSystemChat false` in
server.cfg, then restart the server (or `stop chat`). The server console prints a warning on start while both are running.

**T does nothing.**
Check the key under *Settings → Key Bindings → FiveM → Chat: type a message*. The chat doesn't
open over the HUD menu or the pause menu.

**A script's chat message looks unstyled.**
Custom templates keep their own HTML. The common `chat-message` classes are restyled; other
classes show as the script wrote them.

**Something looks stuck.**
`/resethud` reloads the HUD without restarting the resource.

**Everything is too small or too big.**
Menu → General → HUD size (80–130%), or resize single parts in Edit layout.

---

## 18. Files

```
bucky-hud/
├── fxmanifest.lua
├── config.lua               all settings (this manual, section 13)
├── client/
│   ├── main.lua             settings, profiles, status loop, money, job, menu, commands
│   ├── minimap.lua          radar mask, position, alert rings, street and speed limit loop
│   ├── nav.lua              turn-by-turn directions and auto indicators
│   ├── vehicle.lua          dashboard picking and telemetry
│   ├── stress.lua           stress rules and screen effects
│   ├── prompts.lua          prompt and notification exports
│   └── chat.lua             chat events, exports, T key, suggestions
├── server/
│   ├── main.lua             stress events, qb-hud warning
│   └── chat.lua             chat routing, hooks, modes, joins, /say
└── html/
    ├── index.html
    ├── css/hud.css          HUD, menu, layout editor
    ├── css/dash.css         dashboards
    ├── js/app.js            HUD, menu, layout editor, screen fence, profiles
    ├── js/chat.js           chat feed, input, suggestions, five looks
    └── js/dash.js           dashboard builders
```

Player data is stored in the client's resource KVP: `bucky-hud:settings` and
`bucky-hud:profiles`.

---

## 19. Changelog

### Unreleased

- **Crosshair page** in the menu. Original keeps GTA's own reticle (the default); Dot, Cross,
  T-cross, Plus, Circle and Chevron replace it with a clean one in white, the accent or four
  colours, sized 60-160 %, with an optional outline, shown while aiming or whenever a gun is out.
  Off hides every crosshair. Sniper scopes keep their own; melee weapons never get one.

### 1.2.0
- **Turn by turn:** with a waypoint set, a banner slides in over the minimap (the street card glides up above it) with the next turn and its distance, read from the game's own GPS. Under 25 m it reads *Now*; it also shows *Recalculating* and *Arriving*. Menu: Map → Turn by turn (on by default).
- **Auto indicators:** the driver's indicator comes on before a GPS turn and cancels after it; your own indicator or hazards always win. Menu: Map → Auto indicators (on by default). `Config.Nav` for the server.
- **New looks without cards:** Weapon has its own menu page with five looks (Minimal, Magazine with a tick per round, Bold, Compact, and the original Card) and a proper silhouette per weapon class (pistol, SMG, rifle, shotgun, sniper, MG, launcher, grenade, knife, bat, taser, jerry can; `Config.Weapon.Icons` to change one). Status gains Line, Numeric and Pips; Cash & job gains Minimal, Ledger and Inline; the player ID gains a Minimal look. All the older looks are still there.
- **Fix:** pistols were treated as melee weapons by the weapon card (wrong weapon group), so they showed no ammo. Low ammo is now a quarter of the magazine instead of 3 rounds.
- **Fix:** GTA's own ammo counter (top right) no longer shows with qb-smallresources, which switched it back on every frame; bucky-hud turns that off through its `setDisplayAmmo` export and restores it on stop.
- **Fix:** the menu sidebar scrolls when its tabs don't fit, and the logo tile at the top no longer gets squeezed.
- **Units:** the General → Units setting (was "Speed") switches speeds and every distance between mph / miles / feet and km/h / km / metres.

### 1.1.1
- **Command Argument Fields & Hints:** Chat suggestions now display interactive parameter tags (`[param]`) and dynamic helper text explaining what data to put into each field as you type.
- **Built-in Command Knowledge-Base:** Pre-seeded rich argument metadata and help descriptions for standard inventory (`/giveitem`, `/clearinv`), economy, vehicle, admin, and roleplay commands.
- **Server Suggestions Synchronization:** Added persistent server-side suggestion caching and multi-framework command synchronization (QBCore, ESX, QBX) so players connecting after resource start always receive all registered command parameters.
- **Photo Mode Chat Fix:** Fixed an issue where opening the chat while `/togglehud` was active hid the input box and froze the screen with NUI focus locked. Added global Escape failsafe and automatic focus recovery.

### 1.1.0
- **Multi-Framework Support:** Auto-detection (`Config.Framework = 'auto'`) with native support for QBCore, ESX (Legacy & Modern), and Standalone servers.
- **Server Logo:** Custom watermark logo support (`Config.Logo`) with draggable repositioning, scaling, opacity controls, and full HUD layout editor integration.
- **Dirty / Black Money:** Real-time dirty money account/item tracking across all 5 cash styles, with red banknote styling and `/blackmoney` & `/dirty` commands.
- **Hunger & Thirst Alerts:** Threshold warnings for starving/dehydration with procedural Web Audio stomach growling sound for hunger (no external audio files required).
- **Weapon Information Card:** Dynamic HUD card displaying active weapon name, current clip ammo, reserve ammo, melee indicators, and low-ammo warnings. Native GTA top-right weapon and ammo HUD suppressed.
- **Player Count & ID:** Server ID chip now displays live player count and server capacity (`[ID] [online / max]`).
- **Photo Mode (`/togglehud`):** Full HUD toggle command and keybind to cleanly hide all HUD elements and radar for photography and screenshots.
- **Layout Editor Fixes:** Fixed logo position snapping glitch and zero-width bounding box issues during dragging.

### 1.0.2
- Fixed: after a fresh join the minimap could stay square or in the default spot until the
  resource was restarted. It is now applied again once it first shows in the world.

### 1.0.1
- Shows the selected gear and the gearbox RPM when Bucky Driving is installed.
- The qb-core prompt and notification patch guide is now included in `patches/`.
- `config.lua` stays editable in the escrowed release.

### 1.0.0
- 7 road speedometer styles and 3 aircraft instrument sets, picked per vehicle class, with EV,
  motorbike, truck and boat dashboards.
- Dashboards go dark with the engine off and sweep on start; dial numbers fit every scale;
  rolling drum odometer set into the Analogue and Classic speedo face.
- GTA's own radar with rounded or classic corners, movable and resizable, no health bars, edge
  blips kept inside, alert rings kept off the radar.
- Status icons in 4 styles and 2 shapes, each Always / Auto / Off.
- Cash, bank and job with duty, in 5 looks.
- Prompts and notifications for every QBCore script (with the qb-core patch).
- Layout editor with corner resizing, and a screen fence that keeps everything on screen and
  default spots apart.
- Named profiles with `/hudprofile`.
- Load-in: the HUD waits until the player is in the world (no loading screen, fade or spawn
  camera), reloads everything including the radar, then glides in part by part.
- Player ID chip at the top right.
- Chat replacing the default chat resource, in 5 looks, with command suggestions, history,
  fading messages and full compatibility with its events, exports and templates.
