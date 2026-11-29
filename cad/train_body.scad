// =============================================================================
// MBTA Green Line AnsaldoBreda Type 8 (Pininfarina) — 1:64 Sculptural Body CAD
// Single-Extruder Click-Together Multi-Color System for Prusa MINI+ (v2.0)
//
// Authentic Pininfarina Type 8 Livery & Multi-Color Print Breakdown:
//   1. MBTA GREEN (#00843D)   : Lower Skirts (End x2 + Center) + Sculpted Trapezoid Nose Prows (x2) + Wreath
//   2. METALLIC SILVER / GRAY : Sculpted Tumblehome Side Bodies (End x2 + Center) + Wedge Roof HVAC Cowls
//   3. DARK CHARCOAL / BLACK  : Pininfarina Cab Face Masks (6-pod lights, wiper, coupler) + Roof Grilles
//                               + Single-Arm Z-Pantograph + 2x Bellows + HVAC Speed Knob + Bogies/Chassis
//   4. WHITE (Translucent)    : 0.6mm Window Diffusers + Optional Windshield Safety Bar
//   5. RED (Optional <1g)     : Holiday Wreath Bow
// =============================================================================
include <params.scad>;

// =============================================================================
// SHARED PININFARINA SCULPTURAL PROFILE HELPERS
// =============================================================================

// Y-Z cross-section of the lower green skirt (Z = z_skirt_bot .. z_green_top)
// Note: slight inward aerodynamic lower chin bevel at bottom!
module profile_skirt_yz(inset=0) {
    hw = car_w / 2 - inset;
    polygon([
        [-(hw - 1.1), z_skirt_bot],
        [ (hw - 1.1), z_skirt_bot],
        [ hw,         z_skirt_bot + 1.8],
        [ hw,         z_green_top],
        [-hw,         z_green_top],
        [-hw,         z_skirt_bot + 1.8]
    ]);
}

// Y-Z cross-section of the sculpted silver tumblehome upper body (Z = z_green_top .. z_silver_top)
// Vertical up to beltline Z=27.5, then graceful Pininfarina tumblehome taper inward to roofline!
module profile_silver_yz(inset=0) {
    hw_b = car_w / 2 - inset;
    hw_t = car_w_top / 2 - inset;
    polygon([
        [-hw_b, z_green_top],
        [ hw_b, z_green_top],
        [ hw_b, 27.5],
        [ hw_t, z_silver_top],
        [-hw_t, z_silver_top],
        [-hw_b, 27.5]
    ]);
}

// Full-height Y-Z silhouette (Z = z_skirt_bot .. z_roof_top) with rounded cantrail shoulder
module profile_full_yz(inset=0) {
    hw_b = car_w / 2 - inset;
    hw_t = car_w_top / 2 - inset;
    hw_r = hw_t - 3.0;
    polygon([
        [-(hw_b - 1.1), z_skirt_bot],
        [ (hw_b - 1.1), z_skirt_bot],
        [ hw_b,         z_skirt_bot + 1.8],
        [ hw_b,         27.5],
        [ hw_t,         z_silver_top],
        [ hw_r,         z_roof_top],
        [-hw_r,         z_roof_top],
        [-hw_t,         z_silver_top],
        [-hw_b,         27.5],
        [-hw_b,         z_skirt_bot + 1.8]
    ]);
}

