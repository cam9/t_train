# 01 — MBTA Green Line Type 7 (`#3656`) Print & Build Guide

> Motorized `1:87` HO Articulated Trolley  •  Auto-Reversing QT Py Shuttle + Directional Headlights + Optional Real Brass Bell
> **Visual LEGO-Style Manual:** Open **`01_Green_Line_3656_LEGO_Manual.pdf`** (or `.png`) right beside this guide!  
> **Total Core PLA Filament:** **`62.0 g`** *(+`5.3 g` optional)* across **`23` watertight Prusa MINI+ STLs (`0%` supports!)**.

---

## 1. Exact Prusa MINI+ Slicing Table (`0.4 mm` Nozzle, PLA `215/60 °C`, Elephant Foot `0.15 mm`)

| STL Filename | Filament Color | Qty | Layer Height | Perimeters | Infill & Pattern | Supports | Brim | Orientation | Dimensions (mm) | Est. Filament |
| :--- | :--- | :-: | :-: | :-: | :--- | :-: | :-: | :--- | :---: | ---: |
| `body_green_car_a.stl` | MBTA Forest Green | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `110.2 × 31.2 × 13.2` | `5.3 g` |
| `body_green_car_b.stl` | MBTA Forest Green | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `110.2 × 31.2 × 13.2` | `5.3 g` |
| `body_white_upper_x2.stl` | Matte White | 2 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `109.5 × 30.8 × 13.0` | `2.9 g` (`5.8 g` tot) |
| `window_diffuser_strip_x4.stl` *(opt)* | Matte White | 4 | 0.15 mm | 2 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `94.9 × 9.2 × 0.4` | `0.5 g` (`2.0 g` tot) |
| `roof_silver_car_a.stl` | Silver / Light Gray | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `107.5 × 29.6 × 10.2` | `5.7 g` |
| `roof_silver_car_b.stl` | Silver / Light Gray | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `107.5 × 29.6 × 10.2` | `5.7 g` |
| `articulation_bellows.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `12.8 × 28.8 × 26.8` | `3.3 g` |
| `bumper_dark_gray_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `27.4 × 5.5 × 4.5` | `0.4 g` (`0.8 g` tot) |
| `mirror_dark_gray_x4.stl` *(opt)* | Dark Charcoal / Matte Black | 4 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `4.5 × 3.8 × 1.1` | `0.0 g` (`0.0 g` tot) |
| `pantograph_shoe.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `6.0 × 24.1 × 3.4` | `0.1 g` |
| `pantograph_z_arm.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `16.6 × 19.1 × 7.7` | `0.4 g` |
| `roof_panel_dark_gray_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `8.2 × 14.3 × 6.3` | `0.3 g` (`0.6 g` tot) |
| `sign_bezel_dark_gray_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `20.0 × 3.7 × 2.6` | `0.1 g` (`0.2 g` tot) |
| `chassis_car_a.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `118.0 × 27.3 × 11.9` | `6.9 g` |
| `chassis_car_b.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `118.0 × 27.3 × 7.7` | `7.7 g` |
| `bogie_powered_L.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 20% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `40.4 × 11.4 × 14.7` | `1.3 g` |
| `bogie_powered_R.stl` | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 20% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `40.4 × 11.4 × 14.7` | `1.3 g` |
| `bogie_trailing_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 20% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `38.6 × 29.5 × 7.8` | `3.2 g` (`6.4 g` tot) |
| `drive_wheel_x2.stl` | Dark Charcoal / Matte Black | 2 | 0.15 mm | 3 | 25% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `13.8 × 13.8 × 5.5` | `0.5 g` (`1.0 g` tot) |
| `idler_wheel_x10.stl` | Dark Charcoal / Matte Black | 10 | 0.15 mm | 3 | 25% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `13.8 × 13.8 × 4.5` | `0.4 g` (`4.0 g` tot) |
| `bell_solenoid_mount_car_b_optional.stl` *(opt)* | Dark Charcoal / Matte Black | 1 | 0.15 mm | 3 | 15% Gyroid | **NONE — 0%** | None | As exported — flat on Z=0 | `36.2 × 26.8 × 14.1` | `3.3 g` |
| `christmas_wreath_green.stl` | MBTA Forest Green | 1 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | None | As exported — flat on Z=0 | `10.1 × 10.1 × 2.7` | `0.2 g` |
| `christmas_wreath_bow_red.stl` | MBTA Red (or White + Red Sharpie) | 1 | 0.15 mm | 3 | 100% Rectilinear | **NONE — 0%** | 5 mm | As exported — flat on Z=0 | `6.7 × 5.1 × 1.2` | `0.0 g` |

