# 04 — 3D Print Plan: Pininfarina MBTA Type 8 (Prusa MINI+ Single-Extruder)

All **34 STL files** in [`stl/`](../stl/) have been automatically verified via `scripts/verify_stls.py` to be **100% manifold/watertight** and fit comfortably within the **Prusa MINI+ build volume (`180 × 180 × 180 mm`)**.

![Exploded Pininfarina Type 8 Multi-Color Kit](../renders/04_train_exploded_multicolor.png)

---

## 1. Single-Extruder Pininfarina Multi-Color Strategy (Zero Painting Required!)

We engineered the **Pininfarina MBTA AnsaldoBreda Type 8** (`Mc-T-Mc` 3-section articulated car) as a **snap/click-together multi-color kit** using only **3 primary PLA colors** (+ tiny white diffuser strips & red bow):

1. **Metallic Silver / Light Gray PLA** → Sculpted tumblehome upper side bodies (`A`, `C`, `B`) with Pininfarina's stepped beltline crease + aerodynamic trapezoidal wedge roof HVAC cowls!
2. **MBTA Green PLA (`#00843D`)** → Lower green skirts (with angled wheel-well fenders) + **iconic sculpted Pininfarina Green Trapezoid Nose Prows** + optional holiday wreath!
3. **Dark Charcoal / Black PLA** → **Sculpted Pininfarina Cab Face Masks** (panoramic windshield, wiper, 6 quad-pod light bezels, curved sign brow, Tomlinson coupler) + **3-bar louvered roof cowl grilles** + **single-arm European Z-pantograph** + **2× accordion bellows** + **HVAC speed knob** + **chassis, bogies, wheels & track**!
4. **White PLA** *(~3 g)* → Ultra-thin `0.6 mm` translucent window diffuser strips so warm interior LEDs glow evenly!
5. **Red PLA** *(optional `< 1 g`)* → Holiday wreath bow (or color a white bow with Red Sharpie!).

---

## 2. Recommended PrusaSlicer Settings (Prusa MINI+, 0.4 mm Nozzle, PLA)

| Setting | Track & Chassis | Silver Bodies, Green Skirts & Nose Prows | Dark Cab Masks, Wheels, Bogies & Z-Pantograph |
|---|---|---|---|
| **Layer Height** | `0.20 mm` (STRUCTURAL) | `0.15 mm` (QUALITY — silky Pininfarina curves!) | `0.15 mm` (`0.12 mm` optional on `nose_prow` & `cab_face`!) |
| **Perimeters (Walls)** | `3` | `3` (makes 2mm walls solid!) | `4` (rigid axles, kingpins & pantograph) |
| **Infill** | `15%` Gyroid | `15%` Gyroid | `25%` Gyroid |
| **Supports** | **NONE** | **NONE** *(rounded windows bridge cleanly on Prusa MINI+; use "Support on build plate only" under `roof_silver` underside pocket if desired)* | **NONE** *(`cab_face_dark_gray` prints flat back-down with zero supports!)* |
| **Brim** | `0 mm` (clean PEI sheet) | `3 mm` outer brim on `body_silver_end` & `skirt_green_end` to prevent corner lift | `0 mm` (`3 mm` brim on `pantograph_z_arm` for clean bed hold) |
| **Seam Position** | Aligned / Rear | **Rear** (tucks Z-seam onto the inner articulated bulkhead!) | Nearest |

---

## 3. Plate-by-Plate Print Schedule (Prusa MINI+ `180 × 180 mm`)

Because the 3-section Type 8 splits into compact **`117.5 mm` end sections + `52 mm` center section**, **BOTH end shells fit side-by-side on a single Prusa MINI+ plate!**

### Phase A: Calibration Check (Print FIRST — 90 min!)

| Plate | Color | Files & Quantities | Est. Weight | Est. Time | Purpose |
|---|---|---|---|---:|---|
| **Plate 0** | Dark Charcoal | `track/track_straight_140mm.stl` (×1)<br>`track/track_curve_R250_30deg.stl` (×1)<br>`drivetrain_and_chassis/drive_wheel_x2.stl` (×1)<br>`drivetrain_and_chassis/idler_wheel_x10.stl` (×1) | ~30 g | ~1h 45m | **FIT CHECK:** Confirm track dovetail snaps smoothly by hand before batch-printing all 12 curves! |

---

### Phase B: 6.1 ft Starter Track Oval (12× `R250` Curves + 2× `140 mm` Straights)

*(Upgrade to **7.0 ft Oval** by printing 2 extra straights; or print 16× `track_curve_R360_225deg.stl` for the **7.4 ft Full-Tree Ring**!)*

![Track Layout Blueprints](../renders/06_track_layout_blueprints.png)

| Plate | Color | Files & Quantities (2 curves nested per 180×180 bed) | Est. Weight | Est. Time |
|---|---|---|---:|---:|
| **Plates T1 – T5** | Dark Charcoal | `track/track_curve_R250_30deg.stl` (**×2 per plate**, 5 plates = 10 curves) | ~27 g each | ~1h 50m each |
| **Plate T6** | Dark Charcoal | `track/track_curve_R250_30deg.stl` (**×1**) + `track/track_straight_140mm.stl` (**×1**) *(completes 12 curves + 2 straights with Plate 0!)* | ~28 g | ~1h 55m |

