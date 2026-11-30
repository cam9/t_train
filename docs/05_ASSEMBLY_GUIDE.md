# 05 — Illustrated "LEGO-Style" Build Manual (MBTA Type 7 `#3656`)

Estimated build time once prints & parts are on your desk: **~2.5 hours** *(+25 min if installing the optional Real Solenoid Brass Bell!)*.

![Visual 8-Step LEGO-Style Build Manual](../renders/10_lego_assembly_manual.png)

---

## Before You Start: 60-Second Desk Check
Lay out your printed parts in **7 "LEGO Bags" (piles)** matching the steps below. Keep a **2.5 mm Allen key**, **CA super glue gel**, **220-grit sandpaper**, **soldering iron**, and **3–4 US nickels** (`15–20 g` ballast!) within reach.

---

## STEP 1 (Bag 1): Snap Together Your 6–7 ft Track Loop *(15 min)*

> **Parts Needed:** `12× track_curve_R250_30deg.stl` • `2× track_straight_140mm.stl` *(6.1 ft oval; add +2 straights for 7.0 ft)* • `220-grit sandpaper` • *(Optional)* Painter's tape & `2× Ø6×2 mm` magnets

1. Snap all dovetails together on a flat floor or table.
2. **Smooth-Ride Check:** Slide a bare fingertip across every single railhead joint. If you feel any tiny first-layer elephant's-foot ridge, kiss it flat with a hobby knife or 220-grit sandpaper so wheels glide silently.
3. **Plush Tree-Skirt / Carpet Tip:** On soft rugs, put a small strip of **low-tack painter's tape** underneath every 3rd joint so the loop stays completely flat and never separates.
4. *(Optional Bell Trigger)* Tape **`2× Ø6×2 mm` neodymium magnets `40 mm` apart** under the center ties of one straight track piece — when Car B rolls over them, it will ring ***"DING-DING!"***

---

## STEP 2 (Bag 2): Build All 3 Bogies (Trucks) *(30 min)*

> **Parts Needed:** `2× bogie_trailing_x2.stl` • `bogie_powered_L.stl` + `bogie_powered_R.stl` • `10× 683ZZ` bearings • `5× Ø3×32 mm` steel rods • `10× idler_wheel_x10.stl` • `2× drive_wheel_x2.stl` • `2× 12×1.5 mm` O-rings • `Adafruit #3777` TT Motor • `3× M3×25 mm` bolts + `3× M3` nylocs • `3× M3` hex nuts

### 2A. Center Jacobs Bogie & Rear Trailing Bogie (Repeat 2×)
1. Press **4× `683ZZ` bearings** (`3×7×3 mm`) firmly into the bearing pockets of each `bogie_trailing_x2`.
2. Slide **`2× Ø3×32 mm` steel axles** through the bearings.
3. Press **`1× idler_wheel_x10`** onto each axle end with the **flange facing INWARD** toward the bogie spine. Set inner flange-to-flange back-to-back spacing to **`19.8 – 20.0 mm`** (drop onto straight track — you should see ~`0.5 mm` relaxed side play).
4. Drop **`1× M3` hex nut** into the bottom hex pocket of each trailing bogie.