// Helper: Extrude a Y-Z polygon along X from x0 to x1
module extrude_along_x(x0, x1) {
    translate([x0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height=x1 - x0)
                children();
}

// Helper: Rounded-corner rectangular cutout along Y (for authentic Pininfarina side windows!)
module rounded_win_y(cx, cz, w, h, r=1.8, depth=car_w + 6) {
    translate([cx, 0, cz])
        rotate([90, 0, 0])
            linear_extrude(height=depth, center=true)
                offset(r=r)
                    square([w - 2*r, h - 2*r], center=true);
}

// Helper: Rounded-corner rectangular cutout along X (for cab windshield & destination sign!)
module rounded_win_x(cx, cy, cz, w, h, r=2.0, depth=14.0) {
    translate([cx, cy, cz])
        rotate([0, 90, 0])
            linear_extrude(height=depth, center=true)
                offset(r=r)
                    square([h - 2*r, w - 2*r], center=true);
}

// =============================================================================
// 1. MBTA GREEN LOWER SKIRTS (End Sections A/B x2 + Center Section C)
//    Local coords for End Section: X = 0 (articulated end) .. body_end_len (117.5mm, meets Cab Mask)
// =============================================================================
module skirt_green_end() {
    difference() {
        union() {
            // Main hollow MBTA Green skirt with aerodynamic bottom bevel
            difference() {
                extrude_along_x(0, body_end_len) profile_skirt_yz(0);
                extrude_along_x(-1, body_end_len + 1) profile_skirt_yz(wall_t);
            }

            // Interlocking top registration ridge (clicks straight into Silver Upper Body!)
            for (sy = [-1, 1]) {
                translate([1.5, sy > 0 ? car_w/2 - wall_t/2 - 0.45 : -(car_w/2 - wall_t/2 + 0.45), z_green_top - 0.05])
                    cube([body_end_len - 3.0, 0.9, lip_h]);
            }

            // Internal M3 chassis retention bosses (4 corners matching chassis_car_a / chassis_car_b)
            for (mx = [12.0, body_end_len - 8.0])
                for (my = [-14.0, 14.0])
                    translate([mx, my, z_skirt_bot])
                        cylinder(d=6.2, h=4.8);
        }

        // Authentic Pininfarina Angled Trapezoidal Bogie Wheel-Well Cutout!
        // Bogie pivot is at X_local = bogie_pivot_x - end_x_start = 116 - 36 = 80.0mm
        // Cutout spans X_local = 52 .. 110mm with signature 35-deg angled ends!
        rotate([90, 0, 0])
            linear_extrude(height=car_w + 6, center=true)
                polygon([
                    [51.0, z_skirt_bot - 1.0],
                    [111.0, z_skirt_bot - 1.0],
                    [107.0, z_skirt_bot + 6.4],
                    [55.0, z_skirt_bot + 6.4]
                ]);

        // Full-height Low-Floor Rear Double Door recess (X_local = 14..32mm, cuts down to Z=11.0!)
        translate([14.0, -car_w/2 - 2.0, z_skirt_bot + 1.0])
            cube([18.0, car_w + 4.0, 11.0]);

        // M3 chassis retention screw holes
        for (mx = [12.0, body_end_len - 8.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, z_skirt_bot - 0.5])
                    cylinder(d=2.7, h=6.0);
    }
}

module skirt_green_center() {
    difference() {
        union() {
            difference() {
                extrude_along_x(-center_len/2, center_len/2) profile_skirt_yz(0);
                extrude_along_x(-center_len/2 - 1, center_len/2 + 1) profile_skirt_yz(wall_t);
            }
            // Top interlocking registration ridge
            for (sy = [-1, 1]) {
                translate([-center_len/2 + 1.5, sy > 0 ? car_w/2 - wall_t/2 - 0.45 : -(car_w/2 - wall_t/2 + 0.45), z_green_top - 0.05])
                    cube([center_len - 3.0, 0.9, lip_h]);
            }
            // 4x internal M3 chassis bosses
            for (mx = [-20.0, 20.0])
                for (my = [-14.0, 14.0])
                    translate([mx, my, z_skirt_bot])
                        cylinder(d=6.2, h=4.8);
        }
        // Center Bogie angled wheel-well cutout (X = -20 .. +20mm)
        rotate([90, 0, 0])
            linear_extrude(height=car_w + 6, center=true)
                polygon([
                    [-21.0, z_skirt_bot - 1.0],
                    [ 21.0, z_skirt_bot - 1.0],
                    [ 17.5, z_skirt_bot + 6.2],
                    [-17.5, z_skirt_bot + 6.2]
                ]);
        for (mx = [-20.0, 20.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, z_skirt_bot - 0.5])
                    cylinder(d=2.7, h=6.0);
    }
}

// =============================================================================
// 2. METALLIC SILVER SCULPTED TUMBLEHOME UPPER BODIES (End x2 + Center)
// =============================================================================
module body_silver_end() {
    difference() {
        union() {
            // Main sculpted Pininfarina tumblehome shell (open front end receives Cab Face Mask!)
            difference() {
                extrude_along_x(0, body_end_len) profile_silver_yz(0);
                extrude_along_x(-1, body_end_len + 1) profile_silver_yz(wall_t);
            }

            // SIGNATURE PININFARINA STEPPED SHOULDER CREASE!
            // Runs horizontally along low-floor section (Z=25.8), then sweeps diagonally UP to cab sill (Z=29.2)!
            for (sy = [-1, 1]) {
                // Low-floor crease (X = 2 .. 75)
                translate([2.0, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.5, 25.4])
                    cube([73.0, 0.6, 1.0]);
                // Diagonal Italian step-up (X = 75 .. 86, rising Z=25.4 -> 29.0)
                hull() {
                    translate([75.0, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.5, 25.4]) cube([0.6, 0.6, 1.0]);
                    translate([86.0, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.5, 29.0]) cube([0.6, 0.6, 1.0]);
                }
                // High cab crease (X = 86 .. body_end_len - 1)
                translate([86.0, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.5, 29.0])
                    cube([body_end_len - 87.0, 0.6, 1.0]);
            }

            // Full-height Low-Floor Double Door Silver Leaves (drop down through the green skirt cutout!)
            for (sy = [-1, 1]) {
                translate([14.2, sy > 0 ? car_w/2 - wall_t : -car_w/2, z_skirt_bot + 1.2])
                    cube([17.6, wall_t, z_silver_top - z_skirt_bot - 3.0]);
            }
            // Subtle vertical door trim mullions
            for (dx = [14.2, 22.7, 31.2]) {
                for (sy = [-1, 1]) {
                    translate([dx, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.4, z_skirt_bot + 1.5])
                        cube([0.6, 0.5, z_silver_top - z_skirt_bot - 4.0]);
                }
            }

            // Embossed side 'T' roundel medallion in silver flank (below main passenger windows!)
            for (sy = [-1, 1]) {
                translate([53.5, sy * (car_w/2), 23.0])
                    rotate([90, 0, 0])
                        cylinder(d=6.6, h=0.5, center=true);
            }

            // Internal diffuser retainer ledges (holds 0.6mm white translucent diffuser strips!)
            for (sy = [-1, 1]) {
                translate([10.0, sy > 0 ? car_inner_w/2 - 1.2 : -car_inner_w/2, 26.0])
                    cube([98.0, 1.2, 1.2]);
            }
        }

        // Bottom interlocking groove (clicks snugly onto MBTA Green Skirt!)
        for (sy = [-1, 1]) {
            translate([1.0, sy > 0 ? car_w/2 - wall_t/2 - 0.45 - tol_snap/2 : -(car_w/2 - wall_t/2 + 0.45 + tol_snap/2), z_green_top - 0.1])
                cube([body_end_len - 2.0, 0.9 + tol_snap, lip_h + 0.35]);
        }

        // --- AUTHENTIC PININFARINA TYPE 8 SIDE FENESTRATION ---
        // 1. Low-Floor Double Door Twin Tall Windows + Lower Kick-Glass Cutouts (X = 14.2..31.8)
        for (dx = [18.5, 27.5]) {
            rounded_win_y(dx, 35.5, 5.8, 15.5, r=1.0); // Tall upper door glass
            rounded_win_y(dx, 17.5, 5.4,  8.0, r=0.9); // Authentic low-floor lower door glass!
        }

        // 2. Two Large Rounded-Corner Low-Floor Passenger Windows (X = 36..53 and 56..73)
        rounded_win_y(44.5, 36.2, 16.5, 14.2, r=1.8);
        rounded_win_y(64.5, 36.2, 16.5, 14.2, r=1.8);

        // 3. Front Cab Folding Door Twin Narrow Glazing (X = 77..89)
        for (dx = [80.0, 86.2]) {
            rounded_win_y(dx, 36.2, 4.4, 14.8, r=0.9);
        }

        // 4. Operator Cab Side Window (elevated sill Z=31.0..43.2 matching stepped Pininfarina crease!)
        rounded_win_y(103.5, 37.2, 18.5, 12.0, r=1.8);

        // Subtle recessed Pininfarina dark-gasket reveal frame around every side window (0.5mm relief)
        for (sy = [-1, 1]) {
            translate([0, sy * (car_w/2 - 0.2), 0]) {
                rounded_win_y(44.5, 36.2, 18.0, 15.6, r=2.2, depth=1.0);
                rounded_win_y(64.5, 36.2, 18.0, 15.6, r=2.2, depth=1.0);
                rounded_win_y(103.5, 37.2, 20.0, 13.4, r=2.2, depth=1.0);
            }
        }
    }
}

module body_silver_center() {
    difference() {
        union() {
            difference() {
                extrude_along_x(-center_len/2, center_len/2) profile_silver_yz(0);
                extrude_along_x(-center_len/2 - 1, center_len/2 + 1) profile_silver_yz(wall_t);
            }
            // Pininfarina horizontal low-floor shoulder crease matching End Sections!
            for (sy = [-1, 1]) {
                translate([-center_len/2 + 1.5, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.5, 25.4])
                    cube([center_len - 3.0, 0.6, 1.0]);
            }
            // Internal diffuser ledges
            for (sy = [-1, 1]) {
                translate([-center_len/2 + 4.0, sy > 0 ? car_inner_w/2 - 1.2 : -car_inner_w/2, 26.0])
                    cube([center_len - 8.0, 1.2, 1.2]);
            }
        }
        // Bottom groove for Center Green Skirt
        for (sy = [-1, 1]) {
            translate([-center_len/2 + 1.0, sy > 0 ? car_w/2 - wall_t/2 - 0.45 - tol_snap/2 : -(car_w/2 - wall_t/2 + 0.45 + tol_snap/2), z_green_top - 0.1])
                cube([center_len - 2.0, 0.9 + tol_snap, lip_h + 0.35]);
        }
        // Iconic Center Section C Tall Low-Floor Panoramic Window!
        rounded_win_y(0, 35.8, 28.0, 15.0, r=2.0);
        // Subtle recessed perimeter frame
        for (sy = [-1, 1]) {
            translate([0, sy * (car_w/2 - 0.2), 0])
                rounded_win_y(0, 35.8, 29.6, 16.4, r=2.4, depth=1.0);
        }
    }
}

// =============================================================================
// 3. ICONIC PININFARINA DARK CHARCOAL CAB FACE MASK (Prints FLAT face-down!)
//    Includes: Rounded bevels, panoramic windshield + wiper, curved sign brow,
//    upper corner marker pods, 6 quad-pod light bezels, Tomlinson coupler!
// =============================================================================
module cab_face_dark_gray(is_car_b=false) {
    // Positioned in End Section local coordinates: X = body_end_len (117.5) .. end_len (122.0)
    x0 = body_end_len;
    x1 = end_len;

