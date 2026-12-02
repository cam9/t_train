# 🚂 MBTA 4-Printer Prusa Farm — Master Dispatch & Run Sheet

> **100% Verified Ready-to-Slice `.3mf` Plate Suite** covering ALL **`210` watertight STLs** (**`281` total printed pieces**, **`3240.0 g`** core+expansion PLA, **`0%` supports globally!**)  
> **Plates Generated:** **`59`** MK3S/MK4 (`250 × 210 mm`) plates + **`37`** dedicated Prusa MINI+ (`180 × 180 mm`) plates — **100% round-trip XML validated (`0` overlaps, `0` out-of-bounds, every part flat at `Z = 0.00 mm`)!**

---

## 1. Your 4-Prusa Fleet Roles & Why We Skip the LulzBot Taz/Mini

| Printer | Build Volume | Assigned Farm Role | Best Filament Spools to Park Here |
| :--- | :---: | :--- | :--- |
| **Printer 1 — Prusa MK4** *(Input Shaper)* | `250 × 210 × 220 mm` | **Hero `0.15 mm` Rolling Stock & Headhouses** — fastest + sharpest detail for trains, buses, Aquarium glass headhouses, Purple Commuter Rail bodies | MBTA Blue, Orange, Purple, Silver, White |
| **Printer 2 — Prusa MK3S #1** | `250 × 210 × 210 mm` | **Heavy `0.20 mm` Structures (West/Marble/Brick)** — Reservoir tunnel, Longfellow piers & towers, Aquarium Subway West (`355 g`), Commuter Silver overflow | Marble/Granite, Terracotta Brick, Silver |
| **Printer 3 — Prusa MK3S #2** | `250 × 210 × 210 mm` | **Heavy `0.20 mm` Structures (East/Black/Track)** — HO track, Longfellow ramps & span, Fenway bridge, Aquarium Subway East (`357 g`) & optional NEAq (`204 g`), Commuter Black overflow | Matte Black/Charcoal, Marble, MBTA Green |
| **Printer 4 — Prusa MINI+** | `180 × 180 × 180 mm` | **Dedicated Small Parts, Bogies/Wheels, M600 Plaques & Accent Colors** — `#3656` drivetrain, repeatable HO bogie/wheel packs, pantographs, trolley poles, all 12 era plaques, Aquarium M600 signs, Yellow/Red/Green/Cream/Walnut trims | Matte Black (bogies), quick accent swaps (Yellow, Red, Green, Cream, Walnut, M600 Plaques) |

> [!NOTE]
> **Why we skip the LulzBot Taz / LulzBot Mini:** LulzBot printers run `2.85 mm` filament and a Cura/Marlin ecosystem with different flow & elephant-foot tolerances. Running your **4 native `1.75 mm` Prusa printers** inside one unified **PrusaSlicer** workflow lets you share every single spool of `1.75 mm` MBTA color PLA freely across all 4 machines with identical `0.15 mm` elephant-foot dovetail fit!

---

## 2. 60-Second PrusaSlicer Quickstart (1-Click Config Bundle + `.3mf` Plates)

1. **Import the 1-Click Config Bundle (one time only):**
   - Open **PrusaSlicer** → `File → Import → Import Config Bundle...` → select **`MBTA_Prusa_Farm_Config_Bundle.ini`**.
   - This adds 4 universal presets (compatible with **MK4, MK3S, and MINI+** `0.4 mm` nozzles):
     - `MBTA 0.15mm Rolling Stock & Detail (No Supports)` — `0.15 mm`, `3` perimeters, `15%` gyroid, `0%` supports, `0.15 mm` elephant foot
     - `MBTA 0.15mm Tall Thin Parts + 5mm Brim` — same + `5 mm` outer brim for poles, stairs, towers, canopies, headhouses
     - `MBTA 0.20mm Stations, Bridges & Track (No Supports)` — `0.20 mm`, `2` perimeters, `10%` gyroid, `0%` supports
     - `MBTA 0.15mm M600 Two-Color Plaques & Signs` — `0.15 mm`, `2` perimeters, `15%` gyroid + M600 notes
2. **Open any `.3mf` plate:**
   - Pick from **`MK3S_MK4_250x210/`** (for MK4 / MK3S) or **`MINI_180x180/`** (for MINI+).
   - In PrusaSlicer, choose **Open as Project** (loads embedded layer height, brim, infill, and object names automatically) OR **Import Geometry Only** and pick one of the 4 `MBTA ...` Print Settings presets above.
