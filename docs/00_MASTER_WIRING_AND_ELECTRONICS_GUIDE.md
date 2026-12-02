# ⚡ 00 — Master Wiring, Electronics, Diorama LEDs & Firmware Guide (`1:87` HO)

> **Two Clean, Completely Independent Power Systems:**
> 1. **Onboard Train Auto-Shuttle (`3.7V` Rechargeable LiPo):** Powers `#3656` (and optionally a motorized Red Line `#1900`), completely hidden below the `Z = 19 mm` window line — zero electrified rails!
> 2. **Diorama Building & Bus Glow (`5V` USB Wall Adapter):** One plug powers Reservoir Tunnel, BC Shuttle Bus, Longwood Shelter, Fenway Shelter, Park Drive Underpass, and MBTA Yellow Bus `#2085` through built-in hidden cable chases!

![Onboard Auto-Shuttle & Brass Bell Wiring Schematic](../renders/07_wiring_schematic.png)

---

## 1. Microcontroller & Core Hardware Compatibility

- **Primary Controller (Verified in BOM & Firmware):** **Adafruit QT Py SAMD21 (`#4600`)** stacked back-to-back with **Adafruit LiIon/LiPoly Charger BFF (`#5397`)**.
- **Drop-In ESP32-S3 Compatibility:** Prefer Wi-Fi/BLE or already own an **Adafruit QT Py ESP32-S3 (`#5426`)** or **QT Py RP2040 (`#4900`)**? The QT Py ecosystem is **100% pin-for-pin compatible** across `A1`, `A2`, `A3`, `TX`, `RX`, `MOSI`, `3V`, `GND`, and the `#5397` Charger BFF! Simply flash the matching CircuitPython `.uf2` for your board and drop in the exact same [`firmware/green_line_shuttle/code.py`](../firmware/green_line_shuttle/code.py).
- **Motor & Driver:** **Adafruit DRV8833 Dual H-Bridge (`#3297`)** driving a **`GW1812-N20` Double-Shaft Right-Angle Metal Worm Gearmotor** (`12V 200RPM` or `12V 381RPM` — runs whispering-smooth at `3.7V–5V` with built-in self-braking worm gear!).
- **Battery:** **Adafruit Slim `3.7V 400 mAh` LiPo (`#3898`, `36 × 17 × 7.8 mm`)** — plugs straight into the `#5397` Charger BFF JST-PH jack.
  - **Runtime:** ~`90 mA` motor + `15 mA` QT Py + `45 mA` LEDs ≈ **`150 mA` average** → **`~2.5 hours`** continuous running per USB-C charge!

---

## 2. Pin-by-Pin Train Wiring Schematic (Green Line `#3656` & Motorized Red Line `#1900`)

```text
                      ┌─────────────────────────────────────────┐
  3.7V 400mAh LiPo ──▶│ Charger BFF (#5397) [ON/OFF + USB-C]   │
  (Car A Rear Floor)  │   (Soldered directly to QT Py back!)    │
                      └──────┬─────────────────────┬────────────┘
                             │ BAT+ (3.7V switched)│ 3V / GND
                             ▼                     ▼
               ┌───────────────────────┐   ┌───────────────────────────────┐
               │   DRV8833 (#3297)     │   │  QT Py SAMD21 (#4600)         │
               │                       │   │  (or QT Py ESP32-S3 #5426)    │
               │  VMOT ◀── BAT+ (3.7V) │   │                               │
               │  GND  ◀── GND         │   │  A2   ──▶ DRV8833 AIN1 (FWD)  │
               │  SLP  ◀── QT Py 3V !! │   │  A3   ──▶ DRV8833 AIN2 (REV)  │
               │                       │   │  A1   ◀── 14mm Belly Reed SW  │
               │  AOUT1 ──▶ N20 Motor +│   │           (other leg to GND)  │
               │  AOUT2 ──▶ N20 Motor -│   │  TX   ──▶ Inbound LEDs (220Ω) │
               └───────────────────────┘   │  RX   ──▶ Outbound LEDs (220Ω)│
                                           │  MOSI ──▶ #5648 MOSFET SIG    │
  OPTIONAL REAL BRASS BELL (Car B Rear):   │  3V   ──▶ Cabin LEDs (220Ω)   │
  BAT+ (3.7V) ──▶ MiniBoost 5V (#4654)     └───────────────────────────────┘
                    │ 5.2V @ 1A
                    ▼
             STEMMA MOSFET (#5648) [built-in 1N4007 flyback diode!]
                    │  (triggered by QT Py MOSI = 38ms pulse)
                    ▼
             5V Mini Solenoid (#2776) ──▶ strikes Ø22mm solid brass bell!
```

