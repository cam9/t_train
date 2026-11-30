# 03 — Power & Electronics Plan

## 1. Architecture Overview (Tier 1: Christmas-Ready, Zero Coding)

Our power system runs entirely on a **single-cell 3.7V Lithium Polymer (`1S LiPo`)** bus (`3.2V–4.2V`). Running the Adafruit `#3777` TT motor directly at `3.7V` through a miniature low-voltage PWM speed controller (`1803BK`) eliminates inefficient boost converters, keeps heat near zero, gives **~5 hours of continuous runtime**, and hits the exact cozy 1:64 scale cruising speed!

![Tier 1 Wiring Schematic](../renders/07_wiring_schematic.png)

### Key Design Highlights
- **Zero Disassembly Charging:** Plug any standard **USB-C phone charger** directly into the recessed port in Car B's rear skirt (`Adafruit #4410`). Red LED = charging, Green LED = full (~2.5 hrs at 500 mA).
- **Disguised Roof Speed & Power Control:** The `1803BK` PWM controller sits on an elevated shelf above the battery in Car B; its rotary shaft pokes through the roof HVAC shroud into a 3D-printed **HVAC Fan Knob**. Turn clockwise to click **ON** and smoothly dial train speed from a gentle crawl to brisk cruising; turn fully counter-clockwise to click **OFF**.
- **Built-In Multi-Layer Safety:**
  1. `Adafruit #258` LiPo includes an integrated **Battery Protection Circuit (PCM)** guarding against over-discharge (<3.0V), over-charge (>4.2V), and short circuits.
  2. `1803BK` includes an onboard **2A self-resetting PPTC thermal fuse** in case the wheels ever stall against a stray pine needle or ornament.
  3. `Adafruit #4410` executes proper 3-stage CC/CV LiPo charging.

---

## 2. Electrical Power Budget & Runtime Calculation

| Load Subsystem | Component | Supply Voltage | Current Draw | Notes |
|---|---|---:|---:|---|
| **Traction Motor** | 1× Adafruit `#3777` TT Motor (1:48) | 3.7V nominal (PWM 55–80%) | **~160–200 mA** | Measured ~150 mA no-load @ 3V; ~185 mA typical pulling 2-section train on `683ZZ` bearings! Stall = 1.1 A (protected by 2A PPTC). |
| **Front Headlights** | 2× 3mm Warm White LED (`Vf ≈ 3.0V`) | 3.7V via `100 Ω` each | **14 mA** | `7 mA` per LED — crisp, bright beam without blinding anyone. |
| **Rear Taillights** | 2× 3mm Red LED (`Vf ≈ 2.0V`) | 3.7V via `220 Ω` each | **15 mA** | `7.7 mA` per LED — authentic MBTA red tail markers. |
| **Interior Cabin & Backlit Sign Glow** | 4× 3mm Warm White LED (`Vf ≈ 3.0V`) | 3.7V via `150 Ω` each | **19 mA** | `4.7 mA` per LED — soft, cozy holiday glow behind the 0.6mm white PLA diffusers & paper destination sign! |
| **PWM Controller Quiescent** | `1803BK` timer/MOSFET | 3.7V | **~5 mA** | Negligible. |
| **TOTAL TYPICAL DRAW** | | **3.7V** | **~220 – 250 mA** | |

### Battery Runtime Estimate (`Adafruit #258`, 1200 mAh)
$$\text{Runtime} = \frac{1200\text{ mAh} \times 0.90\text{ (usable capacity)}}{235\text{ mA}} \approx \mathbf{4.6\text{ to }5.2\text{ hours continuous!}}$$

*(If you run it ~2 hours every evening in December, you only plug in USB-C every 2–3 nights!)*

---

## 3. Scale Speed Physics Check

- **Drive Wheel Rolling Diameter** (16.0 mm tread + 1.5 mm O-ring seated 0.75 mm deep): **`~16.6 mm`** → Circumference = **`52.1 mm / rev`**.
- **Adafruit `#3777` Loaded RPM @ 3.7V (100% PWM):** `~125 RPM` → **`108 mm/s`** (`4.3 in/sec`) → **17 seconds per 6.1 ft oval lap**!
- **Cozy Cruise Setting (65% PWM):** `~80 RPM` → **`70 mm/s`** (`2.7 in/sec`) → **26 seconds per 6.1 ft oval lap** (~10 mph scale speed — classic leisurely Boston streetcar pace!).

---

## 4. Exact Wiring Instructions & Resistor Table

```
                       CAR B                                    BELLOWS                CAR A
  ┌───────────────────────────────────────────────────┐        ┌───────┐      ┌─────────────────────┐
  │ [USB-C Port]                                      │        │       │      │                     │
  │  Adafruit #4410 ──JST-PH──> Adafruit #258 (LiPo)  │        │       │      │                     │
  │   (500mA jumper!)           3.7V 1200mAh          │        │       │      │                     │
  │      │ BAT+ / GND                                 │        │ 26AWG │      │                     │
  │      ▼                                            │        │ Flex  │      │                     │
  │  [IN+ / IN-] 1803BK PWM Speed Controller          │        │ Wire  │      │                     │
  │              (Roof Knob = Click-OFF + Speed)      │        │       │      │                     │
  │      │ OUT+ / OUT- (PWM Motor Drive) ─────────────┼────────┼───────┼─────>│ Adafruit #3777      │
  │      │                                            │        │       │      │ TT Motor (Front)    │
  │      │ Switched +V (Tap after click switch OR     │        │       │      │                     │
  │      │  parallel on OUT+ for dimming w/ speed*)   │        │       │      │                     │
  │      ├──> Car B LEDs (2× Red + 2× Warm White)     │        │       │      │                     │
  │      └──> LED +V / GND ───────────────────────────┼────────┼───────┼─────>│ Car A LEDs          │
  │                                                   │        │       │      │ (2× Head + 2× Cabin)│
  └───────────────────────────────────────────────────┘        └───────┘      └─────────────────────┘
```