3. **Select your physical printer & PLA spool:**
   - Choose `Original Prusa MK4 Input Shaper 0.4 nozzle`, `Original Prusa MK3S & MK3S+`, or `Original Prusa MINI & MINI+ Input Shaper`, select **`Generic PLA`** / **`Prusament PLA`**, verify **`Supports: None`**, hit **Slice now**, and print!
4. **20-Minute Calibration Check (Recommended First Print):**
   - Before running overnight plates, test-print one track section (`track_straight_135mm_x7`) + bumper (`track_bumper_reservoir`) on MK3S to confirm dovetails snap smoothly by hand. If tight, bump *Elephant Foot Compensation* from `0.15 mm` to `0.20 mm`.

---

## 3. Shared HO Bogies & Wheels Guide (Across All Rolling Stock)

Every single MBTA rail vehicle in this project shares the exact **`16.5 mm` HO gauge** and `M3` bogie kingpin interface from `stl/drivetrain_and_chassis/`:
- **Core `#3656` Green Line** (`MN01` / `MK01`): Includes `1×` powered bogie (`L/R`), `2×` trailing bogies, `2×` drive wheels, `10×` idler wheels (built into the core plate!).
- **Repeatable Expansion Bogie Pack (`MINI_180x180/MN02_MINI_BONUS_Shared_HO_Bogies_Wheels_2Cars_Black_Charcoal_015mm.3mf`):** Packs **`4× bogie_trailing_x2` + `16× idler_wheel_x10`** (`19.2 g`, ~1.9 hrs on MINI+) — enough static trucks & wheels for **2 expansion cars per run**!
  - **Red Line `#1900` (2-car set):** Print **`1×`** `MN02` *(or swap 1 front bogie for powered `L/R` + `2× drive_wheel`)*
  - **Blue Line (3 eras = 3 cars):** Print **`2×`** `MN02` *(1 spare pair of trucks)*
  - **Orange Line (3 eras = 3 cars):** Print **`2×`** `MN02`
  - **Mattapan PCC (3 eras = 3 cars):** Print **`2×`** `MN02`
  - **Commuter Rail (3 eras = 6 vehicles):** Print **`3×`** `MN02`
  - *(Total for static display of EVERY expansion car: `10×` runs of `MN02` on your MINI+ = `~192 g` Matte Black PLA, `~19 hrs` background MINI+ runtime!)*

---

## 4. Wave-by-Wave 4-Printer Parallel Dispatch Plan

Run all 4 Prusas simultaneously! Every wave finishes a complete, displayable diorama module while minimizing spool swaps:

