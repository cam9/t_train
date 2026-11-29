# 05 — Step-by-Step Assembly & Testing Guide

Estimated build time once parts & prints are in hand: **~2.5 to 3 hours** (great weekend afternoon project!).

![Mechanical Cutaway View](../renders/05_train_mechanical_cutaway.png)

---

## Step 1: Track Loop Dry-Run (15 min)
1. Snap together your **12× `R250` curves + 2× `140 mm` straights** (or your chosen layout from `06_track_layout_blueprints.png`) on a flat floor or table.
2. Run a fingertip along every rail joint — if any tiny elephant's-foot ridge exists on the first layer of a rail end, kiss it with a craft knife or 220-grit sandpaper so wheels glide noiselessly across joints.

---

## Step 2: Assemble the 3 Bogies (30 min)

### 2A. Center Jacobs Bogie & Rear Trailing Bogie (`bogie_trailing_x2.stl` × 2)
1. Press **4× `683ZZ` bearings** (`3×7×3 mm`) into the side pockets of each trailing bogie (8 bearings total; or use `bearing_spacer_683_optional.stl` temporarily).
2. Slide a **`Ø3 × 32 mm` steel axle** through each pair of bearings.
3. Press **1× `idler_wheel_x10.stl`** onto each end of the steel axle (flange facing **inward** toward the bogie spine!), setting the back-to-back distance between the inner faces of the two flanges to **`19.8 – 20.0 mm`** (drop it on a piece of straight track to verify ~`0.5 mm` total side-to-side play between the rails!).
   - *Tip:* If a wheel feels slightly loose on the 3 mm rod, add **one tiny drop of CA glue** on the axle tip (keep glue well away from the `683ZZ` bearing!).
4. Drop an **M3 hex nut** into the bottom hex pocket of each trailing bogie.
5. Roll both bogies along your track by hand — they should coast effortlessly!

### 2B. Front Powered Bogie (`bogie_powered_L.stl` + `bogie_powered_R.stl`)
1. Stretch **1× `12 mm ID × 1.5 mm CS` rubber O-ring** into the center tread groove of each **`drive_wheel_x2.stl`**.
2. Drop **1× M3 hex nut** into the Pivot Tower nut trap inside `bogie_powered_L`.
3. Seat the **Adafruit `#3777` TT Motor** (yellow gearbox, wires trailing rearward) into the 26°-tilted cavity of `bogie_powered_L`, and drop **2× `683ZZ` bearings** + the trailing `3×32 mm` steel axle into the rear axle seat.
4. Sandwich `bogie_powered_R` over the top and secure the clamshell with:
   - **2× `M3 × 25 mm` bolts + nyloc nuts** straight through the TT motor's two factory mounting holes.
   - **1× `M3 × 20 mm` (or `M3 × 25 mm`) bolt + nyloc nut** through the rear lower spine hole behind the trailing axle.
5. Press the **2× `drive_wheel_x2.stl`** (flange facing **inward**) straight onto the TT motor's double-flat output shafts! Set flange back-to-back spacing to **`19.8 – 20.0 mm`** and verify the wheel hubs clear the TT gearbox walls (`~0.35 mm` gap). Optionally lock each wheel with a tiny M2.5 screw into the TT shaft end hole.
6. Press **2× `idler_wheel_x10.stl`** onto the rear trailing axle of the powered bogie.
7. **Bench Test #1:** Briefly touch the TT motor leads to a `3V` (2×AA) or `3.7V` battery — verify the wheels spin smoothly and the motor rolls forward down a straight track piece without wobble!

---

## Step 3: Mate Chassis Decks & Articulation Joint (20 min)

1. **Mount Front Powered Bogie to `chassis_car_a.stl`:**
   - Insert the powered bogie from underneath through Car A's rectangular floor opening so its Pivot Tower meets the underside of Car A's Overhead Pivot Arch (`X = +110 mm`).
   - Drop **1× `M3 × 12 mm` bolt + flat washer** down through the Overhead Pivot Arch into the Pivot Tower nut trap. Snug it until zero vertical slop, then back off **1/4 turn** so the bogie swivels effortlessly ±15°!
