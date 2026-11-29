// =============================================================================
// MBTA Green Line Type 7 (1:64 Scale) — Click-Together Multi-Color Body Shells
// Designed for single-extruder Prusa MINI+ (zero multi-color printer needed!)
//
// Color Layer Stack (Railhead = Z=0):
//   1. SILVER / LIGHT GRAY : Lower Corrugated Skirt   (Z = 10.5 .. 22.5 mm)
//   2. MBTA GREEN (#00843D): Signature Green Band     (Z = 22.5 .. 30.5 mm)
//   3. WHITE               : Upper Window & Cab Band  (Z = 30.5 .. 48.5 mm)
//   4. DARK GRAY           : Crowned Roof, HVAC, Pantograph, Speed Knob (Z = 48.5+)
//   5. HOLIDAY ACCENTS     : Snap-On Front Christmas Wreath (Green) + Bow (Red)
// =============================================================================
include <params.scad>;

// --- Helper: Outer Car Section Profile Footprint (centered Y=0, X = 0..sec_len) ---
// Local coords for one car half:
//   X = 0 is the articulated (inner) end (maps to X = +sec_x_start in Car A, mirrored for Car B)
//   X = sec_len (150mm) is the operator cab (outer) nose!
module car_footprint_2d(w=car_w, l=sec_len, nose_chamfer=3.5) {
    hw = w / 2;
    polygon([
        [0, -hw],
        [l - nose_chamfer, -hw],
        [l, -hw + nose_chamfer],
        [l,  hw - nose_chamfer],
        [l - nose_chamfer,  hw],
        [0,  hw]
    ]);
}

// --- Helper: Hollow Car Shell Extrusion (open articulated end at X=0!) ---
module car_band_shell(h, wall=wall_t, open_artic_end=true) {
    difference() {
        linear_extrude(height=h)
            car_footprint_2d(car_w, sec_len, nose_chamfer=3.5);
        translate([open_artic_end ? -1.0 : wall, 0, -0.5])
            linear_extrude(height=h + 1.0)
                car_footprint_2d(car_w - 2*wall,
                                 sec_len - wall + (open_artic_end ? 1.0 : -wall),
                                 nose_chamfer=2.5);
    }
}

// --- Helper: Interlocking Registration Ridge / Groove along U-shaped Wall ---
module registration_lip(h=lip_h, clearance=0) {
    // Runs along center of the 2.0mm wall (inner edge at wall_t - 0.9, thickness 0.9mm)
    outer_w = car_w - 2*(wall_t/2 - 0.45) + 2*clearance;
    inner_w = car_w - 2*(wall_t/2 + 0.45) - 2*clearance;
    difference() {
        linear_extrude(height=h)
            car_footprint_2d(outer_w, sec_len - (wall_t/2 - 0.45) + clearance, nose_chamfer=3.2);
        translate([-1.0, 0, -0.5])
            linear_extrude(height=h + 1.0)
                car_footprint_2d(inner_w, sec_len - (wall_t/2 + 0.45) - clearance + 1.0, nose_chamfer=2.8);
    }
}

