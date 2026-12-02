# 08 — Longfellow (`Salt-and-Pepper`) Bridge Print & Build Guide

> `38.8"` (`986 mm`) Photo-Calibrated 4-Pylon Charles River Crossing  •  Graded Approach Ramps + Built-In `16.5 mm` HO Track
> **Visual LEGO-Style Manual:** Open **`08_Longfellow_Bridge_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`504.4 g`** *(+`27.8 g` optional)* across **`9` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `longfellow_bridge_pier_x2.stl` | Marble / Granite Stone | 2 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `79.2 × 175.4 × 31.1` | `57.7 g` (`115.4 g` tot) |
| `longfellow_salt_pepper_tower_x4.stl` | Marble / Granite Stone | 4 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `43.2 × 45.6 × 99.2` | `21.4 g` (`85.6 g` tot) |
| `longfellow_bridge_span.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `168.0 × 78.0 × 28.2` | `38.5 g` |
| `longfellow_bridge_railing_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `154.0 × 11.9 × 1.6` | `1.5 g` (`3.0 g` tot) |
| `longfellow_ramp_up_lower.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `176.0 × 78.0 × 21.2` | `53.3 g` |
| `longfellow_ramp_up_upper.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `176.0 × 79.6 × 32.2` | `77.6 g` |
| `longfellow_ramp_down_upper.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `176.0 × 79.6 × 32.2` | `77.9 g` |
| `longfellow_ramp_down_lower.stl` | Dark Charcoal / Matte Black | 1 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `176.0 × 78.0 × 21.2` | `53.1 g` |
| `longfellow_end_abutment_optional_x2.stl` *(opt)* | Marble / Granite Stone | 2 | 0.20 mm | 2 | 10% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `34.0 × 84.0 × 26.2` | `13.9 g` (`27.8 g` tot) |

### Quick Part Notes
- **`longfellow_bridge_pier_x2.stl`:** 5-faceted granite bastion piers w/ City Seal & Viking prows
- **`longfellow_salt_pepper_tower_x4.stl`:** ALL 4 photo-calibrated 99.2mm granite Salt-and-Pepper pylons!
- **`longfellow_bridge_span.stl`:** Center ribbed iron arch span w/ built-in 16.5mm HO track
- **`longfellow_bridge_railing_x2.stl`:** Ornate cast-iron railings (or swap w/ laser black acrylic!)
- **`longfellow_ramp_up_lower.stl`:** Left lower approach ramp (Z=0 -> 11mm, parabolic easement)
- **`longfellow_ramp_up_upper.stl`:** Left upper arched approach ramp (Z=11 -> 22mm, spandrel ribs)
- **`longfellow_ramp_down_upper.stl`:** Right upper arched approach ramp (Z=22 -> 11mm)
- **`longfellow_ramp_down_lower.stl`:** Right lower approach ramp down to Z=0
- **`longfellow_end_abutment_optional_x2.stl`:** Optional flat shelf-mode abutments (ONLY if skipping ramps!)

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `longfellow_baseplate_west_half_boston_side_3mm.{svg,dxf}` | `3.0 mm` (`1/8"`) Baltic Birch Plywood, MDF, or Blue Acrylic (`365 × 148 mm`) | RED = Cut (`18 mm/s`, `75%`) · GREEN = Engrave Pier & Track Guides (`250 mm/s`, `30%`) | West half (`345×130 mm`) w/ right interlocking puzzle tab + engraved track centerline & Salt-and-Pepper Pier box |
| `longfellow_baseplate_east_half_cambridge_side_3mm.{svg,dxf}` | `3.0 mm` (`1/8"`) Baltic Birch Plywood, MDF, or Blue Acrylic (`365 × 148 mm`) | RED = Cut (`18 mm/s`, `75%`) · GREEN = Engrave Pier & Track Guides (`250 mm/s`, `30%`) | East half (`345×130 mm`) w/ matching left puzzle notch + engraved track centerline & Salt-and-Pepper Pier box |
| `longfellow_bridge_railings_1_5mm_black_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Matte Black Cast Acrylic or Delrin (`170 × 50 mm`) | RED = Cut (`24 mm/s`, `60%`) · GREEN = Ignore/Light Label | Optional ultra-crisp laser-cut wrought-iron balustrade railings (`2×` `154.0×11.9 mm` — razor-sharp upgrade over FDM railings!) |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Lock Optional Charles River Baseplate & Slide Left Ramp Together:** Interlock the 2 laser-cut `3 mm` plywood/blue acrylic baseplate halves via their puzzle tab. Slide `longfellow_ramp_up_upper` straight DOWN vertically into `longfellow_ramp_up_lower`'s full-height dovetail seam until the `16.5 mm` HO rails feel dead-flush.
- [ ] **Step 2 — Slide Right Approach Ramp Together:** Slide `longfellow_ramp_down_upper` vertically into `longfellow_ramp_down_lower` via its matching full-height locking dovetail. *(Compact shelf mode instead? Skip all 4 ramp pieces & snap `2× longfellow_end_abutment_optional_x2` directly onto the piers!)*
- [ ] **Step 3 — Mate Left Ramp → Granite Pier 1 → Center Iron Arch Span:** Every Longfellow section has a female dovetail on the left (`-X`) and male dovetail on the right (`+X`). Snap Left Ramp → Pier 1 (5-faceted granite bastion w/ City Seal & Viking prow!) → `longfellow_bridge_span`. *(Optional: 2 tiny drops of CA gel at pier/span seams make the bridge rigid enough to carry in one piece.)*
- [ ] **Step 4 — Lock Granite Pier 2 → Right Ramp (`38.8"` Total Span!):** Snap Pier 2 onto the right side of the center arch span, then snap the Right Ramp onto Pier 2. Roll `#1900` Red Line (or `#3656` Green Line!) by hand across every rail joint — smooth `45 mm` parabolic easements eliminate coupler scraping!
- [ ] **Step 5 — Drop ALL 4 Granite Salt-and-Pepper Pylons into Plinth Sockets:** Orient each `99.2 mm` chamfered-octagonal granite pylon so its classical doorway pavilion faces outward toward the pier's wide flat front facet, and drop all 4 squarely into Pier 1 & Pier 2's recessed plinth sockets.
- [ ] **Step 6 — Snap Cast-Iron Railings & Connect End Bumpers or HO Track:** Press `2× longfellow_bridge_railing_x2` (3D-printed OR laser-cut `1.5 mm` black acrylic!) into the center arch sidewalk slots. Click `track_bumper_reservoir` / `fenway` onto both `Z = 0` outer ramp ends for a standalone `38.8"` credenza shuttle — OR snap directly into flat HO track (`09`)!

---

## 4. Wiring, Electronics & LED Hookups

- **100% Mechanical / Zero Bridge Wiring Required!** Built-in `16.5 mm` HO rails require no power (both Red Line `#1900` and Green Line `#3656` run on onboard `3.7V` LiPo batteries!).
- **Optional Auto-Shuttle Magnets:** Tape or CA-glue `2×` `6×2 mm` neodymium disc magnets underneath the flat `Z = 0` outer toes of `ramp_up_lower` and `ramp_down_lower` so a motorized Red Line `#1900` (running `code.py` w/ `HAS_MID_MAGNET = False`) automatically climbs over the bridge, pauses at each end, flips headlights, and reverses!
- **Optional Charles River Night Glow:** Cut the 2 baseplate halves from translucent blue acrylic and run a warm/cool `5V` USB LED strip underneath for a shimmering Boston skyline river reflection!

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