### 2B. Front Powered Bogie (Direct-Drive TT Motor!)
1. Stretch **`1× 12×1.5 mm` rubber O-ring** into the center tread groove of both `drive_wheel_x2` wheels.
2. Drop **`1× M3` hex nut** into the Pivot Tower nut trap inside `bogie_powered_L`.
3. Seat the **Adafruit `#3777` TT Motor** (yellow gearbox, wires pointing rearward) into the 26° cradle of `bogie_powered_L`. Drop `2× 683ZZ` bearings + `1× Ø3×32 mm` steel axle into the rear trailing seat.
4. Sandwich `bogie_powered_R` on top and fasten with **`3× M3×25 mm` bolts + nyloc nuts** (2 through the TT motor's factory holes + 1 through the lower rear spine).
5. Press **`2× drive_wheel_x2`** (flange facing **INWARD!**) onto the TT motor's double-flat shaft (`19.8 – 20.0 mm` flange back-to-back), and **`2× idler_wheel_x10`** onto the trailing axle.
6. **Bench Test #1:** Briefly touch the TT motor leads to a `3.7 V` battery — confirm silky forward drive on straight track!

---

## STEP 3 (Bag 3): Mate the 2-Section Articulated Chassis *(15 min)*

> **Parts Needed:** `chassis_car_a.stl` • `chassis_car_b.stl` • `articulation_bellows.stl` • `2× M3×12 mm` bolts + washers • `1× M3×16 mm` bolt + washer • `3–4× US Nickels` (`15–20 g` traction ballast!)

1. **Car A Front Powered Bogie (`X = +110 mm`):** Slide the powered bogie up through Car A's floor cutout so its Pivot Tower touches the underside of the Overhead Pivot Arch. Drop **`1× M3×12 mm` bolt + flat washer** down into the nut trap — snug, then **back off 1/4 turn** so it swivels freely ±15°!
2. **Car B Rear Trailing Bogie (`X = -110 mm`):** Bolt under Car B with **`1× M3×12 mm` bolt + washer** — **back off 1/4 turn**!
3. **Center Jacobs Articulation Kingpin (`X = 0`):** Stack bottom-to-top:
   1. Center Jacobs Bogie *(bottom)*
   2. `chassis_car_b` Lower Tongue
   3. `chassis_car_a` Upper Tongue
   4. `articulation_bellows.stl` anchor bar *(top)*
   - Secure with **`1× M3×16 mm` bolt + washer** — snug lightly, then **back off 1/4 turn** for effortless ±22° cornering!
4. **Pro Traction Ballast:** Tape **3–4 US nickels** flat onto Car A's front floor deck ahead of the motor cutout.
5. **Hand Push-Test:** Roll the bare articulated chassis all the way around your track oval by hand — it should glide silently through every curve with zero binding!

---

## STEP 4 (Bag 4): Wire Power, Disguised Roof Throttle & 8× LEDs *(45 min)*

> **Parts Needed:** `Adafruit #258` 1200 mAh LiPo • `Adafruit #4410` USB-C Charger • `1803BK` PWM Controller • `pwm_shelf_car_b.stl` • `6× Warm White 3 mm LEDs` (`2× 100 Ω`, `4× 150 Ω`) • `2× Red 3 mm LEDs` (`2× 220 Ω`) • `26 AWG` silicone wire • Velcro strap

Follow [`docs/03_POWER_AND_ELECTRONICS.md`](03_POWER_AND_ELECTRONICS.md) and [`renders/07_wiring_schematic.png`](../renders/07_wiring_schematic.png):

1. **Prep `#4410` USB-C Charger:** Bridge the **`500mA`** solder jumper on the PCB; solder `~60 mm` Red (`BAT+`) and Black (`GND`) 26 AWG silicone leads to the breakout pads. Seat `#4410` in Car B's rear cradle with the USB-C port facing straight out the rear end.
2. **Mount LiPo & `1803BK` PWM Controller:**
   - Lay `#258` LiPo flat in Car B's battery bay (gentle Velcro loop through floor slots) and plug JST into `#4410`.
   - Pull the plastic stock knob off `1803BK`, seat the PCB in `pwm_shelf_car_b.stl`, snap onto Car B's pillars (`X = -52 mm`), and screw `BAT+ / GND` into `Power+ / Power-`.
3. **Route Flexible Silicone Wires Through Center Bellows:**
   - Pass TT motor leads (plus Car A's headlight & cabin LED leads) cleanly through the hollow interior tunnel of `articulation_bellows.stl` with a relaxed S-curve of slack so curves never tug on wires!
4. **Wire Constant-Brightness LEDs:** Connect all 8 LEDs (each with its series resistor) to the **switched `3.7 V` rail after the `1803BK` click-OFF switch (before PWM)** so headlights and warm cabin windows stay steady even at slow crawl speeds!
5. **Bench Test #2 (10-Minute Motorized Lap Test!):** Click `1803BK` ON and run the bare motorized chassis for 10 minutes! *(If it runs backward, swap `Motor+` and `Motor-` on `1803BK`!)*

---

## STEP 5 (Bag 5 — Optional Tier C): Drop-In Real Solenoid Brass *"DING-DING!"* Bell *(25 min)*

> **Parts Needed:** `bell_solenoid_mount_car_b_optional.stl` • `Adafruit #2776` Mini 5V Solenoid • `Adafruit #4654` MiniBoost 5V • `Adafruit #5648` MOSFET Driver • `Ø23–33 mm` spun brass bike-bell dome + `M3` bolt • `14 mm` glass reed switch

*(Skip this entire step for Tier A/B — you can bolt it in anytime later without reprinting the train!)*

1. Unscrew the solid brass dome off your mini bicycle bell (`Mirrycle Incredibell Brass` or `23–25 mm` mini brass bell) and bolt it by its center hole onto the elevated M3 standoff on `bell_solenoid_mount_car_b_optional.stl` so the outer rim floats completely free.
2. Seat `Adafruit #2776` solenoid into its cradle (zip-tie through the floor slots) so the spring-return plunger tip sits **`~1.5 mm` away from the brass dome rim** — tap 5V briefly to verify a crisp, ringing ***"TING!"*** (adjust gap if muted!).
3. Wire cleanly (zero breadboard needed!):
   - Switched `3.7 V / GND` → `Adafruit #4654` MiniBoost `IN / GND`
   - `#4654` `5V OUT / GND` → `Adafruit #5648` MOSFET Driver `V+ / GND`
   - `#2776` solenoid leads → `#5648` screw terminals (`+` and `-`, polarity doesn't matter; `#5648` has a built-in `1N4007` flyback diode!)
   - `14 mm` glass reed switch (glued flat underneath Car B's floor center) wired between `#4654` `5V OUT` and `#5648` `SIG/IN`!
4. Drop the assembled bell cradle into Car B's open rear bay (`X = -86 .. -125 mm`), roll over your twin track magnets, and smile at that real Boston ***"DING-DING!"***

---

## STEP 6 (Bag 6): Click Together the Multi-Color `#3656` Body & Windows *(35 min)*

> **Parts Needed:** `body_green_car_a/b.stl` • `2× body_white_upper_x2.stl` • `roof_silver_car_a/b.stl` • Dark Charcoal trim (`2× sign_bezel`, `2× bumper`, `2× roof_panel`, optional `4× mirror_dark_gray`) • **Laser-cut `1.5 mm` smoked acrylic windows + Cab Bulkheads** *(OR `4× window_diffuser_strip_x4.stl`)* • CA Gel glue • `8× M3×8 mm` screws

1. **Click & Bond Lower + Upper Shells:**
   - Dry-fit `body_green_car_a` + `body_white_upper_x2` (and `body_green_car_b` + second `body_white_upper_x2` — Car B rotates 180° automatically so BOTH sides match `#3656`'s exact asymmetric doors!).
   - Run tiny dots of **CA super glue gel** along the *internal* registration lip to bond Green + White permanently.
2. **Snap In Dark Charcoal Trim:**
   - Press `sign_bezel_dark_gray_x2` into each silver roof brow (`×2`), `bumper_dark_gray_x2` into each green nose slot (`×2`), `roof_panel_dark_gray_x2` into each slanted roof slot (`×2`), and *(optional)* `mirror_dark_gray_x4` (`×4`) into the cab side sockets!
3. **Install Windows & Hide Internals (Laser Acrylic OR Printed Diffusers!):**
   - **Laser-Cutter Path (Recommended!):** Drop the `4×` smoked `1.5 mm` acrylic side glazing strips onto the interior ledges of `body_white_upper`, tack the `2×` front windshield panes behind the split windshields, and slide the opaque **Cab Bulkhead Shield** behind Car A's front windshield — **completely hides the yellow TT motor & blue PCB while glowing warmly with the cabin LEDs!**
   - **3D-Printed Path:** Tack the `4×` white `0.6 mm` `window_diffuser_strip_x4` strips onto the interior window ledges (and fold a tiny scrap of black cardstock behind Car A's windshield).
4. **Install LEDs & Bolt Bodies to Chassis:**
   - Press `2×` Warm White 3 mm LEDs into Car A's lower headlight pods, `2×` Red 3 mm LEDs into Car B's rear light pods, and `4×` Warm White 3 mm LEDs into the roof ceiling clips.
   - Lower Car A & Car B bodies onto their chassis decks and secure from underneath with **`8× M3×8 mm` screws** (4 per car).
   - **CRITICAL: DO NOT GLUE EITHER SILVER ROOF!** Both arched silver roofs snap on and pop off cleanly by hand for battery/wiring access!

---

## STEP 7 (Bag 7): Rooftop Hardware, `#3656` Decals & Christmas Wreath *(25 min)*

> **Parts Needed:** `pantograph_z_arm.stl` + `pantograph_shoe.stl` • `hvac_speed_knob.stl` • `christmas_wreath_green.stl` + `christmas_wreath_bow_red.stl` • Printed 300-DPI Decal Sheet • Museum Putty

1. **Car A Roof:** Glue `pantograph_z_arm` into the roof socket (**knee pointing rearward toward the center bellows!**) and click `pantograph_shoe` on top. Slide your cut 20 lb white-paper **`D RIVERSIDE`** (or **`NORTH POLE EXP`**) sign into the internal guides behind the sign pod, then snap Car A's roof on!
2. **Car B Roof:** Slide your rear destination sign in, snap Car B's roof on so the `1803BK` potentiometer shaft rises through the circular HVAC well, and press **`hvac_speed_knob.stl`** straight onto the shaft!
3. **Apply `#3656` Decals & Wreath:** See [`docs/06_DECALS_AND_FINISH.md`](06_DECALS_AND_FINISH.md) (`"T"` roundels, `3656` nose + bellows-side numbers, blue accessibility badge, optional chrome headlight rings & red front boarding door stripe). Glue the red bow onto the green wreath and mount on Car A's nose with a tiny pea of removable **Museum Putty**!

---

## STEP 8: Charge, Wipe Rails & Christmas Eve First Lap! *(10 min)*

1. Plug any USB-C cable into Car B's rear bumper slot (**Red LED = charging**, **Green LED = 100% charged**, ~2.5 hrs).
2. Give the dark track railheads a quick wipe with isopropyl alcohol for crisp O-ring traction.
3. Turn Car B's disguised **rooftop circular HVAC fan knob** clockwise until it clicks ON, dial in a cozy streetcar cruise speed, and enjoy **~4.5–5 hours** of glowing Boston Green Line holiday magic!

---

## Quick Troubleshooting Guide

| Symptom | Most Likely Cause | 30-Second Fix |
|---|---|---|
| **Drive wheels spin on curves** | O-ring missing, dusty rails, or nose light | Verify `12×1.5 mm` O-rings; wipe railheads with alcohol; add 1 more US nickel inside Car A front floor! |
| **Derails at one track joint** | Tiny elephant's-foot lip or uneven rug | Kiss the rail joint flat with 220-grit paper; add painter's tape under joints on plush tree skirts. |
| **Articulation resists tight curves** | Stiff wire or tight Jacobs bolt | Loosen center `M3×16 mm` kingpin 1/4 turn; confirm soft 26 AWG silicone wire has gentle S-slack in bellows. |
| **Solenoid bell goes "thud" instead of "DING!"** | Plunger resting against bell rim or dome clamped tight | Adjust solenoid `~1.5 mm` back from bell rim so plunger taps & bounces cleanly; check dome only touches center standoff! |
