# 02 — Master Hardware Buying Guide, Exact Links & Budgets (MBTA Type 7 `#3656`)

Everything below was verified for **in-stock availability, exact physical fit inside our 1:64 CAD, and lowest cost**. Pick your tier, order **Cart 1 (Adafruit)** + **Cart 2 (Amazon)** tonight, and check your work shelves before buying filament or acrylic!

---

## Quick Budget Summary (Pick Your Build Tier!)

| Build Tier | What You Get | Electronics & Hardware | Optional Filament / Acrylic | Total Est. |
|---|---|---:|---:|---:|
| **Tier A — Core Motorized + Glowing Train** *(Recommended Day-1 Baseline)* | Quiet TT motor, 5-hr USB-C LiPo, disguised HVAC speed knob, 8× warm/red LEDs, 683ZZ bearings, O-ring traction, 6–7 ft track, 300-DPI decals | **~$62–$75** | \$0–\$35 *(check work shelf first!)* | **~$62–$110** |
| **Tier B — Core + Laser-Cut Smoked Acrylic Windows** *(Huge visual upgrade!)* | Tier A + glossy dark-tinted `1/16"` (`1.5 mm`) laser-cut acrylic windows & black cab motor bulkhead | **~$62–$75** | **+\$0–\$12** *(uses 6"×5" scrap!)* | **~$74–$122** |
| **Tier C — Full Dream Build (+ Real Solenoid Brass *"DING-DING!"* Bell)** | Tier B + real spun-brass mini bike-bell dome struck by Adafruit 5V micro solenoid + twin track magnets (`DING-DING!` every lap!) | **~$96–$112** | **+\$0–\$12** | **~$96–$145** |

> 💡 **LIVE SAVINGS TIP:** Check Adafruit's homepage promo banner at checkout (currently **`OhFudge15`** for 15% off eligible items!).

---

## Cart 1: Adafruit (`adafruit.com`) — Order Core + Optional Bell Together!

### 1A. Core Train Items (Required for All Tiers)

