# MBTA Green Line Type 8 (Pininfarina) Christmas Train — 1:64 Hot Wheels Scale 🎄🚃

A **motorized, illuminated, 1:64 scale (S-gauge, `22.4 mm`) Pininfarina-designed MBTA AnsaldoBreda Type 8 (`#3800–3894`) 3-section articulated Christmas train** with **6 to 7+ feet of modular snap-together printable track**, engineered for a **single-extruder Prusa MINI+ (`180 × 180 × 180 mm`)**.

![Assembled Pininfarina MBTA Type 8 Christmas Train](renders/01_train_assembled_iso.png)

---

## Project Status Dashboard (v2.0 Pininfarina Type 8 • Target: Dec 21, 2026)

| Deliverable | Status | Link |
|---|---|---|
| **Project Plan, Schedule & Homework** | ✅ Complete (v2.0 Pininfarina Type 8) | [`docs/01_PROJECT_PLAN.md`](docs/01_PROJECT_PLAN.md) |
| **Hardware Purchasing & BOM (Adafruit + Amazon)** | ✅ Complete (~$64–$78) | [`docs/02_HARDWARE_BOM.md`](docs/02_HARDWARE_BOM.md) |
| **Power & Electronics Plan (3.7V LiPo + USB-C + PWM)** | ✅ Complete (~5 hr runtime) | [`docs/03_POWER_AND_ELECTRONICS.md`](docs/03_POWER_AND_ELECTRONICS.md) |
| **3D Print Plan (Prusa MINI+ Plate-by-Plate)** | ✅ Complete (34 STLs, 100% MINI-fit) | [`docs/04_3D_PRINT_PLAN.md`](docs/04_3D_PRINT_PLAN.md) |
| **Parametric CAD + 34 Verified STLs** | ✅ Complete (34/34 Watertight & QA-Passed) | [`cad/`](cad/) & [`stl/`](stl/) |
| **Step-by-Step Assembly & Troubleshooting** | ✅ Complete | [`docs/05_ASSEMBLY_GUIDE.md`](docs/05_ASSEMBLY_GUIDE.md) |
| **300-DPI Printable MBTA + `pininfarina` Decals** | ✅ Complete | [`docs/06_DECALS_AND_FINISH.md`](docs/06_DECALS_AND_FINISH.md) |

---

## Authentic Pininfarina Type 8 Highlights

- **Sculptural Italian Coachbuilt Styling (No Multi-Color Printer Needed!):** Click-together single-extruder kit separating **Metallic Silver** tumblehome bodies & trapezoidal wedge roof HVAC cowls, **MBTA Green (`#00843D`)** lower skirts & sculpted trapezoid nose prows, and **Dark Charcoal** cab face masks (with panoramic windshield, sculpted diagonal wiper, 6 quad-pod round light bezels, curved sign brow, Tomlinson coupler, 3-bar roof grilles, dual bellows & single-arm European Z-pantograph)!
- **True 3-Section (`Mc-T-Mc`) Articulated Kinematics:** Two `122 mm` end sections + `52 mm` low-floor center module (`316 mm` / `12.4"` total) with rigid Center Section C bogie, swiveling front powered & rear trailing bogies, and dual articulation hinges (`±17°` bend per joint on `R = 250 mm` curves — corners like butter on `683ZZ` ball bearings!).
- **Quiet Direct-Drive Motor (`$2.95`):** Powered by an **Adafruit `#3777` Quiet Plastic TT Motor** at `26°` tilt inside Car A — **zero 3D-printed gears**, with `12×1.5 mm` rubber O-ring traction tires!
- **USB-C Rechargeable & Disguised Roof Throttle:** Powered by an **Adafruit `#258` 1200 mAh LiPo** (~5 hr runtime), recharged via recessed **USB-C (`#4410`)** at the rear bumper, and controlled by a **disguised rooftop HVAC fan knob** (`1803BK` PWM controller).
- **Warm Holiday Glow & Front Wreath:** Warm-white 3mm headlights in the Pininfarina outer pods, red taillights, glowing diffused windows, backlit slide-in destination signs (`"E HEATH ST"`, `"B BOSTON COLL"`, `"NORTH POLE EXP"`), `3840`/`3882` fleet numbers, tiny `pininfarina` side badges, and a snap-on front Christmas wreath!

---

## Visual Tour

| Pininfarina Front Nose, 6-Pod Lights, Wedge Cowl & Wreath | Single-Extruder Click-Together Exploded Kit |
|---|---|
| ![Front Nose](renders/03_train_front_nose_wreath.png) | ![Exploded View](renders/04_train_exploded_multicolor.png) |

| 3-Section Mechanical Cutaway (TT Motor, LiPo, PWM, USB-C) | Modular Track Layouts (6.1 ft / 7.0 ft / 7.4 ft) |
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
