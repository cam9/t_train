# 09 — HO Track System & Credenza Baseplate Print & Build Guide

> `38.2"` (`970 mm`) Snap-Fit `1:87` HO Plastic Track  •  3-Tile Laser-Cut Baseplate + Hidden Station Magnets + `5V` LED Bus
> **Visual LEGO-Style Manual:** Open **`09_Track_and_Baseplate_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`77.5 g`** *(+`7.2 g` optional)* across **`4` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `track_straight_135mm_x7.stl` | Dark Charcoal / Matte Black | 7 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `141.0 × 28.5 × 7.3` | `10.5 g` (`73.5 g` tot) |
| `track_bumper_reservoir.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `22.0 × 28.5 × 18.3` | `2.1 g` |
| `track_bumper_fenway.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `16.0 × 28.5 × 18.3` | `1.9 g` |
| `track_curve_R175_30deg_optional.stl` *(opt)* | Dark Charcoal / Matte Black | 1 | 0.20 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `101.3 × 34.0 × 7.3` | `7.2 g` |

### Quick Part Notes
- **`track_straight_135mm_x7.stl`:** 135mm HO straight track w/ underside magnet pockets (7x = 37.2")
- **`track_bumper_reservoir.stl`:** West Reservoir end bumper (male dovetail tab)
- **`track_bumper_fenway.stl`:** East Fenway end bumper (female dovetail socket)
- **`track_curve_R175_30deg_optional.stl`:** Optional 30° R175 curve (12x = full tabletop oval!)

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `d_branch_credenza_baseplate_tile_1_west_reservoir_3mm.{svg,dxf}` | `3.0 mm` (`1/8"`) Baltic Birch Plywood or MDF (`350 × 200 mm`) | RED = Cut Outline & `12×6 mm` LED Slot (`18 mm/s`, `75%`) · BLUE = Score Track Centerline (`100 mm/s`, `22%`) · GREEN = Engrave Footprints (`250 mm/s`, `32%`) | Tile 1 West (`325×180 mm`) w/ right puzzle tab, engraved Reservoir Tunnel & Busway footprint, and `5V` LED wire slot |
| `d_branch_credenza_baseplate_tile_2_center_longwood_3mm.{svg,dxf}` | `3.0 mm` (`1/8"`) Baltic Birch Plywood or MDF (`350 × 200 mm`) | RED = Cut Outline & `12×6 mm` LED Slot · BLUE = Score Centerline · GREEN = Engrave Footprints | Tile 2 Center (`325×180 mm`) w/ left notch + right tab, engraved Longwood Station footprint, and shelter LED wire slot |
| `d_branch_credenza_baseplate_tile_3_east_fenway_3mm.{svg,dxf}` | `3.0 mm` (`1/8"`) Baltic Birch Plywood or MDF (`350 × 200 mm`) | RED = Cut Outline & `2×` LED Slots · BLUE = Score Centerline · GREEN = Engrave Footprints | Tile 3 East (`325×180 mm`) w/ left notch, engraved Fenway Platform, Front/Rear Piers & SE Stairs footprints + `2×` wire slots |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Laser-Cut & Lock All 3 Credenza Baseplate Tiles (`975 × 180 mm`):** Cut Tiles 1, 2 & 3 from `3.0 mm` Baltic birch plywood or MDF. Interlock **Tile 1 (West Reservoir)** → **Tile 2 (Center Longwood)** → **Tile 3 (East Fenway)** flat on your `39"` credenza. Tape underside seams with painter's tape (for easy storage) OR wood-glue permanently, and stick **`6–8×` `4–6 mm` silicone rubber feet** underneath to form a hidden `5V` cable chase!
- [ ] **Step 2 — Fit-Test & Snap `7×` HO Straight Tracks + End Bumpers (`38.2"`):** Print `1×` `track_straight_135mm_x7` first (`0.20 mm`, `3` perimeters, `15%` gyroid, `0.15 mm` elephant-foot comp) to verify crisp dovetail snap-fit. Print all `7×` straights + `track_bumper_reservoir` (west) + `track_bumper_fenway` (east), snap together (`970 mm` / `38.2"`), and lightly sand any tiny vertical rail joint lip flush with 220-grit sandpaper.
- [ ] **Step 3 — Press & Glue `3×` Hidden `6×2 mm` Neodymium Station Magnets:** Flip the snapped track upside down and seat `6×2 mm` (or `5×2 mm`) magnets with a tiny drop of CA super glue into these exact underside pockets: (1) **Track #1 (`X = 111 mm`)** → Reservoir Tunnel stop; (2) **Track #4 (`X = 67.5 mm`, optional)** → Longwood mid-line stop; (3) **Track #7 (`X = 24 mm`)** → Fenway Station stop! *(Polarity doesn't matter — reed switches trigger on both N & S poles!)*
- [ ] **Step 4 — Align Track on Baseplate & Route `5V` Diorama LED Bus:** Center the `38.2"` track between the laser-engraved `Y = ±14.25 mm` roadbed lines. Feed your `5V` warm-white USB LED branches up through all 4 baseplate wire slots (Tile 1 Reservoir/BC Bus, Tile 2 Longwood, Tile 3 Fenway Shelter & Bridge/Yellow Bus), exit the single USB-A plug out the rear of Tile 1, place all landmarks on their engraved footprints, and test-roll `#3656`!

---

## 4. Wiring, Electronics & LED Hookups

- **Track Power:** **NONE!** All HO tracks are `100%` 3D-printed PLA — zero electrical shorts, zero metal rail cleaning, completely safe for kids & office desks!
- **Magnetic Auto-Shuttle Trigger Positions:** Track #1 (`X = 111 mm` Reservoir), Track #4 (`X = 67.5 mm` Longwood — omit & set `HAS_MID_MAGNET = False` in `code.py` for express shuttle!), Track #7 (`X = 24 mm` Fenway).
- **Under-Baseplate `5V` USB Distribution Bus:** Elevate the 3 interlocked plywood tiles on `4–6 mm` stick-on rubber feet and route one `5V` USB warm-white fairy string or parallel `28 AWG` bus up through all 4 laser-cut `12 × 6 mm` wire slots (`~190–250 mA` total @ `5V`).

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
