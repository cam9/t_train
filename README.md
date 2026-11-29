# MBTA Green Line Type 7 (`#3656`) Christmas Train — 1:64 Hot Wheels Scale 🎄🚃

A **motorized, illuminated, 1:64 scale (S-gauge, `22.4 mm`) MBTA Kinki Sharyo Type 7 (`#3656`) 2-section articulated Christmas train** with **6 to 7+ feet of modular snap-together printable track**, engineered for a **single-extruder Prusa MINI+ (`180 × 180 × 180 mm`)**.

![Assembled MBTA Type 7 #3656 Christmas Train](renders/01_train_assembled_iso.png)

---

## Project Status Dashboard (v3.0 Photorealistic `#3656` Type 7 • Target: Dec 21, 2026)

| Deliverable | Status | Link |
|---|---|---|
| **Project Plan, Schedule & Homework** | ✅ Complete (v3.0 `#3656` Type 7) | [`docs/01_PROJECT_PLAN.md`](docs/01_PROJECT_PLAN.md) |
| **Hardware Purchasing & BOM (Adafruit + Amazon)** | ✅ Complete (~$64–$78) | [`docs/02_HARDWARE_BOM.md`](docs/02_HARDWARE_BOM.md) |
| **Power & Electronics Plan (3.7V LiPo + USB-C + PWM)** | ✅ Complete (~5 hr runtime) | [`docs/03_POWER_AND_ELECTRONICS.md`](docs/03_POWER_AND_ELECTRONICS.md) |
| **3D Print Plan (Prusa MINI+ Plate-by-Plate)** | ✅ Complete (28 STLs, 100% MINI-fit) | [`docs/04_3D_PRINT_PLAN.md`](docs/04_3D_PRINT_PLAN.md) |
| **Parametric CAD + 28 Verified STLs** | ✅ Complete (28/28 Watertight & QA-Passed) | [`cad/`](cad/) & [`stl/`](stl/) |
| **Step-by-Step Assembly & Troubleshooting** | ✅ Complete | [`docs/05_ASSEMBLY_GUIDE.md`](docs/05_ASSEMBLY_GUIDE.md) |
| **300-DPI Printable `#3656` Decals & Signs** | ✅ Complete | [`docs/06_DECALS_AND_FINISH.md`](docs/06_DECALS_AND_FINISH.md) |

---

## Authentic MBTA Type 7 (`#3656`) Highlights

- **Photo-Matched 2-Section Articulated Silhouette (Zero Painting Needed!):** Click-together single-extruder kit split along the exact real-world Type 7 livery lines:
  - **MBTA Green (`#00843D`) Lower Body** — Rounded wrap-around corners, vertically stacked twin red+white round headlights, embossed `"T"` medallions, vertical side intake louvers, and ribbed bi-fold door panels.
  - **Crisp White `7°` Raked Upper Window Band** — Rounded split windshields, top-mounted twin downward-sweeping wipers, and **photo-exact 180°-symmetric door & window layout** (cab window + narrow quarter window + 3-pane bay + center doors + bellows window on one side; front boarding door on the opposite end!).
  - **Smoothly Arched Silver-Gray Roof** — 7-slice quarter-ellipse crown, rounded forehead brow, twin circular HVAC fan shrouds, and snap-off toolless interior access.
  - **Dark Charcoal Snap-In Trim** — Curved destination sign pods with 4 corner marker dimples, ribbed anti-climber bumpers + Tomlinson couplers, `38°` slanted rooftop louver panels, single-arm Z-pantograph, and arched-top accordion center bellows!
- **True 2-Section Articulated Kinematics (`316 mm` / `12.4"`):** Two `150 mm` cars sharing a single **Center Jacobs Bogie** at `X = 0` (`±22°` cornering on `R = 250 mm` curves) rolling on `683ZZ` steel ball bearings!
- **Quiet Direct-Drive Motor (`$2.95`):** Powered by an **Adafruit `#3777` Quiet Plastic TT Motor** at `26°` tilt inside Car A — **zero 3D-printed gears**, with `12×1.5 mm` rubber O-ring traction tires!
- **USB-C Rechargeable & Disguised Roof Throttle:** Powered by an **Adafruit `#258` 1200 mAh LiPo** (~5 hr runtime), recharged via recessed **USB-C (`#4410`)** at the rear bumper, and controlled by a **disguised rooftop HVAC fan knob** (`1803BK` PWM controller).
- **Warm Holiday Glow & Front Wreath:** Warm-white 3mm headlights, red taillights, glowing diffused windows, backlit slide-in destination signs (`"D RIVERSIDE"`, `"E HEATH ST"`, `"NORTH POLE EXP"`), `3656` fleet numbers, blue accessibility badges, and a removable front Christmas wreath!

---

## Visual Tour

| `#3656` Front Nose, Twin Wipers, Stacked Lights & Wreath | Single-Extruder Click-Together Exploded Kit |
|---|---|
| ![Front Nose](renders/03_train_front_nose_wreath.png) | ![Exploded View](renders/04_train_exploded_multicolor.png) |

| 2-Section Mechanical Cutaway (TT Motor, LiPo, PWM, USB-C) | Modular Track Layouts (6.1 ft / 7.0 ft / 7.4 ft) |
|---|---|
| ![Cutaway](renders/05_train_mechanical_cutaway.png) | ![Track Blueprints](renders/06_track_layout_blueprints.png) |

---

## Quickstart (Clone to Your Local `code/t_train`)

```bash
mkdir -p ~/code
git clone https://github.com/cam9/t_train.git ~/code/t_train
cd ~/code/t_train
```

1. **Start with Your Homework:** Read [`docs/01_PROJECT_PLAN.md`](docs/01_PROJECT_PLAN.md#3-your-immediate-homework-check-in-1--do-tomorrow-nov-30).
2. **Order Parts:** Place the Adafruit + Amazon carts from [`docs/02_HARDWARE_BOM.md`](docs/02_HARDWARE_BOM.md).
3. **Run Calibration Print (Plate 0):** Slice the 4 test STLs from [`docs/04_3D_PRINT_PLAN.md`](docs/04_3D_PRINT_PLAN.md) on your Prusa MINI+.