// =============================================================================
// LAYER 1: SILVER / LIGHT GRAY LOWER CORRUGATED SKIRT (Z = 10.5 .. 22.5 mm)
// =============================================================================
module skirt_silver(is_car_b=false) {
    h = z_silver_top - z_skirt_bot; // 12.0mm
    difference() {
        union() {
            // Main hollow skirt shell
            car_band_shell(h=h, wall=wall_t);

            // Iconic Kinki Sharyo Type 7 Horizontal Stainless Corrugation Ribs (sides)
            for (rz = [2.2, 4.4, 6.6, 8.8]) {
                for (sy = [-1, 1]) {
                    translate([3.0, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.45, rz])
                        cube([sec_len - 10.0, 0.55, 0.9]);
                }
            }

            // Anti-climber ribbed front bumper at nose (X = sec_len)
            translate([sec_len - 0.5, -16.5, 0.5])
                cube([2.4, 33.0, 4.2]);
            for (bz = [1.2, 2.5, 3.8]) {
                translate([sec_len + 1.6, -15.5, bz])
                    cube([0.7, 31.0, 0.65]);
            }

            // Twin Headlight / Taillight Bezel Bosses on nose face (Z_local = 7.5mm -> Z=18mm)
            for (ly = [-11.5, 11.5]) {
                translate([sec_len - 0.5, ly, 7.8])
                    rotate([0, 90, 0])
                        cylinder(d=5.8, h=1.4);
            }

            // Top interlocking registration ridge (mates into Green Band!)
            translate([0, 0, h - 0.05])
                registration_lip(h=lip_h, clearance=0);

            // Internal M3 chassis retention bosses (4 corners matching chassis_car_a / chassis_car_b)
            for (mx = [14.0, sec_len - 8.0])
                for (my = [-14.0, 14.0])
                    translate([mx, my, 0])
                        cylinder(d=6.2, h=4.5);
        }

        // Bogie Wheel-Arch Skirt Cutouts (generous curve swivel clearance!)
        // Local X of bogie pivot is (bogie_pivot_x - sec_x_start) = 102.0mm
        // Front bogie spans approx X = 76..138mm -> cutout X = 74..140mm, height 5.0mm from bottom
        translate([74.0, -car_w/2 - 2.0, -0.5])
            cube([66.0, car_w + 4.0, 5.2]);

        // Center Jacobs Bogie wheel clearance at articulated end (X = 0..22mm, height 4.5mm)
        translate([-1.0, -car_w/2 - 2.0, -0.5])
            cube([23.0, car_w + 4.0, 4.7]);

        // 3mm LED Headlight / Taillight through-bores
        for (ly = [-11.5, 11.5]) {
            translate([sec_len - 4.0, ly, 7.8])
                rotate([0, 90, 0])
                    cylinder(d=led_3mm_d, h=7.0);
        }

        // M3 Chassis retention screw holes (tap M3 directly into PLA or self-thread)
        for (mx = [14.0, sec_len - 8.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, -0.5])
                    cylinder(d=2.7, h=5.5);

        // Car B ONLY: Recessed USB-C charging port slot in rear end wall!
        if (is_car_b) {
            translate([sec_len - 4.0, -usbc_w/2, 5.0])
                cube([8.0, usbc_w, usbc_h]);
        }
    }
}

// =============================================================================
// LAYER 2: MBTA GREEN (#00843D) SIGNATURE STRIPE BAND (Z = 22.5 .. 30.5 mm)
// =============================================================================
module band_green() {
    h = z_green_top - z_silver_top; // 8.0mm
    difference() {
        union() {
            // Main crisp MBTA green band shell
            car_band_shell(h=h, wall=wall_t);

            // Subtle raised "T" roundel mounting medallion on each side (center X = 68mm)
            for (sy = [-1, 1]) {
                translate([68.0, sy * (car_w/2), h/2])
                    rotate([90, 0, 0])
                        cylinder(d=6.8, h=0.6, center=true);
            }

            // Subtle front car-number plaque frame on nose
            translate([sec_len - 0.2, -5.5, 1.8])
                cube([0.6, 11.0, 4.4]);

            // Top registration ridge (mates into White Window Shell!)
            translate([0, 0, h - 0.05])
                registration_lip(h=lip_h, clearance=0);
        }

        // Bottom registration groove (clicks snugly onto Silver Skirt!)
        translate([0, 0, -0.1])
            registration_lip(h=lip_h + 0.35, clearance=tol_snap/2);
    }
}

// =============================================================================
// LAYER 3: WHITE UPPER WINDOW & CAB SHELL (Z = 30.5 .. 48.5 mm)
// =============================================================================
module upper_white() {
    h = z_white_top - z_green_top; // 18.0mm
    win_z = 2.6;   // Window sill height above green band (Z = 33.1mm)
    win_h = 10.6;  // Window height (top at Z = 43.7mm)

