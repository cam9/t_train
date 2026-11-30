# 03 — Power, Auto-Reversing Shuttle Electronics & Brass Bell (`v4.0` `1:87` HO)

> **100% Hidden Below the Window Line!** Every electronic component sits flat on the `1:87` HO chassis decks (`Z < 19 mm`) behind the MBTA Green lower body, leaving all smoked cabin windows wide open for warm Christmas glow!

![v4.0 Auto-Shuttle & Brass Bell Wiring Schematic](../renders/07_wiring_schematic.png)

---

## 1. Power & Charging Architecture (`Adafruit #3898` + `#5397`)
- **Battery:** `Adafruit #3898` Slim `3.7V 400 mAh` LiPo (`36 × 17 × 7.8 mm`) sits flat in Car A's rear floor cradle.
- **Charger & Master Switch:** `Adafruit #5397` LiPo Charger BFF solders directly onto the back of `Adafruit QT Py SAMD21 (#4600)` in Car B's front bay (`22 × 18 × 10 mm` stacked).
- **1-Plug USB-C Charging & Coding:** Car B's floor has a belly access hatch directly under the QT Py — plug in any USB-C cable from underneath to recharge the battery *or* drag-and-drop tweaks to `code.py` without opening the shell!
- **Estimated Runtime:** `GW1812-N20` at ~55–65% PWM (`~90 mA`) + QT Py (`~15 mA`) + LEDs (`~45 mA`) ≈ **`150 mA` average** → **`~2.5 hours`** of continuous holiday running per USB-C charge.

---

## 2. Auto-Reversing Motor Drive (`QT Py #4600` + `DRV8833 #3297` + `GW1812-N20`)
- **`GW1812-N20` Double-Shaft Right-Angle Metal Worm Gearmotor (`12V 200RPM` or `381RPM`, runs smoothly on `3.7V–5V`):**
  - Gearbox is only `18.1 × 12.0 × 10.2 mm` with twin `Ø3.0 mm` steel D-shafts exiting both sides straight into our 3D-printed `11.6 mm` HO drive wheels (zero printed gears!).
  - **Worm-Gear Self-Braking Bonus:** When `DRV8833` ramps PWM smoothly down to `0%`, the worm gear stops dead on the mark right beside the Reservoir, Longwood, and Fenway platforms without coasting!
- **`DRV8833` Connections:**
  - `VMOT` ← `BAT+` (`3.7V` from Charger BFF `BAT` pad), `GND` ← `GND`
  - `SLP` ← `3V` (on QT Py — **required** to wake the DRV8833 chip!)
  - `AIN1` ← QT Py `A2` (hardware PWM), `AIN2` ← QT Py `A3` (hardware PWM)
  - `AOUT1` & `AOUT2` → `GW1812-N20` motor leads (routed through the center bellows wire tunnel!)

---

## 3. Station Stop Sensing (Belly `14 mm` Glass Reed Switch + 3 Hidden Track Magnets)
- Press one `14 mm` normally-open (NO) glass reed switch into the recessed belly pocket underneath Car A's floor (`X = +25..+41 mm`), wiring its two leads to **QT Py `A1`** and **`GND`**.
- Press `6 × 2 mm` (or `5 × 2 mm`) neodymium disc magnets into the built-in underside pockets of:
  1. **Track #1 (`X = 111 mm`)** → Stops `#3656` with its nose partway inside **Reservoir Tunnel Cave**!
  2. **Track #4 (`X = 67.5 mm`, optional)** → Brief `3.2 s` mid-line passenger pause at **Longwood**!
  3. **Track #7 (`X = 24 mm`)** → Stops `#3656` cleanly at **Fenway Station** after rolling under the Fenway Bridge!

---

## 4. Auto-Flipping Directional Headlights, Taillights & Warm Cabin Glow
- **Inbound Lights (`QT Py TX` → `220 Ω` resistors):** `2× 3 mm` Warm-White LEDs in Car A lower headlight pods + `2× 1.8 mm` Red LEDs in Car B upper marker pods.
- **Outbound Lights (`QT Py RX` → `220 Ω` resistors):** `2× 3 mm` Warm-White LEDs in Car B lower headlight pods + `2× 1.8 mm` Red LEDs in Car A upper marker pods.
- **Always-On Holiday Cabin Glow (`QT Py 3V` → `220 Ω` resistors):** `2× 3 mm` Warm-White LEDs tucked under Car A's roof + `2× 3 mm` Warm-White LEDs under Car B's roof (also backlights `"D RESERVOIR"` & `"D FENWAY"`!).

---

## 5. Optional Real Solenoid Brass *"DING-DING!"* Bell (Car B Rear Bay)
- **Chain:** `BAT+ (3.7V)` → **`Adafruit MiniBoost 5V (#4654)`** (`5.2V @ 1A`) → **`Adafruit STEMMA MOSFET (#5648)`** (built-in `1N4007` flyback diode!) → **`Adafruit 5V Mini Solenoid (#2776)`** aimed `1.5 mm` from the rim of a **`Ø22 mm` solid brass mini bike bell dome** mounted on `bell_solenoid_mount_car_b_optional.stl`.
- **Trigger:** Connect `#5648` `SIG` pin to **QT Py `MOSI`**. Whenever `#3656` is about to depart Reservoir Tunnel or Fenway Station, [`code.py`](../firmware/green_line_shuttle/code.py) fires two crisp `38 ms` pulses spaced `220 ms` apart: ***"DING — DING!"***
- *(Want an even louder brass trolley gong? Tuck a `Ø33 mm` `Mirrycle Incredibell` dome + solenoid into the hollow rear cavern of `station_reservoir_tunnel_cave.stl`!)*

---

## 6. Kitchen-Table Bench Test (Do This Dec 7–13 Before Returning to the Office!)
1. Flash CircuitPython onto `QT Py SAMD21` and copy [`firmware/green_line_shuttle/code.py`](../firmware/green_line_shuttle/code.py) onto `CIRCUITPY`.
2. Solder & connect everything on your table with `120 mm` flexible `28 AWG` silicone leads across the middle gap.
3. Flip the Charger BFF switch **ON**: motor spins forward smoothly, `TX` headlights glow!
4. Wave a magnet past the glass reed switch once (**Longwood** 3.2s pause + single *"DING!"*), then wave it a second time (**Fenway** 5s pause → lights flip to `RX` → *"DING-DING!"* → motor smoothly reverses!).
5. Ready for instant drop-in on Dec 17 once your office prints come off the Prusa MINI+!
