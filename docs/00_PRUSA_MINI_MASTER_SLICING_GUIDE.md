# 🖨️ 00 — Prusa MINI+ Master Slicing Guide & Complete 78-STL Matrix (`1:87` HO)

> **100% Verified Watertight & Prusa MINI+ Ready!** Every single one of the **78 STLs** in this diorama was verified via `scripts/verify_stls.py` (`0` failures, `100%` watertight manifold, max footprint `176.0 × 79.6 mm` — fits cleanly inside the Prusa MINI+ `180 × 180 × 180 mm` build volume with **ZERO supports (`0%`)**!).

---

## 1. Master PrusaSlicer Baseline Profile (Prusa MINI+ / MINI `0.4 mm` Brass Nozzle)

Start from PrusaSlicer's stock **`Original Prusa MINI & MINI+ Input Shaper`** (or standard `MINI+`) system preset, select **`Generic PLA`** (or `Prusament PLA`), and lock in these exact global parameters:

| PrusaSlicer Setting | Value | Why It Matters Here |
| :--- | :--- | :--- |
| **Nozzle Diameter** | `0.4 mm` brass (standard) | All wall thicknesses (`1.5–2.1 mm`) are exact multiples of `0.45 mm` extrusion width |
| **Nozzle / Bed Temp (PLA)** | **`215 °C` first layer / `210 °C` other** · Bed **`60 °C`** | Crisp Matte/Marble PLA finish with zero stringing on window frames & railings |
| **Build Plate Sheet** | **Smooth PEI** (best for small wheels/trim) or **Satin/Textured PEI** | Clean with 91%+ isopropyl alcohol before tall parts (`fenway_bridge_stairs`, `longfellow_salt_pepper_tower`) |
| **Supports** | **`NONE (0%)` — OFF globally!** | Every overhang is chamfered `≥ 45°` or vaulted — never turn supports ON! |
| **Elephant Foot Compensation** | **`0.15 mm`** (PrusaSlicer → *Print Settings → Advanced*) | **CRITICAL!** Keeps HO track dovetails, wheel bores, and bus/train snap-lips clicking together smoothly with zero filing! |
| **Seam Position** | **`Aligned`** or **`Rear`** | Hides vertical Z-seams cleanly off the visible front facades of trains, buses & granite pylons |
| **Infill Pattern** | **`Gyroid`** (except `0.4–0.7 mm` thin diffusers/trim = `100% Rectilinear`) | Zero nozzle scraping over crossovers + uniform strength for tall bridge piers & pylons |
| **Brim** | **`None`** for wide/flat parts · **`5 mm` Outer Brim** for tall/thin parts | Prevents corner lift on `longfellow_salt_pepper_tower`, `fenway_bridge_stairs`, `articulation_bellows`, `mbta_t_lollipop_sign`, and stair canopies |
| **Cooling Fan** | `100%` after layer 2 | Keeps crisp window mullions, bus mirrors & train noses razor-sharp |

### The Two Speed/Detail Tier Presets
1. **Fine Detail Preset (`0.15 mm STRUCTURAL / QUALITY`):** `3` perimeters, `15%–25%` Gyroid infill → Use for **Green Line `#3656`**, **Red Line `#1900`**, **BC Shuttle Bus**, **MBTA Yellow Bus `#2085`**, bogies, wheels, lollipop signs, LED diffusers, and Longfellow railings.
2. **Architectural & Track Preset (`0.20 mm STRUCTURAL / SPEED`):**
   - **Stations, Tunnel, Piers, Bridge Decks, Ramps & Pylons:** `2` perimeters, **`10%` Gyroid infill** *(cuts print time & Marble/Black PLA usage nearly in half while staying rock-solid!)*.
   - **HO Plastic Track & Bumpers:** `3` perimeters, **`15%` Gyroid infill** *(extra perimeter gives glass-smooth, rigid HO railheads and durable snap dovetails!)*.

> [!TIP]
> **Always Print a 20-Minute Fit-Check First!** Slice and print `1×` `track_straight_135mm_x7.stl` + `1×` `track_bumper_reservoir.stl` before launching big overnight plates. Confirm the dovetail clicks snugly by hand — if slightly tight, increase *Elephant Foot Compensation* to `0.20 mm`!

---

## 2. Smart Multi-Part Build-Plate Batching Plan (Prusa MINI+ `180 × 180 mm` Bed)