    difference() {
        union() {
            // Main upper window shell
            car_band_shell(h=h, wall=wall_t);

            // Subtle raised door framing trim (2 bi-fold doors per side: X=12..29 and X=102..119)
            for (dx = [12.0, 102.0]) {
                for (sy = [-1, 1]) {
                    translate([dx, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.35, 0.2])
                        cube([17.0, 0.45, h - 2.0]);
                }
            }

            // Front upper Destination Sign Box shroud (classic Type 7 brow!)
            translate([sec_len - 0.3, -13.5, h - 6.8])
                cube([1.2, 27.0, 6.2]);

            // Internal destination-sign paper card retainer guides behind front brow
            for (sy = [-1, 1]) {
                translate([sec_len - wall_t - 1.8, sy > 0 ? 11.5 : -13.5, h - 7.5])
                    cube([1.6, 2.0, 7.0]);
            }

            // Internal side diffuser retainer ledges (holds thin translucent window diffuser strip!)
            for (sy = [-1, 1]) {
                translate([6.0, sy > 0 ? car_inner_w/2 - 1.2 : -car_inner_w/2, 1.5])
                    cube([sec_len - 18.0, 1.2, 1.2]);
            }
        }

        // Bottom registration groove (clicks onto MBTA Green Band!)
        translate([0, 0, -0.1])
            registration_lip(h=lip_h + 0.35, clearance=tol_snap/2);

        // --- SIDE WINDOWS (Both Left & Right Sides) ---
        // 1. Rear/Articulated Bi-Fold Door twin glazing (X = 14.5..19.5 and 21.5..26.5)
        for (wx = [14.5, 21.5]) {
            translate([wx, -car_w/2 - 2.0, win_z - 1.0])
                cube([5.0, car_w + 4.0, win_h + 1.0]);
        }
        // 2. Three Large Center Passenger Windows (X = 34, 57, 80 -> width 19.5mm, mullion 3.5mm)
        for (wx = [34.0, 57.0, 80.0]) {
            translate([wx, -car_w/2 - 2.0, win_z])
                cube([19.5, car_w + 4.0, win_h]);
        }
        // 3. Front Bi-Fold Door twin glazing (X = 104.5..109.5 and 111.5..116.5)
        for (wx = [104.5, 111.5]) {
            translate([wx, -car_w/2 - 2.0, win_z - 1.0])
                cube([5.0, car_w + 4.0, win_h + 1.0]);
        }
        // 4. Operator Cab Side Window (X = 124..141mm)
        translate([124.0, -car_w/2 - 2.0, win_z])
            cube([16.5, car_w + 4.0, win_h]);

        // --- FRONT CAB FACE CUTOUTS ---
        // Split Dual Windshield Panes (with 2.6mm center mullion!)
        for (sy = [-1, 1]) {
            translate([sec_len - 5.0, sy > 0 ? 1.3 : -15.8, 1.6])
                cube([8.0, 14.5, 9.2]);
        }
        // Upper Destination Sign Window ("E - HEATH ST" / "NORTH POLE")
        translate([sec_len - 5.0, -11.5, h - 5.6])
            cube([8.0, 23.0, 4.0]);

        // Slight roof snap-in lip recess along top inside edge
        translate([0, 0, h - 1.6])
            registration_lip(h=2.0, clearance=tol_snap/2);
    }
}

// --- Translucent White Window Diffuser Strip (Print 4x in White PLA at 0.6mm!) ---
module window_diffuser_strip() {
    cube([128.0, 11.8, 0.6]);
}

// =============================================================================
// LAYER 4: DARK GRAY CROWNED ROOF, HVAC PODS, PANTOGRAPH & SPEED KNOB
// =============================================================================
module roof_dark_gray(is_car_b=false) {
    crown_h = z_roof_top - z_white_top; // 5.0mm
    // Local X of PWM knob in Car B: Car B is mirrored so X_world = -sec_x_start - X_local
    // pwm_knob_x = -52.0 -> X_local = 52.0 - sec_x_start = 44.0mm!
    pwm_x_local = -pwm_knob_x - sec_x_start; // 44.0mm