    union() {
        difference() {
            union() {
                // Main sculpted front mask block with gentle Pininfarina aerodynamic bevels!
                hull() {
                    extrude_along_x(x0, x0 + 1.5) profile_full_yz(0);
                    translate([x1 - 0.8, 0, 0])
                        rotate([90, 0, 90])
                            linear_extrude(height=0.8)
                                offset(r=2.2)
                                    offset(r=-2.2)
                                        profile_full_yz(0.8);
                }

                // Internal snap-in alignment flange (slides 2.5mm inside Silver Body + Green Skirt!)
                difference() {
                    extrude_along_x(x0 - 2.5, x0 + 0.2) profile_full_yz(wall_t + tol_snap);
                    extrude_along_x(x0 - 3.0, x0 + 0.5) profile_full_yz(wall_t + tol_snap + 1.8);
                }

                // Signature Pininfarina 6-Pod Circular Headlight / Marker Light Bezels!
                for (sy = [-1, 1]) {
                    translate([x1 - 1.2, sy * 15.2, 21.6]) rotate([0, 90, 0]) cylinder(d=4.8, h=1.8);
                    translate([x1 - 1.2, sy * 10.9, 21.6]) rotate([0, 90, 0]) cylinder(d=3.4, h=1.6);
                    translate([x1 - 1.2, sy * 15.7, 17.4]) rotate([0, 90, 0]) cylinder(d=3.2, h=1.6);
                    translate([x1 - 1.2, sy * 13.8, 43.9]) rotate([0, 90, 0]) cylinder(d=3.2, h=1.5);
                }

                // Authentic Center Tomlinson Mechanical Coupler protruding beneath bumper!
                translate([x1 - 2.0, -4.4, z_skirt_bot - 2.0]) cube([5.2, 8.8, 3.4]);
                translate([x1 + 2.4, -3.4, z_skirt_bot - 1.6]) cube([1.2, 6.8, 2.6]);

                // Internal backlit destination-sign paper card retainer guides behind sign window!
                for (sy = [-1, 1]) {
                    translate([x0 - 2.2, sy > 0 ? 9.6 : -11.4, 41.2]) cube([2.2, 1.8, 5.8]);
                }
            }

            // 1. Huge Single-Piece Pininfarina Panoramic Windshield Cutout!
            rounded_win_x(x1 - 1.0, 0, 34.0, 32.8, 12.6, r=2.0, depth=12.0);

            // 2. Curved-Corner Upper Destination Sign Window (19.6 x 4.4 mm!)
            rounded_win_x(x1 - 1.0, 0, 44.0, 19.6, 4.4, r=1.2, depth=12.0);

            // 3. Recessed Key Socket for Snap-In Pininfarina MBTA Green Trapezoid Nose Prow!
            translate([x1 - 2.2, 0, 12.2])
                rotate([0, 90, 0])
                    linear_extrude(height=3.0)
                        polygon([
                            [ 0.0, -(12.5 + tol_snap)],
                            [ 0.0,  (12.5 + tol_snap)],
                            [-10.5, (5.5 + tol_snap)],
                            [-10.5,-(5.5 + tol_snap)]
                        ]);

            // 4. 3mm LED Headlight / Taillight Through-Bores (Upper Outer Pods!)
            for (sy = [-1, 1]) {
                translate([x0 - 4.0, sy * 15.2, 21.6]) rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=12.0);
                translate([x1 - 0.1, sy * 10.9, 21.6]) rotate([0, 90, 0]) cylinder(d=2.0, h=2.0);
                translate([x1 - 0.1, sy * 15.7, 17.4]) rotate([0, 90, 0]) cylinder(d=1.8, h=2.0);
                translate([x1 - 0.1, sy * 13.8, 43.9]) rotate([0, 90, 0]) cylinder(d=1.8, h=2.0);
            }

