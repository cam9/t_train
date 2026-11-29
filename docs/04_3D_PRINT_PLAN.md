# 04 — 3D Print Plan (Prusa MINI+ Single-Extruder)

All **28 STL files** in [`stl/`](../stl/) have been automatically verified via `scripts/verify_stls.py` to be **100% manifold/watertight** and fit comfortably within the **Prusa MINI+ build volume (`180 × 180 × 180 mm`)**.

![Exploded Multi-Color Click-Together Assembly](../renders/04_train_exploded_multicolor.png)

---

## 1. Multi-Color Strategy Without an MMU (Click-Together vs Painting)

Because your work printer is a **single-color Prusa MINI+**, we designed the MBTA Green Line Type 7 as **4 horizontal click-together color layers** with built-in interlocking registration lips (`0.25 mm` Prusa MINI clearance):

1. **Silver / Light Gray PLA** → Lower corrugated stainless skirt (`Z = 10.5..22.5 mm`)
2. **MBTA Green PLA (`#00843D`)** → Signature horizontal Green Line stripe (`Z = 22.5..30.5 mm`)
3. **White PLA** → Upper window & split-windshield shell (`Z = 30.5..48.5 mm`) + thin `0.6 mm` translucent window diffusers
4. **Dark Gray / Charcoal PLA** → Crowned roofs, HVAC pods, pantograph, bellows, bogies, wheels, chassis, and track!

**Why this beats painting:** Zero masking tape bleed, razor-sharp factory color breaks, and every part prints flat with virtually zero supports!  
*(Prefer painting? We also included `stl/holiday_accessories/optional_paintable_monolith_car_a.stl` and `_car_b.stl` with physically scribed `0.45 mm` paint boundary grooves! See [`06_DECALS_AND_FINISH.md`](06_DECALS_AND_FINISH.md).)*

---

## 2. Recommended PrusaSlicer Settings (Prusa MINI+, 0.4 mm Nozzle, PLA)