    difference() {
        union() {
            // Gently beveled/crowned roof cap (2-tier chamfered silhouette like real Type 7!)
            linear_extrude(height=2.2)
                car_footprint_2d(car_w, sec_len, nose_chamfer=3.5);
            translate([0, 0, 2.2])
                linear_extrude(height=2.8, scale=[0.985, 0.86])
                    car_footprint_2d(car_w, sec_len, nose_chamfer=3.5);

            // Downward snap-fit retention tabs (click inside White Upper Shell!)
            for (tx = [22.0, 75.0, 128.0]) {
                for (sy = [-1, 1]) {
                    translate([tx - 6.0, sy > 0 ? car_inner_w/2 - 1.8 - tol_snap : -car_inner_w/2 + tol_snap, -2.2])
                        cube([12.0, 1.8, 2.5]);
                }
            }
            // Front cab roof end-tab
            translate([sec_len - wall_t - 1.8 - tol_snap, -9.0, -2.2])
                cube([1.8, 18.0, 2.5]);

            // Roof HVAC Shroud Pods (classic MBTA rooftop equipment!)
            if (!is_car_b) {
                // Car A: Rear HVAC Pod (X = 14..56mm) + Front Pantograph Base Pad (X = 88..120mm)
                translate([14.0, -12.5, crown_h - 0.5])
                    cube([42.0, 25.0, 4.2]);
                // HVAC louver ribs
                for (rx = [18:5:50]) {
                    translate([rx, -11.0, crown_h + 3.6])
                        cube([2.0, 22.0, 0.6]);
                }
                // Pantograph insulated base frame (X = 90..118mm)
                translate([90.0, -11.0, crown_h - 0.5])
                    cube([28.0, 22.0, 2.2]);
            } else {
                // Car B: Front HVAC Pod (X = 24..64mm, houses PWM Speed Knob at X=44!) + Rear Equipment Pod (X = 92..132mm)
                translate([24.0, -13.0, crown_h - 0.5])
                    cube([40.0, 26.0, 4.2]);
                translate([92.0, -12.0, crown_h - 0.5])
                    cube([38.0, 24.0, 3.6]);
                for (rx = [96:5:124]) {
                    translate([rx, -10.5, crown_h + 3.0])
                        cube([2.0, 21.0, 0.6]);
                }
            }

            // Underside 3mm LED Ceiling Mount Clips (2 per car for warm Christmas cabin glow!)
            for (lx = [45.0, 105.0]) {
                translate([lx - 3.0, -4.5, -4.2])
                    cube([6.0, 9.0, 4.5]);
            }
        }

        // Hollow underside ceiling pocket (gives +2.0mm extra headroom for TT motor in Car A & PWM in Car B!)
        translate([4.0, -14.5, -0.1])
            cube([sec_len - 14.0, 29.0, 2.6]);

        // 3mm LED bores in ceiling clips (axis along X so LEDs shine warmly down cabin!)
        for (lx = [45.0, 105.0]) {
            translate([lx - 4.0, 0, -2.2])
                rotate([0, 90, 0])
                    cylinder(d=led_3mm_d, h=8.0);
        }

        if (!is_car_b) {
            // Pantograph snap-in mounting sockets (2 slots at X=96 & X=112, Y=±7mm)
            for (px = [96.0, 112.0])
                for (py = [-7.0, 7.0])
                    translate([px - 1.5, py - 1.5, crown_h - 0.5])
                        cube([3.0 + tol_snap, 3.0 + tol_snap, 3.0]);
        } else {
            // PWM Controller Potentiometer Shaft Hole (centered at X = 44.0mm, Y = 0)
            translate([pwm_x_local, 0, -2.0])
                cylinder(d=pwm_shaft_d, h=14.0);
            // Recessed circular well for the disguised HVAC Fan Speed Knob
            translate([pwm_x_local, 0, crown_h + 2.2])
                cylinder(d=18.5, h=3.0);
        }
    }
}

