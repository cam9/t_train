# MBTA Green Line `#3656` Auto-Shuttle Firmware (`code.py`)

Zero-IDE **CircuitPython** script for the **Adafruit QT Py SAMD21 (`#4600`)** that automates the `1:87` HO **Reservoir ↔ Longwood ↔ Fenway** credenza shuttle.

## 2-Minute Drag-and-Drop Setup
1. **Install CircuitPython (once):** Plug the QT Py SAMD21 into your laptop with a USB-C data cable, double-tap the tiny `RST` button until `QTPY_BOOT` appears as a USB drive, and drag the latest [CircuitPython `.uf2` for QT Py M0](https://circuitpython.org/board/qtpy_m0/) onto it.
2. **Load the Shuttle Code:** A drive named `CIRCUITPY` will appear. Copy [`code.py`](code.py) straight onto `CIRCUITPY` (replacing the default `code.py`).
3. **Done!** Unplug USB-C, flip the LiPo Charger BFF power switch **ON**, and `#3656` runs automatically.

## Pinout Map (QT Py SAMD21 `#4600`)
| QT Py Pin | Connects To | Function |
| :--- | :--- | :--- |
| **`A2`** | `DRV8833` `AIN1` | Forward PWM drive (`GW1812-N20` worm motor) |
| **`A3`** | `DRV8833` `AIN2` | Reverse PWM drive (`GW1812-N20` worm motor) |
| **`A1` + `GND`** | Belly `14 mm` Glass Reed Switch | Station stop sensor (reads `LOW` over hidden track magnets) |
| **`TX`** | Car A Warm-White Headlights + Car B Red Taillights *(via `220 Ω`)* | Lights ON when heading Inbound (Reservoir → Fenway) |
| **`RX`** | Car B Warm-White Headlights + Car A Red Taillights *(via `220 Ω`)* | Lights ON when heading Outbound (Fenway → Reservoir) |
| **`MOSI`** | `Adafruit #5648` MOSFET `SIG` *(optional)* | Fires crisp `38 ms` *"DING-DING!"* pulses on real brass bell |
| **`3V` + `GND`** | Interior cabin warm-white LEDs *(via `220 Ω`)* + `DRV8833` `SLP` (`3V`) | Always-on cozy holiday cabin glow + wakes DRV8833 |

## Easy Tweaks at the Top of `code.py`
- **`CRUISE_SPEED`** (`0.58`): Raise or lower (`0.35`–`0.85`) to dial in your exact cozy streetcar speed.
- **`HAS_MID_MAGNET`** (`True`): Set `False` if you only want to place magnets at the two end stations (Reservoir & Fenway) and skip the mid-line Longwood stop.
- **`BELL_ENABLED`** (`True`): Set `False` for silent late-night running.
