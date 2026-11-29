# 05 — Step-by-Step Assembly & Testing Guide (Pininfarina MBTA Type 8)

Estimated build time once parts & prints are in hand: **~2.5 to 3 hours**.

![Mechanical Cutaway View](../renders/05_train_mechanical_cutaway.png)

---

## Step 1: Track Loop Dry-Run (15 min)
1. Snap together your **12× `R250` curves + 2× `140 mm` straights** (or your chosen layout from `06_track_layout_blueprints.png`) on a flat floor or table.
2. Run a fingertip along every rail joint — if any tiny first-layer elephant's-foot ridge exists on a rail end, kiss it with a craft knife or 220-grit sandpaper so wheels glide silently across joints.

---

## Step 2: Assemble the 3 Bogies (30 min)

### 2A. Center Bogie & Rear Trailing Bogie (`bogie_trailing_x2.stl` × 2)
1. Press **4× `683ZZ` bearings** (`3×7×3 mm`) into the side pockets of each trailing bogie (8 bearings total; or use `bearing_spacer_683_optional.stl` temporarily).
2. Slide a **`Ø3 × 32 mm` steel axle** through each pair of bearings.
3. Press **1× `idler_wheel_x10.stl`** onto each end of the steel axle (flange facing **inward** toward the bogie spine!), setting back-to-back inner flange spacing to **`19.8 – 20.0 mm`** (drop onto straight track to verify ~`0.5 mm` side play).
4. Drop an **M3 hex nut** into the bottom hex pocket of each trailing bogie.

### 2B. Front Powered Bogie (`bogie_powered_L.stl` + `bogie_powered_R.stl`)
1. Stretch **1× `12 mm ID × 1.5 mm CS` rubber O-ring** into the center tread groove of each **`drive_wheel_x2.stl`**.
2. Drop **1× M3 hex nut** into the Pivot Tower nut trap inside `bogie_powered_L`.
3. Seat the **Adafruit `#3777` TT Motor** (yellow gearbox, wires trailing rearward) into the 26°-tilted cavity of `bogie_powered_L`, and drop **2× `683ZZ` bearings** + the trailing `3×32 mm` steel axle into the rear axle seat.
4. Sandwich `bogie_powered_R` over the top and secure with:
   - **2× `M3 × 25 mm` bolts + nyloc nuts** through the TT motor's two factory mounting holes.
   - **1× `M3 × 20 mm` (or `M3 × 25 mm`) bolt + nyloc nut** through the lower spine hole behind the trailing axle.
5. Press **2× `drive_wheel_x2.stl`** (flange facing **inward**) straight onto the TT motor's double-flat output shafts! Set flange back-to-back spacing to **`19.8 – 20.0 mm`**.
6. Press **2× `idler_wheel_x10.stl`** onto the rear trailing axle of the powered bogie.
7. **Bench Test #1:** Briefly touch the TT motor leads to a `3V` or `3.7V` battery — verify smooth forward roll on straight track!

---

## Step 3: Mate the 3-Section (`A – C – B`) Articulated Chassis (20 min)

1. **Mount Center Bogie Rigidly to `chassis_center_c.stl` (`X = 0`):**
   - Align the Center Bogie spine snugly between the anti-rotation alignment tabs under `chassis_center_c` and tighten **1× `M3 × 12 mm` bolt** firmly into the bogie's hex nut! *(Just like the real Pininfarina Type 8, Center Section C rides solidly on the center truck so the 3-body linkage never wobbles or jackknifes!)*
2. **Mount Front Powered Bogie to `chassis_car_a.stl` (`X = +116 mm`):**
   - Insert the powered bogie from underneath through Car A's floor opening so its Pivot Tower meets the underside of the Overhead Pivot Arch.
   - Drop **1× `M3 × 12 mm` bolt + flat washer** down through the Pivot Arch into the Pivot Tower nut trap. Snug, then back off **1/4 turn** for effortless ±15° swivel!
3. **Mount Rear Trailing Bogie to `chassis_car_b.stl` (`X = -116 mm`):**
   - Secure with **1× `M3 × 12 mm` bolt + washer**, backed off **1/4 turn** for free swivel.
4. **Join the Dual Articulation Hinges (`Joint A` at `X = +31`, `Joint B` at `X = -31`):**
   - At each joint, stack bottom-to-top:
     1. `chassis_center_c` Lower Tongue (bottom)
     2. `chassis_car_a` (or `chassis_car_b`) Upper Tongue (middle)
     3. `articulation_bellows_x2.stl` anchor bar (top)
   - Secure each joint with **1× `M3 × 12 mm` bolt + nyloc nut + washer**, leaving 1/4 turn play so both hinges flex smoothly ±18°!
5. **Push-Test on Full Track Oval:** Roll the bare 3-section articulated chassis around the entire loop by hand — verify silky smooth cornering with zero binding!

---

## Step 4: Wire & Bench-Test Electronics (45 min)

Follow [`docs/03_POWER_AND_ELECTRONICS.md`](03_POWER_AND_ELECTRONICS.md) and `renders/07_wiring_schematic.png`:

