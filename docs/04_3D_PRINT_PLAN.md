# 04 — Prusa MINI+ Dec 14 Office Print Sprint & 2-Min Laser Plan (`v4.0` `1:87` HO)

> **All 37 STLs verified 100% watertight (`0` failures) and `≤ 149 mm` (fits Prusa MINI+ `180 × 180 × 180 mm` bed with zero supports!)**
> **Total Print Time:** **~17–18.5 hours** across **3 office workdays (Mon Dec 14 – Wed Dec 16)** — or just **~10.5 hours (Days 1–2)** for the complete running train + track before adding the stations & Fenway Bridge!

---

## Recommended PrusaSlicer Settings (`0.4 mm` Nozzle, PLA)
- **Train Body Shells, Wheels, Bogies & Trim:** `0.15 mm QUALITY`, `3` perimeters, `15%` gyroid infill, **Supports: OFF**.
- **HO Plastic Track (`7×` straights + `2×` bumpers):** `0.20 mm SPEED`, `3` perimeters, `15%` infill, **Supports: OFF**.
- **Reservoir Tunnel Cave, Fenway Bridge Piers & Platforms:** `0.20 mm DRAFT/SPEED`, `2` perimeters, **`10%` gyroid infill** *(cuts Reservoir Tunnel filament from ~240 g down to ~110 g and slashes print time in half!)*, **Supports: OFF**.

---

## 3-Day Office Print Sprint (Mon Dec 14 – Wed Dec 16)

### Day 1 — Mon Dec 14: Dark Charcoal PLA (`~6.0 hrs`, 2 Batches)
- **Morning Plate 1A (~3.2 hrs):** `stl/track/track_straight_135mm_x7.stl` (**Qty 4**) + `track_bumper_reservoir.stl` + `track_bumper_fenway.stl`
- **Afternoon Plate 1B (~2.8 hrs):** `track_straight_135mm_x7.stl` (**Qty 3**) + all `stl/drivetrain_and_chassis/` parts (`drive_wheel_x2` ×2, `idler_wheel_x10` ×10, `bogie_powered_L`, `bogie_powered_R`, `bogie_trailing_x2` ×2, `chassis_car_a`, `chassis_car_b`, optional `bell_solenoid_mount_car_b_optional`) + all `stl/body_dark_charcoal/` trim (`articulation_bellows`, `bumper_dark_gray_x2` ×2, `sign_bezel_dark_gray_x2` ×2, `roof_panel_dark_gray_x2` ×2, `pantograph_z_arm`, `pantograph_shoe`, `mirror_dark_gray_x4` ×4) + `stl/stations_and_bridge/fenway_bridge_catenary_gantry.stl`!
- **Lunch Break — Work Laser Cutter (2 Minutes!):**
  - Open [`laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg`](../laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg) (or `.dxf`) at **1:1 mm scale**.
  - Check the `30.0 mm CHECK BAR`, set **BLUE = Ignore/Etch**, **RED = Cut Through** on a `5" × 4.5"` (`122 × 104 mm`) piece of `1/16"` (`1.5 mm`) dark smoked cast acrylic! Cuts all 4 side glazing strips, 2 windshields, 2 sign lenses, plus bonus Longwood & Fenway shelter glass panes in 90 seconds!

### Day 2 — Tue Dec 15: Train Colors (`~4.5 hrs`, 3 Quick Color Swaps)
- **Morning Plate 2A — MBTA Forest Green PLA (~2.0 hrs):**
  - `stl/body_green/body_green_car_a.stl`, `body_green_car_b.stl`, `stl/holiday_accessories/christmas_wreath_green.stl`
  - *(Optional green accent: `stl/stations_and_bridge/fenway_bridge_deck.stl` looks awesome in MBTA Green or Sage Gray just like real Park Drive bridge!)*
- **Midday Plate 2B — Crisp White PLA (~1.3 hrs):**
  - `stl/body_white/body_white_upper_x2.stl` (**Qty 2**), `stl/stations_and_bridge/mbta_t_lollipop_sign_x2.stl` (**Qty 2**), `stl/holiday_accessories/christmas_wreath_bow_red.stl` *(color red with a Sharpie!)*
  - *(Skip `window_diffuser_strip_x4.stl` if you laser-cut the smoked acrylic on Day 1!)*
- **Afternoon Plate 2C — Silver / Light Gray PLA (~1.5 hrs):**
  - `stl/body_silver_roof/roof_silver_car_a.stl`, `roof_silver_car_b.stl`, `stl/stations_and_bridge/station_longwood_shelter.stl`, `stl/stations_and_bridge/station_fenway_shelter.stl`

### Day 3 — Wed Dec 16: Boston D-Branch Landmarks (`~6.5 hrs`, Stone / Marble / Gray PLA!)
- **Morning Plate 3A (~4.0 hrs, `0.20 mm`, `10%` gyroid infill):**
  - `stl/stations_and_bridge/station_reservoir_tunnel_cave.stl` (`117.5 × 71 × 76.8 mm` — iconic stone tunnel portal + barrel-vault headhouse!)
  - `stl/stations_and_bridge/fenway_bridge_pier_x2.stl` (**Qty 2** — front & rear granite masonry abutments!)
- **Afternoon Plate 3B (~2.5 hrs, `0.20 mm`, `10%` gyroid infill):**
  - `stl/stations_and_bridge/fenway_bridge_deck.stl` *(if not printed in Green on Day 2)*
  - `stl/stations_and_bridge/station_reservoir_platform.stl`
  - `stl/stations_and_bridge/station_longwood_platform.stl`
  - `stl/stations_and_bridge/station_fenway_platform.stl`
  - *(Pro tip: Color the raised front tactile edge strip on the 3 platforms with a **yellow paint pen or yellow Sharpie** for instant real-Fenway authenticity!)*
