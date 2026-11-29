# 05 — Step-by-Step Assembly & Testing Guide (MBTA Type 7 `#3656`)

Estimated build time once parts & prints are in hand: **~2 to 2.5 hours**.

![Mechanical Cutaway View](../renders/05_train_mechanical_cutaway.png)

---

## Step 1: Track Loop Dry-Run (15 min)
1. Snap together your **12× `R250` curves + 2× `140 mm` straights** (or your chosen layout from `06_track_layout_blueprints.png`) on a flat floor or table.
2. Run a fingertip along every rail joint — if any tiny first-layer elephant's-foot ridge exists on a rail end, kiss it with a craft knife or 220-grit sandpaper so wheels glide silently across joints.

---

## Step 2: Assemble the 3 Bogies (30 min)

### 2A. Center Jacobs Bogie & Rear Trailing Bogie (`bogie_trailing_x2.stl` × 2)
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

## Step 3: Mate the 2-Section Articulated Chassis (`A – B` over Jacobs Center Bogie) (15 min)

1. **Mount Front Powered Bogie to `chassis_car_a.stl` (`X = +110 mm`):**
   - Insert the powered bogie from underneath through Car A's floor opening so its Pivot Tower meets the underside of the Overhead Pivot Arch.
   - Drop **1× `M3 × 12 mm` bolt + flat washer** down through the Pivot Arch into the Pivot Tower nut trap. Snug, then back off **1/4 turn** for effortless ±15° swivel!
2. **Mount Rear Trailing Bogie to `chassis_car_b.stl` (`X = -110 mm`):**
   - Secure with **1× `M3 × 12 mm` bolt + washer**, backed off **1/4 turn** for free swivel.
3. **Join the Single Jacobs Articulation Kingpin (`X = 0`):**
   - Stack bottom-to-top over the Center Jacobs Bogie (`bogie_trailing_x2`):
     1. Center Jacobs Bogie (bottom, with M3 nut in bottom hex pocket)
     2. `chassis_car_b` Lower Articulation Tongue
     3. `chassis_car_a` Upper Articulation Tongue
     4. `articulation_bellows.stl` anchor bar (top)
   - Drop **1× `M3 × 16 mm` (or `M3 × 20 mm`) bolt + flat washer** down through all four layers into the Center Jacobs Bogie nut! Snug lightly, then back off **1/4 turn** so both cars and the center truck swivel effortlessly (`±22°`)!
4. **Push-Test on Full Track Oval:** Roll the bare 2-section articulated chassis around the entire loop by hand — verify silky smooth cornering with zero binding!

---

## Step 4: Wire & Bench-Test Electronics (40 min)

Follow [`docs/03_POWER_AND_ELECTRONICS.md`](03_POWER_AND_ELECTRONICS.md) and `renders/07_wiring_schematic.png`:

1. **Prep `Adafruit #4410` USB-C Charger:** Solder the `500mA` jumper pad on the back of the board; solder `~60 mm` Red (`BAT+`) and Black (`GND`) 26 AWG silicone leads to the breakout pads.
2. **Mount LiPo & Charger in Car B:**
   - Lay `Adafruit #258` 1200 mAh LiPo flat in Car B's battery bay (`X = -20..-84 mm`, gentle Velcro loop through floor slots).
   - Seat `Adafruit #4410` in the rear cradle (`X = -126..-151 mm`) with the USB-C port facing straight out the rear bumper slot.
3. **Mount `1803BK` PWM Controller:**
   - Pull off the stock knob, drop `1803BK` into `pwm_shelf_car_b.stl`, snap onto Car B's pillars (`X = -52 mm`), and wire `BAT+ / GND` to `Power+ / Power-`.
4. **Route Flexible 26 AWG Silicone Leads (`B → A`):**
   - Pass the TT motor leads (and LED leads) cleanly through the hollow center `articulation_bellows.stl` into Car A's TT motor! Leave a tiny relaxed S-curve of slack inside the bellows so curves never tug on the wires.
5. **Run Motorized Chassis Track Test (10 min!):**
   - Verify forward direction (swap Motor+/Motor- in `1803BK` if running backward!) and run a 10-minute lap test before installing the `#3656` body shells!

---

## Step 5: Assemble Click-Together `#3656` Multi-Color Body & LEDs (45 min)