---

### Phase C: Dark Charcoal Mechanicals & Pininfarina Trim (1 Spool!)

| Plate | Color | Files & Quantities | Est. Weight | Est. Time | Orientation Notes |
|---|---|---|---:|---:|---|
| **Plate M1** *(Chassis)* | Dark Charcoal | `drivetrain_and_chassis/chassis_car_a.stl` (×1)<br>`drivetrain_and_chassis/chassis_center_c.stl` (×1)<br>`drivetrain_and_chassis/chassis_car_b.stl` (×1)<br>`drivetrain_and_chassis/pwm_shelf_car_b.stl` (×1) | ~30 g | ~2h 15m | Print flat bottom-down. Optional support under Car A's Pivot Arch bridge. |
| **Plate M2** *(Bogies & Wheels)* | Dark Charcoal | `drivetrain_and_chassis/bogie_powered_L.stl` (×1)<br>`drivetrain_and_chassis/bogie_powered_R.stl` (×1)<br>`drivetrain_and_chassis/bogie_trailing_x2.stl` (**×2**)<br>`drivetrain_and_chassis/drive_wheel_x2.stl` (×1 more)<br>`drivetrain_and_chassis/idler_wheel_x10.stl` (**×9** more) | ~28 g | ~2h 30m | All pre-oriented flat! Zero supports. |
| **Plate M3** *(Pininfarina Trim)* | Dark Charcoal | `body_dark_charcoal/cab_face_dark_gray_car_a.stl` (×1)<br>`body_dark_charcoal/cab_face_dark_gray_car_b.stl` (×1)<br>`body_dark_charcoal/roof_grille_dark_gray_x2.stl` (**×2**)<br>`body_dark_charcoal/articulation_bellows_x2.stl` (**×2**)<br>`body_dark_charcoal/hvac_speed_knob.stl` (×1)<br>`body_dark_charcoal/pantograph_z_arm.stl` (×1)<br>`body_dark_charcoal/pantograph_shoe.stl` (×1) | ~24 g | ~2h 10m | Cab faces & Z-pantograph are pre-oriented flat — zero supports, ultra-crisp 6-pod headlights & wiper! |

---

### Phase D: Single-Extruder Color-Swap Body Plates (Silver, MBTA Green, White/Red!)

| Plate | Filament Color | Files & Quantities | Est. Weight | Est. Time | Notes |
|---|---|---|---:|---:|---|
| **Plate C1** *(Silver Bodies)* | **Metallic Silver / Light Gray** | `body_silver/body_silver_end_x2.stl` (**×2**)<br>`body_silver/body_silver_center.stl` (×1) | ~24 g | ~2h 10m | Print upright at `0.15 mm` with `3 mm` brim. Stepped Pininfarina shoulder crease & rounded windows print super sharp! |
| **Plate C2** *(Silver Roof Cowls)* | **Metallic Silver / Light Gray** | `body_silver/roof_silver_car_a.stl` (×1)<br>`body_silver/roof_silver_car_b.stl` (×1)<br>`body_silver/roof_silver_center.stl` (×1) | ~48 g | ~3h 00m | Print right-side up with "Support on build plate only" under underside ceiling pocket for super clean angled wedge HVAC cowls! |
| **Plate C3** *(MBTA Green)* | **MBTA Green (`#00843D`)** | `body_green/skirt_green_end_x2.stl` (**×2**)<br>`body_green/skirt_green_center.stl` (×1)<br>`body_green/nose_prow_green_car_a.stl` (×1)<br>`body_green/nose_prow_green_car_b.stl` (×1)<br>`body_green/christmas_wreath_green.stl` (×1) | ~22 g | ~1h 40m | **ALL MBTA GREEN PARTS ON ONE PLATE!!** Nose prows print flat back-down for ultra-smooth Italian slopes! |
| **Plate C4** *(Diffusers & Bow)* | **White** *(+ Red scrap)* | `body_white_and_holiday/window_diffuser_end_x4.stl` (**×4**)<br>`body_white_and_holiday/window_diffuser_center_x2.stl` (**×2**)<br>`body_white_and_holiday/christmas_wreath_bow_red.stl` (×1 — color w/ Red Sharpie or swap red filament!) | ~4 g | ~18m | Translucent 0.6 mm white strips make the warm cabin LEDs glow like real evening trolley windows! |

---

## 4. Complete Filament Weight Summary

| Filament Color | Total Weight (Pininfarina Type 8 + 6.1 ft Oval) | Spool Requirement |
|---|---:|---|
| **Dark Charcoal / Black PLA** | **~275 g** | 1× 1 kg spool (plenty left over for extra track!) |
| **Metallic Silver / Light Gray PLA** | **~72 g** | ~75 g (Silky/Galaxy Silver PLA looks INCREDIBLE on the Type 8!) |
| **MBTA Green PLA (`#00843D`)** | **~22 g** | Small sample or partial spool |
| **White PLA** | **~4 g** | Tiny leftover scrap |
| **Red PLA** *(optional)* | **< 1 g** | Scrap or Red Sharpie |
| **GRAND TOTAL** | **~374 g** | **Under $9 worth of plastic for the entire 3-section Pininfarina train + 6.1 ft track!** |
