# 06 — Longwood Station & Olmsted Stone Wall Print & Build Guide

> Center Credenza Mid-Line Stop  •  Glowing Curved Cantilevered Shelter + Brookline Granite Retaining Wall
> **Visual LEGO-Style Manual:** Open **`06_Longwood_Station_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`34.0 g`** across **`4` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `station_longwood_platform.stl` | Marble / Light Concrete Gray | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `129.1 × 28.5 × 23.8` | `10.6 g` |
| `station_longwood_shelter.stl` | Silver / Light Gray | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `68.0 × 38.7 × 22.6` | `6.3 g` |
| `station_longwood_stone_wall.stl` | Marble / Granite Stone | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `122.4 × 14.0 × 33.8` | `16.8 g` |
| `shelter_led_diffuser_longwood_white.stl` | Matte White | 1 | 0.15 mm | 2 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `60.0 × 5.6 × 0.7` | `0.3 g` |

### Quick Part Notes
- **`station_longwood_platform.stl`:** Accessible platform w/ Ø4.4mm LED hole & underside wire chase
- **`station_longwood_shelter.stl`:** 2-post sweeping curved canopy w/ ceiling LED channel
- **`station_longwood_stone_wall.stl`:** Brookline Olmsted granite retaining wall + park fence
- **`shelter_led_diffuser_longwood_white.stl`:** 0.7mm warm-white canopy ceiling LED diffuser bar

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `longwood_shelter_glazing_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Clear Cast Acrylic (`130 × 56 mm`) | RED = Cut (`24 mm/s`, `60%`) · **BLUE = Score Vertical Mullions (`120 mm/s`, `16%`)** · GREEN = Ignore | Rear windscreen glass (`57.0×17.8 mm` w/ 3 crisp scored vertical glass pane dividers!) + `LONGWOOD` nameboard lens (`43.4×2.4 mm`) |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Paint Yellow Tactile Edge & Position Platform + Stone Wall:** Run a yellow paint pen / Sharpie along the raised `4.2 mm` front tactile edge of `station_longwood_platform`. Position beside Track #4 aligned over Tile 2's engraved rectangle & wire slot. Place `station_longwood_stone_wall` directly behind at `Y = +48 mm`.
- [ ] **Step 2 — Install `5V` Canopy LED Strip & White Diffuser:** Press a `55 mm` `5V` warm-white COB LED strip (or `3×` fairy LEDs) into the `6.0 × 2.4 mm` under-canopy channel of `station_longwood_shelter`. Click `shelter_led_diffuser_longwood_white` cleanly underneath to eliminate LED hotspots. Tuck the thin wire down the rear `2.2 mm` column groove.
- [ ] **Step 3 — Slip Laser Windscreen Glass & Snap Shelter onto Platform:** Slip the laser-cut `1.5 mm` clear acrylic windscreen (`57.0×17.8 mm`, scored mullions!) behind the rear shelter pickets with tiny dabs of **PVA white glue**. Thread the LED wire down through the platform's `Ø4.4 mm` hole into the underside chase, and snap both shelter posts firmly into the platform sockets.
- [ ] **Step 4 — Snap `'T'` Lollipop Sign & Apply `'LONGWOOD'` Decals:** Apply front & back `Ø10.4 mm` `'(T)'` decals onto `1×` `mbta_t_lollipop_sign_x2` (printed in Object `07`) and press into the east platform socket. Apply the `'D Longwood'` nameboard decal onto the shelter header (optionally add the laser acrylic nameboard lens).

---

## 4. Wiring, Electronics & LED Hookups

- **Canopy Light Bar:** `55 mm` `5V` warm-white COB strip (`~20 mA`) or `3×` fairy LEDs behind `shelter_led_diffuser_longwood_white.stl`.
- **Hidden Wire Path:** Rear `2.2 mm` vertical column groove → `Ø4.4 mm` platform through-hole → `6 × 3.6 mm` under-platform chase → **Tile 2 `12×6 mm` baseplate wire slot** → `5V` USB parallel bus.
- **Optional Mid-Line Stop:** With a `6×2 mm` magnet pressed under Track #4 (`X = 67.5 mm`) and `HAS_MID_MAGNET = True` in `code.py`, `#3656` pauses `3.2 s` beside Longwood's glowing shelter and rings `1×` *"DING!"*.

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