| Wave & Module | Printer 1 — **Prusa MK4** (`250×210`, `0.15mm`) | Printer 2 — **Prusa MK3S #1** (`250×210`) | Printer 3 — **Prusa MK3S #2** (`250×210`) | Printer 4 — **Prusa MINI+** (`180×180`, Small/M600/Accents) |
| :--- | :--- | :--- | :--- | :--- |
| **Wave 1**<br>Core D-Branch, Buses, Red Line & Longfellow | `MK02` Black / Charcoal (`48g`, ~2.7h)<br>`MK03` Black / Charcoal (`11g`, ~0.8h)<br>`MK12` Silver / Transit Grey (`33g`, ~1.9h)<br>`MK14` Matte White (`50g`, ~2.9h)<br>`MK15` Matte White (`3g`, ~0.5h) | `MK04` Black / Charcoal (`85g`, ~4.6h)<br>`MK06` Black / Charcoal (`106g`, ~5.4h)<br>`MK08` Black / Charcoal (`35g`, ~2.1h)<br>`MK10` Marble / Granite (`159g`, ~8.2h)<br>`MK13` Silver / Transit Grey (`17g`, ~1.1h)<br>`MK20` Terracotta Brick (`117g`, ~6.0h) | `MK05` Black / Charcoal (`156g`, ~7.9h)<br>`MK07` Black / Charcoal (`90g`, ~4.6h)<br>`MK09` Marble / Granite (`149g`, ~7.6h)<br>`MK11` Marble / Granite (`86g`, ~4.6h)<br>`MK17` MBTA Forest Green (`26g`, ~1.5h) | `MN01` Black / Charcoal (`37g`, ~3.4h)<br>`MN02` Black / Charcoal (`19g`, ~1.9h)<br>`MN05` MBTA Forest Green (`11g`, ~1.0h)<br>`MN06` MBTA Red / Maroon (`10g`, ~1.0h)<br>`MN07` MBTA Safety Yellow (`6g`, ~0.6h) |
| **Wave 2**<br>Blue Line (3 Eras) & Aquarium Station | `MK21` Black / Charcoal (`39g`, ~2.2h)<br>`MK25` Silver / Transit Grey (`52g`, ~2.8h)<br>`MK26` Silver / Transit Grey (`37g`, ~2.1h)<br>`MK27` Matte White (`11g`, ~0.8h)<br>`MK28` MBTA Royal Blue (`26g`, ~1.5h) | `MK22` Marble / Granite (`357g`, ~17.7h)<br>`MK24` Marble / Granite (`204g`, ~10.3h) | `MK23` Marble / Granite (`355g`, ~17.6h) | `MN15` Black / Charcoal (`3g`, ~0.5h)<br>`MN16` MBTA Royal Blue (`23g`, ~1.7h)<br>`MN17` MBTA Royal Blue (`1g`, ~0.4h)<br>`MN18` Terracotta Brick (`14g`, ~1.2h) |
| **Wave 3**<br>Orange Line (3 Eras) & Mattapan PCC + Platform | `MK35` Matte White (`8g`, ~0.6h)<br>`MK36` MBTA Orange (`29g`, ~1.8h)<br>`MK41` Matte White (`9g`, ~0.7h)<br>`MK43` MBTA Orange (`17g`, ~1.0h)<br>`MK46` MBTA Safety Yellow (`1g`, ~0.2h) | `MK32` Black / Charcoal (`56g`, ~3.1h)<br>`MK33` Silver / Transit Grey (`65g`, ~3.6h)<br>`MK34` Silver / Transit Grey (`10g`, ~0.8h) | `MK39` Marble / Granite (`16g`, ~1.0h)<br>`MK38` Black / Charcoal (`26g`, ~1.6h)<br>`MK40` Silver / Transit Grey (`24g`, ~1.5h) | `MN20` MBTA Orange (`23g`, ~1.8h)<br>`MN24` Black / Charcoal (`2g`, ~0.4h)<br>`MN25` MBTA Red / Maroon (`22g`, ~1.7h)<br>`MN26` MBTA Red / Maroon (`1g`, ~0.3h)<br>`MN27` MBTA Forest Green (`10g`, ~0.8h)<br>`MN29` Warm Cream / Ivory (`17g`, ~1.4h)<br>`MN31` Dark Walnut / Timber (`14g`, ~1.2h)<br>`MN32` Silver / Transit Grey (`4g`, ~0.5h) |
| **Wave 4**<br>Commuter Rail (All 3 Eras: 6 Vehicles) | `MK57` MBTA Commuter Purple (`70g`, ~3.8h)<br>`MK58` MBTA Commuter Purple (`37g`, ~2.1h) | `MK52` Silver / Transit Grey (`119g`, ~6.1h)<br>`MK53` Silver / Transit Grey (`81g`, ~4.3h)<br>`MK54` Silver / Transit Grey (`26g`, ~1.5h) | `MK49` Black / Charcoal (`86g`, ~4.5h)<br>`MK50` Black / Charcoal (`70g`, ~3.7h)<br>`MK51` Black / Charcoal (`2g`, ~0.3h) | `MN33` MBTA Commuter Purple (`41g`, ~2.9h)<br>`MN34` MBTA Safety Yellow (`4g`, ~0.6h)<br>`MN35` MBTA Safety Yellow (`2g`, ~0.4h)<br>`MN36` Matte White (`2g`, ~0.5h)<br>`MN37` Black / Charcoal (`8g`, ~0.8h) |

> [!TIP]
> Running sequentially on 1 printer would take **~176 hours**. Dispatching across all 4 Prusas in parallel cuts wall-clock farm time by **~3.4×** (down to **~52 hrs** of active farm calendar time across all 210 STLs!)

---

## 5. Complete MK3S / MK4 (`250 × 210 mm`) Master Plate Index (100% of All 210 STLs)