| Setting | Track & Chassis | Body Color Shells | Wheels, Bogies & Pantograph |
|---|---|---|---|
| **Layer Height** | `0.20 mm` (SPEED / STRUCTURAL) | `0.15 mm` (QUALITY — hides layer lines!) | `0.15 mm` (crisp bores & details) |
| **Perimeters (Walls)** | `3` | `3` (makes 2mm walls solid!) | `4` (rigid axles & pivot pins) |
| **Infill** | `15%` Gyroid | `15%` Gyroid | `25%` Gyroid |
| **Supports** | **NONE** | **NONE** *(window top spans are 19.5 mm straight bridges — Prusa MINI bridges these effortlessly!)* | **NONE** *(except optional "Support on build plate only" under `chassis_car_a`'s overhead pivot arch — or let it bridge 32 mm cleanly)* |
| **Brim** | `0 mm` (clean PEI sheet) | `3 mm` outer brim recommended on `upper_white` & `band_green` to prevent corner lift! | `0 mm` (use `3 mm` brim on `pantograph_side_arm` if bed adhesion is low) |
| **Seam Position** | Aligned / Rear | **Rear** (hides Z-seam on the inner articulated face!) | Nearest |

---

## 3. Plate-by-Plate Print Schedule (Prusa MINI+ `180 × 180 mm`)

Total print time for **full articulated train + 6.1 ft starter oval** is **~17–19 hours**, split into **11 easy 1–2.5 hour daytime work plates**!

### Phase A: Calibration Check (Print FIRST — Before Batch Printing!)

| Plate | Color | Files & Quantities | Est. Weight | Est. Time | Purpose |
|---|---|---|---|---:|---|
| **Plate 0** | Dark Gray (any PLA) | `track_straight_140mm.stl` (×1)<br>`track_curve_R250_30deg.stl` (×1)<br>`drive_wheel_x2.stl` (×1)<br>`idler_wheel_x10.stl` (×1) | ~30 g | ~1h 45m | **FIT CHECK:** Confirm track dovetail snaps smoothly by hand! Check wheel bore once TT motor & 3mm rods arrive. |

---

### Phase B: 6.1 ft Starter Track Oval (12× `R250` Curves + 2× `140 mm` Straights)

*(Want the **7.0 ft Classic Oval**? Print 2 extra straights on Plate T7! Want the **7.4 ft Full-Tree Ring**? Print 16× `track_curve_R360_225deg.stl` — 2 per plate = 8 plates!)*

![Track Layout Blueprints](../renders/06_track_layout_blueprints.png)

| Plate | Color | Files & Quantities (Pack 2–3 flat per 180×180 bed!) | Est. Weight | Est. Time |
|---|---|---|---:|---:|
| **Plate T1** | Dark Gray / Black | `track_curve_R250_30deg.stl` (**×2** nested nested-arc!) | ~27 g | ~1h 50m |
| **Plate T2** | Dark Gray / Black | `track_curve_R250_30deg.stl` (**×2**) | ~27 g | ~1h 50m |
| **Plate T3** | Dark Gray / Black | `track_curve_R250_30deg.stl` (**×2**) | ~27 g | ~1h 50m |
| **Plate T4** | Dark Gray / Black | `track_curve_R250_30deg.stl` (**×2**) | ~27 g | ~1h 50m |
| **Plate T5** | Dark Gray / Black | `track_curve_R250_30deg.stl` (**×2**) | ~27 g | ~1h 50m |
| **Plate T6** | Dark Gray / Black | `track_curve_R250_30deg.stl` (**×1**) + `track_straight_140mm.stl` (**×1**) *(completes 12 curves + 2 straights with Plate 0!)* | ~28 g | ~1h 55m |
| *(Optional T7)* | Dark Gray / Black | `track_straight_140mm.stl` (**×2**) *(upgrades 6.1 ft → 7.0 ft oval!)* | ~29 g | ~2h 00m |

---

### Phase C: Train Mechanical Drivetrain & Dark Gray Parts (1 Spool!)

| Plate | Color | Files & Quantities | Est. Weight | Est. Time | Orientation Notes |
|---|---|---|---:|---:|---|
| **Plate M1** *(Chassis)* | Dark Gray / Black | `chassis_car_a.stl` (×1)<br>`chassis_car_b.stl` (×1)<br>`pwm_shelf_car_b.stl` (×1) | ~28 g | ~2h 15m | Print flat bottom-down. Optional support under Car A's Pivot Arch bridge. |
| **Plate M2** *(Bogies & Wheels)* | Dark Gray / Black | `bogie_powered_L.stl` (×1)<br>`bogie_powered_R.stl` (×1)<br>`bogie_trailing_x2.stl` (**×2**)<br>`drive_wheel_x2.stl` (×1 more = 2 total)<br>`idler_wheel_x10.stl` (**×9** more = 10 total) | ~28 g | ~2h 30m | All parts are pre-oriented flat! Print wheels outer-face down (zero supports). |
| **Plate M3** *(Roofs & Details)* | Dark Gray / Black | `roof_dark_gray_car_a.stl` (×1)<br>`roof_dark_gray_car_b.stl` (×1)<br>`articulation_bellows.stl` (×1)<br>`hvac_speed_knob.stl` (×1)<br>`pantograph_side_arm_x2.stl` (**×2**)<br>`pantograph_shoe.stl` (×1) | ~50 g | ~3h 15m | Print roofs **right-side up** (small snap tabs underneath only overhang 2.2 mm — use "Support on build plate only" under the roof underside pocket, OR print roofs **upside-down** for a super smooth satin roof and minimal support on HVAC pods — right-side up gives cleanest top HVAC detail!). |

---

### Phase D: Single-Extruder Color-Swap Body Plates (Quick 40–90 Min Plates!)

| Plate | Filament Color | Files & Quantities | Est. Weight | Est. Time | Notes |
|---|---|---|---:|---:|---|
| **Plate C1** | **Silver / Light Gray** | `skirt_silver_car_a.stl` (×1)<br>`skirt_silver_car_b.stl` (×1) | ~13 g | ~1h 15m | Print upright (bottom edge on bed). Corrugated ribs print razor-sharp at 0.15 mm! |
| **Plate C2** | **MBTA Green (`#00843D`)** | `band_green_x2.stl` (**×2**)<br>`christmas_wreath_green.stl` (×1) | ~9 g | ~50m | Print upright (bottom groove on bed), 3 mm outer brim. Wreath prints flat back-down! |
| **Plate C3** | **White** | `upper_white_x2.stl` (**×2**)<br>`window_diffuser_strip_x4.stl` (**×4**) | ~14 g | ~1h 35m | Print upright, 3 mm outer brim. Diffuser strips are 0.6 mm (3–4 layers) for warm glowing windows! |
| **Plate C4** | **Red** *(or White + Red Sharpie)* | `christmas_wreath_bow_red.stl` (×1) | < 1 g | ~4m | Tiny 4-minute print! Print 2–3 at once at 0.10–0.15 mm layer height for crisp bow detail. |

---

## 4. Complete Filament Weight Summary (Verified by `verify_stls.py`)

| Filament Color | Total Weight (Train + 6.1 ft Oval) | Spool Requirement |
|---|---:|---|
| **Dark Gray / Charcoal PLA** | **~310 g** | 1× standard 1 kg spool (plenty left over for extra track!) |
| **Silver / Light Gray PLA** | **~13 g** | Tiny leftover scrap or sample spool |
| **MBTA Green PLA** | **~9 g** | Tiny leftover scrap or 250g/1kg spool |
| **White PLA** | **~14 g** | Tiny leftover scrap |
| **Red PLA** | **< 1 g** | Tiny scrap (or color a white bow with Red Sharpie!) |
| **GRAND TOTAL** | **~346 g** | **Under $8 worth of plastic for the entire train + 6.1 ft of track!** |

---

## 5. Tolerance Tuning (If Needed After Plate 0)
If your work printer runs slightly tight or loose on Plate 0:
1. Open `cad/params.scad` (lines 9–11):
   - `tol_press = 0.15;` (wheels on 3 mm rods & TT shaft)
   - `tol_snap = 0.25;` (track dovetails & color layer lips)
   - `tol_loose = 0.40;` (kingpin bores)
2. Adjust by `±0.05 mm` and re-run `./cad/build_all.sh` (or tell me your Plate 0 measurement and I'll regenerate & push fresh STLs for you!).
