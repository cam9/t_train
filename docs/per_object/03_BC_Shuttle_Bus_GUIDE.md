# 03 — Boston College (`BC SHUTTLE`) Bus Print & Build Guide

> `1:87` HO 40-ft Gillig Low-Floor Transit Coach  •  5-Part Click-Together Stack + Glowing 5V Cabin
> **Visual LEGO-Style Manual:** Open **`03_BC_Shuttle_Bus_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`41.4 g`** across **`7` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `bc_bus_chassis_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `142.6 × 28.2 × 11.6` | `10.6 g` |
| `bc_bus_lower_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `140.0 × 30.5 × 11.6` | `8.2 g` |
| `bc_bus_stripe_maroon.stl` | BC Maroon (or MBTA Red) | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `140.0 × 29.6 × 5.0` | `4.5 g` |
| `bc_bus_upper_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `139.8 × 33.7 × 13.2` | `5.5 g` |
| `bc_bus_roof_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `138.8 × 28.3 × 6.2` | `8.6 g` |
| `bc_bus_diffuser_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `133.8 × 23.6 × 14.6` | `3.6 g` |
| `bc_bus_stop_sign.stl` | BC Maroon (or MBTA Red) | 1 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `8.4 × 30.0 × 2.8` | `0.4 g` |

### Quick Part Notes
- **`bc_bus_chassis_black.stl`:** 1-piece chassis, 4 tires, front bike rack & Ø5.8mm LED port
- **`bc_bus_lower_white.stl`:** Low-floor skirt, headlight buckets & rear louvers
- **`bc_bus_stripe_maroon.stl`:** Wrap-around BC Eagles beltline stripe
- **`bc_bus_upper_black.stl`:** Panoramic windows, mirrors & 'BC SHUTTLE' sign notch
- **`bc_bus_roof_white.stl`:** Crowned transit roof + Thermo King HVAC pod (snap-fit!)
- **`bc_bus_diffuser_white.stl`:** Translucent cabin & headsign warm LED diffuser
- **`bc_bus_stop_sign.stl`:** Snap-in Reservoir Busway 'BC SHUTTLE / 51·86' stop sign

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `bc_shuttle_bus_windows_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Smoked or Clear Cast Acrylic (`170 × 72 mm`) | RED = Cut (`24 mm/s`, `60%` @ 50W) · GREEN = Ignore/Light Label | `2×` side window strips (`126.0×10.6 mm`), flat windshield (`22.8×9.4 mm`), rear window (`20.0×7.6 mm`), `BC SHUTTLE` sign lens (`19.0×2.4 mm`) |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Prep Matte Black Chassis & Optional 5V LED:** Inspect integrated deep-dish tires (wide rear duals!) and slim front bike rack on `bc_bus_chassis_black.stl`. For illuminated windows, thread `3×` fairy LEDs or an `80 mm` `5V` warm-white COB strip up through the `Ø5.8 mm` belly floor port and tape flat facing upward.
- [ ] **Step 2 — Click Lower White Skirt & BC Maroon Beltline:** Align front headlight nose (`+X`) of `bc_bus_lower_white` with chassis bike rack; click `bc_bus_stripe_maroon` (print in BC Maroon or pooled MBTA Red!) down onto the skirt's registration lip. Tack inner corners with tiny dabs of CA gel.
- [ ] **Step 3 — Insert Diffuser / Laser Glazing & Black Window Band:** Drop `bc_bus_diffuser_white` inside the cabin (OR glue laser-cut `1.5 mm` smoked acrylic panes inside `bc_bus_upper_black` with **PVA white glue**!). Slip paper **`BC SHUTTLE`** headsign behind the front notch, then click `bc_bus_upper_black` onto the maroon stripe.
- [ ] **Step 4 — Snap Crowned White Roof, Apply Decals & Bus Stop Sign:** Click `bc_bus_roof_white` (Thermo King HVAC pod + escape hatches) on by hand (**leave un-glued** for instant LED access!). Apply **`BOSTON COLLEGE • EAGLE TRANSIT`** decals & **`BC SHUTTLE / 51·86`** bus stop plaque from `bc_bus_and_d_branch_decals_300dpi.png`, snap `bc_bus_stop_sign` into Reservoir's curb island, and park angled `+10°` along Reservoir Rooftop Bus Loop (`05`)!

---

## 4. Wiring, Electronics & LED Hookups

- **Hidden `5V` Diorama Bus Tap:** The `Ø5.8 mm` floor port in `bc_bus_chassis_black.stl` aligns straight over the `Ø7.2 mm` vertical wire chimney in `station_reservoir_tunnel_cave.stl` & `station_reservoir_bus_loop.stl`!
- **LED Load:** `80 mm` `5V` warm-white (`2700K`) `5 mm` COB strip (`~30 mA`) OR `3×` LEDs from a `5V` USB fairy string — connects in parallel to the `5V` USB diorama bus under Tile 1 with zero visible wires!

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