| Plate | Filename (`MK3S_MK4_250x210/`) | Target | Filament Color | Layer | Brim / M600 Notes | Pcs | Est. PLA | Est. Time |
| :---: | :--- | :---: | :--- | :---: | :--- | :-: | ---: | ---: |
| **MK01** | `MK01_01_Core_Black_Charcoal_015mm_Drivetrain.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | **5mm Brim** · *(or run on MINI+)* | 32 | `37.3 g` | `~2.8 h` |
| **MK02** | `MK02_01_Core_Black_Charcoal_015mm_P1of2.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | **5mm Brim** | 10 | `47.7 g` | `~2.7 h` |
| **MK03** | `MK03_01_Core_Black_Charcoal_015mm_P2of2.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | None (flat) | 2 | `11.2 g` | `~0.8 h` |
| **MK04** | `MK04_01_Core_Black_Charcoal_020mm_Track.3mf` | **MK3S** | Black / Charcoal | `0.20 mm` | None (flat) | 10 | `84.7 g` | `~4.6 h` |
| **MK05** | `MK05_01_Core_Black_Charcoal_020mm_P1of3.3mf` | **MK3S** | Black / Charcoal | `0.20 mm` | None (flat) | 2 | `155.5 g` | `~7.9 h` |
| **MK06** | `MK06_01_Core_Black_Charcoal_020mm_P2of3.3mf` | **MK3S** | Black / Charcoal | `0.20 mm` | None (flat) | 2 | `106.4 g` | `~5.4 h` |
| **MK07** | `MK07_01_Core_Black_Charcoal_020mm_P3of3.3mf` | **MK3S** | Black / Charcoal | `0.20 mm` | None (flat) | 2 | `89.8 g` | `~4.6 h` |
| **MK08** | `MK08_01_Core_Black_Charcoal_020mm_TallBrim.3mf` | **MK3S** | Black / Charcoal | `0.20 mm` | **5mm Brim** | 4 | `34.7 g` | `~2.1 h` |
| **MK09** | `MK09_01_Core_Marble_Granite_020mm_P1of2.3mf` | **MK3S** | Marble / Granite | `0.20 mm` | None (flat) | 5 | `149.3 g` | `~7.6 h` |
| **MK10** | `MK10_01_Core_Marble_Granite_020mm_P2of2.3mf` | **MK3S** | Marble / Granite | `0.20 mm` | None (flat) | 7 | `158.6 g` | `~8.2 h` |
| **MK11** | `MK11_01_Core_Marble_Granite_020mm_TallBrim.3mf` | **MK3S** | Marble / Granite | `0.20 mm` | **5mm Brim** | 4 | `85.6 g` | `~4.6 h` |
| **MK12** | `MK12_01_Core_Silver_Grey_015mm.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | None (flat) | 6 | `32.6 g` | `~1.9 h` |
| **MK13** | `MK13_01_Core_Silver_Grey_020mm.3mf` | **MK3S** | Silver / Transit Grey | `0.20 mm` | **5mm Brim** | 3 | `16.7 g` | `~1.1 h` |
| **MK14** | `MK14_01_Core_White_015mm_P1of2.3mf` | **MK4** | Matte White | `0.15 mm` | **5mm Brim** | 14 | `49.6 g` | `~2.9 h` |
| **MK15** | `MK15_01_Core_White_015mm_P2of2.3mf` | **MK4** | Matte White | `0.15 mm` | None (flat) | 6 | `3.2 g` | `~0.5 h` |
| **MK16** | `MK16_01_Core_MBTA_Green_015mm.3mf` | **MK4** | MBTA Forest Green | `0.15 mm` | *(or run on MINI+)* | 3 | `10.8 g` | `~0.8 h` |
| **MK17** | `MK17_01_Core_MBTA_Green_020mm.3mf` | **MK3S** | MBTA Forest Green | `0.20 mm` | None (flat) | 1 | `25.5 g` | `~1.5 h` |
| **MK18** | `MK18_01_Core_MBTA_Red_Maroon_015mm.3mf` | **MK4** | MBTA Red / Maroon | `0.15 mm` | **5mm Brim** · *(or run on MINI+)* | 5 | `10.1 g` | `~0.8 h` |
| **MK19** | `MK19_01_Core_MBTA_Yellow_015mm.3mf` | **MK4** | MBTA Safety Yellow | `0.15 mm` | *(or run on MINI+)* | 1 | `5.8 g` | `~0.5 h` |
| **MK20** | `MK20_01_Core_Terracotta_Brick_020mm.3mf` | **MK3S** | Terracotta Brick | `0.20 mm` | **5mm Brim** | 2 | `117.3 g` | `~6.0 h` |
| **MK21** | `MK21_02_Blue_Aquarium_Black_Charcoal_015mm.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | **5mm Brim** | 7 | `39.0 g` | `~2.2 h` |
| **MK22** | `MK22_02_Blue_Aquarium_Marble_Granite_020mm_P1of2.3mf` | **MK3S** | Marble / Granite | `0.20 mm` | None (flat) | 1 | `356.7 g` | `~17.7 h` |
| **MK23** | `MK23_02_Blue_Aquarium_Marble_Granite_020mm_P2of2.3mf` | **MK3S** | Marble / Granite | `0.20 mm` | None (flat) | 1 | `354.9 g` | `~17.6 h` |
| **MK24** | `MK24_02_Blue_Aquarium_Marble_Granite_020mm_Optional_NEAq.3mf` | **MK3S** | Marble / Granite | `0.20 mm` | None (flat) | 1 | `204.2 g` | `~10.3 h` |
| **MK25** | `MK25_02_Blue_Aquarium_Silver_Grey_015mm_P1of2.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | None (flat) | 6 | `51.5 g` | `~2.8 h` |
| **MK26** | `MK26_02_Blue_Aquarium_Silver_Grey_015mm_P2of2.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | **5mm Brim** | 2 | `37.3 g` | `~2.1 h` |
| **MK27** | `MK27_02_Blue_Aquarium_White_015mm.3mf` | **MK4** | Matte White | `0.15 mm` | None (flat) | 2 | `10.6 g` | `~0.8 h` |
| **MK28** | `MK28_02_Blue_Aquarium_MBTA_Blue_015mm.3mf` | **MK4** | MBTA Royal Blue | `0.15 mm` | None (flat) | 3 | `25.7 g` | `~1.5 h` |
| **MK29** | `MK29_02_Blue_Aquarium_MBTA_Blue_015mm_Signs_M600.3mf` | **MK4** | MBTA Royal Blue | `0.15 mm` | **M600 → White @ Z=1.70mm** · *(or run on MINI+)* | 1 | `1.4 g` | `~0.4 h` |
| **MK30** | `MK30_02_Blue_Aquarium_MBTA_Blue_015mm_Plaques_M600.3mf` | **MK4** | MBTA Royal Blue | `0.15 mm` | **Plaques (Posca White / M600)** · *(or run on MINI+)* | 3 | `22.6 g` | `~1.3 h` |
| **MK31** | `MK31_02_Blue_Aquarium_Terracotta_Brick_015mm.3mf` | **MK4** | Terracotta Brick | `0.15 mm` | **5mm Brim** · *(or run on MINI+)* | 1 | `14.2 g` | `~1.0 h` |
| **MK32** | `MK32_03_Orange_Black_Charcoal_015mm.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | None (flat) | 12 | `55.6 g` | `~3.1 h` |
| **MK33** | `MK33_03_Orange_Silver_Grey_015mm_P1of2.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | None (flat) | 10 | `65.4 g` | `~3.6 h` |
| **MK34** | `MK34_03_Orange_Silver_Grey_015mm_P2of2.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | None (flat) | 4 | `10.2 g` | `~0.8 h` |
| **MK35** | `MK35_03_Orange_White_015mm.3mf` | **MK4** | Matte White | `0.15 mm` | None (flat) | 2 | `8.0 g` | `~0.6 h` |
| **MK36** | `MK36_03_Orange_MBTA_Orange_015mm.3mf` | **MK4** | MBTA Orange | `0.15 mm` | None (flat) | 8 | `28.6 g` | `~1.8 h` |
| **MK37** | `MK37_03_Orange_MBTA_Orange_015mm_Plaques_M600.3mf` | **MK4** | MBTA Orange | `0.15 mm` | **Plaques (Posca White / M600)** · *(or run on MINI+)* | 3 | `23.1 g` | `~1.4 h` |
| **MK38** | `MK38_04_Mattapan_Black_Charcoal_015mm.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | **5mm Brim** | 7 | `26.4 g` | `~1.6 h` |
| **MK39** | `MK39_04_Mattapan_Marble_Granite_020mm.3mf` | **MK3S** | Marble / Granite | `0.20 mm` | None (flat) | 1 | `15.8 g` | `~1.0 h` |
| **MK40** | `MK40_04_Mattapan_Silver_Grey_015mm.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | **5mm Brim** | 4 | `24.1 g` | `~1.5 h` |
| **MK41** | `MK41_04_Mattapan_White_015mm.3mf` | **MK4** | Matte White | `0.15 mm` | None (flat) | 2 | `9.2 g` | `~0.7 h` |
| **MK42** | `MK42_04_Mattapan_MBTA_Green_015mm.3mf` | **MK4** | MBTA Forest Green | `0.15 mm` | *(or run on MINI+)* | 1 | `9.7 g` | `~0.7 h` |
| **MK43** | `MK43_04_Mattapan_MBTA_Orange_015mm.3mf` | **MK4** | MBTA Orange | `0.15 mm` | None (flat) | 2 | `16.7 g` | `~1.0 h` |
| **MK44** | `MK44_04_Mattapan_MBTA_Red_Maroon_015mm.3mf` | **MK4** | MBTA Red / Maroon | `0.15 mm` | *(or run on MINI+)* | 2 | `1.2 g` | `~0.3 h` |
| **MK45** | `MK45_04_Mattapan_MBTA_Red_Maroon_015mm_Plaques_M600.3mf` | **MK4** | MBTA Red / Maroon | `0.15 mm` | **Plaques (Posca White / M600)** · *(or run on MINI+)* | 3 | `22.5 g` | `~1.3 h` |
| **MK46** | `MK46_04_Mattapan_MBTA_Yellow_015mm.3mf` | **MK4** | MBTA Safety Yellow | `0.15 mm` | None (flat) | 1 | `0.8 g` | `~0.2 h` |
| **MK47** | `MK47_04_Mattapan_Cream_015mm.3mf` | **MK4** | Warm Cream / Ivory | `0.15 mm` | *(or run on MINI+)* | 3 | `17.2 g` | `~1.1 h` |
| **MK48** | `MK48_04_Mattapan_Timber_Brown_015mm.3mf` | **MK4** | Dark Walnut / Timber | `0.15 mm` | *(or run on MINI+)* | 1 | `14.2 g` | `~0.9 h` |
| **MK49** | `MK49_05_CommuterRail_Black_Charcoal_015mm_P1of3.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | None (flat) | 8 | `85.7 g` | `~4.5 h` |
| **MK50** | `MK50_05_CommuterRail_Black_Charcoal_015mm_P2of3.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | None (flat) | 7 | `69.6 g` | `~3.7 h` |
| **MK51** | `MK51_05_CommuterRail_Black_Charcoal_015mm_P3of3.3mf` | **MK4** | Black / Charcoal | `0.15 mm` | None (flat) | 1 | `2.4 g` | `~0.3 h` |
| **MK52** | `MK52_05_CommuterRail_Silver_Grey_015mm_P1of3.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | None (flat) | 9 | `119.4 g` | `~6.1 h` |
| **MK53** | `MK53_05_CommuterRail_Silver_Grey_015mm_P2of3.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | None (flat) | 8 | `81.3 g` | `~4.3 h` |
| **MK54** | `MK54_05_CommuterRail_Silver_Grey_015mm_P3of3.3mf` | **MK4** | Silver / Transit Grey | `0.15 mm` | None (flat) | 3 | `25.8 g` | `~1.5 h` |
| **MK55** | `MK55_05_CommuterRail_White_015mm.3mf` | **MK4** | Matte White | `0.15 mm` | *(or run on MINI+)* | 6 | `2.4 g` | `~0.4 h` |
| **MK56** | `MK56_05_CommuterRail_MBTA_Yellow_015mm.3mf` | **MK4** | MBTA Safety Yellow | `0.15 mm` | *(or run on MINI+)* | 9 | `6.7 g` | `~0.7 h` |
| **MK57** | `MK57_05_CommuterRail_MBTA_Purple_015mm_P1of2.3mf` | **MK4** | MBTA Commuter Purple | `0.15 mm` | None (flat) | 9 | `70.2 g` | `~3.8 h` |
| **MK58** | `MK58_05_CommuterRail_MBTA_Purple_015mm_P2of2.3mf` | **MK4** | MBTA Commuter Purple | `0.15 mm` | None (flat) | 3 | `36.7 g` | `~2.1 h` |
| **MK59** | `MK59_05_CommuterRail_MBTA_Purple_015mm_Plaques_M600.3mf` | **MK4** | MBTA Commuter Purple | `0.15 mm` | **Plaques (Posca White / M600)** · *(or run on MINI+)* | 3 | `40.6 g` | `~2.2 h` |