### Exact Pinout Table (Matches `firmware/green_line_shuttle/code.py`!)

| QT Py Pin | Connects To | Component / Resistor | Function |
| :--- | :--- | :--- | :--- |
| **`BAT` (via BFF)** | `DRV8833 VMOT` & *(opt)* `#4654` `VIN` | `26–28 AWG` silicone wire | Switched `3.7V` LiPo power (controlled by Charger BFF slide switch!) |
| **`3V`** | `DRV8833 SLP` **AND** Cabin LEDs `+` | `220 Ω` resistor per LED (4× total) | **CRITICAL:** Ties `SLP` HIGH to wake DRV8833 + powers always-on warm cabin glow! |
| **`GND`** | Common Ground bus | All `-` rails, reed leg, LED cathodes | Shared ground reference for motor driver, reed switch, LEDs & bell MOSFET |
| **`A2`** | `DRV8833 AIN1` | Direct signal (`20 kHz` PWM) | Forward drive (Inbound: Reservoir → Fenway) |
| **`A3`** | `DRV8833 AIN2` | Direct signal (`20 kHz` PWM) | Reverse drive (Outbound: Fenway → Reservoir) |
| **`A1`** | `14 mm` Glass Reed Switch (Leg 1) | Internal `Pull.UP` enabled in code | Reads `LOW` (`False`) whenever Car A passes over a hidden track magnet |
| **`TX`** | Car A Headlights (`2× 3 mm` Warm White) + Car B Taillights (`2× 1.8 mm` Red) | **`220 Ω` resistor per LED** (anodes to `TX`, cathodes to `GND`) | Auto-illuminates during **Inbound** leg (`direction = +1`) |
| **`RX`** | Car B Headlights (`2× 3 mm` Warm White) + Car A Taillights (`2× 1.8 mm` Red) | **`220 Ω` resistor per LED** (anodes to `RX`, cathodes to `GND`) | Auto-illuminates during **Outbound** leg (`direction = -1`) |
| **`MOSI`** | *(Optional)* `Adafruit #5648` STEMMA MOSFET `SIG` | Direct `3.3V` logic signal | Fires `38 ms` pulses spaced `220 ms` apart for real brass *"DING — DING!"* |

