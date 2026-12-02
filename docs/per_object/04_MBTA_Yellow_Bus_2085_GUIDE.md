# 04 — MBTA Yellow New Flyer Xcelsior Bus (`#2085`) Print & Build Guide

> `1:87` HO New Flyer Xcelsior XDE40 Hybrid (Route `47 CENTRAL SQ`)  •  Parks Atop Fenway Park Drive Bridge
> **Visual LEGO-Style Manual:** Open **`04_MBTA_Yellow_Bus_2085_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`42.9 g`** across **`6` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `mbta_bus_chassis_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `143.0 × 28.4 × 11.6` | `10.7 g` |
| `mbta_bus_lower_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `140.0 × 30.2 × 10.4` | `5.2 g` |
| `mbta_bus_stripe_yellow.stl` | MBTA Bus Yellow (#FFC72C) | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `140.2 × 29.8 × 7.6` | `5.8 g` |
| `mbta_bus_upper_black.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `139.4 × 34.4 × 14.2` | `6.2 g` |
| `mbta_bus_roof_white.stl` | Matte White | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `136.2 × 28.6 × 9.2` | `10.6 g` |
| `mbta_bus_diffuser_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `131.2 × 23.8 × 18.4` | `4.4 g` |

### Quick Part Notes
- **`mbta_bus_chassis_black.stl`:** Xcelsior chassis, 4 tires, Sportworks 2-bike rack & LED port
- **`mbta_bus_lower_white.stl`:** Low-floor white skirt, fender arches & lower apron
- **`mbta_bus_stripe_yellow.stl`:** Iconic MBTA Yellow wrap, slanted headlights & front 'T' boss
- **`mbta_bus_upper_black.stl`:** Rounded Xcelsior nose, split windshield & transom windows
- **`mbta_bus_roof_white.stl`:** White upper frieze + sculpted XDE40 hybrid roof fairing
- **`mbta_bus_diffuser_white.stl`:** Translucent cabin & '47 CENTRAL SQ' headsign diffuser

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `mbta_yellow_bus_2085_windows_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Smoked or Clear Cast Acrylic (`170 × 72 mm`) | RED = Cut (`24 mm/s`, `60%` @ 50W) · GREEN = Ignore/Light Label | `2×` side window strips (`124.0×10.4 mm`), `2×` split windshields (`10.6×7.6 mm`), rear window (`20.0×8.0 mm`), `47 CENTRAL SQ` lens (`21.6×3.0 mm`) |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Prep Xcelsior Black Chassis & Optional 5V LED:** Check all 4 tires and the Sportworks 2-bike front rack on `mbta_bus_chassis_black.stl`. For nighttime illumination atop Fenway Bridge, route `3×` `5V` fairy LEDs or an `80 mm` `5V` COB strip up through the floor port and tape flat facing upward.
- [ ] **Step 2 — Click Lower White Skirt & Iconic MBTA Yellow Wrap:** Match rounded aerodynamic nose (`+X`) of `mbta_bus_lower_white` to the bike-rack end of the chassis. Click `mbta_bus_stripe_yellow` (with slanted Xcelsior headlight pockets & front `'T'` boss!) onto the white skirt's registration lip.
- [ ] **Step 3 — Insert Diffuser / Laser Glazing & Rounded Xcelsior Windows:** Seat `mbta_bus_diffuser_white` inside (OR secure laser-cut `1.5 mm` smoked acrylic side strips + split windshields with **PVA white glue — never CA!**). Slip paper **`47 CENTRAL SQ`** amber destination sign behind the front bezel, then click `mbta_bus_upper_black` flush onto the yellow wrap.
- [ ] **Step 4 — Snap Hybrid Roof Fairing, Apply `#2085` Decals & Park on Park Drive Bridge:** Snap `mbta_bus_roof_white` (full-length sculpted XDE40 hybrid battery shroud) on by hand (**leave un-glued** for LED access!). Apply MBTA `'(T)'` roundels & `'2085'` fleet numbers (optional fine black/blue hairline stripes), and park atop Fenway Park Drive Overpass (`07`)!

---

## 4. Wiring, Electronics & LED Hookups

- **Hidden `5V` Bridge Tap:** Feed the `5V` warm-white LED pigtail from `mbta_bus_chassis_black.stl` down through `fenway_bridge_deck.stl` and down the rear Fenway granite pier's `4.8 mm` vertical wire chase into Tile 3's east wire slot!
- **LED Load:** `80 mm` `5V` warm-white (`2700K`) COB strip (`~30 mA`) OR `3×` `5V` USB fairy LEDs — ties directly into the `5V` diorama USB bus.

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
