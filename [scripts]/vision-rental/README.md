# vision-rental v2 — Capsule Rental

A capsule-style vehicle rental station built into the ground, with an animated capsule + kiosk model, a **real in-world tablet (DUI)** on the kiosk screen and an in-game admin creator.
Everything is in this one resource: the models are in `stream/`, so no other resource is needed. By **Vision Development**.
It works with QBCore / Qbox / ESX / standalone (detected automatically) and needs **oxmysql** and **OneSync**.

## How it works (player)
1. Walk up to the kiosk and press **E**. The tablet opens on screen and you use it with the mouse (ESC / BACKSPACE = exit).
2. Pick a car, a plan (duration) and Cash or Bank → **Reserve & Pay**.
3. Walk to the capsule bay. **It opens automatically**: the capsule rises out of the ground with the car on the platform and the walls slide down.
   **The timer starts only at handover.**
4. Return: park on any capsule platform, step out, then press **E** beside the bay. The capsule takes the car down.
   If the car isn't damaged, your deposit is refunded.
5. Disconnect or server restart? **The rental keeps running** (the time also runs while you're offline). If the car is lost, use **Recover Vehicle** on the tablet (`Config.RecoverFee`).
6. You get a warning before expiry, and the car is removed when the time runs out.

## Admin — `/rentalcreator`
- **+ New Station** → name
- **Place Capsule**: a ghost capsule + kiosk follows you. **Arrow keys** rotate it, **G** flips the kiosk side, **E** places it and **BACKSPACE** cancels. It turns red on uneven ground or if the space is blocked.
- **Kiosk Side**: kiosk to the left or right of the capsule. The tablet is on the kiosk, so there's nothing else to place.
- Light strip colour, blip, enable/disable → **Create Station** → **Vehicles** tab → add cars
- **Edit Nearest Station**: selects the closest station
- Delete / Teleport / Edit — everything works in-game

## Install
```
ensure oxmysql
ensure qb-core        # or qbx_core / es_extended
ensure vision-rental
```
Admin ace (optional): `add_ace group.admin vision-rental.admin allow`

The tables are created automatically: `vision_capsule_stations`, `vision_capsule_vehicles`, `vision_capsule_rentals`.
(The v1 `vision_rental_*` tables are no longer used, so you can drop them.)

## Tuning (config.lua)
- `Config.Capsule.Model`: default side, animation speed, `ZOffset`, `CloseDelay`, `MaxSlope`, kiosk screen (`Screen`)
- `Config.Capsule`: sounds, smoke, and the old drawn capsule (used only if `Model.Enabled = false` or the models fail to load)
- `Config.Durations`, `Config.RecoverFee`, `Config.PendingTimeout`, `Config.LightColors`
- Keys/Fuel: edit the `Config.GiveKeys` / `Config.SetFuel` functions

**Debug:** standing next to a capsule, `/rentalcapsule 0..600` jumps the animation to that frame (0 = closed, 300 = open), `/rentalcapsule screen` shows the kiosk screen outline, and `/rentalcapsule off` goes back to normal.

**Note:** the models are named `vision_capsule_*`, so this works alongside other capsule resources (e.g. ones using the `ninelabs_capsule_*` models) without any conflict.
