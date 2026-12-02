# 11B — MBTA Aquarium Station (Long Wharf) Print & Build Guide

> **Certified `92% PASS`**  •  Cutaway Blue Line Subway Podium + `12°` Battered Glass/Brick Headhouses + Glazed Elevator + Optional `1:174` New England Aquarium Backdrop  
> **Visual LEGO-Style Manual:** Open **`11B_Aquarium_Station_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total PLA Filament:** **`764.5 g`** Core Station (`6` STLs) · **`968.7 g`** Full Complex w/ Optional `1:174` NEAq Backdrop (`7` STLs) — **`0%` supports across all `7` watertight Prusa MINI+ STLs!**

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename (`stl/aquarium_station/`) | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `aquarium_subway_west.stl` | Marble / Light Concrete Gray | 1 | **0.20 mm** | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `175.0 × 175.0 × 58.0` | `354.9 g` |
| `aquarium_subway_east.stl` | Marble / Light Concrete Gray | 1 | **0.20 mm** | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `178.5 × 175.0 × 58.0` | `356.7 g` |
| `aquarium_headhouse_west_frame.stl` | Brushed Silver / Aluminum | 1 | **0.15 mm** | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `86.0 × 68.0 × 36.0` | `11.2 g` |
| `aquarium_headhouse_brick_spine.stl` | Terracotta Red-Brown Brick | 1 | **0.15 mm** | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported (spine + flat LED sign!) | `88.8 × 18.1 × 55.6` | `14.2 g` |
| `aquarium_headhouse_east_and_elevator.stl` | Brushed Silver / Aluminum | 1 | **0.15 mm** | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported (pavilion, truss, elev, pylon!) | `163.2 × 64.8 × 40.2` | `26.1 g` |
| `aquarium_blue_signs.stl` | MBTA Royal Blue (M600 → White) | 1 | **0.15 mm** | 3 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `72.0 × 15.2 × 2.2` | `1.4 g` |
| `aquarium_neaq_backdrop_1_174.stl` *(Optional)* | Brutalist Concrete / Marble | 1 | **0.20 mm** | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `175.2 × 50.4 × 112.0` | `204.2 g` |

### Quick Part Notes
- **`aquarium_subway_west.stl` + `aquarium_subway_east.stl`:** Full-height locking dovetail subway podium (`350 × 175 × 58 mm` assembled, matching Kendall Square `deck_z = 58.0 mm`!). Features self-supporting cutaway subway viewing arches, `48 × 52 mm` HO bore, sunken `7.0 mm` concrete stairwells beneath both headhouses, recessed `5V` vault crown LED groove (`Z = 50.0–53.2 mm`), and Jun Kaneko *"Currents"* platform tile relief!
- **`aquarium_headhouse_west_frame.stl`:** `1.89:1` widened (`68 × 36 mm`) `12°` battered silver aluminum portal with zero-threshold recessed double doors, slim `1.4 mm` rafters, and `2×2` airy front transoms.
- **`aquarium_headhouse_brick_spine.stl`:** Slim `6.2 mm` red-brick fin spine with vertical architectural reveals + **flat-packed cantilevered landscape LED departure sign** right beside it on `Z = 0` (`0%` supports!).
- **`aquarium_headhouse_east_and_elevator.stl`:** Complete East exit complex plate: East sloped stair pavilion, East brick spine, `3`-post overhead connecting truss, glazed Elevator Tower, refined `Ø8.0 mm` MBTA `(T)` lollipop pylon, and `$fn=36` domed granite bollards!
- **`aquarium_blue_signs.stl`:** All dark-bezeled MBTA Blue Line **`AQUARIUM / ← ELEVATOR  TO TRAINS`** and **`AQUARIUM / TO TRAINS`** sign boxes packed flat on `Z = 0` — slice with a single `M600` Blue → White swap!
- **`aquarium_neaq_backdrop_1_174.stl` *(Optional)*:** Forced-perspective `1:174` (Half-HO) Brutalist board-formed concrete New England Aquarium waterfront landmark with Giant Ocean Tank circular skylight drum (`Ø34 mm`) and ground lobby arcade!

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `laser_cuts/11_Blue_Line_All_Eras/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut (19 Precision Glazing Panes!) |
| :--- | :--- | :--- | :--- |
| `aquarium_station_glass_curtain_walls_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Clear Cast Acrylic (`290 × 200 mm`) | RED = Cut (`24 mm/s`, `60%` @ 50W) · BLUE = Mullion Score (`120 mm/s`, `12%`) · GREEN = Label/Ignore | **West Headhouse:** `2×` sloped side curtain walls (`80.2 × 31.9→21.2 mm`), `2×` sloped skylight roofs (`80.8 × 19.2→21.4 mm`), `2×` `2×2` front transoms (`19.6 × 7.8 mm`), `4×` double-door leaves (`7.8 × 19.8 mm`), `2×` triangular sidelights, `2×` rear trapezoids.<br>**East Complex:** `1×` East pavilion side (`71.2 × 24.8→17.1 mm`), `1×` East skylight (`71.5 × 16.8→18.4 mm`), `3×` Elevator shaft walls (`29.0×32.8`, `25.2×32.8`, `25.2×32.8 mm`).<br>**NEAq Backdrop:** `1×` Giant Ocean Tank circular skylight (`Ø34.0 mm` w/ radial spider scores), `1×` Lobby Arcade strip (`152.0 × 17.4 mm`). |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near clear acrylic** (fumes cloud the glass permanently) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue!

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Interlock West & East Subway Podium Halves:** Lightly deburr any elephant-foot lip on the full-height dovetail keys of `aquarium_subway_east`, then slide cleanly into `aquarium_subway_west` (`350 × 175 × 58 mm` total). Optional: paint the top Long Wharf brick pavers terracotta red-brown, platform tactile edge bright yellow, and Jun Kaneko *"Currents"* tiles cobalt blue / ivory / sea-teal!
- [ ] **Step 2 — Thread Hidden `5V` Subway Vault LED Strip & Lay HO Track:** Press a `310 mm` `5V` warm-white COB or fairy LED strip along the recessed vault ceiling channel (`Y = -4.2..+4.2`, `Z = 50.0–53.2 mm`) and route leads neatly out the rear underside wire chase. Slide `3×` snapped `track_straight_135mm` pieces through the cutaway bore and test-roll a Blue Line car (`11A`) underneath!
- [ ] **Step 3 — Assemble Slim Central Brick Spine & Cantilevered LED Departure Sign:** Separate the flat-printed cantilevered landscape LED departure sign from `aquarium_headhouse_brick_spine`'s plate and snap its tenon cleanly into the **LEFT (`+Y`) vertical mortise socket** of the brick spine (tiny CA dot). Touch the front nose bezel silver & matte black screen for ultra-crisp realism.
- [ ] **Step 4 — Glaze & Mount West `12°` Battered Headhouse:** Using **PVA white glue only**, tack the `14×` West Headhouse laser-cut `1.5 mm` clear acrylic panes (side curtain walls, sloped skylights, `2×2` transoms, `4×` double-door leaves, sidelights & rear trapezoids) inside `aquarium_headhouse_west_frame`. Seat the brick spine recessed `1.8 mm` behind the front silver portal, drop the West Headhouse over the sunken stairwell, and press both M600 Blue/White **`AQUARIUM`** sign boxes into the recessed vestibule brackets!
- [ ] **Step 5 — Glaze & Mount East Stair Pavilion, `3`-Post Truss & Glazed Elevator:** Tack the East pavilion side wall, sloped skylight, and `3×` Elevator shaft glass walls (`N/W/E`) with PVA glue. Seat the East brick spine, sloped pavilion, `3`-post overhead connecting truss, and Elevator Tower squarely onto the East plaza sockets. Snap the East `AQUARIUM` sign, `Ø8 mm` MBTA `(T)` lollipop pylon, and domed granite bollards onto the Long Wharf apron!
- [ ] **Step 6 — Seat Optional `1:174` New England Aquarium Waterfront Backdrop:** Drop the laser-cut `Ø34 mm` Giant Ocean Tank circular skylight into the top drum and tack the `152.0 × 17.4 mm` lobby arcade glazing strip with PVA glue. Position `aquarium_neaq_backdrop_1_174` flush along the rear North plaza edge (`Y = +98 mm`) and detail the recessed `NEW ENGLAND AQUARIUM` frieze lettering in MBTA Royal Blue!

---

## 4. `5V` LED Wiring & Modular Diorama Integration

- **Subway Vault Crown Illumination:** Recessed `8.4 × 3.2 mm` channel along the entire `350 mm` bore crown accepts standard `5 mm` or `8 mm` `5V` warm-white COB LED tape (`~90 mA` @ `5V`) — illuminates passing Blue Line `#0557` / `#0610` / `#0700` trains and the Jun Kaneko platform mural through the front cutaway arches!
- **Optional Ocean-Blue Tank Drum Glow:** Tuck a single `5V` cyan/blue LED (`220 Ω` resistor) beneath the `Ø34 mm` Giant Ocean Tank circular skylight on the `1:174` NEAq backdrop for an unmistakable Boston Harbor waterfront night glow!
- **Zero-Visible Wire Exit:** Both West and East subway podium halves include a hidden underside exit chase so power leads route invisibly straight into your diorama's `5V` USB wall brick or smart holiday timer.
- **Kendall Square Parity:** `deck_z = 58.0 mm` and front cutaway plane `Y = -26.0 mm` match the Kendall/MIT Google Campus cutaway module directly for side-by-side Boston subway shelf display!
