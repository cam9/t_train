# 07 — MBTA Red Line (`#1900`) & Longfellow ("Salt-and-Pepper") Bridge Guide (`1:87` HO v2.0)

> **100% Track-Compatible with the Green Line `#3656`!** Both the Red Line `#1900` subway car and the **4-Pylon Longfellow Bridge's built-in recessed `16.5 mm` HO track slots & smooth graded approach ramps** use the exact same snap-fit HO track & dovetails — so either train rolls straight off flat `Z = 0` tabletop track, climbs smoothly up the arched steel ramp, glides right between **all 4 iconic Salt-and-Pepper pylons**, and descends back to `Z = 0` on the other side!

![Red Line #1900 Crossing the 4-Pylon Longfellow Bridge with Approach Ramps](../renders/14_longfellow_bridge_red_line_diorama.png)

![Close-Up of Authentic 8-Sided Salt-and-Pepper Granite Pylons & Viking-Prow Piers](../renders/16_longfellow_pylon_closeup.png)

![Charles River Side Elevation — 4 Salt-and-Pepper Pylons & Graded Approach Ramps](../renders/15_longfellow_bridge_side_elevation.png)

---

## 1. What Makes This Red Line `#1900` + Longfellow `v3.0` Kit Special
- **Authentic `1:87` HO Proportions (`8.50"` / `216 mm` long × `1.34"` / `34 mm` wide × `1.54"` / `39.2 mm` tall):**
  - Splits cleanly at the center subway door into **two `108 mm` interlocking halves** so every single part fits flat on the **Prusa MINI+ (`180 × 180 × 180 mm`)** with **zero supports**!
  - **4-Color Click-Together Stack (Zero Painting!):**
    1. **Silver / Light Gray PLA:** Corrugated stainless-steel lower ribs (`red_line_lower_silver_x2.stl`) + sleek arched subway roof with rooftop HVAC fairing (`red_line_roof_silver_x2.stl`)
    2. **MBTA Red PLA (`#DA291C`):** Bold wrap-around horizontal Red Line stripe with embossed `"T"` roundels (`red_line_stripe_red_x2.stl`)
    3. **Matte Black PLA:** Sleek wrap-around window band with 3 bi-parting subway doors/side (`red_line_upper_black_x2.stl`), heavy-rail anti-climbers & WABCO couplers (`red_line_bumper_black_x2.stl`), interlocking chassis (`red_line_chassis_a.stl` + `red_line_chassis_b.stl`), and `2×` HO bogies
    4. **Matte White PLA:** Translucent glowing window diffusers (`red_line_diffuser_white_x4.stl`)
- **Motorized *OR* Static Push/Display Build:**
  - **Static Display / Push Toy (\$0 electronics!):** Print `2× bogie_trailing_x2.stl` + `8× idler_wheel_x10.stl` + `4×` `Ø2×25 mm` dowel pins → rolls silky-smooth up and over the Longfellow Bridge!
  - **Motorized Auto-Shuttle (Charles/MGH ↔ Kendall/MIT):** Drop in the **exact same** `GW1812-N20` worm motor (`bogie_powered_L/R` + `drive_wheel_x2` w/ silicone O-ring traction tires!) + `Adafruit #3898` slim LiPo + `QT Py #4600` + `Charger BFF #5397` + `DRV8833 #3297` + [`firmware/green_line_shuttle/code.py`](../firmware/green_line_shuttle/code.py)! The self-braking worm gear + O-ring tires climb the smooth `7.9%` (`4.5°`) grade effortlessly with `4×` traction margin and zero downhill coasting!
- **Full 4-Pylon Longfellow ("Salt-and-Pepper") Bridge + Smooth Approach Ramps (`38.35"` / `974 mm` total — fits edge-to-edge on a `38–39"` credenza!):**
  - **ALL 4 Authentic Regular 8-Sided Granite "Salt-and-Pepper Shaker" Pylons (`48 × 54 × 128 mm` above terrace — exact `3.27×` Red Line train height!):** Dramatically **outset stepped regular octagonal base** with **projecting square-topped classical doorway pavilions** (pilasters & stepped hoods) and **4 antique globe-lantern brackets on the `45°` diagonal faces** → clean battered 8-sided ashlar shaft with **tiny narrow rectangular vertical slit windows** → tight octagonal belt-course → upper drum with **signature circular oculus / bullseye medallions** → **8-ribbed broad Salt-and-Pepper dome** with **4 corner shoulder scroll buttresses** & granite finial knob!
  - **2 Monumental Pointed `90°` V-Prow Pentagonal Granite Cutwater Piers (`66 × 174 mm`)** with a **raised perimeter granite parapet wall** encircling the stone observation terrace around each tower, plus sculpted **Viking-ship prows** & **Boston/Cambridge City Seal medallions** right on the pointed V-prow noses!
  - **Center Ribbed Steel Arch Span (`162 mm`)** with ornate snap-in cast-iron balustrade railings (`longfellow_bridge_railing_x2.stl`).
  - **2-Piece Smoothly Lofted Approach Ramps on BOTH Ends (`340 mm` / `13.4"` per side):** Built-in stair-step-free `16.5 mm` HO rails with `45 mm` parabolic vertical easements (zero coupler/belly scraping!), flanking Charles River arches, full-height sliding dovetails at the mid-ramp seams, and standard `Z = 0` snap-fit HO track dovetails on both outer ends!

---

## 2. Prusa MINI+ Print Plates (All `≤ 176 mm`, Zero Supports!)

| Color (`1.75 mm` PLA) | STL Files & Quantities | Settings |
| :--- | :--- | :--- |
| **Marble / Granite Stone** | • `longfellow_bridge_pier_x2.stl` (**Qty 2**)<br>• `longfellow_salt_pepper_tower_x4.stl` (**Qty 4** — ALL 4 pylons!)<br>• *(Optional compact shelf mode only)* `longfellow_end_abutment_optional_x2.stl` | `0.20 mm`, `2` perimeters, **`10%` gyroid infill** |
| **Silver / Light Gray** | • `red_line_lower_silver_x2.stl` (**Qty 2**)<br>• `red_line_roof_silver_x2.stl` (**Qty 2**) | `0.15 mm`, `3` perimeters, `15%` infill |
| **MBTA Red (`#DA291C`)** | • `red_line_stripe_red_x2.stl` (**Qty 2**) | `0.15 mm`, `3` perimeters, `15%` infill |
| **Matte Black / Charcoal** | • `longfellow_bridge_span.stl` (**Qty 1** — Center arch span)<br>• `longfellow_bridge_railing_x2.stl` (**Qty 2** — Center span railings)<br>• `longfellow_ramp_up_lower.stl` + `longfellow_ramp_up_upper.stl` (**Left Ramp**)<br>• `longfellow_ramp_down_upper.stl` + `longfellow_ramp_down_lower.stl` (**Right Ramp**)<br>• `red_line_upper_black_x2.stl` (**Qty 2**), `red_line_bumper_black_x2.stl` (**Qty 2**)<br>• `red_line_chassis_a.stl` + `red_line_chassis_b.stl` + bogies & wheels | Bridge/Ramps: `0.20 mm`, `2` perimeters, **`10%` gyroid infill**<br>Train/Railings: `0.15 mm`, `3` perimeters |
| **Matte White** | • `red_line_diffuser_white_x4.stl` (**Qty 4**) | `0.15 mm`, `100%` (only `0.5 mm` thin!) |

---

## 3. Step-by-Step LEGO-Style Assembly (~45 Min!)

![Red Line #1900 Click-Together Multi-Color Exploded View](../renders/13_red_line_exploded_multicolor.png)

### Step 1 — Assemble the 4-Pylon Longfellow Bridge & Approach Ramps (Left → Right!)
Every single piece has a **female dovetail on the left (`-X`)** and a **male dovetail on the right (`+X`)**, so the entire `36.8"` bridge clicks together foolproof in order:
1. Slide **`longfellow_ramp_up_lower`** → **`longfellow_ramp_up_upper`** together vertically via their full-height sliding dovetail (rock-solid self-aligning rail seam!).
2. Snap **Left Ramp** → **Granite Pier 1** → **Center Steel Arch Span** → **Granite Pier 2** → **`longfellow_ramp_down_upper`** → **`longfellow_ramp_down_lower`**! *(A tiny dab of super glue on the pier/span seams makes the bridge rigid enough to pick up as one unit.)*
3. Drop **ALL 4 Granite Salt-and-Pepper Pylons** squarely into the 4 plinth sockets on Pier 1 & Pier 2.
4. Snap the **2× Ornate Cast-Iron Railings** into the center arch span sidewalk slots.
5. Snap `track_bumper_reservoir` / `track_bumper_fenway` directly onto the `Z = 0` outer ends for a self-contained **`38.3"` credenza shuttle**, OR click straight into flat `track_straight_135mm` pieces to run an extended **Charles/MGH ↔ Kendall/MIT** layout!

### Step 2 — Snap Together the `#1900` Red Line Subway Car
1. **Link Chassis:** Slide `red_line_chassis_a`'s interlocking tab into `red_line_chassis_b`'s center pocket and lock with one `M3 × 8 mm` bolt & nut. Attach front (`bogie_powered` or `bogie_trailing`) and rear (`bogie_trailing`) bogies with `M3 × 12 mm` kingpins.
2. **Optional Motor & Auto-Shuttle:** Drop in your `GW1812-N20` motor (with silicone O-ring tires on `drive_wheel_x2`!), `#3898` slim LiPo (Car A bay), and stacked `QT Py #4600 + Charger BFF #5397` + `DRV8833 #3297` (Car B bay) — identical wiring to [`03_POWER_AND_ELECTRONICS.md`](03_POWER_AND_ELECTRONICS.md)!
3. **Click the 4-Color Body Stack:** For each half, click **Silver Lower** → **MBTA Red Stripe** → **Matte Black Window Band** (slip in the White diffusers + warm-white LEDs!) → **Silver Arched Roof** (slip in backlit **`ALEWIFE`** / **`ASHMONT`** paper signs from [`mbta_red_line_decal_sheet_300dpi.png`](../renders/mbta_red_line_decal_sheet_300dpi.png)!). Join the two halves smoothly at the center door seam and fasten to the chassis with `M2.5 × 8 mm` screws from underneath.
4. **Snap in Couplers & Decals:** Snap `red_line_bumper_black_x2` into both noses, apply `"T"` roundels & `#1900` fleet numbers, and watch your Red Line car climb right up the approach ramp and glide between all 4 Salt-and-Pepper pylons!
