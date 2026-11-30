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
- **37/37 Verified Watertight STLs:** Every part passes `scripts/verify_stls.py` (`Failures: 0`) and fits the Prusa MINI+ with zero supports!

![1:87 HO Decorated #3656 CAD Render](renders/08_train_decorated_cad.png)

---

## Documentation & Build Guides
1. **[`docs/01_PROJECT_PLAN.md`](docs/01_PROJECT_PLAN.md)** — Dec 1–13 Home Bench-Test → **Mon Dec 14 – Wed Dec 16 Office Print & Laser Sprint** → Dec 24 Launch!
2. **[`docs/02_HARDWARE_BOM.md`](docs/02_HARDWARE_BOM.md)** — Verified live Adafruit & Amazon parts, budgets (Tier A/B/C), and filament savings tips.
3. **[`docs/03_POWER_AND_ELECTRONICS.md`](docs/03_POWER_AND_ELECTRONICS.md)** — Complete `QT Py` + `DRV8833` + `GW1812-N20` + optional brass bell wiring & bench test.
4. **[`docs/04_3D_PRINT_PLAN.md`](docs/04_3D_PRINT_PLAN.md)** — 3-day Prusa MINI+ batch plates + 2-minute work laser-cutter instructions.
5. **[`docs/05_ASSEMBLY_GUIDE.md`](docs/05_ASSEMBLY_GUIDE.md)** — Step-by-step 6-Bag LEGO-style assembly manual.
6. **[`docs/06_DECALS_AND_FINISH.md`](docs/06_DECALS_AND_FINISH.md)** — 300-DPI `#3656` decals, backlit signs & Boston station plaques.
7. **[`firmware/green_line_shuttle/code.py`](firmware/green_line_shuttle/code.py)** — Drag-and-drop CircuitPython shuttle controller.
8. **[`laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg`](laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg)** (`.dxf` also included) — Ready-to-cut 1:1 mm smoked acrylic windows & shelter windscreens.

## Rebuilding CAD & Verifying STLs
```bash
bash cad/build_all.sh
python3 scripts/verify_stls.py
python3 scripts/generate_laser_files.py
python3 scripts/generate_decals.py
python3 scripts/render_diagrams.py
```