            // 5. Hollow inside behind lower nose so LEDs & wiring sit cleanly
            translate([x0 - 3.5, -16.5, z_skirt_bot + 2.0]) cube([4.0, 33.0, 34.0]);

            // 6. Car B ONLY: Discreet USB-C charging port slot right above rear coupler!
            if (is_car_b) {
                translate([x0 - 4.0, -usbc_w/2, 13.8]) cube([12.0, usbc_w, usbc_h]);
            }
        }

        // Added AFTER windshield cutout so they span crisply across the panoramic glass!
        // Iconic lower horizontal safety bar across bottom of panoramic windshield
        translate([x1 - 1.5, -16.2, 27.6]) cube([1.4, 32.4, 1.1]);
        // Sculpted 3D Diagonal Windshield Wiper sweeping up from bottom-left (just like #3840!)
        hull() {
            translate([x1 - 1.3, -10.8, 28.0]) rotate([0, 90, 0]) cylinder(d=1.2, h=1.2);
            translate([x1 - 1.3,  -1.8, 39.2]) rotate([0, 90, 0]) cylinder(d=0.9, h=1.2);
        }
        // Wiper blade arm across upper glass
        hull() {
            translate([x1 - 1.3,  -4.8, 36.2]) rotate([0, 90, 0]) cylinder(d=0.85, h=1.2);
            translate([x1 - 1.3,   1.2, 40.0]) rotate([0, 90, 0]) cylinder(d=0.85, h=1.2);
        }
    }
}

