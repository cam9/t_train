# 07 — MBTA Red Line (`#1900`) & Longfellow ("Salt-and-Pepper") Bridge Guide (`1:87` HO)

> **100% Track-Compatible with the Green Line `#3656`!** Both the Red Line `#1900` subway car and the **Longfellow Bridge's built-in recessed `16.5 mm` HO track slots** use the exact same snap-fit HO track & dovetails — so you can run either train across the Charles River or connect them into a combined office/home MBTA layout!

![Red Line #1900 Crossing the Longfellow Salt-and-Pepper Bridge](../renders/14_longfellow_bridge_red_line_diorama.png)

---

## 1. What Makes This Red Line `#1900` + Longfellow Kit Special
- **Authentic `1:87` HO Proportions (`8.50"` / `216 mm` long × `1.34"` / `34 mm` wide × `1.54"` / `39.2 mm` tall):**
  - Splits cleanly at the center subway door into **two `108 mm` interlocking halves** so every single part fits flat on the **Prusa MINI+ (`180 × 180 × 180 mm`)** with **zero supports**!
  - **4-Color Click-Together Stack (Zero Painting!):**
    1. **Silver / Light Gray PLA:** Corrugated stainless-steel lower ribs (`red_line_lower_silver_x2.stl`) + sleek arched subway roof with rooftop HVAC fairing (`red_line_roof_silver_x2.stl`)
    2. **MBTA Red PLA (`#DA291C`):** Bold wrap-around horizontal Red Line stripe with embossed `"T"` roundels (`red_line_stripe_red_x2.stl`)
    3. **Matte Black PLA:** Sleek wrap-around window band with 3 bi-parting subway doors/side (`red_line_upper_black_x2.stl`), heavy-rail anti-climbers & WABCO couplers (`red_line_bumper_black_x2.stl`), interlocking chassis (`red_line_chassis_a.stl` + `red_line_chassis_b.stl`), and `2×` HO bogies
    4. **Matte White PLA:** Translucent glowing window diffusers (`red_line_diffuser_white_x4.stl`)
- **Motorized *OR* Static Push/Display Build:**
  - **Static Display / Push Toy (\$0 electronics!):** Print `2× bogie_trailing_x2.stl` + `8× idler_wheel_x10.stl` + `4×` `Ø2×25 mm` dowel pins → rolls silky-smooth across the Longfellow Bridge!
  - **Motorized Auto-Shuttle (Charles/MGH ↔ Kendall/MIT):** Drop in the **exact same** `GW1812-N20` worm motor (`bogie_powered_L/R` + `drive_wheel_x2`) + `Adafruit #3898` slim LiPo + `QT Py #4600` + `Charger BFF #5397` + `DRV8833 #3297` + [`firmware/green_line_shuttle/code.py`](../firmware/green_line_shuttle/code.py)!
- **Iconic Boston Longfellow ("Salt-and-Pepper") Bridge (`16.8"` / `426 mm` full 2-span centerpiece!):**
  - Built-in **recessed `16.5 mm` HO center median track slots** with molded HO rails & snap-fit male/female dovetails right between the two roadway lanes!
  - Graceful steel ribbed arches (`longfellow_bridge_span_x2.stl`), pointed granite river cutwater pier (`longfellow_bridge_pier.stl`), paired classical granite **"Salt-and-Pepper Shaker"** towers (`longfellow_salt_pepper_tower_x2.stl` — print Qty 2 for a 1-pier centerpiece or Qty 4 for a 2-pier double crossing!), ornate Boston cast-iron railings (`longfellow_bridge_railing_x4.stl`), and shore abutments (`longfellow_end_abutment_x2.stl`)!

---

## 2. Prusa MINI+ Print Plates (All `≤ 162 mm`, Zero Supports!)

| Color (`1.75 mm` PLA) | STL Files & Quantities | Settings |
| :--- | :--- | :--- |
| **Silver / Light Gray** *(or Marble for granite!)* | • `red_line_lower_silver_x2.stl` (**Qty 2**)<br>• `red_line_roof_silver_x2.stl` (**Qty 2**)<br>• `longfellow_bridge_pier.stl` (**Qty 1**)<br>• `longfellow_salt_pepper_tower_x2.stl` (**Qty 2** — or Qty 4!)<br>• `longfellow_end_abutment_x2.stl` (**Qty 2**) | Train: `0.15 mm`, `3` perimeters, `15%` infill<br>Bridge/Towers: `0.20 mm`, `2` perimeters, **`10%` gyroid infill** |
| **MBTA Red (`#DA291C`)** | • `red_line_stripe_red_x2.stl` (**Qty 2**) | `0.15 mm`, `3` perimeters, `15%` infill |
| **Matte Black / Charcoal** | • `red_line_upper_black_x2.stl` (**Qty 2**)<br>• `red_line_bumper_black_x2.stl` (**Qty 2**)<br>• `red_line_chassis_a.stl` + `red_line_chassis_b.stl`<br>• `longfellow_bridge_span_x2.stl` (**Qty 2** — classic dark iron arch spans!)<br>• `longfellow_bridge_railing_x4.stl` (**Qty 4**)<br>• Bogies & wheels from `stl/drivetrain_and_chassis/` | Train/Railings: `0.15 mm`, `3` perimeters<br>Arch Spans: `0.20 mm`, `2` perimeters, **`10%` gyroid infill** |
| **Matte White** | • `red_line_diffuser_white_x4.stl` (**Qty 4**) | `0.15 mm`, `100%` (only `0.5 mm` thin!) |

---

## 3. Step-by-Step LEGO-Style Assembly (~45 Min!)

![Red Line #1900 Click-Together Multi-Color Exploded View](../renders/13_red_line_exploded_multicolor.png)

### Step 1 — Assemble the Longfellow Bridge
1. Snap **End Abutment 1** → **Arch Span 1** → **Center Granite Cutwater Pier** → **Arch Span 2** → **End Abutment 2** together using the built-in HO track dovetails (dab of super glue on pier/span seams makes it rock-solid!).
2. Drop the **2× Granite Salt-and-Pepper Towers** squarely into the projecting front & rear plinth sockets on the Center Pier.
3. Snap the **4× Cast-Iron Railings** into the outer sidewalk slots along both spans.
4. *(Optional)* Snap additional `track_straight_135mm` pieces (supported on simple wooden blocks or foam board at `Z = 37.8 mm`) onto either end for an extended **Charles/MGH ↔ Kendall/MIT** Red Line run!

### Step 2 — Snap Together the `#1900` Red Line Subway Car
1. **Link Chassis:** Slide `red_line_chassis_a`'s interlocking tab into `red_line_chassis_b`'s center pocket and lock with one `M3 × 8 mm` bolt & nut. Attach front (`bogie_powered` or `bogie_trailing`) and rear (`bogie_trailing`) bogies with `M3 × 12 mm` kingpins.
2. **Optional Motor & Auto-Shuttle:** Drop in your `GW1812-N20` motor, `#3898` slim LiPo (Car A bay), and stacked `QT Py #4600 + Charger BFF #5397` + `DRV8833 #3297` (Car B bay) — identical wiring to [`03_POWER_AND_ELECTRONICS.md`](03_POWER_AND_ELECTRONICS.md)!
3. **Click the 4-Color Body Stack:** For each half, click **Silver Lower** → **MBTA Red Stripe** → **Matte Black Window Band** (slip in the White diffusers + warm-white LEDs!) → **Silver Arched Roof** (slip in backlit **`ALEWIFE`** / **`ASHMONT`** paper signs from [`mbta_red_line_decal_sheet_300dpi.png`](../renders/mbta_red_line_decal_sheet_300dpi.png)!). Join the two halves smoothly at the center door seam and fasten to the chassis with `M2.5 × 8 mm` screws from underneath.
4. **Snap in Couplers & Decals:** Snap `red_line_bumper_black_x2` into both noses, apply `"T"` roundels & `#1900` fleet numbers, and set your Red Line car right onto the Longfellow Bridge's built-in HO rails!