Minimize filament swaps by grouping parts by **color + layer height** onto full `180 × 180 mm` plates:

| Plate | Filament Color | Layer / Infill | Parts on Plate (Fits `180 × 180 mm`!) | Est. PLA | Est. Time |
| :---: | :--- | :---: | :--- | ---: | ---: |
| **P1** | **Matte Black** | `0.20 mm` / `15%` | `4×` `track_straight_135mm_x7` + `track_bumper_reservoir` + `track_bumper_fenway` | `46.0 g` | `~2.4 hrs` |
| **P2** | **Matte Black** | `0.20 mm` / `15%` | `3×` `track_straight_135mm_x7` + `fenway_bridge_catenary_gantry` + `fenway_bridge_stairs` *(5mm brim)* | `51.6 g` | `~2.9 hrs` |
| **P3** | **Matte Black** | `0.15 mm` / `15–25%` | ALL `#3656` drivetrain (`chassis A/B`, `bogie_powered L/R`, `2× bogie_trailing`, `2× drive_wheel`, `10× idler_wheel`, opt `bell_mount`) + ALL `#3656` charcoal trim (`bellows`, bumpers, bezels, panels, pantograph) | `38.6 g` | `~3.2 hrs` |
| **P4** | **Matte Black** | `0.15 mm` / `15%` | Both Buses Black (`bc_bus_chassis`, `bc_bus_upper`, `mbta_bus_chassis`, `mbta_bus_upper`) + Red Line Black (`chassis A/B`, `2× upper_black`, `2× bumper`) | `55.9 g` | `~3.8 hrs` |
| **P5** | **Matte Black** | `0.20 mm` / `10%` | Reservoir Rooftop (`station_reservoir_bus_loop` + `stair_canopy` + `plaza_shelter` — *brim on canopy/shelter*) | `65.9 g` | `~3.6 hrs` |
| **P6** | **MBTA Forest Green** | `0.15 mm` / `15%` | `body_green_car_a` + `body_green_car_b` + `christmas_wreath_green` | `10.8 g` | `~1.1 hrs` |
| **P7** | **MBTA Green / Sage** | `0.20 mm` / `10%` | `fenway_bridge_deck` *(print solo or w/ Marble if stone deck preferred)* | `25.5 g` | `~1.5 hrs` |
| **P8** | **Matte White** | `0.15 mm` / `15%` | `2× body_white_upper` + `2× mbta_t_lollipop_sign` + BC Bus White (`lower`, `roof`, `diffuser`) + Yellow Bus White (`lower`, `roof`, `diffuser`) + Shelter & Red Line Diffusers | `50.8 g` | `~3.6 hrs` |
| **P9** | **Silver / Light Gray** | `0.15 mm` / `15%` | `#3656` `roof_silver_car_a/b` + Red Line `2× lower_silver` + `2× roof_silver` | `32.6 g` | `~2.5 hrs` |
| **P10** | **Silver / Light Gray** | `0.20 mm` / `15%` | `station_longwood_shelter` + `station_fenway_shelter` + `fenway_stairs_canopy_roof` *(5mm brim)* | `16.7 g` | `~1.4 hrs` |
| **P11** | **MBTA Red / Maroon** | `0.15 mm` / `15%` | Red Line `2× stripe_red` + `bc_bus_stripe_maroon` + `bc_bus_stop_sign` + `christmas_wreath_bow_red` | `10.1 g` | `~0.9 hrs` |
| **P12** | **MBTA Bus Yellow** | `0.15 mm` / `15%` | `mbta_bus_stripe_yellow` | `5.8 g` | `~0.6 hrs` |
| **P13** | **Brick / Marble** | `0.20 mm` / `10%` | `station_reservoir_tunnel_cave` *(full bed: `173.2 × 111.2 mm`)* + `station_reservoir_brick_wing_pier` | `117.3 g` | `~5.4 hrs` |
| **P14** | **Marble / Concrete** | `0.20 mm` / `10%` | `station_reservoir_busway_base` + `plaza_overpass` + `reservoir_platform` + `longwood_platform` + `longwood_stone_wall` | `107.1 g` | `~5.0 hrs` |
| **P15** | **Marble / Concrete** | `0.20 mm` / `10%` | `station_fenway_platform` + `2× fenway_bridge_pier_x2` | `57.6 g` | `~3.1 hrs` |
| **P16–P18** | **Marble (Longfellow)** | `0.20 mm` / `10%` | **P16:** `longfellow_bridge_pier` #1 (`57.7 g`) · **P17:** Pier #2 (`57.7 g`) · **P18:** `4× longfellow_salt_pepper_tower` (`85.6 g`, *5mm brim!*) | `201.0 g` | `~10.2 hrs` |
| **P19–P23** | **Black (Longfellow)** | `0.20 mm` / `10%` | **P19:** `span` + `2× railing` (`41.5 g`) · **P20–P23:** 4 approach ramps (`ramp_up_lower`, `up_upper`, `down_upper`, `down_lower` — 1 per bed, `176 mm` long!) | `303.4 g` | `~14.5 hrs` |

