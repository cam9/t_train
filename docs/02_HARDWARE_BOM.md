# 02 — Hardware Bill of Materials & Shopping Guide (`v4.0` `1:87` HO Reservoir ↔ Fenway)

> **All Adafruit SKUs & stock verified live!** Use promo code **`OhFudge15`** at Adafruit checkout for **15% off**.
> **Total Estimated Budget:**
> - **Tier A — Core Auto-Shuttle + 3D-Printed Stations & Fenway Bridge:** **~\$72–\$85** *(excluding filament if work has PLA!)*
> - **Tier B — + Work Laser-Cut Smoked Acrylic Windows:** **+\$0–\$10** *(free if work has a `5" × 4.5"` scrap of `1/16"` smoked cast acrylic!)*
> - **Tier C — Full Deluxe (+ Real Onboard Solenoid Brass *"DING-DING!"* Bell):** **+\$26–\$32** *(total ~\$105–\$120)*

---

## 1. Adafruit Cart (One Order — Apply Promo Code `OhFudge15` for 15% Off!)

### Core `1:87` HO Auto-Reversing Shuttle Electronics *(Required)*
| Qty | Part | Adafruit SKU | Live Price | Why This Exact Part |
| :---: | :--- | :---: | :---: | :--- |
| **1** | **[Adafruit QT Py SAMD21](https://www.adafruit.com/product/4600)** | `#4600` | \$7.50 | Tiny `22 × 18 mm` CircuitPython brain — drag-and-drop [`code.py`](../firmware/green_line_shuttle/code.py), auto-reverses at Reservoir & Fenway, pauses at Longwood, flips headlights/taillights! |
| **1** | **[Adafruit LiIon/LiPoly Charger BFF for QT Py](https://www.adafruit.com/product/5397)** | `#5397` | \$5.95 | Stacks directly onto QT Py back! Gives 1-plug USB-C charging + built-in ON/OFF slide switch right in Car B's belly hatch. |
| **1** | **[Adafruit DRV8833 Dual H-Bridge Motor Driver](https://www.adafruit.com/product/3297)** | `#3297` | \$5.95 | Tiny `26 × 18 mm` low-voltage (`2.7V–10.8V`) motor driver — silky PWM soft-start, soft-stop & forward/reverse on 3.7V LiPo! |
| **1** | **[Slim 3.7V 400mAh LiPo Battery](https://www.adafruit.com/product/3898)** | `#3898` | \$6.95 | Only `17 mm` wide (`36 × 17 × 7.8 mm`) — lies flat on Car A's floor completely below the window line (~2+ hrs runtime/charge). |

### Optional Real Solenoid Brass *"DING-DING!"* Bell Electronics *(Tier C)*
| Qty | Part | Adafruit SKU | Live Price | Why This Exact Part |
| :---: | :--- | :---: | :---: | :--- |
| **1** | **[Mini Push-Pull Solenoid — 5V](https://www.adafruit.com/product/2776)** | `#2776` | \$4.95 | `20 × 12 × 11 mm` captive spring-return plunger — taps the brass bell cleanly with zero bouncing! |
| **1** | **[Adafruit MiniBoost 5V @ 1A (TPS61023)](https://www.adafruit.com/product/4654)** | `#4654` | \$3.95 | `17.8 × 11.3 mm` — boosts 3.7V LiPo to crisp 5.2V @ 1A so the solenoid strikes with a real chime. |
| **1** | **[Adafruit STEMMA MOSFET Driver](https://www.adafruit.com/product/5648)** | `#5648` | \$3.95 | Built-in `AO3406` MOSFET + `1N4007` flyback diode + screw terminals — protects the QT Py from solenoid voltage spikes! |

*Adafruit Subtotal: **\$26.35** (Core) or **\$39.20** (with Bell) — **\$22.40 / \$33.32** after `OhFudge15`!*

---

## 2. Amazon Cart (Fast Prime Delivery While Out of Office Dec 1–13!)

### Core Mechanical, Motor, Magnets & LEDs *(Required)*
| Qty | Part & Exact Search Spec | Est. Price | Link / Search |
| :---: | :--- | :---: | :--- |
| **1** | **`GW1812-N20` Double-Shaft Right-Angle Metal Worm Gearmotor** (`12V 200RPM` or `12V 381RPM` — runs smoothly at `3.7V–5V`, `Ø3 × 10 mm` dual D-shafts, `18.1 × 12 × 10.2 mm` gearbox!) | ~\$13–\$16 | [Amazon Search](https://www.amazon.com/s?k=GW1812-N20+double+shaft+worm+gear+motor+200rpm+OR+381rpm) |
| **1 pk** | **`14 mm` Normally-Open (NO) Glass Magnetic Reed Switches** (10-pack; need 1 under Car A belly) | ~\$7 | [Amazon Search](https://www.amazon.com/s?k=14mm+glass+magnetic+reed+switch+normally+open) |
| **1 pk** | **`5 × 2 mm` or `6 × 2 mm` Neodymium Disc Magnets** (need 3 pressed under Reservoir, Longwood & Fenway tracks!) | ~\$7 | [Amazon Search](https://www.amazon.com/s?k=6x2mm+neodymium+disc+magnets) |
| **1 pk** | **`Ø2 mm × 24 mm` (or `25 mm`) Stainless Steel Dowel Pins** (10-pack; need 5 for idler wheelsets) | ~\$7 | [Amazon Search](https://www.amazon.com/s?k=2mm+x+25mm+stainless+steel+dowel+pins) |
| **1 pk** | **`8 mm ID × 1.5 mm CS` (`11 mm OD`) Silicone O-Rings** (need 2 for drive wheel traction grooves) | ~\$6 | [Amazon Search](https://www.amazon.com/s?k=8mm+ID+1.5mm+CS+silicone+o-ring) |
| **1 kit** | **`3 mm` Warm-White LEDs + `1.8 mm` / `3 mm` Red LEDs + `220 Ω` Resistors** *(or pre-wired 3mm warm-white + red LED assortment)* | ~\$9 | [Amazon Search](https://www.amazon.com/s?k=3mm+warm+white+red+LED+220+ohm+resistor+kit) |
| **1 pk** | **`M2.5` & `M3` Assorted Short Screws + Nuts** (`M2.5 × 8 mm` chassis, `M3 × 12 mm` bogie kingpins) | ~\$8 | [Amazon Search](https://www.amazon.com/s?k=M2.5+M3+socket+head+screw+nut+assortment) |
| **1 pk** | **`28 AWG` Silicone Flexible Hookup Wire** (flexible across the center articulated bellows!) | ~\$9 | [Amazon Search](https://www.amazon.com/s?k=28+AWG+silicone+hookup+wire+kit) |

### Optional Laser Windows (Tier B) & Real Brass Bell Dome (Tier C)
| Tier | Part & Exact Spec | Est. Price | Link / Search |
| :---: | :--- | :---: | :--- |
| **B** | **`1/16"` (`1.5 mm`) Dark Smoked Gray Cast Acrylic Sheet** *(only need `5" × 4.5"` — check work laser scrap bin first!)* | \$0–\$10 | [Amazon Search](https://www.amazon.com/s?k=1%2F16+inch+smoked+gray+cast+acrylic+sheet) |
| **C** | **Mini `Ø22 mm` Solid Brass Bike Bell** *(e.g. Osaka Rin Rin 22mm brass bell — unscrew dome for Car B onboard mount!)* **OR** **`Mirrycle Incredibell Brass Duet` (`Ø33 mm`)** *(tucked cleanly inside Reservoir Tunnel Cave rear cavern!)* | ~\$12–\$15 | [Amazon Search (22mm)](https://www.amazon.com/s?k=22mm+mini+brass+bicycle+bell) / [Mirrycle 33mm](https://www.amazon.com/s?k=Mirrycle+Incredibell+Brass+Duet) |

---

## 3. PLA Filament Checklist (Check Work Shelf First — Ask a Coworker for a Quick Photo!)

Because `1:87` HO is super compact, total filament for the **entire train + 7 plastic tracks + Reservoir Tunnel Cave + Longwood + Fenway Bridge** is only **~560 g** total!
- **Dark Charcoal / Matte Black PLA (~115 g):** `7×` HO tracks, `2×` bumpers, chassis, bogies, bellows, Fenway catenary gantry, sign bezels, pantograph.
- **Stone / Light Gray / Marble PLA (~415 g):** Reservoir Tunnel Cave (`~240 g` at 10% gyroid infill → drops to `~110 g`!), `2×` Fenway Granite Bridge Piers (`~70 g` each at 10% infill → `~45 g`), Reservoir/Longwood/Fenway platforms, Car A/B arched silver roofs & curved station shelters. *(Pro tip: **Marble PLA** looks INSANELY realistic for Boston granite stone on Reservoir Tunnel & Fenway Bridge!!)*
- **MBTA Forest Green PLA (~25 g!):** Car A & B lower bodies + Fenway Bridge girder deck accent + wreath. *(A tiny \$9 `250 g` mini-spool is plenty!)*
- **Crisp White PLA (~15 g!):** `2×` raked upper shells + `2×` `"T"` lollipop signs + optional diffusers.
- **Red Accent (<1 g):** Use a **red Sharpie** on the tiny `6.7 mm` white bow — don't buy a red spool!

---

## 4. Basic Tools Checklist (Check What You Already Have at Home)
- Soldering iron + lead-free solder + wire strippers (for kitchen-table bench-test Dec 7–13)
- USB-C **data** cable (for loading `code.py` onto QT Py SAMD21)
- Small Phillips/hex driver (`M2.5` / `M3`), super glue (CA gel), sharp hobby knife/scissors (for 300-DPI decals)
- Matte sticker paper + regular 20 lb white printer paper (for backlit `"D RESERVOIR"` / `"D FENWAY"` signs!)