module cab_face_printable(is_car_b=false) {
    // Rotate so flat inner back face sits cleanly on build plate (Z=0 -> prints zero supports!)
    rotate([0, -90, 0])
        translate([-body_end_len + 2.5, 0, 0])
            cab_face_dark_gray(is_car_b=is_car_b);
}

// =============================================================================
// 4. ICONIC PININFARINA MBTA GREEN TRAPEZOID NOSE PROW (Print 2x — Zero Supports!)
// =============================================================================
module nose_prow_green(is_car_b=false) {
    // Local coordinates aligned with cab_face_dark_gray (X = end_len .. end_len + 4.2)
    x_face = end_len;

    difference() {
        union() {
            // Rear snap-in trapezoidal key (clicks straight into Dark Charcoal Cab Mask!)
            translate([x_face - 2.0, 0, 12.2])
                rotate([0, 90, 0])
                    linear_extrude(height=2.2)
                        polygon([
                            [ 0.0, -12.4],
                            [ 0.0,  12.4],
                            [-10.4,  5.4],
                            [-10.4, -5.4]
                        ]);

            // Sculpted Pininfarina Forward-Projecting Trapezoid Nose Cone (Ferrari-style loft!)
            hull() {
                // Base against cab face mask (Z = 11.4 .. 25.0, width 31.0 -> 13.5)
                translate([x_face - 0.2, 0, 11.4])
                    rotate([0, 90, 0])
                        linear_extrude(height=0.6)
                            polygon([
                                [  0.0, -15.5],
                                [  0.0,  15.5],
                                [ -4.2,  15.2],
                                [-13.6,   6.8],
                                [-13.6,  -6.8],
                                [ -4.2, -15.2]
                            ]);
                // Forward sculpted prow face (protrudes +3.6mm at bumper, tapering gracefully to +1.4mm at top!)
                translate([x_face + 3.4, 0, 12.0])
                    rotate([0, 90, 0])
                        linear_extrude(height=0.4)
                            polygon([
                                [ 0.0, -14.2],
                                [ 0.0,  14.2],
                                [-3.2,  13.8],
                                [-3.2, -13.8]
                            ]);
                // Upper sloped crest carrying fleet number (3840 / 3882)
                translate([x_face + 1.4, 0, 24.4])
                    rotate([0, 90, 0])
                        linear_extrude(height=0.4)
                            offset(r=1.0)
                                square([1.2, 10.6], center=true);
            }
        }

        // Authentic horizontal Pininfarina bumper grooves across lower green bumper!
        for (gz = [12.7, 13.9]) {
            translate([x_face + 2.8, -14.8, gz])
                cube([1.6, 29.6, 0.55]);
        }

        // Car B ONLY: Pass-through slot for recessed USB-C charging port!
        if (is_car_b) {
            translate([x_face - 3.0, -usbc_w/2, 13.8])
                cube([9.0, usbc_w, usbc_h]);
        }
    }
}

module nose_prow_printable(is_car_b=false) {
    // Print flat back-down on build plate for silky smooth sloped Pininfarina nose!
    rotate([0, -90, 0])
        translate([-(end_len - 2.0), 0, 0])
            nose_prow_green(is_car_b=is_car_b);
}

// =============================================================================
// 5. SCULPTED PININFARINA SILVER ROOF FAIRINGS / HVAC COWLS + DARK GRILLE
//    (Removable snap-on roofs for effortless battery/LED access!)
// =============================================================================
module roof_cowl_profile_yz(w_bot=33.5, w_top=23.5, h=7.2) {
    polygon([
        [-w_bot/2, 0],
        [ w_bot/2, 0],
        [ w_top/2, h],
        [-w_top/2, h]
    ]);
}

