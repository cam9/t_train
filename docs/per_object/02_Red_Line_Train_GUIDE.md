# 02 — MBTA Red Line Subway Car (`#1900`) Print & Build Guide

> `1:87` HO 4-Color Click-Together Heavy-Rail Car  •  Static Push *OR* Motorized Longfellow Bridge Climber
> **Visual LEGO-Style Manual:** Open **`02_Red_Line_Train_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`51.7 g`** across **`8` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `red_line_lower_silver_x2.stl` | Silver / Light Gray | 2 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `110.5 × 34.7 × 8.2` | `3.9 g` (`7.8 g` tot) |
| `red_line_stripe_red_x2.stl` | MBTA Red (#DA291C) | 2 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `108.0 × 34.5 × 6.7` | `2.6 g` (`5.2 g` tot) |
| `red_line_upper_black_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `108.0 × 34.0 × 13.9` | `4.0 g` (`8.0 g` tot) |
| `red_line_roof_silver_x2.stl` | Silver / Light Gray | 2 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `107.3 × 32.6 × 7.2` | `6.7 g` (`13.4 g` tot) |
| `red_line_bumper_black_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `6.0 × 26.0 × 4.8` | `0.4 g` (`0.8 g` tot) |
| `red_line_chassis_a.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `111.5 × 30.4 × 9.6` | `6.9 g` |
| `red_line_chassis_b.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `106.0 × 30.4 × 5.8` | `7.2 g` |
| `red_line_diffuser_white_x4.stl` | Matte White | 4 | 0.15 mm | 2 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `96.0 × 9.2 × 0.5` | `0.6 g` (`2.4 g` tot) |

### Quick Part Notes
- **`red_line_lower_silver_x2.stl`:** Corrugated stainless-steel lower skirt (2 halves)
- **`red_line_stripe_red_x2.stl`:** Bold MBTA Red wrap stripe w/ embossed 'T' roundels
- **`red_line_upper_black_x2.stl`:** 3-door wrap-around subway window band (2 halves)
- **`red_line_roof_silver_x2.stl`:** Arched stainless roof + HVAC fairing (snap-fit!)
- **`red_line_bumper_black_x2.stl`:** Heavy-rail anti-climbers & WABCO subway couplers
- **`red_line_chassis_a.stl`:** Interlocking front chassis half (LiPo bay)
- **`red_line_chassis_b.stl`:** Interlocking rear chassis half (QT Py / DRV8833 bay)
- **`red_line_diffuser_white_x4.stl`:** 0.5mm translucent interior window glow diffusers

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `red_line_train_windows_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Clear or Frosted Cast Acrylic (`220 × 80 mm`) | RED = Cut (`24 mm/s`, `60%` @ 50W) · GREEN = Ignore/Light Label | `4×` side strips (`96.0×9.2 mm`), `4×` cab panes (`10.6×8.2 mm`), `2×` end-door panes (`7.6×8.2 mm`) |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Print Shared HO Bogies & Wheels (from `01_Green_Line_Train_3656/STLs/`):** For a **$0 static push car**, print `2× bogie_trailing_x2` + `8× idler_wheel_x10` (`+4× Ø2×25 mm` dowel pins, `~9.6 g` Matte Black). For a **motorized Longfellow climber**, print `1× bogie_powered_L/R` + `2× drive_wheel_x2` (w/ `8×1.5 mm` O-rings + `GW1812-N20`) + `1× bogie_trailing_x2` + `6× idler_wheel_x10` (`~9.2 g`).
- [ ] **Step 2 — Interlock Chassis Halves A & B:** Slide `red_line_chassis_a`'s center tongue into `red_line_chassis_b`'s pocket and lock with `1× M3×8 mm` screw & nut. Mount front & rear bogies at `X = ±66 mm` with `M3×12 mm` kingpins (back off `1/4` turn for smooth ramp crests!).
- [ ] **Step 3 — Click the 4-Color Body Stack (Zero Painting!):** Repeat for BOTH car halves: click **Silver Lower** (`red_line_lower_silver_x2`) → **MBTA Red Stripe** (`red_line_stripe_red_x2`) → **Matte Black 3-Door Window Band** (`red_line_upper_black_x2`). Tack inner corner seams with tiny dots of CA gel.
- [ ] **Step 4 — Install Glazing / White Diffusers & Optional LEDs:** Drop `4× red_line_diffuser_white_x4` (OR laser-cut `1.5 mm` acrylic strips secured with **PVA white glue — never CA!**) behind the window cutouts. Optional: tuck `4×` warm-white cabin LEDs + directional end LEDs inside.
- [ ] **Step 5 — Join Halves at Center Door & Snap Removable Silver Roofs:** Mate both body halves cleanly at the center subway door seam, fasten to chassis from underneath (`M2.5×8 mm` screws), snap `red_line_bumper_black_x2` couplers into both noses, slip paper **`ALEWIFE`** / **`ASHMONT`** signs behind the end brows, and click `2× red_line_roof_silver_x2` on by hand (**do NOT glue roofs!**).
- [ ] **Step 6 — Apply Decals & Roll Over Longfellow Bridge:** Print `mbta_red_line_decal_sheet_300dpi.png` at `100%` scale (verify `50.0 mm` bar!), apply MBTA `'T'` roundels & `'1900'` fleet numbers, and place on Longfellow Bridge (`08`) or D-Branch HO track!

---

## 4. Wiring, Electronics & LED Hookups

- **Static Push Mode:** Zero wiring needed — rolls smoothly over Longfellow Bridge (`08`) and all `16.5 mm` HO track (`09`)!
- **Motorized Auto-Shuttle Mode (Charles/MGH ↔ Kendall/MIT):** Uses the **exact same electronics & pinout** as Green Line `#3656` (`QT Py #4600` or `ESP32-S3` + `#5397` Charger BFF + `#3898` slim LiPo + `DRV8833 #3297` + `GW1812-N20` + belly `14 mm` reed switch + `firmware/green_line_shuttle/code.py` with `HAS_MID_MAGNET = False`!).
- **Grade Climbing Margin:** `GW1812-N20` worm gear + silicone O-ring tires climb Longfellow's smooth `7.9%` (`4.5°`) ramp with `4×` traction margin and zero downhill coasting.

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