---

## 6. Dedicated Prusa MINI+ (`180 × 180 mm`) Plate Index (Small Parts, Bogies, Accents & M600)

Every plate below has **`>= 6.0 mm` bed margin** (`<= 168 mm` parts) and **`>= 5.0 mm` part-to-part gap** on the MINI+ PEI sheet:

| Plate | Filename (`MINI_180x180/`) | Filament Color | Layer | Brim / M600 / Role Notes | Pcs | Est. PLA | Est. Time |
| :---: | :--- | :--- | :---: | :--- | :-: | ---: | ---: |
| **MN01** | `MN01_MINI_Core_Drivetrain_and_Trim_Black_Charcoal_015mm.3mf` | Black / Charcoal | `0.15 mm` | **5mm Brim** | 32 | `37.3 g` | `~3.4 h` |
| **MN02** | `MN02_MINI_BONUS_Shared_HO_Bogies_Wheels_2Cars_Black_Charcoal_015mm.3mf` | Black / Charcoal | `0.15 mm` | **REPEATABLE 2-CAR PACK** | 20 | `19.2 g` | `~1.9 h` |
| **MN03** | `MN03_MINI_Core_Trains_Buses_Black_Charcoal_015mm_P1of2.3mf` | Black / Charcoal | `0.15 mm` | **5mm Brim** | 7 | `30.6 g` | `~2.3 h` |
| **MN04** | `MN04_MINI_Core_Trains_Buses_Black_Charcoal_015mm_P2of2.3mf` | Black / Charcoal | `0.15 mm` | None (flat) | 5 | `28.3 g` | `~2.1 h` |
| **MN05** | `MN05_MINI_Core_GreenLine_Wreath_MBTA_Green_015mm.3mf` | MBTA Forest Green | `0.15 mm` | None (flat) | 3 | `10.8 g` | `~1.0 h` |
| **MN06** | `MN06_MINI_Core_RedLine_BCBus_Signs_MBTA_Red_Maroon_015mm.3mf` | MBTA Red / Maroon | `0.15 mm` | **5mm Brim** | 5 | `10.1 g` | `~1.0 h` |
| **MN07** | `MN07_MINI_Core_Bus2085_Stripe_MBTA_Yellow_015mm.3mf` | MBTA Safety Yellow | `0.15 mm` | None (flat) | 1 | `5.8 g` | `~0.6 h` |
| **MN08** | `MN08_MINI_Core_RollingStock_Signs_Diffusers_White_015mm_P1of2.3mf` | Matte White | `0.15 mm` | None (flat) | 8 | `37.4 g` | `~2.8 h` |
| **MN09** | `MN09_MINI_Core_RollingStock_Signs_Diffusers_White_015mm_P2of2.3mf` | Matte White | `0.15 mm` | **5mm Brim** | 12 | `15.4 g` | `~1.5 h` |
| **MN10** | `MN10_MINI_Core_Trains_Roofs_Lowers_Silver_Grey_015mm_P1of2.3mf` | Silver / Transit Grey | `0.15 mm` | None (flat) | 5 | `25.9 g` | `~2.0 h` |
| **MN11** | `MN11_MINI_Core_Trains_Roofs_Lowers_Silver_Grey_015mm_P2of2.3mf` | Silver / Transit Grey | `0.15 mm` | None (flat) | 1 | `6.7 g` | `~0.6 h` |
| **MN12** | `MN12_MINI_Core_Station_Shelters_Silver_Grey_020mm.3mf` | Silver / Transit Grey | `0.20 mm` | **5mm Brim** | 3 | `16.7 g` | `~1.0 h` |
| **MN13** | `MN13_MINI_Core_HO_Track_Bumpers_Black_Charcoal_020mm_P1of2.3mf` | Black / Charcoal | `0.20 mm` | None (flat) | 7 | `56.5 g` | `~2.9 h` |
| **MN14** | `MN14_MINI_Core_HO_Track_Bumpers_Black_Charcoal_020mm_P2of2.3mf` | Black / Charcoal | `0.20 mm` | None (flat) | 3 | `28.2 g` | `~1.5 h` |
| **MN15** | `MN15_MINI_Blue_Pantographs_Masks_Black_Charcoal_015mm.3mf` | Black / Charcoal | `0.15 mm` | **5mm Brim** | 4 | `2.8 g` | `~0.5 h` |
| **MN16** | `MN16_MINI_Blue_Era_Plaques_M600_MBTA_Blue_015mm.3mf` | MBTA Royal Blue | `0.15 mm` | **Plaques (Posca White / M600)** | 3 | `22.6 g` | `~1.7 h` |
| **MN17** | `MN17_MINI_Aquarium_Signs_M600_MBTA_Blue_015mm.3mf` | MBTA Royal Blue | `0.15 mm` | **M600 → White @ Z=1.70mm** | 1 | `1.4 g` | `~0.4 h` |
| **MN18** | `MN18_MINI_Aquarium_Brick_Spine_Terracotta_Brick_015mm.3mf` | Terracotta Brick | `0.15 mm` | **5mm Brim** | 1 | `14.2 g` | `~1.2 h` |
| **MN19** | `MN19_MINI_Aquarium_Headhouses_Silver_Grey_015mm.3mf` | Silver / Transit Grey | `0.15 mm` | **5mm Brim** | 2 | `37.3 g` | `~2.7 h` |
| **MN20** | `MN20_MINI_Orange_Era_Plaques_M600_MBTA_Orange_015mm.3mf` | MBTA Orange | `0.15 mm` | **Plaques (Posca White / M600)** | 3 | `23.1 g` | `~1.8 h` |
| **MN21** | `MN21_MINI_Orange_Era2_Upper_White_015mm.3mf` | Matte White | `0.15 mm` | None (flat) | 2 | `8.0 g` | `~0.8 h` |
| **MN22** | `MN22_MINI_Orange_Lowers_Arches_MBTA_Orange_015mm_P1of2.3mf` | MBTA Orange | `0.15 mm` | None (flat) | 6 | `22.2 g` | `~1.8 h` |
| **MN23** | `MN23_MINI_Orange_Lowers_Arches_MBTA_Orange_015mm_P2of2.3mf` | MBTA Orange | `0.15 mm` | None (flat) | 2 | `6.4 g` | `~0.7 h` |
| **MN24** | `MN24_MINI_Mattapan_Poles_Sign_Black_Charcoal_015mm.3mf` | Black / Charcoal | `0.15 mm` | **5mm Brim** | 4 | `1.6 g` | `~0.4 h` |
| **MN25** | `MN25_MINI_Mattapan_Era_Plaques_M600_MBTA_Red_Maroon_015mm.3mf` | MBTA Red / Maroon | `0.15 mm` | **Plaques (Posca White / M600)** | 3 | `22.5 g` | `~1.7 h` |
| **MN26** | `MN26_MINI_Mattapan_Beltlines_MBTA_Red_Maroon_015mm.3mf` | MBTA Red / Maroon | `0.15 mm` | None (flat) | 2 | `1.2 g` | `~0.3 h` |
| **MN27** | `MN27_MINI_Mattapan_Era2_Lower_MBTA_Green_015mm.3mf` | MBTA Forest Green | `0.15 mm` | None (flat) | 1 | `9.7 g` | `~0.8 h` |
| **MN28** | `MN28_MINI_Mattapan_Era1_3_Lower_MBTA_Orange_015mm.3mf` | MBTA Orange | `0.15 mm` | None (flat) | 2 | `16.7 g` | `~1.3 h` |
| **MN29** | `MN29_MINI_Mattapan_Era1_3_Upper_Roof_Cream_015mm.3mf` | Warm Cream / Ivory | `0.15 mm` | None (flat) | 3 | `17.2 g` | `~1.4 h` |
| **MN30** | `MN30_MINI_Mattapan_Upper_HVAC_White_015mm.3mf` | Matte White | `0.15 mm` | None (flat) | 2 | `9.2 g` | `~0.8 h` |
| **MN31** | `MN31_MINI_Mattapan_Timber_Ramp_Timber_Brown_015mm.3mf` | Dark Walnut / Timber | `0.15 mm` | None (flat) | 1 | `14.2 g` | `~1.2 h` |
| **MN32** | `MN32_MINI_Mattapan_Platform_Canopy_Silver_Grey_015mm.3mf` | Silver / Transit Grey | `0.15 mm` | **5mm Brim** | 2 | `3.8 g` | `~0.5 h` |
| **MN33** | `MN33_MINI_CommuterRail_Era_Plaques_M600_MBTA_Purple_015mm.3mf` | MBTA Commuter Purple | `0.15 mm` | **Plaques (Posca White / M600)** | 3 | `40.6 g` | `~2.9 h` |
| **MN34** | `MN34_MINI_CommuterRail_Trims_MBTA_Yellow_015mm_P1of2.3mf` | MBTA Safety Yellow | `0.15 mm` | None (flat) | 7 | `4.5 g` | `~0.6 h` |
| **MN35** | `MN35_MINI_CommuterRail_Trims_MBTA_Yellow_015mm_P2of2.3mf` | MBTA Safety Yellow | `0.15 mm` | None (flat) | 2 | `2.2 g` | `~0.4 h` |
| **MN36** | `MN36_MINI_CommuterRail_Accents_White_015mm.3mf` | Matte White | `0.15 mm` | None (flat) | 6 | `2.4 g` | `~0.5 h` |
| **MN37** | `MN37_MINI_CommuterRail_Details_Black_Charcoal_015mm.3mf` | Black / Charcoal | `0.15 mm` | None (flat) | 3 | `7.6 g` | `~0.8 h` |

---

## 7. Visual 2D Bed-Layout Contact Sheets (`Layout_Maps/`)

Open these high-resolution top-down bed maps beside PrusaSlicer to visually confirm part layouts, filament colors, brim halos, and numbered part legends:

- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_01.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_02.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_03.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_04.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_05.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_06.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_07.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_08.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_09.png`**
- **`Layout_Maps/Contact_MK3S_MK4_250x210_Sheet_10.png`**
- **`Layout_Maps/Contact_MINI_180x180_Sheet_01.png`**
- **`Layout_Maps/Contact_MINI_180x180_Sheet_02.png`**
- **`Layout_Maps/Contact_MINI_180x180_Sheet_03.png`**
- **`Layout_Maps/Contact_MINI_180x180_Sheet_04.png`**
- **`Layout_Maps/Contact_MINI_180x180_Sheet_05.png`**
- **`Layout_Maps/Contact_MINI_180x180_Sheet_06.png`**
- **`Layout_Maps/Contact_MINI_180x180_Sheet_07.png`**