2. **Mount Rear Trailing Bogie to `chassis_car_b.stl`:**
   - Align Rear Trailing Bogie under Car B's rear pivot boss (`X = -110 mm`).
   - Pass **1× `M3 × 12 mm` bolt + washer** down through Car B's deck into the bogie's nut trap. Back off 1/4 turn for free swivel.
3. **Join Car A + Car B on the Center Jacobs Bogie (`X = 0`):**
   - Stack from bottom to top on the Center Jacobs Bogie bolster:
     1. Center Jacobs Trailing Bogie (bottom)
     2. `chassis_car_a` Rear Tongue
     3. `chassis_car_b` Front Tongue
     4. `articulation_bellows.stl` lower anchor bar (top)
   - Drop **1× `M3 × 16 mm` bolt + washer** straight down through the bellows anchor bar, Car B tongue, and Car A tongue into the Center Jacobs Bogie nut trap! Leave 1/4 turn play so both cars bend smoothly up to ±15° around curves!
4. **Push-Test on Full Track Oval:** Push the unpowered articulated chassis by hand all the way around your 6.1 ft oval! Confirm all 3 bogies track every curve smoothly with zero rubbing or derailment.

---

## Step 4: Wire & Bench-Test Electronics (45 min)

Follow [`docs/03_POWER_AND_ELECTRONICS.md`](03_POWER_AND_ELECTRONICS.md) and `renders/07_wiring_schematic.png`:

1. **Prep `Adafruit #4410` USB-C Charger:** Solder the `500mA` jumper pad on the back of the board. Solder `~60 mm` Red (`BAT+`) and Black (`GND`) 26 AWG silicone leads to the `#4410` breakout pads.
2. **Mount LiPo & Charger in Car B:**
   - Lay `Adafruit #258` 1200 mAh LiPo flat in Car B's battery bay (secure with a Velcro strip or zip-tie through the floor slots — never pull tightly on a LiPo pouch!).
   - Seat `Adafruit #4410` in the rear cradle with its USB-C port facing straight out the rear end (`X = -158`). Hold with a small dab of hot glue or double-sided foam tape.
