# =============================================================================
# MBTA Green Line Type 7 (#3656) — 1:87 HO Reservoir <-> Fenway Auto-Shuttle
# Hardware:
#   - Adafruit QT Py SAMD21 (#4600) + LiPo Charger BFF (#5397) + 400mAh LiPo (#3898)
#   - Adafruit DRV8833 Dual H-Bridge Motor Driver (#3297) -> GW1812-N20 Worm Motor
#   - 14mm Glass Reed Switch under Car A belly (senses hidden track magnets!)
#   - Directional Warm-White Headlights & Red Taillights (auto-flip at each end!)
#   - Optional Real Brass Solenoid Bell: Adafruit #2776 + #4654 5V Boost + #5648 MOSFET
#
# HOW TO INSTALL (Zero IDE needed!):
#   1. Plug QT Py SAMD21 into your computer via USB-C data cable.
#   2. Copy this file onto the CIRCUITPY drive as `code.py`.
#   3. Unplug, flip the Charger BFF switch ON, and place #3656 on the track!
# =============================================================================

import time
import board
import digitalio
import pwmio

# --- USER-TUNABLE HOLIDAY SETTINGS (Edit any number & hit Save!) ---
CRUISE_SPEED       = 0.58   # 0.0 to 1.0 (tune for ~2.2 in/sec cozy streetcar speed!)
RAMP_TIME_SEC      = 1.2    # Smooth acceleration & gentle worm-gear braking duration
TERMINUS_PAUSE_SEC = 5.0    # Pause time inside Reservoir Tunnel & at Fenway Station
MID_STOP_PAUSE_SEC = 3.2    # Brief passenger stop at Longwood (set 0.0 to express!)
HAS_MID_MAGNET     = True   # True = magnet installed under Longwood; False = 2-end shuttle only
MAGNET_LOCKOUT_SEC = 2.0    # Ignore magnet re-triggers right after departing a station
FAILSAFE_RUN_SEC   = 16.0   # Safety timeout: auto-reverses if end magnet is ever missed

BELL_ENABLED       = True   # Set False to silence the real brass solenoid bell
BELL_PULSE_SEC     = 0.038  # Crisp 38ms striker tap on Ø22mm brass bell dome
BELL_GAP_SEC       = 0.22   # Classic MBTA "DING - DING!" rhythm

# --- PIN ASSIGNMENTS (Verified Hardware-PWM Pins on QT Py SAMD21 #4600!) ---
# Motor H-Bridge (DRV8833 AIN1 & AIN2 — A2 and A3 both support hardware PWM on SAMD21)
motor_fwd = pwmio.PWMOut(board.A2, frequency=20000, duty_cycle=0)
motor_rev = pwmio.PWMOut(board.A3, frequency=20000, duty_cycle=0)

# Directional Headlights & Taillights
#   Wire Car A Warm-White Headlights + Car B Red Taillights to TX (via 220 ohm resistors)
#   Wire Car B Warm-White Headlights + Car A Red Taillights to RX (via 220 ohm resistors)
lights_inbound = digitalio.DigitalInOut(board.TX)
lights_inbound.direction = digitalio.Direction.OUTPUT

lights_outbound = digitalio.DigitalInOut(board.RX)
lights_outbound.direction = digitalio.Direction.OUTPUT

# Optional Real Brass Solenoid Bell (connect to Adafruit #5648 MOSFET Signal pin)
bell_pin = digitalio.DigitalInOut(board.MOSI)
bell_pin.direction = digitalio.Direction.OUTPUT
bell_pin.value = False

# Belly Reed Switch (wired between A1 and GND — reads False when over a track magnet!)
reed = digitalio.DigitalInOut(board.A1)
reed.direction = digitalio.Direction.INPUT
reed.pull = digitalio.Pull.UP

# --- HELPER FUNCTIONS ---
def set_motor(direction, speed):
    """direction: +1 = Inbound (Reservoir -> Fenway), -1 = Outbound (Fenway -> Reservoir)"""
    duty = int(max(0.0, min(1.0, speed)) * 65535)
    if direction > 0:
        motor_rev.duty_cycle = 0
        motor_fwd.duty_cycle = duty
    elif direction < 0:
        motor_fwd.duty_cycle = 0
        motor_rev.duty_cycle = duty
    else:
        motor_fwd.duty_cycle = 0
        motor_rev.duty_cycle = 0

def set_lights(direction):
    """Flip directional headlights & red taillights to match travel direction."""
    if direction > 0:
        lights_inbound.value = True
        lights_outbound.value = False
    else:
        lights_inbound.value = False
        lights_outbound.value = True

def ring_bell(rings=2):
    """Fire crisp MBTA 'DING-DING!' solenoid taps on the real brass bell."""
    if not BELL_ENABLED:
        return
    for i in range(rings):
        bell_pin.value = True
        time.sleep(BELL_PULSE_SEC)
        bell_pin.value = False
        if i < rings - 1:
            time.sleep(BELL_GAP_SEC)

def ramp_speed(direction, start_spd, end_spd, duration):
    steps = 24
    dt = duration / steps
    for i in range(1, steps + 1):
        frac = i / steps
        set_motor(direction, start_spd + (end_spd - start_spd) * frac)
        time.sleep(dt)

def magnet_detected():
    return not reed.value  # Active LOW when glass reed closes over track magnet

# --- MAIN RESERVOIR <-> LONGWOOD <-> FENWAY SHUTTLE LOOP ---
direction = 1           # Start heading +1 Inbound (Reservoir -> Fenway)
passed_mid_stop = False # Tracks whether we already stopped at Longwood on this leg

set_lights(direction)
time.sleep(1.0)
ring_bell(2)
time.sleep(0.3)

while True:
    # 1. Depart smoothly from current station
    set_lights(direction)
    ramp_speed(direction, 0.0, CRUISE_SPEED, RAMP_TIME_SEC)
    leg_start = time.monotonic()
    lockout_until = leg_start + MAGNET_LOCKOUT_SEC

    # 2. Cruise until a hidden station magnet (or failsafe timeout) triggers
    hit_type = "terminus"
    while True:
        now = time.monotonic()
        if now >= lockout_until and magnet_detected():
            # Distinguish mid-line Longwood stop from Reservoir/Fenway terminus
            if HAS_MID_MAGNET and not passed_mid_stop:
                hit_type = "mid_stop"
            else:
                hit_type = "terminus"
            break
        if (now - leg_start) >= FAILSAFE_RUN_SEC:
            hit_type = "terminus"
            break
        time.sleep(0.015)

    # 3. Gentle worm-gear braking into the station platform
    ramp_speed(direction, CRUISE_SPEED, 0.0, RAMP_TIME_SEC * 0.75)
    set_motor(0, 0.0)

    # 4. Station dwell, bell chime & direction logic
    if hit_type == "mid_stop":
        # Brief passenger pause at Longwood / Brookline!
        passed_mid_stop = True
        if MID_STOP_PAUSE_SEC > 0:
            time.sleep(MID_STOP_PAUSE_SEC)
            ring_bell(1)  # Single cheerful departure "DING!"
            time.sleep(0.2)
    else:
        # Arrived at Reservoir Tunnel Cave or Fenway Station!
        passed_mid_stop = False
        time.sleep(TERMINUS_PAUSE_SEC * 0.6)
        direction = -direction   # Flip direction & headlights/taillights!
        set_lights(direction)
        time.sleep(TERMINUS_PAUSE_SEC * 0.4)
        ring_bell(2)             # Classic double "DING-DING!" before departure!
        time.sleep(0.25)