### Resistor Values & Polarity Safety Checklist
- **LED Polarity:** Long leg = **Anode (`+`)**; short leg / flat side of epoxy rim = **Cathode (`-` → `GND`)**.
- **Resistor Sizing at `3.3V` Logic (`TX`, `RX`, `3V`):**
  - Warm-White `3 mm` LED (`V_f ≈ 2.9–3.1V`) + `220 Ω` → `~1–2 mA` soft warm vintage glow (or `100 Ω` for brighter headlights, `~3–4 mA` per LED — stays well under QT Py's `7 mA` SAMD21 / `20 mA` ESP32-S3 per-pin comfort limit!).
  - Red `1.8 mm / 3 mm` Marker LED (`V_f ≈ 1.9–2.0V`) + `220 Ω` → `~6 mA` crisp MBTA red taillight!
  - **ALWAYS wire one resistor per LED (in series with its anode)** rather than sharing one resistor across parallel white + red LEDs (different forward voltages will starve the white LED!).
- **DRV8833 `SLP` Pin:** If the motor never spins despite good code, 99% of the time `SLP` was left floating — wire **`DRV8833 SLP` → `QT Py 3V`**!
- **LiPo Polarity Warning:** Verify red (`+`) and black (`-`) on the `#3898` JST-PH plug match the `+` / `-` silkscreen on `#5397` Charger BFF before plugging in (genuine Adafruit LiPos always match; third-party Amazon LiPos are sometimes reverse-wired!).
- **Solenoid Flyback Protection:** Never drive the `#2776` solenoid directly from a QT Py pin! Always route through **`Adafruit #5648` STEMMA MOSFET** (has built-in `1N4007` flyback diode) powered by **`#4654` 5V MiniBoost** (`BAT+ → VIN`).
- **Articulated Bellows Slack:** Use ultra-flexible **`28 AWG` silicone-jacketed wire** across Car A ↔ Car B with a gentle `10 mm` S-loop inside `articulation_bellows.stl` so Car A & Car B pivot effortlessly.

---

## 3. Diorama `5V` USB Warm-White LED Distribution Bus (Zero-Solder Friendly!)

All buildings and both stationary buses share a single **`5V` `2A` USB wall adapter** (or smart holiday timer plug) routed completely invisibly underneath the `3 mm` laser-cut credenza baseplate (elevated on `4–6 mm` stick-on rubber feet!).

### Two Easy Ways to Wire the `5V` Diorama Bus
- **Option A — Zero-Solder (`~$8`):** One `3 m` / `30-LED` `5V` USB Warm-White (`2700K`) micro copper-wire fairy string. Snake loops up each building's built-in wire hole and secure with tiny dabs of tape/hot glue!
- **Option B — Architectural Pro Bus (`~$14`):** Cuttable `5V` Warm-White (`2700K`) `5 mm`-wide USB COB LED strip (`1 m`) + `28 AWG` parallel bus wire running under the baseplate (`+5V` red rail & `GND` black rail) tapping into each landmark! *(If wiring raw `3 mm` LEDs onto the `5V` bus, add a **`150 Ω`–`220 Ω` resistor per LED**; pre-wired `5V` LEDs and `5V` COB strips already have resistors built in!)*

### Complete `5V` Diorama Lighting & Hidden Wire-Route Map

| # | Landmark / Vehicle | Built-In LED Pocket / Diffuser | Recommended LED Load | Hidden Wire Path (Zero Visible Wires!) |
| :-: | :--- | :--- | :--- | :--- |
| **1** | **Reservoir Tunnel Ceiling (`05`)** | Full-length `10 × 3.8 mm` ceiling groove under rooftop bus loop | `180 mm` `5V` COB strip (~`60 mA`) or `6×` fairy LEDs | Enters rear west notch (`Y=0`) → rises along west back wall notch into ceiling groove |
| **2** | **BC Shuttle Bus (`03` atop `05`)** | Hollow cabin + `bc_bus_diffuser_white.stl` + `Ø5.8 mm` floor port | `80 mm` `5V` COB strip (~`30 mA`) or `3×` fairy LEDs | Up through **Tile 1 wire slot** → `Ø7.2 mm` vertical chimney in `station_reservoir_tunnel_cave` & `bus_loop` → straight into bus floor! |
| **3** | **Longwood Curved Shelter (`06`)** | `6.0 × 2.4 mm` canopy groove + `shelter_led_diffuser_longwood_white.stl` | `55 mm` `5V` COB strip (~`20 mA`) or `3×` fairy LEDs | Down rear `2.2 mm` shelter column groove → `Ø4.4 mm` platform hole → **Tile 2 wire slot** |
| **4** | **Fenway Curved Shelter (`07`)** | `6.0 × 2.4 mm` canopy groove + `shelter_led_diffuser_fenway_white.stl` | `60 mm` `5V` COB strip (~`25 mA`) or `3×` fairy LEDs | Down rear column groove → platform wire hole → **Tile 3 west wire slot (`X=790`)** |
| **5** | **Fenway Park Drive Underpass (`07`)** | `10.4 × 68 × 2.6 mm` under-deck pocket spanning track + platform | `65 mm` `5V` COB strip (~`25 mA`) or `3×` fairy LEDs | Down **REAR (`+Y`) pier `4.8 mm` vertical wire chase** → **Tile 3 east wire slot (`X=864`)** *(front granite stays 100% solid!)* |
| **6** | **MBTA Yellow Bus `#2085` (`04` atop `07`)** | Hollow cabin + `mbta_bus_diffuser_white.stl` + belly floor port | `80 mm` `5V` COB strip (~`30 mA`) or `3×` fairy LEDs | Shares rear Fenway pier wire chase → pops cleanly through `fenway_bridge_deck.stl` into bus belly! |
| | **Total `5V` USB Diorama Load** | **6 Illuminated Zones on 1 USB Plug** | **`~190–250 mA` @ `5V`** | Easily powered by ANY `5V 1A/2A` phone brick or smart holiday plug! |

---

## 4. Flashing & Tuning `firmware/green_line_shuttle/code.py` (Zero IDE!)

1. **Install CircuitPython (one-time, 60 seconds):**
   - Plug your **QT Py SAMD21 (`#4600`)** (or **QT Py ESP32-S3 (`#5426`)**) into your laptop using a **USB-C *data* cable** (not a charge-only cable!).
   - Double-tap the tiny `RST` button until a drive named **`QTPY_BOOT`** (or `QTPYS3BOOT`) mounts.
   - Download the latest CircuitPython `.uf2` from [circuitpython.org/board/qtpy_m0/](https://circuitpython.org/board/qtpy_m0/) (or `/qtpy_esp32s3_nopsram/` for S3) and drag it onto the boot drive. The board reboots automatically as **`CIRCUITPY`**.
2. **Install Shuttle Firmware:**
   - Copy **`firmware/green_line_shuttle/code.py`** onto the `CIRCUITPY` drive (overwriting the default `code.py`). It runs immediately — zero extra libraries required (uses built-in `board`, `digitalio`, `pwmio`, `time`)!
3. **User-Tunable Constants (top of `code.py` — edit in any text editor & press Save!):**
   - `CRUISE_SPEED = 0.58` — Dial between `0.35` (slow scenic stroll) and `0.80` (brisk D-Branch express).
   - `RAMP_TIME_SEC = 1.2` — Smooth soft-start & worm-gear braking ramp duration.
   - `TERMINUS_PAUSE_SEC = 5.0` — Dwell time inside Reservoir Tunnel and at Fenway Station.
   - `MID_STOP_PAUSE_SEC = 3.2` — Brief passenger pause at Longwood (`0.0` for express).
   - `HAS_MID_MAGNET = True` — Set `False` if you only placed magnets at Reservoir & Fenway (2-end shuttle).
   - `FAILSAFE_RUN_SEC = 16.0` — Safety timeout auto-reverses if a magnet is ever missed!
   - `BELL_ENABLED = True` — Set `False` for silent late-night running (`BELL_PULSE_SEC = 0.038`, `BELL_GAP_SEC = 0.22`).

---

## 5. Pre-Assembly Kitchen-Table Bench Test (Do Before Putting Shells On!)

1. Power ON via the `#5397` Charger BFF switch → `#3656` motor smoothly ramps forward (`A2` PWM), `TX` headlights + opposite red taillights glow, and `3V` cabin LEDs shine steady!
2. Wave a `6×2 mm` magnet past the `14 mm` glass reed switch **once** → motor brakes smoothly to `0%`, pauses `3.2 s` (**Longwood**), fires **1× `"DING!"`** (`MOSI`), and resumes forward!
3. Wave the magnet a **second time** → motor brakes smoothly, pauses `3.0 s` (**Fenway**), flips lights (`TX OFF`, `RX ON`), pauses `2.0 s`, fires **2× `"DING-DING!"`**, and smoothly reverses (`A3` PWM)!
4. If motor direction is opposite the glowing headlights, simply swap the two motor leads (`AOUT1` ↔ `AOUT2`)!