### Quick Part Notes
- **`body_green_car_a.stl`:** Car A lower green skirt + headlight pods
- **`body_green_car_b.stl`:** Car B lower green skirt + headlight pods
- **`body_white_upper_x2.stl`:** Raked upper window bands (Car A & B)
- **`window_diffuser_strip_x4.stl`:** Optional if laser-cutting smoked acrylic
- **`roof_silver_car_a.stl`:** Arched Car A roof + pantograph seat (snap-fit, do NOT glue!)
- **`roof_silver_car_b.stl`:** Arched Car B roof (snap-fit, do NOT glue!)
- **`articulation_bellows.stl`:** Center 8-pleat hollow wire-tunnel bellows
- **`bumper_dark_gray_x2.stl`:** Curved anti-climber front/rear bumpers
- **`mirror_dark_gray_x4.stl`:** Optional tiny cab side-view mirrors
- **`pantograph_shoe.stl`:** Top contact shoe for Z-pantograph
- **`pantograph_z_arm.stl`:** Z-arm pantograph (Car A roof)
- **`roof_panel_dark_gray_x2.stl`:** Slanted rooftop HVAC louver panels
- **`sign_bezel_dark_gray_x2.stl`:** Curved front/rear destination sign pods
- **`chassis_car_a.stl`:** Car A chassis w/ LiPo bay & belly reed pocket
- **`chassis_car_b.stl`:** Car B chassis w/ QT Py USB-C hatch & DRV8833 cradle
- **`bogie_powered_L.stl`:** Left GW1812-N20 worm-motor clamshell half
- **`bogie_powered_R.stl`:** Right GW1812-N20 worm-motor clamshell half
- **`bogie_trailing_x2.stl`:** Center Jacobs & rear trailing HO bogies
- **`drive_wheel_x2.stl`:** Ø3mm D-bore drive wheels w/ O-ring groove
- **`idler_wheel_x10.stl`:** Free-rolling flanged HO wheels (Ø2mm axle)
- **`bell_solenoid_mount_car_b_optional.stl`:** Optional Car B rear cradle for #2776 solenoid + Ø22mm brass bell
- **`christmas_wreath_green.stl`:** Holiday wreath for Car A nose
- **`christmas_wreath_bow_red.stl`:** Tiny red bow for wreath (<0.1g)

---

## 2. Exact Laser-Cutting Table (`1:1 mm` SVG & DXF — Inside `Laser_Cuts/`)

| Laser File (`.svg` + `.dxf`) | Material & Sheet Size | Layer Settings (Red=Cut / Blue=Score / Green=Engrave) | Parts Cut |
| :--- | :--- | :--- | :--- |
| `green_line_3656_windows_1_5mm_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Smoked or Clear Cast Acrylic (`220 × 80 mm`) | RED = Cut (`24 mm/s`, `60%` @ 50W) · GREEN = Ignore/Light Label | `4×` side glazing strips (`94.9×9.2 mm`), `2×` cab windshields (`22.6×8.8 mm`), `2×` destination sign lenses (`18.2×2.8 mm`) |
| `mbta_t7_ho_windows_1.5mm_smoked_acrylic.{svg,dxf}` | `1.5 mm` (`1/16"`) Dark Smoked Cast Acrylic (`122 × 104 mm` scrap-saver!) | RED = Cut Through · BLUE = Ignore (`30.0 mm CHECK BAR` + labels) | Compact combo sheet: all `#3656` glazing PLUS bonus Longwood & Fenway shelter panes on one `5" × 4.5"` scrap! |

> [!WARNING]
> **Acrylic Safety:** Leave protective paper masking ON while cutting! **NEVER use CA super glue near acrylic** (fumes turn it milky white!) — always use tiny corner dabs of **PVA / Elmer's white glue** or Canopy Glue.

---

## 3. Step-by-Step LEGO-Style Assembly Checklist