// --- Disguised Rooftop HVAC Fan Speed Knob (fits 6mm 1803BK potentiometer shaft!) ---
module hvac_speed_knob() {
    difference() {
        union() {
            // Circular fan housing cap (17mm dia, knurled rim for easy finger grip!)
            cylinder(d=17.0, h=6.0);
            for (a = [0:30:330]) {
                rotate([0, 0, a])
                    translate([8.3, 0, 0.5])
                        cylinder(d=1.4, h=5.0, $fn=12);
            }
            // Fan blade detail on top
            for (a = [0:60:300]) {
                rotate([0, 0, a])
                    translate([0, -0.8, 5.8])
                        cube([7.0, 1.6, 0.8]);
            }
            translate([0, 0, 5.8]) cylinder(d=4.5, h=1.0);
        }
        // Standard 6.0mm knurled potentiometer shaft bore (with 0.15mm tight grip)
        translate([0, 0, -0.1])
            cylinder(d=6.0 + tol_press, h=4.8);
    }
}

// --- MBTA Type 7 Raised Diamond Pantograph (Prints FLAT on bed in 2 pieces!) ---
// Piece 1: Diamond Arm Frame (print 2x, snap into Car A roof sockets at Y = ±7mm!)
module pantograph_side_arm() {
    // Sits flat on XY plane for crisp 0-support printing!
    // X = 0..16mm base span, Y = 0..14mm height
    t = 1.8; // Thickness
    union() {
        // Two mounting pegs (fit roof sockets at X=96 & X=112 -> 16mm apart!)
        translate([-1.4, -2.4, 0]) cube([2.8, 2.8, t]);
        translate([16.0 - 1.4, -2.4, 0]) cube([2.8, 2.8, t]);
        // Base bar
        translate([-2.0, 0, 0]) cube([20.0, 2.0, t]);
        // Lower V-arms
        hull() {
            translate([1.5, 1.0, 0]) cylinder(d=2.2, h=t);
            translate([-3.5, 7.5, 0]) cylinder(d=2.2, h=t);
        }
        hull() {
            translate([14.5, 1.0, 0]) cylinder(d=2.2, h=t);
            translate([19.5, 7.5, 0]) cylinder(d=2.2, h=t);
        }
        // Upper V-arms meeting at collector shoe
        hull() {
            translate([-3.5, 7.5, 0]) cylinder(d=2.2, h=t);
            translate([8.0, 14.0, 0]) cylinder(d=2.4, h=t);
        }
        hull() {
            translate([19.5, 7.5, 0]) cylinder(d=2.2, h=t);
            translate([8.0, 14.0, 0]) cylinder(d=2.4, h=t);
        }
        // Top connector peg for collector shoe
        translate([6.6, 13.5, 0]) cube([2.8, 2.4, t]);
    }
}

// Piece 2: Top Carbon Collector Shoe (spans across both diamond arms!)
module pantograph_shoe() {
    difference() {
        union() {
            // Twin overhead contact strips with upturned horns
            for (sx = [-3.0, 3.0]) {
                translate([sx - 1.0, -13.0, 0]) cube([2.0, 26.0, 1.6]);
                // Upturned end horns
                for (sy = [-1, 1]) {
                    translate([sx - 1.0, sy > 0 ? 12.5 : -15.5, 0])
                        rotate([sy * 25, 0, 0])
                            cube([2.0, 3.2, 1.4]);
                }
            }
            // Cross brace bar
            translate([-3.5, -9.5, 0]) cube([7.0, 19.0, 1.6]);
        }
        // Two snap slots for pantograph_side_arm top pegs (at Y = ±7mm)
        for (py = [-7.0, 7.0]) {
            translate([-1.5, py - 1.1, -0.1])
                cube([3.0 + tol_snap, 2.2 + tol_snap, 2.0]);
        }
    }
}

