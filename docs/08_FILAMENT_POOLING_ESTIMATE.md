# 08 — Exact Filament Estimates (Grams Per Print) & Office Spool Pooling Guide

> **Slicing Assumptions (Prusa MINI+ `0.4 mm` nozzle, PLA `1.24 g/cm³`):**
> - **Train bodies, chassis, bogies, wheels, HO track & railings:** `0.15 mm` layers, `3` perimeters, `15%` gyroid infill (solid thin shells).
> - **Landmarks, tunnel cave, bridge spans, ramps, piers & towers:** `0.20 mm` layers, `2` perimeters, **`10%` gyroid infill** (lightweight, crisp hollow structure without wasting filament!).
> - Every single gram number below was computed directly from our **54 watertight STL meshes** via [`scripts/verify_stls.py`](../scripts/verify_stls.py).

---

## 1. Quick Executive Summary — Office Filament Pool

You already have **Green PLA** at work, and a coworker is sharing **Matte White** and **Matte Black**! Here is the combined total for **1× Full Green Line `#3656` + `38.2"` D-Branch Diorama** AND **1× Full Red Line `#1900` + `38.8"` `v7.0` 4-Pylon Longfellow Bridge with Smooth Approach Ramps**:

| PLA Color (`1.75 mm`) | Green Line + Reservoir/Fenway | Red Line + 4-Pylon Longfellow + Ramps | Combined Net | **w/ +15% Safety Margin** | Status / What to Pool & Buy |
| :--- | ---: | ---: | ---: | ---: | :--- |
| **MBTA Green** | `10.8 g` *(+`15.6 g` if green Fenway deck)* | `0 g` | `10.8–26.4 g` | **`~15–30 g`** | **ALREADY HAVE** (Office Green spool!) |
| **Matte White** | `7.2–9.2 g` | `2.4 g` | `9.6–11.6 g` | **`~15 g`** | **COVERED** (Coworker sharing!) |
| **Matte Black** | `118.2 g` | `335.7 g` | `453.9 g` | **`~522 g`** | **CHECK COWORKER SPOOL!** Needs ~½ spool (`≥ 550 g`); if low, **pool 1× `1 kg` Matte Black (~\$17)**! |
| **Marble / Stone Gray** | `146.9–162.5 g` | `201.0 g` | `347.9–363.5 g` | **`~420 g`** | **BUY 1× `1 kg` Marble PLA (~\$20)** — prints ALL granite landmarks + leaves `~580 g` for coworkers! |
| **Silver / Silk Silver** *(or Light Gray)* | `24.3 g` | `21.2 g` | `45.5 g` | **`~55 g`** | **BUY 1× `250 g` mini-spool (~\$10)** *(or skip & print in Light Gray/Marble to save a spool!)* |
| **MBTA Red (`#DA291C`)** | `<0.1 g` | `5.2 g` | `5.3 g` | **`~10 g`** | **BUY 1× `250 g` mini-spool (~\$10)** — barely 5g per car (prints ~40 Red Line cars!) |

> [!TIP]
> **Total Pooled Filament Buy = ~\$40** (if your coworker has `≥ 550 g` of Matte Black left), or **~\$57 total** including a fresh `1 kg` Matte Black spool so your coworker's spool stays full! Split 2–4 ways across coworkers, that's **~\$14–\$28/person** with **50–95% of every spool left over**!