module roof_silver_end(is_car_b=false) {
    // Local X = 0 (articulated end) .. body_end_len (117.5mm, meets Cab Face Mask!)
    // PWM knob in Car B: X_world = -72 -> X_local = 72 - end_x_start = 36.0mm!
    pwm_x_local = -pwm_knob_x - end_x_start; // 36.0mm

    difference() {
        union() {
            // 1. Main beveled Pininfarina roof cap (Z = z_silver_top .. z_roof_top)
            extrude_along_x(0, body_end_len)
                polygon([
                    [-car_w_top/2,       z_silver_top],
                    [ car_w_top/2,       z_silver_top],
                    [ car_w_top/2 - 3.0, z_roof_top],
                    [-(car_w_top/2 - 3.0), z_roof_top]
                ]);

            // 2. ICONIC PININFARINA TRAPEZOIDAL WEDGE ROOF HVAC COWL!
            //    Front high wedge (X = 64 .. 115mm) tapering gracefully down toward rear!
            hull() {
                translate([115.0, 0, z_roof_top - 0.2])
                    rotate([90, 0, 90])
                        linear_extrude(height=0.5)
                            roof_cowl_profile_yz(33.2, 23.0, 7.2);
                translate([66.0, 0, z_roof_top - 0.2])
                    rotate([90, 0, 90])
                        linear_extrude(height=0.5)
                            roof_cowl_profile_yz(33.2, 23.0, 7.2);
                // Smooth aerodynamic rear taper ramp down to roof deck (X = 52mm)
                translate([52.0, 0, z_roof_top - 0.2])
                    rotate([90, 0, 90])
                        linear_extrude(height=0.5)
                            roof_cowl_profile_yz(32.0, 26.0, 2.2);
            }

            if (!is_car_b) {
                // Car A: Recessed Pantograph Equipment Deck & Side Aerodynamic Fairings (X = 8..52mm)
                for (sy = [-1, 1]) {
                    translate([8.0, sy > 0 ? 12.2 : -15.4, z_roof_top - 0.2])
                        cube([44.0, 3.2, 2.4]);
                }
                // Insulated Pantograph Mount Pad (centered at X = 28mm)
                translate([16.0, -10.0, z_roof_top - 0.2])
                    cube([24.0, 20.0, 1.8]);
            } else {
                // Car B: Rear Equipment Shroud around PWM Speed Knob (X = 16..54mm, centered at X=36mm!)
                hull() {
                    translate([54.0, 0, z_roof_top - 0.2])
                        rotate([90, 0, 90])
                            linear_extrude(height=0.5)
                                roof_cowl_profile_yz(32.0, 25.0, 4.0);
                    translate([16.0, 0, z_roof_top - 0.2])
                        rotate([90, 0, 90])
                            linear_extrude(height=0.5)
                                roof_cowl_profile_yz(32.0, 25.0, 4.0);
                }
            }

            // 3. Downward snap-fit retention tabs (click inside Silver Body!)
            for (tx = [22.0, 62.0, 98.0]) {
                for (sy = [-1, 1]) {
                    translate([tx - 5.5, sy > 0 ? car_w_top/2 - wall_t - 1.8 - tol_snap : -(car_w_top/2 - wall_t) + tol_snap, z_silver_top - 2.4])
                        cube([11.0, 1.8, 2.6]);
                }
            }

            // 4. Underside 3mm LED Ceiling Mount Clips (2 per car for cozy warm glow!)
            for (lx = [45.0, 94.0]) {
                translate([lx - 3.0, -4.5, z_silver_top - 4.2])
                    cube([6.0, 9.0, 4.5]);
            }
        }

        // Hollow underside ceiling pocket (extra headroom for TT motor in Car A & PWM in Car B!)
        translate([4.0, -14.2, z_silver_top - 0.1])
            cube([body_end_len - 10.0, 28.4, 2.8]);

        // Deep trapezoidal front grille cavity on the Pininfarina Roof Cowl (receives dark louvered grille!)
        translate([110.5, 0, z_roof_top + 0.8])
            rotate([90, 0, 90])
                linear_extrude(height=6.0)
                    roof_cowl_profile_yz(26.0 + tol_snap, 18.6 + tol_snap, 5.2 + tol_snap);

        // Authentic Pininfarina side roof exhaust louver grooves on the angled HVAC cowl!
        for (rx = [70:4.5:102]) {
            translate([rx, -18.0, z_roof_top + 1.8])
                cube([2.2, 36.0, 3.6]);
        }

        // 3mm Cabin LED bores
        for (lx = [45.0, 94.0]) {
            translate([lx - 4.0, 0, z_silver_top - 2.2])
                rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=8.0);
        }

