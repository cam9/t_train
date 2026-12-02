# 07 — Fenway Station & Park Drive Overpass Bridge Print & Build Guide

> East Credenza Bookend  •  West Waiting Shelter + Granite Overpass Bridge + SE Switchback Stairs w/ Amber Corrugated Panels
> **Visual LEGO-Style Manual:** Open **`07_Fenway_Station_and_Bridge_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`115.3 g`** across **`9` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `station_fenway_platform.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `176.0 × 30.5 × 23.8` | `15.8 g` |
| `station_fenway_shelter.stl` | Silver / Light Gray | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `72.0 × 38.7 × 22.6` | `7.2 g` |
| `shelter_led_diffuser_fenway_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `64.0 × 5.6 × 0.7` | `0.3 g` |
| `mbta_t_lollipop_sign_x2.stl` | Matte White | 2 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `12.6 × 46.8 × 3.1` | `0.7 g` (`1.4 g` tot) |
| `fenway_bridge_pier_x2.stl` | Marble / Granite Stone | 2 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `72.0 × 30.8 × 56.0` | `20.9 g` (`41.8 g` tot) |
| `fenway_bridge_deck.stl` | MBTA Green / Sage Gray (or Marble) | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `62.7 × 152.0 × 20.2` | `25.5 g` |
| `fenway_bridge_stairs.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `50.5 × 26.9 × 80.4` | `16.1 g` |
| `fenway_stairs_canopy_roof.stl` | Silver / Light Gray | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `51.8 × 28.7 × 27.6` | `3.2 g` |
| `fenway_bridge_catenary_gantry.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `60.4 × 68.0 × 7.2` | `4.0 g` |

### Quick Part Notes
- **`station_fenway_platform.stl`:** 176mm west-of-bridge platform running under Park Drive
- **`station_fenway_shelter.stl`:** 3-post sweeping curved Fenway canopy w/ LED channel
- **`shelter_led_diffuser_fenway_white.stl`:** 0.7mm warm-white Fenway canopy LED diffuser bar
- **`mbta_t_lollipop_sign_x2.stl`:** 2x tall MBTA '(T)' lollipop signs (1 for Longwood, 1 for Fenway!)
- **`fenway_bridge_pier_x2.stl`:** Front & rear granite piers (rear pier includes 4.8mm wire chase)
- **`fenway_bridge_deck.stl`:** Park Drive girder deck w/ 68mm underpass LED pocket
- **`fenway_bridge_stairs.stl`:** 80.4mm tall SE 180° switchback stair structure (use 5mm brim!)
- **`fenway_stairs_canopy_roof.stl`:** Corrugated L-shaped steel stair roof canopy
- **`fenway_bridge_catenary_gantry.stl`:** X-braced steel overhead catenary H-gantry

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `fenway_shelter_glazing_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Clear Cast Acrylic (`135 × 56 mm`) | RED = Cut (`24 mm/s`, `60%`) · **BLUE = Score Vertical Mullions (`120 mm/s`, `16%`)** · GREEN = Ignore | Fenway rear windscreen glass (`61.0×17.8 mm` w/ 3 scored vertical mullions!) + `FENWAY` nameboard lens (`46.2×2.4 mm`) |
| `fenway_stairs_corrugated_panels_1_5mm_amber_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Translucent Amber / Yellowed Acrylic (`165 × 86 mm`) | RED = Cut (`24 mm/s`, `60%`) · **BLUE = Score `2.2 mm` Vertical Corrugation Flutes (`120 mm/s`, `18%`)** · GREEN = Ignore | `3×` exact-fit weathered corrugated fiberglass-style wrap panels for `fenway_bridge_stairs` (South Wrap, East Turnaround `25.6×42.9`, North Trackside) |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Position Fenway Platform & Overhead Catenary H-Gantry:** Color the front tactile edge of `station_fenway_platform` bright yellow and place beside Tracks #6–#7 (`Y = +18 mm`, west waiting area extends continuously underneath the bridge!). Stand `fenway_bridge_catenary_gantry` straddling the track just west at `X = 696 mm`.
- [ ] **Step 2 — Build Glowing Fenway Shelter & `'T'` Lollipop Sign:** Install a `60 mm` `5V` warm-white COB/fairy LED + `shelter_led_diffuser_fenway_white` in `station_fenway_shelter`'s canopy groove, slip in the laser-cut `61.0×17.8 mm` clear windscreen (**PVA glue**), thread wire down rear column & platform hole into Tile 3 west wire slot, and snap shelter + 2nd `mbta_t_lollipop_sign_x2` onto the platform.
- [ ] **Step 3 — Straddle Front & Rear Granite Bridge Piers Across Track #6:** Set `2× fenway_bridge_pier_x2` on Tile 3's engraved front (`Y = -44 mm`) & rear (`Y = +48.5 mm`) pier footprints. Ensure the rear pier's `4.8 mm` vertical wire chase faces backward so the front granite masonry stays `100%` solid!
- [ ] **Step 4 — Route Under-Bridge `5V` LEDs & Lock Park Drive Deck:** Press a `65 mm` `5V` warm-white COB/fairy LED into the `10.4 × 68 × 2.6 mm` under-deck pocket of `fenway_bridge_deck`, route wires down the rear pier's vertical chase into Tile 3 east wire slot, and seat the girder deck cleanly onto both piers.
- [ ] **Step 5 — Wrap SE Switchback Stairs w/ Laser Amber Corrugated Panels & Canopy:** Glue the `3×` laser-cut translucent amber corrugated acrylic panels (South, East Turnaround, North — flutes vertical!) onto `fenway_bridge_stairs` with **PVA white glue**. Snap `fenway_stairs_canopy_roof` onto the stair posts and tuck against the SE bridge corner.
- [ ] **Step 6 — Park MBTA Yellow Bus `#2085` & Final Lighting Check:** Apply `'D Fenway'` nameboard & `'T'` decals, park MBTA Yellow Bus `#2085` (`04`) atop Park Drive Bridge (threading its optional `5V` wire through the bridge deck), power up the `5V` USB bus, and test `#3656` braking cleanly under the bridge over Track #7's magnet!

---

## 4. Wiring, Electronics & LED Hookups

- **Fenway Shelter (`~25 mA`):** `60 mm` `5V` COB strip behind `shelter_led_diffuser_fenway_white` → rear column groove → platform hole → **Tile 3 west slot (`X=790`)**.
- **Park Drive Underpass (`~25 mA`):** `65 mm` `5V` COB strip inside `fenway_bridge_deck`'s `68 mm` recessed pocket → **rear pier `4.8 mm` vertical chase** → **Tile 3 east slot (`X=864`)**.
- **Bus `#2085` Bridge Feed (`~30 mA`):** Shares the rear pier vertical chase straight up through `fenway_bridge_deck` into `#2085`'s belly port.

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