---

## 3. Complete 78-STL Prusa MINI+ Master Slicing Matrix

| Obj | STL Filename | Filament Color | Qty | Layer | Perim | Infill | Supports | Brim | Orientation | Dimensions (mm) | Est. PLA |
| :-: | :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `01` | `body_green_car_a.stl` | MBTA Forest Green | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `110.2 × 31.2 × 13.2` | `5.3 g` |
| `01` | `body_green_car_b.stl` | MBTA Forest Green | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `110.2 × 31.2 × 13.2` | `5.3 g` |
| `01` | `body_white_upper_x2.stl` | Matte White | 2 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `109.5 × 30.8 × 13.0` | `2.9 g` (`5.8 g` tot) |
| `01` | `window_diffuser_strip_x4.stl` *(opt)* | Matte White | 4 | 0.15 mm | 2 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `94.9 × 9.2 × 0.4` | `0.5 g` (`2.0 g` tot) |
| `01` | `roof_silver_car_a.stl` | Silver / Light Gray | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `107.5 × 29.6 × 10.2` | `5.7 g` |
| `01` | `roof_silver_car_b.stl` | Silver / Light Gray | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `107.5 × 29.6 × 10.2` | `5.7 g` |
| `01` | `articulation_bellows.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `12.8 × 28.8 × 26.8` | `3.3 g` |
| `01` | `bumper_dark_gray_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `27.4 × 5.5 × 4.5` | `0.4 g` (`0.8 g` tot) |
| `01` | `mirror_dark_gray_x4.stl` *(opt)* | Dark Charcoal / Matte Black | 4 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | 5 mm | As exported — flat on Z=0 | `4.5 × 3.8 × 1.1` | `0.0 g` (`0.0 g` tot) |
| `01` | `pantograph_shoe.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | 5 mm | As exported — flat on Z=0 | `6.0 × 24.1 × 3.4` | `0.1 g` |
| `01` | `pantograph_z_arm.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | 5 mm | As exported — flat on Z=0 | `16.6 × 19.1 × 7.7` | `0.4 g` |
| `01` | `roof_panel_dark_gray_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `8.2 × 14.3 × 6.3` | `0.3 g` (`0.6 g` tot) |
| `01` | `sign_bezel_dark_gray_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `20.0 × 3.7 × 2.6` | `0.1 g` (`0.2 g` tot) |
| `01` | `chassis_car_a.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `118.0 × 27.3 × 11.9` | `6.9 g` |
| `01` | `chassis_car_b.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `118.0 × 27.3 × 7.7` | `7.7 g` |
| `01` | `bogie_powered_L.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 20% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `40.4 × 11.4 × 14.7` | `1.3 g` |
| `01` | `bogie_powered_R.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 20% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `40.4 × 11.4 × 14.7` | `1.3 g` |
| `01` | `bogie_trailing_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 20% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `38.6 × 29.5 × 7.8` | `3.2 g` (`6.4 g` tot) |
| `01` | `drive_wheel_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 25% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `13.8 × 13.8 × 5.5` | `0.5 g` (`1.0 g` tot) |
| `01` | `idler_wheel_x10.stl` | Dark Charcoal / Matte Black | 10 | 0.15 mm | 3 | 25% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `13.8 × 13.8 × 4.5` | `0.4 g` (`4.0 g` tot) |
| `01` | `bell_solenoid_mount_car_b_optional.stl` *(opt)* | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `36.2 × 26.8 × 14.1` | `3.3 g` |
| `01` | `christmas_wreath_green.stl` | MBTA Forest Green | 1 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `10.1 × 10.1 × 2.7` | `0.2 g` |
| `01` | `christmas_wreath_bow_red.stl` | MBTA Red (or White + Red Sharpie) | 1 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | 5 mm | As exported — flat on Z=0 | `6.7 × 5.1 × 1.2` | `0.0 g` |
| `02` | `red_line_lower_silver_x2.stl` | Silver / Light Gray | 2 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `110.5 × 34.7 × 8.2` | `3.9 g` (`7.8 g` tot) |
| `02` | `red_line_stripe_red_x2.stl` | MBTA Red (#DA291C) | 2 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `108.0 × 34.5 × 6.7` | `2.6 g` (`5.2 g` tot) |
| `02` | `red_line_upper_black_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `108.0 × 34.0 × 13.9` | `4.0 g` (`8.0 g` tot) |
| `02` | `red_line_roof_silver_x2.stl` | Silver / Light Gray | 2 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `107.3 × 32.6 × 7.2` | `6.7 g` (`13.4 g` tot) |
| `02` | `red_line_bumper_black_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `6.0 × 26.0 × 4.8` | `0.4 g` (`0.8 g` tot) |
| `02` | `red_line_chassis_a.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `111.5 × 30.4 × 9.6` | `6.9 g` |
| `02` | `red_line_chassis_b.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `106.0 × 30.4 × 5.8` | `7.2 g` |
| `02` | `red_line_diffuser_white_x4.stl` | Matte White | 4 | 0.15 mm | 2 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `96.0 × 9.2 × 0.5` | `0.6 g` (`2.4 g` tot) |
| `03` | `bc_bus_chassis_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `142.6 × 28.2 × 11.6` | `10.6 g` |
| `03` | `bc_bus_lower_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `140.0 × 30.5 × 11.6` | `8.2 g` |
| `03` | `bc_bus_stripe_maroon.stl` | BC Maroon (or MBTA Red) | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `140.0 × 29.6 × 5.0` | `4.5 g` |
| `03` | `bc_bus_upper_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `139.8 × 33.7 × 13.2` | `5.5 g` |
| `03` | `bc_bus_roof_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `138.8 × 28.3 × 6.2` | `8.6 g` |
| `03` | `bc_bus_diffuser_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `133.8 × 23.6 × 14.6` | `3.6 g` |
| `03` | `bc_bus_stop_sign.stl` | BC Maroon (or MBTA Red) | 1 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | 5 mm | As exported — flat on Z=0 | `8.4 × 30.0 × 2.8` | `0.4 g` |
| `04` | `mbta_bus_chassis_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `143.0 × 28.4 × 11.6` | `10.7 g` |
| `04` | `mbta_bus_lower_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `140.0 × 30.2 × 10.4` | `5.2 g` |
| `04` | `mbta_bus_stripe_yellow.stl` | MBTA Bus Yellow (#FFC72C) | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `140.2 × 29.8 × 7.6` | `5.8 g` |
| `04` | `mbta_bus_upper_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `139.4 × 34.4 × 14.2` | `6.2 g` |
| `04` | `mbta_bus_roof_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `136.2 × 28.6 × 9.2` | `10.6 g` |
| `04` | `mbta_bus_diffuser_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `131.2 × 23.8 × 18.4` | `4.4 g` |
| `05` | `station_reservoir_tunnel_cave.stl` | Terracotta Brick (or Marble) | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `173.2 × 111.2 × 53.8` | `109.7 g` |
| `05` | `station_reservoir_brick_wing_pier.stl` | Terracotta Brick (or Marble) | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `40.0 × 8.2 × 53.8` | `7.6 g` |
| `05` | `station_reservoir_bus_loop.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `172.0 × 110.0 × 15.9` | `51.3 g` |
| `05` | `station_reservoir_plaza_overpass.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `40.0 × 62.5 × 12.4` | `8.9 g` |
| `05` | `station_reservoir_busway_base.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `112.0 × 53.0 × 60.0` | `63.3 g` |
| `05` | `station_reservoir_stair_canopy.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `97.2 × 21.2 × 22.0` | `6.4 g` |
| `05` | `station_reservoir_plaza_shelter.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `37.3 × 30.9 × 40.4` | `8.2 g` |
| `05` | `station_reservoir_platform.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `149.1 × 14.5 × 23.8` | `7.5 g` |
| `06` | `station_longwood_platform.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `129.1 × 28.5 × 23.8` | `10.6 g` |
| `06` | `station_longwood_shelter.stl` | Silver / Light Gray | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `68.0 × 38.7 × 22.6` | `6.3 g` |
| `06` | `station_longwood_stone_wall.stl` | Marble / Granite Stone | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `122.4 × 14.0 × 33.8` | `16.8 g` |
| `06` | `shelter_led_diffuser_longwood_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `60.0 × 5.6 × 0.7` | `0.3 g` |
| `07` | `station_fenway_platform.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `176.0 × 30.5 × 23.8` | `15.8 g` |
| `07` | `station_fenway_shelter.stl` | Silver / Light Gray | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `72.0 × 38.7 × 22.6` | `7.2 g` |
| `07` | `shelter_led_diffuser_fenway_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | NONE (0%) | None | As exported — flat on Z=0 | `64.0 × 5.6 × 0.7` | `0.3 g` |
| `07` | `mbta_t_lollipop_sign_x2.stl` | Matte White | 2 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | 5 mm | As exported — flat on Z=0 | `12.6 × 46.8 × 3.1` | `0.7 g` (`1.4 g` tot) |
| `07` | `fenway_bridge_pier_x2.stl` | Marble / Granite Stone | 2 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `72.0 × 30.8 × 56.0` | `20.9 g` (`41.8 g` tot) |
| `07` | `fenway_bridge_deck.stl` | MBTA Green / Sage Gray (or Marble) | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `62.7 × 152.0 × 20.2` | `25.5 g` |
| `07` | `fenway_bridge_stairs.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `50.5 × 26.9 × 80.4` | `16.1 g` |
| `07` | `fenway_stairs_canopy_roof.stl` | Silver / Light Gray | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `51.8 × 28.7 × 27.6` | `3.2 g` |
| `07` | `fenway_bridge_catenary_gantry.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `60.4 × 68.0 × 7.2` | `4.0 g` |
| `08` | `longfellow_bridge_pier_x2.stl` | Marble / Granite Stone | 2 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `79.2 × 175.4 × 31.1` | `57.7 g` (`115.4 g` tot) |
| `08` | `longfellow_salt_pepper_tower_x4.stl` | Marble / Granite Stone | 4 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | 5 mm | As exported — flat on Z=0 | `43.2 × 45.6 × 99.2` | `21.4 g` (`85.6 g` tot) |
| `08` | `longfellow_bridge_span.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `168.0 × 78.0 × 28.2` | `38.5 g` |
| `08` | `longfellow_bridge_railing_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 100% Rectilinear | NONE (0%) | 5 mm | As exported — flat on Z=0 | `154.0 × 11.9 × 1.6` | `1.5 g` (`3.0 g` tot) |
| `08` | `longfellow_ramp_up_lower.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `176.0 × 78.0 × 21.2` | `53.3 g` |
| `08` | `longfellow_ramp_up_upper.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `176.0 × 79.6 × 32.2` | `77.6 g` |
| `08` | `longfellow_ramp_down_upper.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `176.0 × 79.6 × 32.2` | `77.9 g` |
| `08` | `longfellow_ramp_down_lower.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `176.0 × 78.0 × 21.2` | `53.1 g` |
| `08` | `longfellow_end_abutment_optional_x2.stl` *(opt)* | Marble / Granite Stone | 2 | 0.20 mm | 2 | 10% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `34.0 × 84.0 × 26.2` | `13.9 g` (`27.8 g` tot) |
| `09` | `track_straight_135mm_x7.stl` | Dark Charcoal / Matte Black | 7 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `141.0 × 28.5 × 7.3` | `10.5 g` (`73.5 g` tot) |
| `09` | `track_bumper_reservoir.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `22.0 × 28.5 × 18.3` | `2.1 g` |
| `09` | `track_bumper_fenway.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `16.0 × 28.5 × 18.3` | `1.9 g` |
| `09` | `track_curve_R175_30deg_optional.stl` *(opt)* | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | NONE (0%) | None | As exported — flat on Z=0 | `101.3 × 34.0 × 7.3` | `7.2 g` |

**Verified Total Across All 78 STLs:** **`1192.1 g`** core build + **`40.3 g`** optional parts (**`1232.4 g`** max total; add `+15%` for skirt/purge/safety margin). *(Note: Motorizing Red Line `#1900` adds `~9.4 g` of shared bogies/wheels from Object `01`.)*