        if (!is_car_b) {
            // Single-Arm Z-Pantograph mounting socket (at X = 26mm, Y = 0)
            translate([26.0 - 4.5, -5.5, z_roof_top + 0.2])
                cube([9.0 + tol_snap, 11.0 + tol_snap, 2.5]);
        } else {
            // PWM Controller Potentiometer Shaft Hole (X = 36.0mm, Y = 0)
            translate([pwm_x_local, 0, z_silver_top - 2.0])
                cylinder(d=pwm_shaft_d, h=14.0);
            // Recessed circular well for disguised HVAC Fan Speed Knob
            translate([pwm_x_local, 0, z_roof_top + 2.2])
                cylinder(d=18.5, h=4.0);
        }
    }
}

module roof_silver_center() {
    difference() {
        union() {
            extrude_along_x(-center_len/2, center_len/2)
                polygon([
                    [-car_w_top/2,       z_silver_top],
                    [ car_w_top/2,       z_silver_top],
                    [ car_w_top/2 - 3.0, z_roof_top],
                    [-(car_w_top/2 - 3.0), z_roof_top]
                ]);
            // Sculpted center roof resistor/HVAC pod
            translate([-19.0, 0, z_roof_top - 0.2])
                rotate([90, 0, 90])
                    linear_extrude(height=38.0)
                        roof_cowl_profile_yz(30.0, 22.0, 4.6);
            // Snap tabs
            for (sy = [-1, 1]) {
                translate([-8.0, sy > 0 ? car_w_top/2 - wall_t - 1.8 - tol_snap : -(car_w_top/2 - wall_t) + tol_snap, z_silver_top - 2.4])
                    cube([16.0, 1.8, 2.6]);
            }
        }
        translate([-center_len/2 + 4.0, -14.0, z_silver_top - 0.1])
            cube([center_len - 8.0, 28.0, 2.4]);
        // Center pod louver vents
        for (rx = [-14:4.5:14]) {
            translate([rx - 1.0, -16.0, z_roof_top + 1.2])
                cube([2.0, 32.0, 2.4]);
        }
    }
}

// --- Dark Gray Louvered Front Grille Insert (Clicks into Silver Roof Cowl — Print 2x!) ---
module roof_grille_dark_gray() {
    difference() {
        // Trapezoidal backing block fitting snugly into roof cowl recess
        linear_extrude(height=3.6)
            roof_cowl_profile_yz(25.8, 18.4, 5.0);
        // Carve 3 authentic horizontal intake louver channels (leaving 4 crisp ribs!)
        for (lz = [1.0, 2.3, 3.6]) {
            translate([-13.0, lz, 1.4])
                cube([26.0, 0.75, 2.6]);
        }
    }
}

// --- Disguised Rooftop HVAC Fan Speed Knob (fits 6mm 1803BK potentiometer shaft!) ---
module hvac_speed_knob() {
    difference() {
        union() {
            cylinder(d=17.0, h=5.8);
            for (a = [0:30:330]) {
                rotate([0, 0, a]) translate([8.3, 0, 0.5]) cylinder(d=1.4, h=4.8, $fn=12);
            }
            for (a = [0:60:300]) {
                rotate([0, 0, a]) translate([0, -0.8, 5.6]) cube([7.0, 1.6, 0.8]);
            }
            translate([0, 0, 5.6]) cylinder(d=4.5, h=1.0);
        }
        translate([0, 0, -0.1]) cylinder(d=6.0 + tol_press, h=4.6);
    }
}

// =============================================================================
// 6. AUTHENTIC TYPE 8 SINGLE-ARM EUROPEAN Z-PANTOGRAPH (2 Flat Zero-Support Pieces!)
// =============================================================================
module pantograph_z_arm() {
    // Prints 100% flat on bed! Assembled upright in X-Z plane (base at X=0, knee back, upper arm forward!)
    t = 2.4;
    union() {
        // Snap-in base block (fits Car A roof socket 9x11mm!)
        translate([-4.4, -2.0, 0]) cube([8.8, 4.0, 10.6]);
        // Lower boom leaning backward-upward (-X, +Y in flat print coords)
        hull() {
            translate([-2.0, 1.5, 4.1]) cylinder(d=2.4, h=t);
            translate([-14.0, 9.0, 4.1]) cylinder(d=2.4, h=t);
        }
        // Stabilizer tension rod parallel to lower boom
        hull() {
            translate([2.5, 1.5, 4.4]) cylinder(d=1.4, h=t - 0.6);
            translate([-10.5, 9.0, 4.4]) cylinder(d=1.4, h=t - 0.6);
        }
        // Upper twin Z-arm leaning forward-upward to collector head!
        for (dz = [2.2, 6.2]) {
            hull() {
                translate([-14.0, 9.0, dz]) cylinder(d=2.0, h=2.0);
                translate([  2.0, 16.5, dz]) cylinder(d=2.0, h=2.0);
            }
        }
        // Knee pivot axle joining lower & upper arms
        translate([-14.0, 9.0, 2.0]) cylinder(d=2.8, h=6.4);
        // Top cross-bar & peg for pantograph_shoe
        translate([2.0, 16.5, 2.0]) cylinder(d=2.4, h=6.4);
        translate([0.8, 16.2, 3.8]) cube([2.6, 2.4, 2.8]);
    }
}

