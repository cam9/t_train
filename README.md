# MBTA Green Line Christmas Train (1:64 Hot Wheels Scale) 🎄🚃

A **motorized, illuminated, 1:64 scale (S-gauge, `22.4 mm`) MBTA Green Line Type 7 articulated light rail Christmas train** with **6 to 7+ feet of modular snap-together printable track**, engineered from the ground up for a **single-extruder Prusa MINI+ (`180 × 180 × 180 mm`)**.

![Assembled MBTA Green Line Type 7 Christmas Train](renders/01_train_assembled_iso.png)

---

## Project Status Dashboard (Kickoff: Nov 29, 2026 • Target: Dec 21, 2026)

| Deliverable | Status | Link |
|---|---|---|
| **Project Plan, Schedule & Homework** | ✅ Complete (v1.0) | [`docs/01_PROJECT_PLAN.md`](docs/01_PROJECT_PLAN.md) |
| **Hardware Purchasing & BOM (Adafruit + Amazon)** | ✅ Complete (~$64–$78) | [`docs/02_HARDWARE_BOM.md`](docs/02_HARDWARE_BOM.md) |
| **Power & Electronics Plan (3.7V LiPo + USB-C + PWM)** | ✅ Complete (~5 hr runtime) | [`docs/03_POWER_AND_ELECTRONICS.md`](docs/03_POWER_AND_ELECTRONICS.md) |
| **3D Print Plan (Prusa MINI+ Plate-by-Plate)** | ✅ Complete (11 easy plates) | [`docs/04_3D_PRINT_PLAN.md`](docs/04_3D_PRINT_PLAN.md) |
| **Parametric CAD + 28 Verified STLs** | ✅ Complete (28/28 Watertight & MINI-Fit) | [`cad/`](cad/) & [`stl/`](stl/) |
| **Step-by-Step Assembly & Troubleshooting** | ✅ Complete | [`docs/05_ASSEMBLY_GUIDE.md`](docs/05_ASSEMBLY_GUIDE.md) |
| **300-DPI Printable MBTA Decals & Backlit Signs** | ✅ Complete | [`docs/06_DECALS_AND_FINISH.md`](docs/06_DECALS_AND_FINISH.md) |

---

## Key Features

- **No Multi-Color Printer Needed — Click-Together MBTA Livery:** Body shells split cleanly into 4 horizontal interlocking color bands (**Silver corrugated skirt + MBTA Green `#00843D` stripe + White window shell + Dark Gray roof**) that snap together with razor-sharp seams on any single-extruder printer! *(Single-piece paintable monolith shells with scribed grooves are also included.)*
- **Authentic Articulated Type 7 Mechanics:** Two `150 mm` sections (`316 mm` / `12.4"` total) riding on **3 swiveling bogies** (Front Powered Bogie + Center Jacobs Articulation Bogie + Rear Trailing Bogie) with `683ZZ` ball bearings and a ribbed central accordion bellows.
- **Dead-Simple, Quiet Direct-Drive Motor:** Powered by an **$2.95 Adafruit `#3777` Quiet Plastic TT Motor** mounted at a `26°` tilt inside Car A — **zero 3D-printed gears** to strip or chatter, with `12×1.5 mm` rubber O-ring traction tires!
- **USB-C Rechargeable & Disguised Roof Throttle:** Powered by an **Adafruit `#258` 1200 mAh LiPo** (~5 hr runtime), recharged via a recessed **USB-C port (`#4410`)** in the rear bumper, and controlled by a **disguised rooftop HVAC fan knob** (`1803BK` PWM controller, click-OFF + smooth speed dial).
- **Warm Holiday Glow & Front Wreath:** Warm-white 3mm headlights, red taillights, diffused glowing cabin windows, backlit slide-in destination signs (`"E HEATH ST"`, `"D RIVERSIDE"`, `"NORTH POLE EXP"`), and a snap-on front Christmas wreath!
- **6.1 ft – 7.4 ft Modular Snap-Fit Track:** Zero-glue dovetail S-gauge (`22.4 mm`) track segments that print 2–3 at a time on a Prusa MINI+ (`R250` 30° curves, `140 mm` straights, and `R360` 22.5° large-tree curves).

---

## Visual Tour

| Multi-Color Click-Together Exploded View | Front Cab, Headlights & Holiday Wreath |
|---|---|
| ![Exploded View](renders/04_train_exploded_multicolor.png) | ![Front Nose](renders/03_train_front_nose_wreath.png) |

| Mechanical Cutaway (TT Motor, LiPo, PWM, USB-C) | Modular Track Layouts (6.1 ft / 7.0 ft / 7.4 ft) |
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

### Regenerating STLs (If You Tweak Tolerances or Track Radius)
All geometry is driven by one single file: [`cad/params.scad`](cad/params.scad).
```bash
# Requires OpenSCAD + Python 3 (trimesh, matplotlib, pillow)
./cad/build_all.sh
python3 scripts/verify_stls.py
```