3. **Mount `1803BK` PWM Controller:**
   - Remove the plastic knob that came with `1803BK` (we'll replace it with our disguised `hvac_speed_knob.stl` once the roof is on!).
   - Place `1803BK` into `pwm_shelf_car_b.stl` and snap the shelf onto Car B's side pillars above the LiPo.
   - Connect `#4410` `BAT+` / `GND` (through optional `#3064` inline switch) into `1803BK` screw terminals **`Power+`** and **`Power-`**.
4. **Route Motor Leads Through Bellows:**
   - Route the two flexible wires from the Front TT Motor rearward through Car A's wire slot, through the hollow center tunnel of `articulation_bellows`, and into `1803BK` screw terminals **`Motor+`** and **`Motor-`**.
   - **Polarity Check:** Plug the LiPo into `#4410`, click the `1803BK` shaft ON slightly — if the train runs backward instead of Car A nose-first, just swap the two motor wires in the screw terminal!
5. **Run Motorized Chassis Track Test (10 min!):**
   - Put the bare wired chassis on the track oval, dial the speed knob to ~60–70%, and run it for **10 minutes**!
   - Confirm smooth cornering, zero wheel slip, and cool motor temperature before putting the pretty body shells on!

---

## Step 5: Assemble Click-Together Multi-Color Body Shells & LEDs (45 min)

1. **Dry-Fit Color Bands First (Both Car A and Car B):**
   - Stack **`skirt_silver`** (bottom) → **`band_green`** (middle) → **`upper_white`** (top).
   - Every interlocking lip should click cleanly into its groove with razor-sharp seams. Lightly deburr any stray print stringing with a craft knife before gluing.
2. **Bond the 3 Side-Wall Bands:**
   - Apply tiny dots of **CA glue gel** along the internal registration groove (NOT the outside seam!) and press Silver + Green + White firmly together on a flat table for 30 seconds.
   - **DO NOT GLUE THE DARK GRAY ROOF!** The roof stays snap-fit/removable for battery & LED servicing!
3. **Install Window Diffusers & Backlit Destination Signs:**
   - Slide `2× window_diffuser_strip_x4.stl` into the internal side ledges behind the side windows of each car (tack corners with tiny dabs of glue).
   - Print `renders/mbta_green_line_decal_sheet_300dpi.png` at **100% scale**, cut out your favorite signs (`E HEATH ST`, `D RIVERSIDE`, `NORTH POLE EXP`, etc.), and slide them down into the internal card slot behind the front & rear destination sign cutouts!
4. **Install & Wire 3mm LEDs (with individual resistors!):**
   - **Car A Front Headlights:** Press `2× Warm White 3mm LEDs` into the Silver nose headlight bores (`100 Ω` resistor on each `+` leg).
   - **Car B Rear Taillights:** Press `2× Red 3mm LEDs` into the Silver rear taillight bores (`220 Ω` resistor on each `+` leg).
   - **Ceiling Cabin Glow:** Press `2× Warm White 3mm LEDs` into the underside ceiling clips of `roof_dark_gray_car_a` and `2×` into `roof_dark_gray_car_b` (`150 Ω` resistor on each `+` leg), using flexible 26 AWG pigtails with enough slack so you can lift the roof off easily!
5. **Mount Body Shells onto Chassis Decks:**
   - Lower Car A's assembled body shell over `chassis_car_a` and secure from underneath with **4× `M3 × 8 mm` screws** into the Silver skirt corner bosses.
   - Lower Car B's assembled body shell over `chassis_car_b` (verify the `#4410` USB-C port aligns cleanly with the rear skirt cutout!) and secure with **4× `M3 × 8 mm` screws**.
6. **Assemble Roof Details & Holiday Wreath:**
   - **Car A Roof:** Snap `2× pantograph_side_arm_x2.stl` into the roof base sockets (dab of CA glue), then click `pantograph_shoe.stl` across the top pegs. Snap the roof onto Car A!
   - **Car B Roof:** Snap the roof onto Car B so the `1803BK` potentiometer shaft pokes cleanly through the HVAC shroud, then press `hvac_speed_knob.stl` onto the shaft!
   - **Holiday Wreath:** Glue `christmas_wreath_bow_red.stl` to the bottom of `christmas_wreath_green.stl`, then stick it onto Car A's front nose with a tiny pea of **removable Museum Putty / poster tack**!
7. **Apply `"T"` Roundels & Fleet Numbers:** See [`docs/06_DECALS_AND_FINISH.md`](06_DECALS_AND_FINISH.md).

---

## Troubleshooting Quick-Reference

| Symptom | Most Likely Cause | Fix |
|---|---|---|
| **Drive wheels spin in place on curves** | O-ring missing or front car too light | Confirm both `12×1.5 mm` O-rings are seated; wipe rails with isopropyl alcohol; add 2–3 US nickels (`15 g`) taped inside Car A's front nose floor for extra traction! |
| **Derails at one specific track joint** | Slight first-layer elephant's foot or warped tie | Lightly file the railhead transition flush; swap that track piece out or check dovetail sits fully flat. |
| **Articulation binds on tight curves** | Stiff wires inside bellows or kingpin too tight | Loosen `M3 × 16 mm` center Jacobs kingpin by 1/4 turn; confirm soft 26 AWG silicone wire has a gentle S-loop inside the bellows. |
| **Motor whines without moving at very low knob setting** | Normal DC motor static friction threshold | Turn the roof HVAC knob slightly higher (~25–30%) to break static friction, then dial back to desired cruise speed. |
| **USB-C charger LED stays off** | Cable is USB-C-to-C PD charger without 5V fallback | Use a standard USB-A-to-USB-C cable (or check `#4410` USB-C port alignment). |