| Qty | Adafruit SKU & Direct Link | Exact Part Name | Verified Price | Why This Exact Part |
|---:|---|---|---:|---|
| **2** | **[`#3777`](https://www.adafruit.com/product/3777)** | DC Gearbox Motor — "TT Motor" 1:48 Quiet Plastic (3–6V) | **\$2.95 ea** (\$5.90) | Quiet plastic gears, 200mm pre-soldered leads, zero 3D-printed gears! *(Buy 2 so you have a \$2.95 spare.)* |
| **1** | **[`#258`](https://www.adafruit.com/product/258)** | Lithium Ion Polymer Battery — `3.7 V 1200 mAh` (`34×62×5 mm`) | **\$9.95** | Built-in protection circuit + JST-PH plug; drops flat into Car B bay (~5 hr runtime!). |
| **1** | **[`#4410`](https://www.adafruit.com/product/4410)** | Adafruit Micro-Lipo Charger w/ USB Type-C Jack (`24×19×7.2 mm`) | **\$5.95** | Plugs straight into `#258`; bridge `500mA` jumper for 2.5-hr recharge right through rear bumper! |

**Core Adafruit Subtotal:** **\$21.80** *(+\$5–\$10 shipping)*

### 1B. Optional Real Solenoid Brass Bell Module (Add to Same Cart for Tier C!)

| Qty | Adafruit SKU & Direct Link | Exact Part Name | Verified Price | Role in Real Bell Module |
|---:|---|---|---:|---|
| **1** | **[`#2776`](https://www.adafruit.com/product/2776)** | Mini Push-Pull Solenoid — `5 V` (`20 mm` body, captive spring-return, `3 mm` stroke) | **\$4.95** | Snaps into `bell_solenoid_mount_car_b_optional.stl`; captive return spring bounces crisply off brass bell rim! |
| **1** | **[`#4654`](https://www.adafruit.com/product/4654)** | Adafruit MiniBoost `5 V @ 1 A` — `TPS61023` (`17.8×11.3×5.6 mm`) | **\$3.95** | Boosts our `3.7 V` LiPo to `5.2 V @ 1.1 A` so `#2776` hits with a loud, snappy trolley *DING!* |
| **1** | **[`#5648`](https://www.adafruit.com/product/5648)** | Adafruit STEMMA MOSFET Driver (`25.4×17.7×7.2 mm`) | **\$3.95** | **Built-in N-MOSFET (`3.6 A` peak) + `1N4007` flyback diode + screw terminals!** Protects the reed switch & PWM board with zero breadboarding! |

**Optional Bell Adafruit Add-On:** **+\$12.85** *(Combined Adafruit Cart = **\$34.65** before shipping/promo!)*

---

## Cart 2: Amazon (`amazon.com`) — Mechanicals, PWM, LEDs & Optional Upgrades

### 2A. Core Mechanicals & Electricals (Required for All Tiers)

| Qty | Exact Amazon Search Query | Specs to Verify | Est. Price | Notes |
|---:|---|---|---:|---|
| **1** | `1803BK DC motor speed controller 1.8V 12V 2A PWM` | `32×32×14 mm`, knob has click-OFF switch | **~\$6–\$8** | Pull off stock knob; our disguised `hvac_speed_knob.stl` slides onto its `6 mm` shaft! |
| **1** | `683ZZ ball bearing 3x7x3mm 10 pack` | **`3 mm ID × 7 mm OD × 3 mm W`** | **~\$7–\$9** | You need 10 bearings (5 idler axles × 2). Makes train glide like butter! |
| **1** | `3mm x 32mm stainless steel dowel pin 10 pack` *(or `3mm x 30mm` + trim)* | **`Ø3.0 mm × 32 mm`** (you need 5) | **~\$7–\$9** | Press-fit axles for all 10 idler wheels. |
| **1** | `12mm ID 1.5mm CS nitrile rubber O-ring` *(or small metric O-ring kit)* | **`12 mm ID × 1.5 mm` cross-section** (need 2) | **~\$5–\$7** | Traction tires for Car A's 2 drive wheels — huge grip boost on PLA rails! |
| **1** | `M3 socket head cap screw nut washer assortment kit 8mm 12mm 16mm 25mm` | Must include **`M3×8`, `M3×12`, `M3×16`, `M3×25`** + nuts/nylocs/washers | **~\$9–\$11** | Assembles powered bogie, 3 kingpins, and bolts both body shells to chassis. |
| **1** | `3mm LED assortment warm white red with resistors` | **`3 mm` (T1)** Warm White (need 6) + Red (need 2) + `100Ω`, `150Ω`, `220Ω` resistors | **~\$7–\$9** | *(Or grab `3 mm` pre-wired 3V–5V LEDs to skip resistor soldering!)* |
| **1** | `26 AWG silicone wire kit red black` | **Flexible stranded silicone** (`26` or `28 AWG`) | **~\$7–\$9** | Soft silicone bends cleanly through the center bellows without binding curves! |

**Core Amazon Subtotal:** **~\$48–\$62** *(subtract anything you already have in your workshop!)*

### 2B. Optional Upgrades (Pick What Excites You!)

| Tier | Exact Item / Amazon Search Query | Specs to Verify | Est. Price | Why It's Awesome |
|---|---|---|---:|---|
| **Tier B (Laser Windows)** | `1/16 inch 1.5mm transparent dark gray smoked cast acrylic sheet 8x10` | **Cast Acrylic** (NOT polycarbonate!), `1.5 mm` (`1/16"`) thick. *Check work's laser scrap bin first!* | **\$0–\$12** | Cut `laser/mbta_t7_windows_1.5mm_smoked_acrylic.svg` in 2 min at work! Glossy tinted glass hides all internals & glows warmly! |
| **Tier C (Real Brass Bell)** | **`Mirrycle Incredibell Brass Duet`** *(or any `23–33 mm` mini solid brass bike bell)* | **Solid spun brass dome**, `Ø23–33 mm` (Mirrycle Brass Duet is `Ø33 mm`, fits our `38 mm` Car B!) | **\$12–\$15** | Unscrew dome off clamp in 10 sec; bolts onto `bell_solenoid_mount_car_b_optional.stl` for real streetcar *DING-DING!* |
| **Tier C (Bell Trigger)** | `14mm normally open glass magnetic reed switch 10 pack` + `6x2mm neodymium disc magnets` | `2×14 mm` glass reed switch + `Ø6×2 mm` rare-earth magnets | **\$8–\$11** | Glue 1 reed switch under Car B; tape **2 magnets 40 mm apart** under one track tie = automatic *"DING-DING!"* |
| **Pro Decals** | `matte white vinyl sticker paper inkjet` *(5–10 sheets)* | Standard 8.5×11" letter matte sticker paper | **\$6–\$8** | For crisp `"T"` roundels, `3656` numbers & blue badges! *(Still print destination signs on regular 20 lb white printer paper so LEDs backlight them!)* |

---

## Cart 3: Filament Check (Check Your Work Prusa MINI+ Shelf FIRST!)

You only need tiny amounts of the body colors — **don't buy 4 full `1 kg` spools (\$80) if work already has colors or if you can grab `250 g` mini-spools!**

| Color | Parts Printed | Exact Grams Needed | Smart Buying Recommendation | Est. Cost |
|---|---|---:|---|---:|
| **Dark Charcoal / Matte Black PLA** | 6–7 ft track, chassis, bogies, wheels, bellows, bumpers, sign pods, Z-pantograph, mirrors | **~270 g** *(~350 g for 7.4 ft ring)* | **1× `1 kg` spool** (e.g., *Polymaker PolyTerra Charcoal Black* or *Prusament Galaxy Black*) | **\$18–\$25** |
| **MBTA Green (`#00843D`) PLA** | Lower body shells A & B + front wreath | **~17 g** | Check work shelf OR **250 g mini-spool** (*Polymaker PolyLite Forest/Dark Green*, *Hatchbox True Green*, or *Overture Grass Green*) | **\$0–\$10** |
| **Crisp White PLA** | Upper window shells (×2) + optional diffusers | **~12 g** | Almost certainly on your work shelf! (Any standard White PLA) | **\$0–\$10** |
| **Silver / Light Blue-Gray PLA** | Arched streamlined roofs A & B | **~19 g** | Check work shelf OR **250 g mini-spool** (*Silk/Matte Silver* or *Cool Light Gray PLA*) | **\$0–\$10** |
| **Red PLA** *(optional)* | Tiny holiday wreath bow | **< 1 g** | Print in White + color with a **Red Sharpie** (free!), or use any red scrap! | **\$0** |

---

## Tools & Workshop Consumables Check (Buy ONLY If Missing!)

- [ ] **Soldering iron + rosin-core solder + heat-shrink tubing** *(or ask to borrow work's electronics bench for 30 min!)*
- [ ] **CA Super Glue Gel** (Loctite Gel Control, ~\$4) — gel won't run onto window faces!
- [ ] **220-grit sandpaper** + hobby knife (to smooth track rail joints)
- [ ] **2.5 mm hex key (Allen wrench)** for M3 socket-head screws
- [ ] **3–4× US Nickels** (`15–20 g` free ballast taped inside Car A front floor for maximum traction!)
- [ ] **Small pea of Museum Putty / Blu-Tack** (makes the Christmas wreath removable after Dec 25!)
- [ ] **Optional Paint Pens:** Fine-tip **Silver/Chrome** (headlight rings & wipers) + **Red/Green** (destination sign corner marker dots & red front boarding door stripe!)
- [ ] **Low-tack painter's tape** (optional: sticks under every 3rd track joint if running on a plush rug/tree skirt)
