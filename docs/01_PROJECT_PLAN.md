# 01 — Project Plan & Dec 14 Office-Return Sprint Schedule (`v4.0` `1:87` HO)

> **Mission:** Build a museum-grade, motorized, auto-reversing **`1:87` HO-scale ("Hot Wheels width": `9.0"` long × `1.21"` wide × `1.45"` tall)** **MBTA Green Line Kinki Sharyo Type 7 (`#3656`)** gliding smoothly across your **`38" × 9"`** Christmas village credenza — emerging out of a 3D-printed **Reservoir Stone Tunnel Portal Cave**, pausing at **Longwood (`"T"` sign)**, gliding under the **romanticized Fenway Stone-and-Iron Overpass Bridge**, and reversing automatically — ready by **Christmas Eve (Dec 24, 2026)** despite being away from the office printer/laser until **Monday, Dec 14**!

---

## Why This Flipped Schedule Works Stress-Free

Because you are **out of the office Nov 30 – Dec 13**, we flip the traditional build order:
1. **Weeks 1–2 at Home (Nov 30 – Dec 13):** Order all electronics/magnets/filament → solder & bench-test the complete **QT Py + DRV8833 + GW1812-N20 motor + directional LEDs + optional brass bell** right on your kitchen table! Flash [`code.py`](../firmware/green_line_shuttle/code.py), cut your 300-DPI decals, and pre-slice all Prusa MINI+ `.bgcode` files onto a USB drive.
2. **Office Sprint (Mon Dec 14 – Wed Dec 16):** Walk into work with your USB stick and run **~17–19 hours of batch prints** on the Prusa MINI+ across **2.5 workdays** + a **2-minute laser cut** for the `1.5 mm` smoked acrylic windows!
3. **Final Snap-Assembly at Home (Thu Dec 17 – Wed Dec 23):** Drop your *already-tested* electronics into the freshly printed shells, snap the 7 HO plastic tracks together, drop in 3 hidden underside magnets, set up **Reservoir Tunnel**, **Longwood**, and **Fenway Bridge**, and launch on your credenza!

---

## Week-by-Week Critical Path (Nov 30 → Dec 24, 2026)

| Window | Location | Milestones & Deliverables | Time Needed |
| :--- | :--- | :--- | :---: |
| **Mon Nov 30 – Tue Dec 1** | Home | **Order Parts** using the interactive Shopping Cart Builder (Adafruit with `OhFudge15` 15% off + Amazon). Optional: ask a coworker to snap a photo of the work filament shelf & laser scrap bin so you only buy missing PLA colors! | 20 min |
| **Wed Dec 2 – Sun Dec 6** | Home | **Packages Arrive + Software Prep:** Plug `QT Py SAMD21 (#4600)` into laptop via USB-C, install CircuitPython, drag-and-drop [`firmware/green_line_shuttle/code.py`](../firmware/green_line_shuttle/code.py) onto `CIRCUITPY`. Download PrusaSlicer and pre-slice the 6 build plates onto a USB drive! | 45 min |
| **Mon Dec 7 – Sun Dec 13** | Home | **Kitchen-Table Electronics Bench Test:** Stack `Charger BFF (#5397)` onto `QT Py`, solder `DRV8833 (#3297)`, `GW1812-N20` worm motor, `14 mm` reed switch, LEDs, and optional `#2776` brass bell. Wave a magnet past the reed switch and watch the motor smoothly brake, pause, ring *"DING-DING!"*, flip headlights/taillights, and reverse! Print & cut [300-DPI decals](../renders/mbta_green_line_decal_sheet_300dpi.png). | 2 hrs |
| **Mon Dec 14** *(Back at Office!)* | Work | **Office Print Sprint Day 1 (Dark Charcoal PLA — ~6.5 hrs):**<br>• Morning plate: `7×` HO straights (`135 mm`) + `2×` bumpers *(2 batches, ~4 hrs)*<br>• Afternoon plate: HO bogies, wheels, Car A & Car B chassis, bellows, bumpers, sign bezels, pantograph, Fenway catenary gantry *(~2.5 hrs)*<br>• **Work Laser Cutter (2 min!):** Cut [`mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg`](../laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg) from `1/16"` (`1.5 mm`) smoked gray cast acrylic! | 15 min hands-on |
| **Tue Dec 15** | Work | **Office Print Sprint Day 2 (Green + White + Silver PLA — ~5.5 hrs):**<br>• Morning (MBTA Green): Car A & B lower bodies + wreath *(~2.2 hrs)*<br>• Midday (Crisp White): `2×` raked upper shells + `2×` `"T"` lollipop signs *(~1.8 hrs)*<br>• Afternoon (Silver/Gray): Car A & B arched roofs + Longwood & Fenway curved shelters *(~1.8 hrs)* | 15 min hands-on |
| **Wed Dec 16** | Work | **Office Print Sprint Day 3 (Boston D-Branch Landmarks — ~6.5 hrs):**<br>• Morning (Stone/Light Gray): **Reservoir Stone Tunnel Cave & Headhouse** + `2×` **Fenway Granite Bridge Piers** *(~4.2 hrs)*<br>• Afternoon (Gray/Green): **Fenway Overpass Girder Deck** + **Reservoir, Longwood & Fenway Platforms** *(~2.3 hrs)* | 15 min hands-on |
| **Thu Dec 17 – Sun Dec 20** | Home | **Final LEGO-Style Snap Assembly & Credenza Tuning:** Follow [`05_ASSEMBLY_GUIDE.md`](05_ASSEMBLY_GUIDE.md), drop tested electronics into Car A & Car B, press 3 hidden magnets under Reservoir/Longwood/Fenway tracks, apply decals & wreath, tune `CRUISE_SPEED` in `code.py` if desired! | 2 hrs |
| **Mon Dec 21 – Thu Dec 24** | Home | **Buffer & Christmas Eve Launch!** 4 full buffer days for any reprint or tweak — then flip the switch ON and watch `#3656` emerge from Reservoir Tunnel past your Christmas village! | Enjoy! |

---

## Quick Decision Checkpoints
- **No `1.5 mm` smoked acrylic at work?** Print `stl/body_white/window_diffuser_strip_x4.stl` in White PLA (adds 12 min on Day 2) — looks great glowing warmly!
- **Skipping the brass bell to simplify?** Leave `BELL_ENABLED = False` in `code.py` — saves ~\$25 and 20 min of soldering while keeping the full auto-reversing shuttle, station stops, and auto-flipping lights!
- **Tight on office printer time Dec 14–16?** Print the **Train + Track first (Days 1–2, ~11 hrs total)** so the motorized trolley runs immediately, then print **Reservoir Tunnel Cave & Fenway Bridge** on Day 3 (or Thursday Dec 17)!
