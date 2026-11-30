# 04 — 3D Print Plan: MBTA Type 7 (#3656) (Prusa MINI+ Single-Extruder)

All **30 STL files** in [`stl/`](../stl/) have been automatically verified via `scripts/verify_stls.py` to be **100% manifold/watertight** and fit comfortably within the **Prusa MINI+ build volume (`180 × 180 × 180 mm`)**.

![Exploded #3656 Multi-Color Click-Together Kit](../renders/04_train_exploded_multicolor.png)

---

## 1. Single-Extruder `#3656` Multi-Color Strategy (Zero Painting Required!)

We split the photorealistic **MBTA Kinki Sharyo Type 7 (`#3656`)** along its exact real-world livery seams so your single-extruder Prusa MINI+ delivers **razor-sharp, factory-crisp colors with zero masking or painting**:

1. **MBTA Green PLA (`#00843D`)** → Full lower car body (`Z = 10.2 .. 28.0 mm`) with rounded wrap-around corners, vertically stacked headlight pods, side intake louvers, and optional holiday wreath!
2. **Crisp White PLA** → `7°` raked upper window band (`Z = 28.0 .. 43.2 mm`) with photo-exact asymmetric doors/windows, rounded split windshields, top-mounted twin wipers, and `0.6 mm` translucent window diffusers!
3. **Silver / Light Blue-Gray PLA** → Smoothly arched streamlined Type 7 roofs (`Z = 43.2 .. 51.2 mm`) with rounded forehead brows and circular condenser HVAC shrouds!
4. **Dark Charcoal / Black PLA** → Snap-in curved destination sign pods (`×2`), ribbed anti-climber bumpers + couplers (`×2`), slanted roof louver panels (`×2`), single-arm Z-pantograph, arched center bellows, disguised HVAC fan speed knob, chassis, bogies, wheels & track!
5. **Red PLA** *(optional `< 1 g`)* → Holiday wreath bow (or Red Sharpie on a white bow!).

---

## 2. Recommended PrusaSlicer Settings (Prusa MINI+, 0.4 mm Nozzle, PLA)

| Setting | Track & Chassis | Green Lower Bodies, White Windows & Arched Silver Roofs | Dark Charcoal Trim, Bogies & Wheels |
|---|---|---|---|
| **Layer Height** | `0.20 mm` (STRUCTURAL) | `0.15 mm` (QUALITY — **enable Variable Layer Height** on the curved Silver Roof top arch for glass-smooth curves!) | `0.15 mm` |
| **Perimeters (Walls)** | `3` | `3` (makes 2mm walls solid!) | `4` (rigid axles, kingpins & Z-pantograph) |
| **Infill** | `15%` Gyroid | `15%` Gyroid | `25%` Gyroid |
| **Supports** | **NONE** | **NONE** on Green/White bodies (`3 mm` outer brim recommended). Use **"Support on build plate only"** under the Silver Roof underside ceiling pocket! | **NONE** (all trim, bumpers, sign pods, bogies & Z-pantograph print flat!) |
| **Seam Position** | Aligned / Rear | **Rear** (tucks Z-seam cleanly onto the inner bellows end!) | Nearest |

---

## 3. Plate-by-Plate Print Schedule (Prusa MINI+ `180 × 180 mm`)

### Phase A: Calibration Check (Print FIRST — 90 min!)

| Plate | Color | Files & Quantities | Est. Weight | Est. Time | Purpose |
|---|---|---|---|---:|---|
| **Plate 0** | Dark Charcoal | `track/track_straight_140mm.stl` (×1)<br>`track/track_curve_R250_30deg.stl` (×1)<br>`drivetrain_and_chassis/drive_wheel_x2.stl` (×1)<br>`drivetrain_and_chassis/idler_wheel_x10.stl` (×1) | ~30 g | ~1h 45m | **FIT CHECK:** Confirm track dovetail snaps smoothly before batch-printing all 12 curves! |

---

### Phase B: 6.1 ft Starter Track Oval (12× `R250` Curves + 2× `140 mm` Straights)

![Track Layout Blueprints](../renders/06_track_layout_blueprints.png)

| Plate | Color | Files & Quantities (2 curves nested per 180×180 bed) | Est. Weight | Est. Time |
|---|---|---|---:|---:|
| **Plates T1 – T5** | Dark Charcoal | `track/track_curve_R250_30deg.stl` (**×2 per plate**, 5 plates = 10 curves) | ~27 g each | ~1h 50m each |
| **Plate T6** | Dark Charcoal | `track/track_curve_R250_30deg.stl` (**×1**) + `track/track_straight_140mm.stl` (**×1**) *(completes 12 curves + 2 straights with Plate 0!)* | ~28 g | ~1h 55m |

---

### Phase C: Dark Charcoal Mechanicals & Snap-In Trim (1 Spool!)

| Plate | Color | Files & Quantities | Est. Weight | Est. Time |
|---|---|---|---:|---:|
| **Plate M1** *(Chassis)* | Dark Charcoal | `drivetrain_and_chassis/chassis_car_a.stl` (×1)<br>`drivetrain_and_chassis/chassis_car_b.stl` (×1)<br>`drivetrain_and_chassis/pwm_shelf_car_b.stl` (×1) | ~28 g | ~2h 15m |
| **Plate M2** *(Bogies & Wheels)* | Dark Charcoal | `drivetrain_and_chassis/bogie_powered_L.stl` (×1)<br>`drivetrain_and_chassis/bogie_powered_R.stl` (×1)<br>`drivetrain_and_chassis/bogie_trailing_x2.stl` (**×2**)<br>`drivetrain_and_chassis/drive_wheel_x2.stl` (×1 more)<br>`drivetrain_and_chassis/idler_wheel_x10.stl` (**×9** more) | ~28 g | ~2h 30m |
| **Plate M3** *(Trim & Bellows)* | Dark Charcoal | `body_dark_charcoal/articulation_bellows.stl` (×1)<br>`body_dark_charcoal/sign_bezel_dark_gray_x2.stl` (**×2**)<br>`body_dark_charcoal/bumper_dark_gray_x2.stl` (**×2**)<br>`body_dark_charcoal/roof_panel_dark_gray_x2.stl` (**×2**)<br>`body_dark_charcoal/hvac_speed_knob.stl` (×1)<br>`body_dark_charcoal/pantograph_z_arm.stl` (×1)<br>`body_dark_charcoal/pantograph_shoe.stl` (×1)<br>`body_dark_charcoal/mirror_dark_gray_x4.stl` (**×4**, optional) | ~12 g | ~1h 25m |

---

### Phase D: Single-Extruder Color-Swap Body Plates (MBTA Green, White, Silver Roof!)

| Plate | Filament Color | Files & Quantities | Est. Weight | Est. Time | Notes |
|---|---|---|---:|---:|---|
| **Plate C1** *(Green Lower Bodies)* | **MBTA Green (`#00843D`)** | `body_green/body_green_car_a.stl` (×1)<br>`body_green/body_green_car_b.stl` (×1)<br>`holiday_accessories/christmas_wreath_green.stl` (×1) | ~17 g | ~1h 40m | Print upright (`3 mm` outer brim). Smooth rounded corners, panel lines & stepped headlight bezels print super sharp! |
| **Plate C2** *(White Window Shells)* | **Crisp White** | `body_white/body_white_upper_x2.stl` (**×2**)<br>`body_white/window_diffuser_strip_x4.stl` (**×4**) | ~12 g | ~1h 35m | Print upright (`3 mm` outer brim). Identical STL rotated 180° gives photo-exact `#3656` asymmetric doors on BOTH sides! |
| **Plate C3** *(Arched Silver Roofs)* | **Silver / Light Blue-Gray** | `body_silver_roof/roof_silver_car_a.stl` (×1)<br>`body_silver_roof/roof_silver_car_b.stl` (×1) | ~19 g | ~2h 05m | Turn on **Variable Layer Height** in PrusaSlicer for a butter-smooth curved `#3656` roof crown & spoked HVAC fans! |
| **Plate C4** *(Holiday Bow)* | **Red** *(or White + Red Sharpie)* | `holiday_accessories/christmas_wreath_bow_red.stl` (×1) | < 1 g | ~4m | Tiny 4-minute festive pop! |
| **Plate B1** *(Optional Tier C Bell)* | **Dark Charcoal** | `drivetrain_and_chassis/bell_solenoid_mount_car_b_optional.stl` (×1) | ~5 g | ~30m | Optional drop-in cradle for Adafruit `#2776` solenoid + spun brass bike-bell dome inside Car B's rear bay! |

---

### Phase E: Optional 2-Minute Work Laser Cutter Job (Tier B / Tier C — Smoked Acrylic Windows!)

Drop [`laser/mbta_t7_windows_1.5mm_smoked_acrylic.svg`](../laser/mbta_t7_windows_1.5mm_smoked_acrylic.svg) *(or `.dxf`)* straight into LightBurn, Glowforge, or Epilog on a **`6" × 5"` (`150 × 118 mm`) scrap of `1/16"` (`1.5 mm`) Dark Smoked Gray Cast Acrylic**:

- **RED lines (`#FF0000`):** Vector cut-through (`4×` side window strips, `2×` front raked windshields, `2×` sign lenses, `2×` cab bulkhead shields).
- **BLUE text (`#0000FF`):** Ignore or light-score labels (includes a `30.0 mm` scale-check bar!).
- **Tip:** Cut the `2×` **Cab Bulkhead Shields** out of **opaque black acrylic or black cardstock** if you want the front windshield 100% opaque to the yellow TT motor behind it!