### Important Note on LED Power Tap (`*`)
You have **two super easy options** for wiring the 8 LEDs:
1. **Option 1 (Simplest — Zero Board Mod):** Wire the LEDs in parallel across `1803BK` `OUT+ / OUT-` (or use `Adafruit #3064` inline JST switch before `1803BK` to power LEDs at constant full brightness!).
   - *With `#3064` switch:* Turn `#3064` ON → headlights & warm cabin glow turn on steadily even when the train is stopped at a "station" (knob at 0%), then dial the roof knob to roll out! **This looks AWESOME under a tree!**
   - *Without `#3064` switch (wired to `OUT+/OUT-`):* LEDs automatically click OFF with the roof knob and glow brighter as you speed up (above ~50% PWM they look full brightness!).
2. **Every LED MUST have its own series resistor** (never share one resistor across parallel LEDs of different colors!):
   - **Front Headlights (2× Warm White 3mm):** `100 Ω` (1/4W) on each anode (`+`, longer leg)
   - **Cabin Interior (4× Warm White 3mm):** `150 Ω` (1/4W) on each anode
   - **Rear Taillights (2× Red 3mm):** `220 Ω` (1/4W) on each anode

### Preparation Step on `Adafruit #4410` USB-C Charger
- Out of the box, `#4410` charges at `100 mA` (takes ~12 hours for a 1200 mAh LiPo).
- **Recommended:** Bridge the tiny **`500mA` solder jumper pad** on the back of the `#4410` PCB with a quick blob of solder! Now it charges at `500 mA` (**~2.5 hours** empty-to-full, well below the 1C safe limit of a 1200 mAh battery).

---

## 5. LiPo Safety Rules (Read Before First Power-Up!)
1. **ALWAYS turn the train OFF** (knob clicked fully counter-clockwise / inline switch OFF) **before plugging in the USB-C charger**. The `#4410` does not have load-sharing — charging while the motor runs confuses charge termination!
2. **Never leave LiPo charging unattended overnight** or buried under flammable dry tree needles — lift the train onto a kitchen counter or desk for its ~2-hour recharge.
3. **Check battery polarity twice** before soldering `BAT+` (Red) and `GND` (Black) from `#4410` to `1803BK` `IN+` / `IN-`!
4. **Post-Holiday Storage (January):** Run the train until ~half charge (~3.8V), unplug the JST-PH battery plug from `#4410`, and store in a cool dry spot!

---

## 6. Alternative Zero-LiPo Power Option (3× AAA NiMH)
Prefer zero LiPo cells? Swap `#258` + `#4410` for:
- **1× Enclosed 3×AAA Battery Holder w/ Switch** (`~36 × 52 × 13 mm`)
- **3× Panasonic Eneloop AAA NiMH (1.2V × 3 = 3.6V, 800 mAh)**
- Fits directly inside Car B's `38 mm` floor bay (raise the PWM shelf by ~5 mm or place PWM slightly aft), gives **~3.2 hours runtime**, and pops out to recharge in any standard AA/AAA wall charger!

---

## 7. Optional Tier C Add-On: Real Solenoid Brass *"DING-DING!"* Bell (Zero Code!)

Want a real mechanical Boston trolley gong without touching a microcontroller? Drop `bell_solenoid_mount_car_b_optional.stl` into Car B's empty rear bay (`X = -86 .. -125 mm`):

```
Switched 3.7V / GND ──► Adafruit #4654 MiniBoost (5.2V @ 1.1A)
                             │
                             ├── 5V OUT / GND ──► Adafruit #5648 STEMMA MOSFET Driver (V+ / GND)
                             │                        │  (built-in 3.6A MOSFET + 1N4007 flyback diode!)
                             │                        ├── Screw Terminals (+/-) ──► Adafruit #2776 5V Solenoid
                             │                        │                             (taps Ø23-33mm Brass Bell!)
                             └── 5V OUT ──► [14mm Glass Reed Switch under Car B] ──► #5648 SIG/IN
```

- **How It Rings *"DING-DING!"*:** Tape **two `Ø6×2 mm` neodymium magnets `40 mm` apart** under a straight track tie. At cruise speed (`~120 mm/s`), each magnet closes the reed switch for `~50 ms` — firing one snappy `5.2 V` tap that lets the captive return spring bounce off the brass rim cleanly!
- **Instant Quiet Mode:** Slide the magnets off the track tie (or add a tiny toggle switch inline with the reed switch).
- **Battery Impact:** Negligible! Each `50 ms` tap uses `< 0.015 mAh` — you could ring the bell 1,000 times and use less than 1.5% of the `1200 mAh` LiPo! *(Just avoid parking Car B dead-center directly over a track magnet while powered ON.)*

---

## 8. Future Tier 2 Upgrade (Post-Christmas Fun — Same Mechanical Shell!)
Ready to level up next holiday season? The exact same Car B shell accommodates:
- **Controller:** `Adafruit QT Py ESP32-S3 (#5426)` running a tiny local Wi-Fi web throttle (control Forward/Reverse/Speed/Headlights/Bell from your phone!)
- **Motor Driver:** `Adafruit DRV8833 (#3297)` (handles 2.7V–10.8V, works natively on 1S LiPo!)
- **Authentic Boston Audio:** `Adafruit MAX98357A (#3006)` + mini oval speaker playing *"Next stop: Park Street!"* and the legendary **Boylston Street curve wheel screech** every time it rounds a bend!
