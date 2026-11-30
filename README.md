# MBTA Green Line Christmas Trolley — `#3656` Type 7 (`v4.0` `1:87` HO Reservoir ↔ Fenway)

A motorized, illuminated, **auto-reversing `1:87` HO-scale ("Hot Wheels width": `9.0"` long × `1.21"` wide × `1.45"` tall)** **MBTA Kinki Sharyo Type 7 (`#3656`)** designed for a **single-extruder Prusa MINI+ (`180 × 180 × 180 mm`)** and **work laser cutter**, running on **100% 3D-printed snap-fit HO plastic track (`38.2"` long — zero metal rails!)** across a **`39" × 9"`** Christmas village credenza!

![Full 38-inch 1:87 HO Reservoir-to-Fenway D-Branch CAD Diorama](renders/11_d_branch_full_diorama_cad.png)

## Highlights (`v4.0`)
- **Goldilocks `1:87` HO Scale:** Exact Hot Wheels car width (`1.21"`), under ⅓ the height of a 12 oz soda can (`1.45"`), leaving **~29 inches (~2.4 ft)** of smooth auto-reversing glide across your credenza.
- **Boston D-Branch 3D-Printed Landmarks (Matched to Real Reservoir & Fenway Photos!):**
  - **Reservoir Stone Tunnel Portal Cave & Barrel-Vault Headhouse:** `#3656` pulls partway *inside* the dark granite tunnel, pauses, rings *"DING-DING!"*, and emerges!
  - **Longwood Stop:** Fenway-style curved cantilevered canopy + MBTA `"T"` lollipop sign (optional `3.2 s` passenger pause!).
  - **Romanticized Fenway / Park Drive Granite-and-Iron Overpass Bridge + Overhead Steel Catenary Gantry + Fenway Station.**
- **100% Hidden Below-Window Electronics + Drag-and-Drop Firmware:** Powered by a tiny metal **`GW1812-N20` double-shaft worm gearmotor** (self-braking, only `10.2 mm` tall — invisible through the laser-cut smoked acrylic windows!), **`Adafruit #3898` slim `400 mAh` LiPo**, and **`Adafruit QT Py SAMD21 (#4600)` + `Charger BFF (#5397)` + `DRV8833 (#3297)`** running zero-IDE CircuitPython [`firmware/green_line_shuttle/code.py`](firmware/green_line_shuttle/code.py) — automatic soft-start, gentle station braking, directional headlight/taillight flipping, and optional onboard **real solenoid brass *"DING-DING!"* bell**!
- **54/54 Verified Watertight STLs:** Every part passes `scripts/verify_stls.py` (`Failures: 0`) and fits the Prusa MINI+ with zero supports!

![1:87 HO Decorated #3656 CAD Render](renders/08_train_decorated_cad.png)

## Companion Kit: MBTA Red Line `#1900` + 4-Pylon Longfellow Bridge w/ Ramps
- **100% Track-Compatible `1:87` HO Heavy-Rail Subway Car (`8.5"` long):** 4-color click-together stainless silver, bold MBTA Red stripe, matte black 3-door window band, and white diffusers — rolls static OR drops onto the exact same `GW1812-N20` + `QT Py` auto-shuttle!
- **Full `36.8"` 4-Pylon Longfellow Bridge with Built-In HO Track Slots & Smooth Graded Approach Ramps:** **ALL 4 iconic granite "Salt-and-Pepper Shaker" pylons** on twin pointed cutwater piers, central ribbed steel arch span, cast-iron balustrade railings, and smooth 2-piece arched approach ramps descending cleanly to `Z = 0` tabletop HO track on both ends!

![MBTA Red Line #1900 Crossing the 4-Pylon Longfellow Salt-and-Pepper Bridge](renders/14_longfellow_bridge_red_line_diorama.png)

---

## Documentation & Build Guides
1. **[`docs/01_PROJECT_PLAN.md`](docs/01_PROJECT_PLAN.md)** — Dec 1–13 Home Bench-Test → **Mon Dec 14 – Wed Dec 16 Office Print & Laser Sprint** → Dec 24 Launch!
2. **[`docs/02_HARDWARE_BOM.md`](docs/02_HARDWARE_BOM.md)** — Verified live Adafruit & Amazon parts, budgets (Tier A/B/C), and filament savings tips.
3. **[`docs/03_POWER_AND_ELECTRONICS.md`](docs/03_POWER_AND_ELECTRONICS.md)** — Complete `QT Py` + `DRV8833` + `GW1812-N20` + optional brass bell wiring & bench test.
4. **[`docs/04_3D_PRINT_PLAN.md`](docs/04_3D_PRINT_PLAN.md)** — 3-day Prusa MINI+ batch plates + 2-minute work laser-cutter instructions.
5. **[`docs/05_ASSEMBLY_GUIDE.md`](docs/05_ASSEMBLY_GUIDE.md)** — Step-by-step 6-Bag LEGO-style assembly manual.
6. **[`docs/06_DECALS_AND_FINISH.md`](docs/06_DECALS_AND_FINISH.md)** — 300-DPI `#3656` decals, backlit signs & Boston station plaques.
7. **[`docs/07_RED_LINE_AND_LONGFELLOW_GUIDE.md`](docs/07_RED_LINE_AND_LONGFELLOW_GUIDE.md)** — Full MBTA Red Line `#1900` subway car & Longfellow ("Salt-and-Pepper") Bridge build manual!
8. **[`docs/08_FILAMENT_POOLING_ESTIMATE.md`](docs/08_FILAMENT_POOLING_ESTIMATE.md)** — Exact sliced **grams per print** for all 50 STLs & office filament spool pooling shopping list!
9. **[`firmware/green_line_shuttle/code.py`](firmware/green_line_shuttle/code.py)** — Drag-and-drop CircuitPython shuttle controller.
10. **[`laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg`](laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg)** (`.dxf` also included) — Ready-to-cut 1:1 mm smoked acrylic windows & shelter windscreens.

## Rebuilding CAD & Verifying STLs
```bash
bash cad/build_all.sh
python3 scripts/verify_stls.py
python3 scripts/generate_laser_files.py
python3 scripts/generate_decals.py
python3 scripts/generate_red_line_decals.py
python3 scripts/render_diagrams.py
```