1. **Prep `Adafruit #4410` USB-C Charger:** Solder the `500mA` jumper pad on the back of the board; solder `~60 mm` Red (`BAT+`) and Black (`GND`) 26 AWG silicone leads to the breakout pads.
2. **Mount LiPo & Charger in Car B:**
   - Lay `Adafruit #258` 1200 mAh LiPo flat in Car B's battery bay (`X = -39..-103 mm`, gentle Velcro loop through floor slots).
   - Seat `Adafruit #4410` in the rear cradle (`X = -128..-153 mm`) with the USB-C port facing straight out the rear end.
3. **Mount `1803BK` PWM Controller:**
   - Pull off the stock knob, drop `1803BK` into `pwm_shelf_car_b.stl`, snap onto Car B's pillars (`X = -72 mm`), and wire `BAT+ / GND` to `Power+ / Power-`.
4. **Route Flexible 26 AWG Silicone Leads (`B → C → A`):**
   - Pass the TT motor leads (and LED leads) neatly through Bellows B → across the hollow low floor of Center Section C → through Bellows A → into Car A's TT motor! Leave a tiny relaxed S-slack inside each bellows so curves never tug on the wires.
5. **Run Motorized Chassis Track Test (10 min!):**
   - Verify forward direction (swap Motor+/Motor- in `1803BK` if running backward!) and run a 10-minute lap test before installing the Pininfarina body shells!

---

## Step 5: Assemble Click-Together Pininfarina Multi-Color Body & LEDs (45 min)

1. **Dry-Fit Each Section First:**
   - **End Sections A & B:** Click `skirt_green_end` (bottom) + `body_silver_end` (middle).
   - **Pininfarina Cab Face & Green Prow:** Snap `nose_prow_green_car_a` into `cab_face_dark_gray_car_a` (and `car_b` into `car_b`), then slide each assembled Dark Charcoal Cab Face Mask straight into the open front end of its Silver/Green body shell!
   - **Center Section C:** Click `skirt_green_center` (bottom) + `body_silver_center` (top).
   - **Silver Roof Cowls & Dark Grilles:** Click `roof_grille_dark_gray_x2` into the trapezoidal front intake of `roof_silver_car_a` and `roof_silver_car_b`!
2. **Bond Permanent Seams Only:**
   - Use tiny dots of **CA glue gel** along the *internal* registration grooves to bond Skirt + Silver Body + Cab Mask + Nose Prow + Roof Grille.
   - **DO NOT GLUE ANY OF THE 3 SILVER ROOF COWLS!** All 3 roofs snap on and pop off cleanly by hand for battery/LED/wiring access!
3. **Install Diffusers, Backlit Destination Signs & 3mm LEDs:**
   - Tack `window_diffuser_end_x4` and `window_diffuser_center_x2` onto the internal window ledges.
   - Slide your cut paper signs (`E HEATH ST`, `B BOSTON COLL`, `NORTH POLE EXP`) behind the curved destination brow of `cab_face_dark_gray`.
   - Press **2× Warm White 3mm LEDs (`100 Ω` each)** into Car A's upper outer headlight pods, **2× Red 3mm LEDs (`220 Ω` each)** into Car B's upper outer taillight pods, and **4× Warm White 3mm LEDs (`150 Ω` each)** into the roof underside ceiling clips!
   - *(Optional Pro Touch: Paint a 1 mm stripe of yellow craft paint or stick a 1 mm strip of yellow tape across the windshield lower safety bar on `cab_face_dark_gray` — just like real #3840!)*
4. **Bolt Shells to Chassis & Snap On Roof Details:**
   - Lower the 3 assembled body shells onto `chassis_car_a`, `chassis_center_c`, and `chassis_car_b`, and secure from underneath with **M3 × 8 mm screws** (4 per section).
   - **Car A Roof:** Glue `pantograph_z_arm.stl` into the roof socket (knee pointing rearward!) and click `pantograph_shoe.stl` on top; snap roof onto Car A!
   - **Car B Roof:** Snap roof onto Car B so the `1803BK` shaft pokes cleanly through the HVAC shroud, then press `hvac_speed_knob.stl` onto the shaft!
   - **Holiday Wreath:** Glue `christmas_wreath_bow_red` to `christmas_wreath_green`, and stick onto Car A's front green prow with a tiny pea of removable Museum Putty!
5. **Apply Decals (`3840` / `3882`, `"T"` Roundels, & `pininfarina` Badges):** See [`docs/06_DECALS_AND_FINISH.md`](06_DECALS_AND_FINISH.md).

---

## Troubleshooting Quick-Reference

| Symptom | Most Likely Cause | Fix |
|---|---|---|
| **Drive wheels spin on curves** | O-ring missing or Car A nose light | Verify `12×1.5 mm` O-rings are seated; wipe rails with isopropyl alcohol; tape 2–3 US nickels (`15 g`) inside Car A's floor ahead of the powered bogie for extra traction! |
| **Derails at one track joint** | First-layer elephant's foot on rail end | Lightly sand the railhead joint flush with 220-grit paper. |
| **Articulation resists tight curves** | Stiff wire or over-tightened joint bolt | Loosen Joint A / Joint B `M3 × 12 mm` bolt by 1/4 turn; confirm soft 26 AWG silicone wire has gentle slack inside both bellows. |
| **USB-C charger LED stays off** | USB-C-to-C PD brick without 5V fallback | Use a standard USB-A-to-USB-C cable and verify `#4410` aligns with Car B's rear slot. |