// =============================================================================
// HOLIDAY ACCESSORIES: SNAP-ON FRONT CHRISTMAS WREATH (Green + Red Bow!)
// =============================================================================
module christmas_wreath_green() {
    // Ø15.5mm festive wreath with sculpted pine foliage + clean flat rear mounting surface
    difference() {
        union() {
            // Core torus ring
            rotate_extrude()
                translate([5.6, 0])
                    circle(r=2.1, $fn=20);
            // Sculpted pine-needle tufts around circumference
            for (a = [0:30:330]) {
                rotate([0, 0, a])
                    translate([5.6, 0, 1.0])
                        rotate([0, 20, 15])
                            scale([1.2, 0.85, 0.75])
                                sphere(r=1.8, $fn=14);
            }
        }
        // Slice back flat at Z = -1.6mm for clean bed adhesion + flush nose mounting!
        translate([-12, -12, -5.0])
            cube([24, 24, 3.4]);
    }
}

module christmas_wreath_bow_red() {
    // Separate festive red bow (glues or snaps onto bottom of wreath)
    union() {
        // Center knot
        translate([0, 0, 0.8]) cube([2.2, 2.2, 1.6], center=true);
        // Left & right bow loops
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 0.8, 0, 0.8]) cylinder(d=1.8, h=1.4, center=true);
                translate([sx * 3.4, 0.8, 0.8]) cylinder(d=2.4, h=1.4, center=true);
                translate([sx * 3.4, -0.8, 0.8]) cylinder(d=2.4, h=1.4, center=true);
            }
            // Ribbon tails
            hull() {
                translate([sx * 0.6, -0.6, 0.6]) cylinder(d=1.4, h=1.2, center=true);
                translate([sx * 2.2, -4.2, 0.6]) cylinder(d=1.6, h=1.2, center=true);
            }
        }
    }
}

// =============================================================================
// OPTIONAL: MONOLITH SINGLE-COLOR PAINTABLE SHELL (With Scribed Paint Lines!)
// =============================================================================
module body_monolith(is_car_b=false) {
    h_silver = z_silver_top - z_skirt_bot;
    h_green  = z_green_top - z_silver_top;
    difference() {
        union() {
            skirt_silver(is_car_b=is_car_b);
            translate([0, 0, h_silver]) band_green();
            translate([0, 0, h_silver + h_green]) upper_white();
        }
        // Crisp 0.45mm recessed scribe grooves at paint boundaries for easy masking/painting!
        for (gz = [h_silver, h_silver + h_green]) {
            difference() {
                translate([-1, -car_w/2 - 1, gz - 0.3])
                    cube([sec_len + 3, car_w + 2, 0.6]);
                translate([-2, -(car_w/2 - 0.45), gz - 0.5])
                    cube([sec_len + 2.55, car_w - 0.9, 1.0]);
            }
        }
    }
}

// --- CLI Export Selector ---
part = "none";
if (part == "skirt_silver_car_a")        skirt_silver(is_car_b=false);
if (part == "skirt_silver_car_b")        skirt_silver(is_car_b=true);
if (part == "band_green")                band_green(); // Identical for Car A & Car B (print 2x!)
if (part == "upper_white")               upper_white(); // Identical for Car A & Car B (print 2x!)
if (part == "window_diffuser_strip")     window_diffuser_strip();
if (part == "roof_dark_gray_car_a")      roof_dark_gray(is_car_b=false);
if (part == "roof_dark_gray_car_b")      roof_dark_gray(is_car_b=true);
if (part == "hvac_speed_knob")           hvac_speed_knob();
if (part == "pantograph_side_arm")       pantograph_side_arm();
if (part == "pantograph_shoe")           pantograph_shoe();
if (part == "christmas_wreath_green")    christmas_wreath_green();
if (part == "christmas_wreath_bow_red")  christmas_wreath_bow_red();
if (part == "body_monolith_car_a")       body_monolith(is_car_b=false);
if (part == "body_monolith_car_b")       body_monolith(is_car_b=true);