module pantograph_shoe() {
    difference() {
        union() {
            for (sx = [-3.0, 3.0]) {
                translate([sx - 1.0, -13.0, 0]) cube([2.0, 26.0, 1.6]);
                for (sy = [-1, 1]) {
                    translate([sx - 1.0, sy > 0 ? 12.5 : -15.5, 0])
                        rotate([sy * 25, 0, 0]) cube([2.0, 3.2, 1.4]);
                }
            }
            translate([-3.5, -9.5, 0]) cube([7.0, 19.0, 1.6]);
        }
        translate([-(2.6 + tol_snap)/2, -(2.8 + tol_snap)/2, -0.1])
            cube([2.6 + tol_snap, 2.8 + tol_snap, 2.0]);
    }
}

// =============================================================================
// 7. TRANSLUCENT WINDOW DIFFUSERS & HOLIDAY WREATH
// =============================================================================
module window_diffuser_end()    { cube([96.0, 14.5, 0.6]); }
module window_diffuser_center() { cube([32.0, 15.5, 0.6]); }

module christmas_wreath_green() {
    difference() {
        union() {
            rotate_extrude() translate([5.2, 0]) circle(r=2.0, $fn=20);
            for (a = [0:30:330]) {
                rotate([0, 0, a])
                    translate([5.2, 0, 1.0])
                        rotate([0, 20, 15])
                            scale([1.2, 0.85, 0.75])
                                sphere(r=1.7, $fn=14);
            }
        }
        translate([-12, -12, -5.0]) cube([24, 24, 3.5]);
    }
}

module christmas_wreath_bow_red() {
    union() {
        translate([0, 0, 0.8]) cube([2.2, 2.2, 1.6], center=true);
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 0.8, 0, 0.8]) cylinder(d=1.8, h=1.4, center=true);
                translate([sx * 3.4, 0.8, 0.8]) cylinder(d=2.4, h=1.4, center=true);
                translate([sx * 3.4, -0.8, 0.8]) cylinder(d=2.4, h=1.4, center=true);
            }
            hull() {
                translate([sx * 0.6, -0.6, 0.6]) cylinder(d=1.4, h=1.2, center=true);
                translate([sx * 2.2, -4.2, 0.6]) cylinder(d=1.6, h=1.2, center=true);
            }
        }
    }
}

// --- Printable Orientations (Pre-Positioned Flat on Z=0!) ---
module skirt_green_end_printable()    { translate([0, 0, -z_skirt_bot]) skirt_green_end(); }
module skirt_green_center_printable() { translate([0, 0, -z_skirt_bot]) skirt_green_center(); }
module body_silver_end_printable()    { translate([0, 0, -z_green_top]) body_silver_end(); }
module body_silver_center_printable() { translate([0, 0, -z_green_top]) body_silver_center(); }
module roof_silver_car_a_printable()  { translate([0, 0, -(z_silver_top - 4.2)]) roof_silver_end(is_car_b=false); }
module roof_silver_car_b_printable()  { translate([0, 0, -(z_silver_top - 4.2)]) roof_silver_end(is_car_b=true); }
module roof_silver_center_printable() { translate([0, 0, -(z_silver_top - 2.4)]) roof_silver_center(); }

// --- CLI Export Selector ---
part = "none";
if (part == "skirt_green_end")           skirt_green_end_printable();
if (part == "skirt_green_center")        skirt_green_center_printable();
if (part == "nose_prow_green_car_a")     nose_prow_printable(is_car_b=false);
if (part == "nose_prow_green_car_b")     nose_prow_printable(is_car_b=true);
if (part == "body_silver_end")           body_silver_end_printable();
if (part == "body_silver_center")        body_silver_center_printable();
if (part == "roof_silver_car_a")         roof_silver_car_a_printable();
if (part == "roof_silver_car_b")         roof_silver_car_b_printable();
if (part == "roof_silver_center")        roof_silver_center_printable();
if (part == "cab_face_dark_gray_car_a")  cab_face_printable(is_car_b=false);
if (part == "cab_face_dark_gray_car_b")  cab_face_printable(is_car_b=true);
if (part == "roof_grille_dark_gray")     roof_grille_dark_gray();
if (part == "hvac_speed_knob")           hvac_speed_knob();
if (part == "pantograph_z_arm")          pantograph_z_arm();
if (part == "pantograph_shoe")           pantograph_shoe();
if (part == "window_diffuser_end")       window_diffuser_end();
if (part == "window_diffuser_center")    window_diffuser_center();
if (part == "christmas_wreath_green")    christmas_wreath_green();
if (part == "christmas_wreath_bow_red")  christmas_wreath_bow_red();