- [ ] **Step 1 — Build All 3 HO Bogies (`GW1812-N20` Worm Motor):** Stretch `2×` `8×1.5 mm` silicone O-rings onto `drive_wheel_x2`. Clamp `GW1812-N20` lengthwise between `bogie_powered_L` & `_R` (`2× M2.5` screws) and press drive wheels onto the dual `Ø3 mm` steel D-shafts. Press `5× Ø2×25 mm` dowel pins + `10× idler_wheel` into rear powered hole & both `bogie_trailing_x2` (wheel flanges face **INWARD**!). Spin-test on track.
- [ ] **Step 2 — Link Car A + Car B Chassis & Articulated Bellows:** Bolt Front Powered Bogie under `chassis_car_a` (`M3×12 mm`, back off `1/4` turn!). Stack Center Jacobs Bogie + Car A tongue + Car B tongue + `articulation_bellows` (`M3×12 mm`, `1/4`-turn play). Bolt Rear Trailing Bogie under `chassis_car_b`.
- [ ] **Step 3 — Drop In Pre-Tested Electronics (All `< 19 mm` Below Window Line!):** Seat `#3898` slim `400 mAh` LiPo flat in Car A bay; tuck `14 mm` glass reed switch into Car A's recessed belly channel (dot of hot glue). Seat stacked `QT Py #4600` (or `ESP32-S3 #5426`) + `#5397` Charger BFF cleanly over Car B's belly USB-C hatch, `DRV8833 #3297` in mid bay, and optional `bell_solenoid_mount` + `#2776` solenoid + `Ø22 mm` brass bell in Car B rear bay. Pass flexible `28 AWG` silicone wires through hollow bellows with `10 mm` S-slack.
- [ ] **Step 4 — Click Multi-Color Shells & Install Laser Smoked Glazing:** Press `3 mm` warm-white headlights into lower nose pods & `1.8 mm` red markers into upper pods of `body_green_car_a/b`; snap in `bumper_dark_gray_x2`. Rest laser-cut `1.5 mm` smoked acrylic strips (or printed `window_diffuser_strip_x4`) inside `body_white_upper_x2` using **tiny dots of PVA / Elmer's white glue** *(NEVER CA super glue near acrylic!)*. Click White onto Green.
- [ ] **Step 5 — Cabin LEDs, Backlit Signs, Removable Silver Roofs & Z-Pantograph:** Tuck `4×` warm-white cabin LEDs inside roofs, slide 20 lb white printer-paper **`D RESERVOIR`** & **`D FENWAY`** signs behind `sign_bezel_dark_gray_x2`, glue `pantograph_z_arm` + `pantograph_shoe` onto Car A roof, fasten shells to chassis with `M2.5×8 mm` underside screws, and **snap Silver Roofs on by hand (DO NOT GLUE ROOFS!)**.
- [ ] **Step 6 — Decals, Holiday Wreath & Launch:** Print `mbta_green_line_decal_sheet_300dpi.png` at `100%` scale (verify `50.0 mm` bar!), apply `'T'` roundels & `'3656'`, glue `christmas_wreath_green` + red bow onto Car A nose, copy `firmware/green_line_shuttle/code.py` to `CIRCUITPY`, flip the belly switch **ON**, and enjoy!

---

## 4. Wiring, Electronics & LED Hookups

- **Motor Drive (`DRV8833 #3297`):** `VMOT ← BAT+ (3.7V)`, `GND ← GND`, **`SLP ← QT Py 3V` (mandatory!)**, `AIN1 ← A2`, `AIN2 ← A3`, `AOUT1/2 → GW1812-N20`.
- **Belly Station Sensor:** `14 mm` NO glass reed switch between **`QT Py A1`** and **`GND`** (internal pull-up active in `code.py`).
- **Auto-Flipping Headlights & Taillights:** **`TX`** → Car A `2×` Warm-White + Car B `2×` Red (each w/ own **`220 Ω`** resistor); **`RX`** → Car B `2×` Warm-White + Car A `2×` Red (each w/ own **`220 Ω`** resistor).
- **Always-On Warm Cabin Glow:** **`QT Py 3V`** → `4×` Warm-White `3 mm` ceiling LEDs (each w/ **`220 Ω`** resistor) → `GND`.
- **Optional Real Brass Bell:** `BAT+` → `#4654` 5V Boost → `#5648` STEMMA MOSFET (`SIG ← QT Py MOSI`) → `#2776` 5V Solenoid (`1.5 mm` from `Ø22 mm` brass dome rim).

*(For full pin-by-pin schematics, resistor tables, and CircuitPython flashing, see `10_Docs_and_Build_Guides/00_MASTER_WIRING_AND_ELECTRONICS_GUIDE.md`.)*