1. **Dry-Fit Each Section First:**
   - **Car A (`+X` Front):** Click `body_green_car_a.stl` (bottom) + `body_white_upper_x2.stl` (middle, 7° raked windshield nose matching the green nose!) + `roof_silver_car_a.stl` (top).
   - **Car B (`-X` Rear):** Click `body_green_car_b.stl` (bottom) + second `body_white_upper_x2.stl` (middle — automatically rotated 180° in world space so BOTH sides reproduce `#3656`'s photo-exact asymmetric doors and windows!) + `roof_silver_car_b.stl` (top).
   - **Snap-In Dark Charcoal Trim:**
     - Press `sign_bezel_dark_gray_x2.stl` into the curved forehead socket on each silver roof (`×2`).
     - Press `bumper_dark_gray_x2.stl` (full-width curved anti-climber + Tomlinson coupler + under-nose pilot mask) into the lower front recess of each green nose (`×2`).
     - Press `roof_panel_dark_gray_x2.stl` into the slanted rooftop slot on Car A and Car B (`×2`, angled outward toward each nose!).
     - *(Optional scale detail)* Snap `mirror_dark_gray_x4.stl` (`×4`) into the small side sockets flanking the front windshields (or skip for extra kid-proof handling!).
2. **Bond Permanent Seams Only:**
   - Use tiny dots of **CA glue gel** along the *internal* registration grooves to permanently join `body_green` + `body_white_upper`, plus the snap-in bumpers, destination sign bezels, and slanted roof louver panels.
   - **DO NOT GLUE EITHER SILVER ROOF (`roof_silver_car_a` / `roof_silver_car_b`)!** Both arched silver roofs snap on and pop off cleanly by hand for battery/LED/wiring access!
3. **Install Diffusers, Backlit Destination Signs & 3mm LEDs:**
   - Tack **4× `window_diffuser_strip_x4.stl`** onto the internal white window ledges (2 per car) for a cozy, warm Christmas interior glow that hides the TT motor and wiring!
   - Slide your cut paper signs (`D RIVERSIDE`, `E HEATH ST`, `NORTH POLE EXP`) into the internal retainer guides behind each dark destination sign pod.
   - Press **2× Warm White 3mm LEDs (`100 Ω` each)** into Car A's lower round headlight bores, **2× Red 3mm LEDs (`220 Ω` each)** into Car B's upper round taillight bores (or wire Car A's upper pods red/marker and lower pods warm-white!), and **4× Warm White 3mm LEDs (`150 Ω` each)** into the roof underside ceiling clips!
4. **Bolt Shells to Chassis & Snap On Roof Details:**
   - Lower the assembled Car A and Car B shells onto `chassis_car_a` and `chassis_car_b`, and secure from underneath with **M3 × 8 mm screws** (4 per car).
   - **Car A Roof:** Glue `pantograph_z_arm.stl` into the roof socket (knee pointing rearward toward bellows!) and click `pantograph_shoe.stl` on top; snap roof onto Car A!
   - **Car B Roof:** Snap roof onto Car B so the `1803BK` shaft pokes cleanly through the circular HVAC well, then press `hvac_speed_knob.stl` onto the shaft!
   - **Holiday Wreath:** Glue `christmas_wreath_bow_red` to `christmas_wreath_green`, and stick onto Car A's green nose right between the twin stacked headlight pods with a tiny pea of removable Museum Putty!
5. **Apply `#3656` Decals (`3656`, `"T"` Roundels, Blue Accessibility Icons):** See [`docs/06_DECALS_AND_FINISH.md`](06_DECALS_AND_FINISH.md).

---

## Troubleshooting Quick-Reference

| Symptom | Most Likely Cause | Fix |
|---|---|---|
| **Drive wheels spin on curves** | O-ring missing or Car A nose light | Verify `12×1.5 mm` O-rings are seated; wipe rails with isopropyl alcohol; tape 2–3 US nickels (`15 g`) inside Car A's floor ahead of the powered bogie for extra traction! |
| **Derails at one track joint** | First-layer elephant's foot on rail end | Lightly sand the railhead joint flush with 220-grit paper. |
| **Articulation resists tight curves** | Stiff wire or over-tightened Jacobs kingpin | Loosen Center Jacobs `M3 × 16 mm` bolt by 1/4 turn; confirm soft 26 AWG silicone wire has gentle slack inside `articulation_bellows.stl`. |
| **USB-C charger LED stays off** | USB-C-to-C PD brick without 5V fallback | Use a standard USB-A-to-USB-C cable and verify `#4410` aligns with Car B's rear slot. |
