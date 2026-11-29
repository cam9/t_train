# 01 — Project Plan: MBTA Green Line Type 8 (Pininfarina) Christmas Train (1:64 Scale)

**Project Owner:** Antigravity (Technical PM & CAD/EE Lead)  
**Meat Proxy / Build Lead:** You (`cam9`)  
**Target Completion:** **December 21, 2026** (4-day buffer before Christmas!)  
**Kickoff Date:** November 29, 2026 (26 days to Christmas)  
**Repository:** `https://github.com/cam9/t_train` (local target: `~/code/t_train`)

---

## 1. Executive Summary & Design Goals

We are building a **motorized, illuminated, 1:64 Hot Wheels / S-scale MBTA AnsaldoBreda Type 8 (Pininfarina-designed, cars #3800–3894) 3-section articulated light rail Christmas train** with **6 to 7+ feet of modular snap-together 3D-printed track**, engineered specifically to be printed on a **single-extruder Prusa MINI+ (`180 × 180 × 180 mm`)**.

### Core Engineering Decisions (Locked for v2.0 — Pininfarina Type 8 Edition)
| Subsystem | Decision | Why This Wins |
|---|---|---|
| **Prototype & Scale** | **Pininfarina MBTA AnsaldoBreda Type 8 (`Mc-T-Mc`)** at **1:64 scale (S-gauge)** | True 1:64 track gauge (`22.4 mm`), sculpted tumblehome body (`42.0 → 39.2 mm`), stepped Italian shoulder crease, dark charcoal 6-pod cab masks, sculpted MBTA green trapezoid nose prows, trapezoidal wedge silver roof HVAC fairings with dark louvered grilles, and single-arm Z-pantograph! Authentic **3-section articulated** (`122 + 52 + 122 mm`, `316 mm` / `12.4"` total) glides even smoother around tight curves with dual bellows! |
| **Multi-Color on Single-Color Printer** | **Click-Together Sculptural Multi-Color Kit** (MBTA Green skirts & nose prows + Metallic Silver tumblehome bodies & wedge roofs + Dark Charcoal cab masks, roof grilles, bellows & Z-pantograph) | **Zero painting or masking required** for museum-grade Pininfarina livery! Every piece prints flat on a `180 × 180 mm` Prusa MINI+ bed by swapping spools between plates. |
| **Drivetrain** | **Direct-Drive Adafruit `#3777` Quiet Plastic TT Motor** (1:48) on Front Swiveling Bogie at `26°` tilt + O-ring traction tires | **Zero 3D-printed gears** to strip, chatter, or jam. Quiet plastic gearbox (`$2.95` on Adafruit). Authentic determinate 3-body articulation: Front Swiveling Powered Bogie + Rigid Center Section C Bogie + Rear Swiveling Bogie on `683ZZ` ball bearings! |
| **Power & Control** | **Tier 1 (Christmas Ready, Zero Code):** Adafruit `#258` 1200 mAh 3.7V LiPo + `#4410` USB-C Charger + `1803BK` Low-Voltage PWM Speed Knob disguised as a roof HVAC fan | **~5 hours runtime per charge**, plug any USB-C phone cable into the rear skirt to recharge, twist the rooftop "HVAC fan" to turn ON and dial cozy cruise speed. Built-in LiPo protection + 2A resettable fuse. |
| **Lighting & Holiday Flair** | **Warm-White Headlights + Red Taillights + Glowing Cabin Windows + Backlit Destination Sign + Snap-On Front Christmas Wreath** | Warm-white 3mm LEDs shine through the Pininfarina outer headlight pods, thin translucent white PLA diffusers, and backlit paper `"E HEATH ST"` / `"B BOSTON COLL"` / `"NORTH POLE EXP"` signs! |
| **Modular Track** | **6.1 ft Starter Oval** (12× `R250` 30° curves + 2× `140 mm` straights) — expandable to **7.0 ft Oval** (+2 straights) or **7.4 ft Full-Tree Ring** (16× `R360` 22.5° curves) | Snap-fit dovetails require zero glue, sit flat on carpet or hardwood, and pack flat into a shoebox in January. |

![Assembled Pininfarina MBTA Green Line Type 8](../renders/01_train_assembled_iso.png)

---

## 2. Master Schedule (Nov 29 – Dec 24, 2026)

| Phase | Target Dates | Owner | Key Deliverables | Exit Gate |
|---|---|---|---|---|
| **Phase 0: Architecture & CAD** | **Nov 29** (DONE!) | AI Project Owner | Parametric OpenSCAD models, 28 QA-verified STLs, BOM, Power Plan, Print Plan, 300-DPI Decal Sheet | All 28 STLs watertight & fit `180×180×180 mm` (**PASSED**) |
| **Phase 1: Procurement & Fit Test** | **Nov 30 – Dec 3** | You (Meat Proxy) | Place Adafruit + Amazon + filament orders; print **Calibration Test Plate** (1 curve, 1 straight, 1 drive wheel, 1 idler wheel) | Track dovetail snaps smoothly; wheels fit cleanly once parts arrive |
| **Phase 2: Track & Drivetrain Print** | **Dec 4 – Dec 10** | You (Work Printer) | Print 12× curves + 2–4× straights + chassis + bogies + wheels (8–9 easy Prusa MINI plates) | Complete 6.1–7.0 ft track loop snapped together on living room floor |
| **Phase 3: Multi-Color Body Prints** | **Dec 11 – Dec 14** | You (Work Printer) | Print Silver skirts, MBTA Green bands, White window shells, Dark Gray roofs/pantograph/bellows, Holiday wreath | Dry-fit click-together body looks crisp with tight seams |
| **Phase 4: Bench Electronics & Drive Test** | **Dec 15 – Dec 17** | You + AI Debug Support | Wire LiPo + USB-C charger + PWM knob + TT motor + LEDs; run 30-minute continuous lap burn-in test | Train runs 30 min nonstop without derailing, binding, or overheating |
| **Phase 5: Final Assembly & Decals** | **Dec 18 – Dec 20** | You | Apply backlit destination sign, `"T"` roundels, fleet numbers, snap on front wreath, final tree placement | **GREEN LINE IN REVENUE SERVICE AROUND THE TREE!** |
| **Phase 6: Buffer / Optional Upgrades** | **Dec 21 – Dec 24** | Both | Any tolerance tweaks, extra straight track, or optional Tier 2 ESP32 Wi-Fi upgrade | Ready for Christmas morning |

---

## 3. YOUR IMMEDIATE HOMEWORK (Check-In #1 — Do Tomorrow, Nov 30!)

Here is your exact, prioritized action list so we stay effortlessly ahead of Christmas shipping deadlines:

### Homework 1 — Order Hardware Today/Tomorrow (Critical Path: ~4–6 day shipping)
Open [`docs/02_HARDWARE_BOM.md`](02_HARDWARE_BOM.md) and place two quick carts:
1. **Adafruit Cart (~$29 + shipping):** TT Motor `#3777` (buy 2 for a $2.95 spare!), 1200 mAh LiPo `#258`, USB-C Micro-Lipo Charger `#4410`, JST-PH cables, warm-white & red 3mm LEDs.
2. **Amazon Cart (~$35 Prime):** `1803BK` PWM 1.8–12V 2A Speed Controller, `683ZZ` (3×7×3 mm) bearings, `3×32 mm` (or `3×35 mm` cut down) stainless dowel pins, `12 mm ID × 1.5 mm CS` O-rings, `M3` screw/nyloc kit, `26 AWG` silicone wire + resistors (if you don't already have resistors/solder).

### Homework 2 — Check What Filament Colors Your Work Printer Already Has!
Before buying filament, peek at the work printer's spool shelf! Our click-together Pininfarina Type 8 uses **3 primary colors** (+ tiny white/red scraps, **~374 g total** for train + 6.1 ft track!):
- **Dark Charcoal / Black PLA** (~275 g — track + cab face masks + roof grilles + bellows + Z-pantograph + bogies/chassis/wheels)
- **Metallic Silver / Light Gray PLA** (~72 g — sculpted tumblehome side bodies + trapezoidal wedge roof cowls!)
- **MBTA Green PLA (`#00843D`)** (~22 g — lower skirts + sculpted trapezoid nose prows + holiday wreath!)
- **White PLA** (~4 g — thin `0.6 mm` translucent window diffusers) + tiny Red scrap (`< 1 g`) for wreath bow!

### Homework 3 — Measure Your Christmas Tree Base Diameter!
Tell me tomorrow:
- How wide is your **tree stand** (in inches), OR will the train run **in front of / beside** the tree or on a tabletop/mantel?
  - If tree stand is **≤ 17" wide**: **Option A (6.1 ft Oval)** or **Option B (7.0 ft Oval)** using `R250` curves fits right around it!
  - If tree stand is **18" – 26" wide**: use **Option C (7.4 ft Ring)** with our included `R360` large curves (`track_curve_R360_225deg.stl`)!
  - If tree stand is **> 26" wide**: tell me the exact diameter tomorrow and I'll change ONE number in `cad/params.scad` and regenerate custom curve STLs in 30 seconds!

### Homework 4 — Run 1 Quick 90-Minute Calibration Test Print at Work
Clone this repo locally:
```bash
git clone https://github.com/cam9/t_train.git ~/code/t_train
```
Slice and print **Plate 0 (Fit-Check Plate)** from [`docs/04_3D_PRINT_PLAN.md`](04_3D_PRINT_PLAN.md):
- `stl/track/track_straight_140mm.stl` (×1)
- `stl/track/track_curve_R250_30deg.stl` (×1)
- `stl/drivetrain_and_chassis/drive_wheel_x2.stl` (×1)
- `stl/drivetrain_and_chassis/idler_wheel_x10.stl` (×1)

Check how snugly the two track dovetails snap together! Report back if they feel **too tight**, **just right**, or **too loose** — I'll dial `tol_snap` in `params.scad` before you print all 12 curves!

### Homework 5 — Quick Decisions to Confirm With Me Tomorrow
1. **Soldering comfort level:** Do you have a soldering iron at home/work, or do you want a 100% solderless crimp/WAGO/screw-terminal variant? (Right now soldering is minimal: just the 6 LED resistors + 2 charger pads.)
2. **Track layout choice:** Option A (6.1 ft oval), Option B (7.0 ft oval), or Option C (7.4 ft tree ring)?
3. **Color approach:** Click-together 4-color prints (recommended!) OR 1-color monolith + acrylic paint?
4. **Destination sign pick:** Classic Boston (`E - HEATH ST` / `D - RIVERSIDE` / `PARK STREET`) or Festive (`NORTH POLE EXP` / `SANTA EXPRESS`) — or swap them anytime since they slide in!

---

## 4. Risk Register & Mitigations

| Risk | Likelihood | Impact | Built-In Mitigation |
|---|---|---|---|
| **Printer dimensional variance** (track dovetails or wheel bores too tight/loose) | Medium | Medium | Plate 0 fit-check BEFORE batch printing; single `tol_snap` / `tol_press` variables in `cad/params.scad` allow instant 60-second STL regeneration. |
| **Wheel slip on smooth PLA rails** | Medium | High | `12×1.5 mm` rubber O-ring traction tires seated in machined grooves on both drive wheels; battery + controller weight positioned cleanly over Car B while motor + chassis weights front bogie. |
| **Derailment on uneven tree skirt / carpet** | Medium | High | Deep `1.5 mm` wheel flanges, true 3-bogie swiveling Jacobs articulation, wide `38 mm` continuous-spine track roadbed that bridges carpet pile without twisting. |
| **TT motor stalls or runs too fast** | Low | Medium | `1803BK` PWM controller dials speed smoothly from 0%–100% and includes a self-resetting 2A PPTC fuse; Adafruit `#258` LiPo has internal over-current & over-discharge protection. |
| **Holiday shipping delays** | Medium | High | Order hardware on Nov 30 (25 days out); every single part is standard stock at Adafruit (NYC — 2-day transit to Boston!) and Amazon Prime. |

---

## 5. Repository Map

- [`docs/02_HARDWARE_BOM.md`](02_HARDWARE_BOM.md) — Exact shopping carts (Adafruit + Amazon + Filament)
- [`docs/03_POWER_AND_ELECTRONICS.md`](03_POWER_AND_ELECTRONICS.md) — Wiring schematic, power budget, charging & safety, Tier 2 ESP32 upgrade
- [`docs/04_3D_PRINT_PLAN.md`](04_3D_PRINT_PLAN.md) — Prusa MINI+ plate-by-plate schedule, settings, filament weights
- [`docs/05_ASSEMBLY_GUIDE.md`](05_ASSEMBLY_GUIDE.md) — Mechanical & electrical assembly instructions + testing checklist
- [`docs/06_DECALS_AND_FINISH.md`](06_DECALS_AND_FINISH.md) — 300-DPI printable MBTA signs & roundels + optional painting guide
- [`cad/`](../cad/) — Parametric OpenSCAD source files + `build_all.sh`
- [`stl/`](../stl/) — 28 QA-verified, ready-to-slice STLs
- [`renders/`](../renders/) — Isometric, side, front, exploded, cutaway renders + track/wiring diagrams + 300-DPI decal sheet
