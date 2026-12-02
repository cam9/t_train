# 05 — Reservoir Station & Rooftop Busway Print & Build Guide

> West Credenza Bookend  •  Brookline Brick Tunnel Cave + Curved Rooftop Bus Loop + Concrete Stairs + `'T Reservoir'` Shelter
> **Visual LEGO-Style Manual:** Open **`05_Reservoir_Station_Busway_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`262.9 g`** across **`8` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `station_reservoir_tunnel_cave.stl` | Terracotta Brick (or Marble) | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `173.2 × 111.2 × 53.8` | `109.7 g` |
| `station_reservoir_brick_wing_pier.stl` | Terracotta Brick (or Marble) | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `40.0 × 8.2 × 53.8` | `7.6 g` |
| `station_reservoir_bus_loop.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `172.0 × 110.0 × 15.9` | `51.3 g` |
| `station_reservoir_plaza_overpass.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `40.0 × 62.5 × 12.4` | `8.9 g` |
| `station_reservoir_busway_base.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `112.0 × 53.0 × 60.0` | `63.3 g` |
| `station_reservoir_stair_canopy.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `97.2 × 21.2 × 22.0` | `6.4 g` |
| `station_reservoir_plaza_shelter.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `37.3 × 30.9 × 40.4` | `8.2 g` |
| `station_reservoir_platform.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `149.1 × 14.5 × 23.8` | `7.5 g` |

### Quick Part Notes
- **`station_reservoir_tunnel_cave.stl`:** Brookline brick tunnel cave w/ 45° vaults & Ø7.2mm LED chimney
- **`station_reservoir_brick_wing_pier.stl`:** Thin brick wing pier supporting over-track concrete plaza
- **`station_reservoir_bus_loop.stl`:** Curved rooftop bus loop deck (locks onto tunnel bosses at Z=52)
- **`station_reservoir_plaza_overpass.stl`:** Over-track concrete plaza, waiting bench & planter bed
- **`station_reservoir_busway_base.stl`:** 13-step concrete pedestrian stairs + upper busway landing
- **`station_reservoir_stair_canopy.stl`:** Open-sided dark slate overhead stair canopy (slim posts!)
- **`station_reservoir_plaza_shelter.stl`:** Barrel-vaulted open-front 'T Reservoir' plaza shelter
- **`station_reservoir_platform.stl`:** Below-grade Reservoir platform beside Track #2

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `reservoir_shelter_windows_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Clear Cast Acrylic (`155 × 65 mm`) | RED = Cut (`24 mm/s`, `60%` @ 50W) · GREEN = Ignore/Light Label | `7×` plaza shelter window panes (`3×` back `7.8×18.0`, `3×` east `9.0×18.0`, `1×` west `8.4×18.0 mm`) + `T RESERVOIR` fascia lens (`30.0×3.6 mm`) |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Position Brick Tunnel Cave & Wing Pier Over Track #1:** Center `station_reservoir_tunnel_cave` over Track #1 (with `track_bumper_reservoir` tucked inside the west wall). Butt `station_reservoir_brick_wing_pier` flush against the east mouth of the south brick wall. Confirm `#3656` clears the `46 mm` tunnel bore cleanly.
- [ ] **Step 2 — Thread Hidden `5V` Tunnel Ceiling & Busway Chimney LEDs:** Enter `5V` power via the west rear notch (`Y=0`) or Tile 1 baseplate slot. Run one `5V` warm-white branch **straight UP the `Ø7.2 mm` vertical chimney** (feeds the rooftop BC Shuttle Bus!), and run a `180 mm` `5V` warm-white COB/fairy strip along the top tunnel ceiling groove. **Test lit BEFORE locking the roof on!**
- [ ] **Step 3 — Lock Curved Rooftop Bus Loop & Over-Track Plaza Overpass:** Pass the BC Bus LED pigtail through the bus loop hole, then drop `station_reservoir_bus_loop` squarely onto the 4 registration bosses at `Z = 52.0 mm`. Seat `station_reservoir_plaza_overpass` flush onto the brick wing pier & east tunnel lip (includes waiting bench & corner planter bed!).
- [ ] **Step 4 — Mate Stepped Concrete Stairs & Open-Sided Stair Canopy:** Slide `station_reservoir_busway_base` (13 concrete steps + upper landing) flush against the north-east tunnel face. Lower dark-slate `station_reservoir_stair_canopy` onto the stair post sockets.
- [ ] **Step 5 — Glaze & Snap Barrel-Vaulted `'T Reservoir'` Plaza Shelter:** Tack the `7×` laser-cut `1.5 mm` clear acrylic window panes inside `station_reservoir_plaza_shelter` using **PVA white glue**. Snap onto the `Z = 58.2 mm` plaza facing south (`-Y` open front toward tracks!). Apply `'T Reservoir'` plaque.
- [ ] **Step 6 — Below-Grade Platform, BC Stop Sign & Rooftop Bus:** Color the raised front edge of `station_reservoir_platform` yellow (paint pen) and position beside Track #2. Snap `bc_bus_stop_sign` into the rooftop island, connect the chimney LED into your BC Shuttle Bus (`03`), and park angled `+10°` along the bus loop!

---

## 4. Wiring, Electronics & LED Hookups

- **Tunnel Ceiling Illumination:** `180 mm` `5V` warm-white COB strip (`~60 mA`) or `6×` fairy LEDs seated in the top `10 × 3.8 mm` ceiling groove — lights up `#3656` inside the tunnel & under the plaza overpass!
- **BC Shuttle Bus Vertical Chimney:** `Ø7.2 mm` vertical chase runs straight from the Tile 1 `12×6 mm` baseplate wire slot up through `station_reservoir_tunnel_cave` & `station_reservoir_bus_loop` directly into `bc_bus_chassis_black`'s belly port.
- **Zero-Visible Exit:** All leads exit cleanly out the flat underside chase / west rear cable notch into the hidden under-baseplate `5V` USB rail.

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
