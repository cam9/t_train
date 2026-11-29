# 02 — Hardware Purchasing & Bill of Materials (BOM)

**Estimated Total Hardware Cost:** **~$64 – $78** (excluding filament if your work printer has spools, or **+$40–$60** if buying fresh PLA spools).  
**Recommended Order Date:** **November 30, 2026** (gives 3+ weeks buffer before Christmas!).

> [!TIP]
> **Adafruit ships from NYC** — standard USPS/UPS shipping reaches the East Coast in 2–3 business days! Ordering both the Adafruit and Amazon carts on Nov 30 puts every component on your desk by **Dec 3–4**.

---

## Cart 1: Adafruit Industries (adafruit.com)

| # | Part Description | Adafruit PID | Qty | Unit Price | Subtotal | Direct Link / Notes |
|---|---|---:|---:|---:|---:|---|
| 1 | **DC Gearbox Motor — "TT Motor" (1:48 Plastic, 3–6V, Quiet)** | `#3777` | **2** *(1 + 1 spare)* | $2.95 | $5.90 | [adafruit.com/product/3777](https://www.adafruit.com/product/3777) — **Buy the yellow plastic gearbox** (much quieter than all-metal `#3802` in a living room!). Comes with 200mm wires attached! |
| 2 | **Lithium Ion Polymer Battery — 3.7V 1200 mAh (JST-PH)** | `#258` | **1** | $9.95 | $9.95 | [adafruit.com/product/258](https://www.adafruit.com/product/258) — `62 × 34 × 6.2 mm` fits Car B bay perfectly. Includes built-in protection PCB! |
| 3 | **Adafruit Micro-Lipo Charger for LiPoly Batt (USB-C)** | `#4410` | **1** | $5.95 | $5.95 | [adafruit.com/product/4410](https://www.adafruit.com/product/4410) — `24 × 19 × 7.2 mm`. Solder the back jumper for 500 mA fast charge (~2.5 hr recharge). |
| 4 | **JST-PH 2-Pin Extension Cable w/ On/Off Switch** *(optional kill switch)* | `#3064` | **1** | $2.95 | $2.95 | [adafruit.com/product/3064](https://www.adafruit.com/product/3064) — Handy master disconnect for safe long-term storage (or wire straight to `1803BK` click-off switch). |
| 5 | **3mm Warm White LEDs (Pack of 25)** *(Headlights + Cabin Glow)* | `#778` *(or `#4203`)* | **1** | $4.95 | $4.95 | Search "Warm White 3mm LED" on Adafruit (or buy assorted 3mm LED kit on Amazon below!). |
| 6 | **3mm Red LEDs (Pack of 25)** *(Rear Taillights)* | `#777` *(or Amazon kit)* | **1** | $2.95 | $2.95 | Skip if buying the Amazon 3mm LED + Resistor assortment kit! |
| | **Adafruit Subtotal** | | | | **~$24.75 – $32.65** | *(+ ~$7–$10 shipping)* |

> [!NOTE]
> **Want to skip LiPo batteries completely?**  
> Swap items `#2` and `#3` for a **3×AAA Battery Holder (`~36 × 52 × 13 mm`)** + **3× Eneloop AAA NiMH rechargeables (3.6V, 800 mAh)** — it fits inside Car B's floor bay (`38 mm` wide) and drops right into the same `1803BK` controller!

---

## Cart 2: Amazon (Prime 2-Day Shipping)

| # | Part Description | Exact Spec to Match CAD | Qty | Est. Price | Search Query / Notes |
|---|---|---|---:|---:|---|
| 1 | **1803BK Low-Voltage PWM DC Motor Speed Controller** | `1.8V–12V 2A`, `32 × 32 mm` PCB, **rotary click-OFF knob** (`Ø6mm` shaft), self-resetting 2A fuse | **1** *(usually 2-pack)* | ~$7.99 | Search Amazon: `1803BK 1.8V 12V 2A PWM DC motor speed controller` |
| 2 | **683ZZ Miniature Ball Bearings** | **`3 mm ID × 7 mm OD × 3 mm W`** (10 needed for 5 free-rolling axles) | **1 pack (20 pcs)** | ~$7.99 | Search Amazon: `683ZZ bearing 3x7x3mm 20 pack` — Makes the train glide silently and maximizes battery life! |
| 3 | **3 mm Stainless Steel Axle Rods / Dowel Pins** | **`Ø3.0 mm × 32 mm`** (or `3×30 mm` / `3×35 mm` — 5 needed!) | **1 pack (10–25 pcs)** | ~$6.99 | Search Amazon: `M3 x 32mm stainless steel dowel pin` (Note: `3×30 mm` also works cleanly with `idler_wheel`!) |
| 4 | **Rubber O-Rings (Traction Tires for Drive Wheels)** | **`12 mm ID × 1.5 mm CS`** (`15 mm OD`, Buna-N or Silicone) | **1 pack (20–50 pcs)** | ~$5.99 | Search Amazon: `12mm ID 1.5mm width O-ring nitrile` — Essential for crisp traction on PLA rails! |
| 5 | **M3 Metric Socket Cap Screw & Nyloc Nut Assortment** | Must include **`M3×8`**, **`M3×12`**, **`M3×16`**, **`M3×25`** + **M3 nyloc nuts** & washers | **1 kit** | ~$9.99 | Skip if you already have M3 hardware! Exact screws used: `4× M3×8`, `2× M3×12`, `1× M3×16`, `3× M3×25`, `6× M3 nyloc nuts`. |
| 6 | **26 AWG Flexible Silicone Wire (Red/Black)** | Ultra-flexible stranded silicone wire (crucial so articulation bellows flexes freely!) | **1 mini spool** | ~$7.99 | Skip if you have thin flexible wire. Stiff solid-core wire will resist curve articulation! |
| 7 | **3mm LED + Resistor Kit** *(if skipping Adafruit LEDs)* | Needs Warm White & Red 3mm LEDs + `100 Ω`, `150 Ω`, `220 Ω` 1/4W resistors | **1 kit** | ~$8.99 | Search Amazon: `3mm warm white red LED resistor kit` (only buy if you don't have resistors/LEDs). |
| | **Amazon Subtotal** | | | **~$36 – $55** | *(Depending on what screws/wire/resistors you already own)* |

---

## Cart 3: 3D Printer Filament (1.75 mm PLA for Prusa MINI+)

Check your **work printer's spool rack first**! The entire `#3656` Type 7 train + 6.1 ft starter oval uses only **~370 g of PLA total**, split across 4 crisp colors (+ tiny red scrap):

| Color | Parts Printed | Est. Weight Needed | Recommended Filament (Exact `#3656` Vibe!) |
|---|---|---:|---|
| **Dark Charcoal / Black PLA** | 6.1 ft Track (~200 g) + Chassis, Bogies, Wheels, Destination Sign Pods, Ribbed Bumpers/Couplers, Z-Pantograph, Slanted Roof Panels, Arched Bellows (~65 g) | **~265 g** | **Prusament PLA Galaxy Black** or **Polymaker PolyLite Matte Charcoal** (1 kg spool ~$20) |
| **Silver / Light Blue-Gray PLA** | Smoothly Arched Streamlined Type 7 Roofs & Circular HVAC Shrouds (`Car A` + `Car B`) | **~55 g** | **Prusament PLA Galaxy Silver** or **Light Gray / Ash Gray PLA** (nails the iconic `#3656` curved silver-gray roof!) |
| **MBTA Green PLA (`#00843D`)** | Full Lower Car Bodies (`Car A` + `Car B`, beltline down) + Front Holiday Wreath | **~28 g** | **Hatchbox PLA True Green** / **Polymaker PolyLite Green** / **Prusament Opal Green** (~$10–$20) |
| **Crisp White PLA** | Raked Upper Window Shells (`×2`) + Thin `0.6 mm` Translucent Window Diffuser Strips (`×4`) | **~22 g** | Any standard **Matte White** or **Signal White PLA** (likely already at work!) |
| **Red PLA** *(optional)* | Tiny Wreath Bow | **< 1 g** | Tiny scrap at work — OR print bow in White and color with a Red Sharpie! |

---

## Shop Supplies Checklist (Probably Already Have!)
- [ ] **Cyanoacrylate (CA / Super Glue Gel)** — for permanently bonding Silver + Green + White color layers after dry-fit (leave the Dark Gray roof UNGLUED so it snaps off for battery/LED access!).
- [ ] **Soldering Iron + Lead-Free Solder + Heat Shrink Tubing** (small 2–3 mm heat shrink for LED resistor legs).
- [ ] **Small Phillips + 2.5 mm Hex Allen Key** (for M3 socket screws & 1803BK screw terminals).
- [ ] **Removable Museum Putty / Poster Tack** (optional, to stick the Christmas wreath onto the front nose for December and pop it off cleanly in January!).
- [ ] **Color Inkjet/Laser Printer + Regular Paper + Matte Sticker Paper** (for our 300-DPI MBTA destination signs & `"T"` roundels!).

---

## Optional Phase 2 Upgrade Parts (Do NOT Order Yet — Post-Christmas Fun!)
If you want phone Wi-Fi control + authentic MBTA Green Line Boylston-curve wheel screech sound later, the exact same Car B shell fits:
- **Adafruit QT Py ESP32-S3 (`#5426`, $12.50)**
- **Adafruit DRV8833 Motor Driver (`#3297`, $5.95)**
- **Adafruit MAX98357A I2S Amp (`#3006`, $5.95)** + Mini Oval Speaker (`#3923`, $1.95)