### Best Amazon Spool Picks for Pooling (`1.75 mm` PLA)
1. **Granite Landmarks (Reservoir Cave, Fenway Bridge, Platforms, Longfellow Piers & ALL 4 Salt-and-Pepper Pylons):** **ELEGOO or Hatchbox Marble PLA (`1 kg`, ~\$19–\$22)** — speckled granite hides layer lines automatically!
2. **Dark Iron Bridge, Ramps & Track (if topping off coworker's Black):** **ELEGOO / Overture Matte Black PLA (`1 kg`, ~\$16–\$18)**.
3. **Train Roofs, Shelters & Red Line Stainless Bodies:** **Overture Silk Silver or Polymaker PolyTerra Ash Gray (`250 g` mini-spool ~\$10)**.
4. **Red Line Stripe & Wreath Bow:** **eSUN Fire Engine Red / Overture Red PLA (`250 g` mini-spool ~\$10)**.
5. *(Budget Multi-Pack Hack)* Grab an Amazon **`4× 250 g` PLA Multi-Pack (Silver/Gray + Red + Black + White, ~\$22)** + **1× `1 kg` Marble PLA (~\$20)**!

---

## 2. Per-Print Grams Breakdown — Green Line `#3656` + `38.2"` D-Branch

### A. MBTA Green PLA (Office Spool) — `10.8 g` *(or `26.4 g` w/ Green Fenway Deck)*
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `body_green/body_green_car_a.stl` | 1 | `5.3 g` | `5.3 g` | Car A lower green body |
| `body_green/body_green_car_b.stl` | 1 | `5.3 g` | `5.3 g` | Car B lower green body |
| `holiday_accessories/christmas_wreath_green.stl` | 1 | `0.2 g` | `0.2 g` | Snap-on nose wreath |
| *(Optional)* `stations_and_bridge/fenway_bridge_deck.stl` | 1 | `15.6 g` | `15.6 g` | Print Green for historic Park Drive iron girders, or Marble for stone! |

### B. Matte White PLA (Coworker Sharing) — `7.2–9.2 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `body_white/body_white_upper_x2.stl` | 2 | `2.9 g` | `5.8 g` | Upper window bands (Car A & B) |
| `stations_and_bridge/mbta_t_lollipop_sign_x2.stl` | 2 | `0.7 g` | `1.4 g` | Longwood & Fenway `"T"` signs |
| *(Skip if laser-cutting acrylic)* `body_white/window_diffuser_strip_x4.stl` | 4 | `0.5 g` | `2.0 g` | 3D-printed diffuser strips |

### C. Matte Black PLA (Coworker Sharing) — `118.2 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `track/track_straight_135mm_x7.stl` | 7 | `10.5 g` | `73.5 g` | `37.2"` straight HO track w/ magnet pockets |
| `track/track_bumper_reservoir.stl` | 1 | `2.1 g` | `2.1 g` | Left end stop inside Reservoir cave |
| `track/track_bumper_fenway.stl` | 1 | `1.9 g` | `1.9 g` | Right end stop at Fenway |
| `drivetrain_and_chassis/chassis_car_a.stl` | 1 | `6.9 g` | `6.9 g` | Car A chassis + LiPo & reed pocket |
| `drivetrain_and_chassis/chassis_car_b.stl` | 1 | `7.7 g` | `7.7 g` | Car B chassis + QT Py/DRV8833 + USB-C hatch |
| `drivetrain_and_chassis/bogie_powered_L.stl` + `_R.stl` | 1+1 | `1.3 g` | `2.6 g` | `GW1812-N20` clamshell motor bogie |
| `drivetrain_and_chassis/bogie_trailing_x2.stl` | 2 | `3.2 g` | `6.4 g` | Center & rear trailing bogies |
| `drivetrain_and_chassis/drive_wheel_x2.stl` | 2 | `0.5 g` | `1.0 g` | D-shaft motor drive wheels |
| `drivetrain_and_chassis/idler_wheel_x10.stl` | 10 | `0.4 g` | `4.0 g` | Free-rolling flanged HO wheels |
| *(Optional)* `drivetrain_and_chassis/bell_solenoid_mount_car_b_optional.stl` | 1 | `3.3 g` | `3.3 g` | Onboard brass bell cradle |
| `body_dark_charcoal/articulation_bellows.stl` | 1 | `3.3 g` | `3.3 g` | Center accordion joint |
| `stations_and_bridge/fenway_bridge_catenary_gantry.stl` | 1 | `3.3 g` | `3.3 g` | Overhead iron catenary bridge gantry |
| `body_dark_charcoal/*` (bumpers, panels, pantograph, bezels, mirrors) | set | — | `2.2 g` | `bumper` `0.8g` + `panel` `0.6g` + `panto` `0.5g` + `bezels/mirrors` `0.3g` |

### D. Silver / Light Gray PLA (Pooled) — `24.3 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `body_silver_roof/roof_silver_car_a.stl` | 1 | `5.7 g` | `5.7 g` | Car A arched roof + backlit sign brow |
| `body_silver_roof/roof_silver_car_b.stl` | 1 | `5.7 g` | `5.7 g` | Car B arched roof |
| `stations_and_bridge/station_longwood_shelter.stl` | 1 | `5.7 g` | `5.7 g` | Curved cantilevered canopy |
| `stations_and_bridge/station_fenway_shelter.stl` | 1 | `7.2 g` | `7.2 g` | Curved cantilevered Fenway canopy |

### E. Marble / Granite Stone PLA (Pooled) — `146.9–162.5 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `stations_and_bridge/station_reservoir_tunnel_cave.stl` | 1 | `72.6 g` | `72.6 g` | Barrel-vault Reservoir stone portal & cave (`2` perim / `10%` infill!) |
| `stations_and_bridge/fenway_bridge_pier_x2.stl` | 2 | `19.4 g` | `38.8 g` | Granite rusticated overpass piers |
| `stations_and_bridge/station_reservoir_platform.stl` | 1 | `12.6 g` | `12.6 g` | Reservoir platform (`149 mm`) |
| `stations_and_bridge/station_longwood_platform.stl` | 1 | `10.3 g` | `10.3 g` | Longwood platform (`129 mm`) |
| `stations_and_bridge/station_fenway_platform.stl` | 1 | `12.6 g` | `12.6 g` | Fenway platform (`149 mm`) |
| *(If stone instead of green)* `stations_and_bridge/fenway_bridge_deck.stl` | 1 | `15.6 g` | `15.6 g` | Fenway overpass deck |

---

## 3. Per-Print Grams Breakdown — Red Line `#1900` + Full 4-Pylon Longfellow Bridge w/ Ramps

### A. MBTA Red PLA (Pooled Mini-Spool) — `5.2 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `red_line_train/red_line_stripe_red_x2.stl` | 2 | `2.6 g` | **`5.2 g`** | Iconic horizontal MBTA Red stripe (2 halves) |

### B. Silver / Light Gray PLA (Pooled) — `21.2 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `red_line_train/red_line_lower_silver_x2.stl` | 2 | `3.9 g` | `7.8 g` | Fluted stainless-steel lower skirt (2 halves) |
| `red_line_train/red_line_roof_silver_x2.stl` | 2 | `6.7 g` | `13.4 g` | Arched stainless roof + HVAC fairing (2 halves) |

### C. Marble / Granite Stone PLA (Pooled) — `201.0 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `longfellow_bridge/longfellow_bridge_pier_x2.stl` | 2 | `57.7 g` | `115.4 g` | 5-faceted half-octagon granite bastion piers (`79.2 × 175.4 mm`) over waterline cutwater w/ flat-mounted City Seal & Viking prows |
| `longfellow_bridge/longfellow_salt_pepper_tower_x4.stl` | 4 | `21.4 g` | `85.6 g` | **ALL 4 photo-calibrated `1:2.68` Salt-and-Pepper pylons w/ smooth circular cupola dome (`43.2 × 45.6 × 96.5 mm` above deck)!** |
| *(Optional — only if skipping ramps)* `longfellow_end_abutment_optional_x2.stl` | 2 | `13.9 g` | `27.8 g` | Optional flat end abutments for compact shelf mode |

### D. Matte Black PLA (Coworker Sharing / Pooled) — `335.7 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `longfellow_bridge/longfellow_bridge_span.stl` | 1 | `38.5 g` | `38.5 g` | Center dark-iron ribbed steel arch span w/ HO track slot |
| `longfellow_bridge/longfellow_bridge_railing_x2.stl` | 2 | `1.5 g` | `3.0 g` | Ornate Boston cast-iron balustrade railings (center span) |
| `longfellow_bridge/longfellow_ramp_up_upper.stl` | 1 | `77.6 g` | `77.6 g` | Left upper arched approach ramp w/ spandrel ribs (`170 mm`, `Z = 11 → 22 mm`) |
| `longfellow_bridge/longfellow_ramp_down_upper.stl` | 1 | `77.9 g` | `77.9 g` | Right upper arched approach ramp w/ spandrel ribs (`170 mm`, `Z = 22 → 11 mm`) |
| `longfellow_bridge/longfellow_ramp_up_lower.stl` | 1 | `53.3 g` | `53.3 g` | Left lower approach ramp down to `Z = 0` (`170 mm`) |
| `longfellow_bridge/longfellow_ramp_down_lower.stl` | 1 | `53.1 g` | `53.1 g` | Right lower approach ramp down to `Z = 0` (`170 mm`) |
| `red_line_train/red_line_upper_black_x2.stl` | 2 | `4.0 g` | `8.0 g` | 3-door wrap-around subway window band (2 halves) |
| `red_line_train/red_line_chassis_a.stl` + `_b.stl` | 1+1 | `6.9 + 7.2 g` | `14.1 g` | Interlocking heavy-rail HO chassis |
| `red_line_train/red_line_bumper_black_x2.stl` | 2 | `0.4 g` | `0.8 g` | Anti-climbers & WABCO subway couplers |
| `drivetrain_and_chassis/*` (2 bogies + 8 wheels) | set | — | `9.4 g` | Powered + trailing (`9.2 g`) OR static 2× trailing (`9.6 g`) |

### E. Matte White PLA (Coworker Sharing) — `2.4 g`
| STL File (`stl/...`) | Qty | Grams Each | Subtotal | Notes |
| :--- | :---: | ---: | ---: | :--- |
| `red_line_train/red_line_diffuser_white_x4.stl` | 4 | `0.6 g` | **`2.4 g`** | Translucent interior window diffusers |

---

## 4. Printing Multiples for Coworkers? (Quick Scaling Formula)
- **Each extra Green Line `#3656` train (car only):** `10.8 g` Green + `5.8 g` White + `11.4 g` Silver + `37.4 g` Black = **`~65 g` total** (~`\$1.30` of filament!)
- **Each extra Red Line `#1900` subway car (car only):** `5.2 g` Red + `21.2 g` Silver + `32.3 g` Black + `2.4 g` White = **`~61 g` total** (~`\$1.25` of filament!)
- **Bonus `1:87` HO Boston College ("BC Shuttle") Bus + Above-Grade Reservoir Busway Terminal (`v5.2`):** `19.4 g` White + `41.5 g` Black (bus + elevated busway deck!) + `115.3 g` Marble (elevated granite retaining wall w/ stairs & accessible ramp!) + `5.0 g` Red/Maroon (stripe + stop sign) = **`~181.2 g` total** (~`\$3.60` of filament — uses your existing pooled colors!)
- **Each full `38.8"` `v7.0` 4-Pylon Longfellow Bridge + Both Ramps:** `201.0 g` Marble + `303.4 g` Black = **`~504 g` total** (~`\$10.10` of filament!)
- **Each `38.2"` `v5.2` Reservoir ↔ Longwood ↔ Fenway D-Branch Diorama + Track (w/ Longwood Stone Wall, Fenway Stairs, Widened Park Drive Bridge & LED Diffusers):** `81.5 g` Black (track + gantry) + `183.9 g` Marble + `13.5 g` Silver + `19.6 g` Green/Marble (widened Fenway deck) + `2.0 g` White = **`~301 g` total** (~`\$6.00` of filament — or `~482 g` including the elevated Reservoir Busway + BC Shuttle Bus!)
