// =============================================================================
// 1:87 HO-Scale MBTA YELLOW NEW FLYER XCELSIOR XDE40 HYBRID BUS (#2085 — v1.0!)
// Calibrated directly to real MBTA New Flyer Xcelsior XDE40 photo (40.9' x 8.5' x 10'-10"):
//   - True 1:87 HO scale: 140.0 mm L x 29.8 mm W x 37.8 mm H (matches BC Bus & #3656!)
//   - Sits directly atop Fenway / Park Drive Overpass Bridge!
//   - 6-Part Multi-Color Click-Together Stack (ZERO painting, ZERO supports, WT? YES!):
//       1. mbta_bus_chassis_black.stl  (Matte Black — notched chassis pan, 4 deep-dish tires, Sportworks 2-bike rack!)
//       2. mbta_bus_lower_white.stl    (Matte White — low-floor skirt, round fender arches, lower bumper apron!)
//       3. mbta_bus_stripe_yellow.stl  (MBTA Bus Yellow — iconic wide yellow band, slanted Xcelsior headlights, T boss!)
//       4. mbta_bus_upper_black.stl    (Matte Black — rounded Xcelsior nose, split windshield, transom side windows, high mirrors!)
//       5. mbta_bus_roof_white.stl     (Matte White — white upper frieze + iconic full-length sculpted XDE40 hybrid roof fairing!)
//       6. mbta_bus_diffuser_white.stl (Matte White — 0.6mm thin warm-white cabin & destination LED diffuser!)
//   - Built-In Interior LED Cavity & Bottom Wire Pass-Through (connects straight through Fenway Bridge deck!)
// =============================================================================
include <params.scad>;

// --- 1:87 HO New Flyer Xcelsior XDE40 Dimensions (Centered X=0, Y=0; Ground Z=0; Front = +X) ---
mb_l         = 140.0; // 40 ft @ 1:87 (fits cleanly atop 152mm Fenway Park Drive Bridge!)
mb_w         =  29.8; // 8.5 ft @ 1:87 (fits cleanly inside 39mm Park Drive roadway!)
mb_wall      =   2.1;
mb_r_rear    =   2.2; // Crisp Xcelsior rear corner radius
mb_r_front   =   4.6; // Signature rounded aerodynamic New Flyer Xcelsior front nose!

mb_ax_front  =  42.0; // Front steering axle X
mb_ax_rear   = -38.0; // Rear drive axle X (80mm wheelbase)
mb_wheel_d   =  11.6; // 40" transit tire @ 1:87
mb_wheel_z   =  mb_wheel_d / 2; // 5.8mm axle center height

// Vertical Multi-Color Click-Together Stack Z-Levels (Matched to photo proportions!)
mb_z_skirt   =  3.4;  // Low-floor skirt bottom
mb_z_yel0    =  9.2;  // Bottom of bold MBTA Yellow wrap (lower than BC bus — matches photo!)
mb_z_yel1    = 15.6;  // Top of MBTA Yellow wrap / bottom of tall dark panoramic windows!
mb_z_win_top = 28.6;  // Top of panoramic window band (leaves authentic white upper frieze above!)
mb_z_roof    = 32.8;  // Main roof crown (sculpted XDE40 hybrid battery shroud rises to 37.8mm = 10'-10"!)

// Helper: 2D Rounded Aerodynamic Xcelsior Footprint (front nose rounds smoothly on +X!)
module mb_plan_2d(l=mb_l, w=mb_w, r_r=mb_r_rear, r_f=mb_r_front, front_pullback=0) {
    rr = min(r_r, w/2 - 0.5);
    rf = min(r_f, w/2 - 0.5);
    hull() {
        for (sy = [-1, 1]) {
            translate([-l/2 + rr, sy * (w/2 - rr)]) circle(r=rr, $fn=24);
        }
        for (sy = [-1, 1]) {
            translate([ l/2 - rf - front_pullback, sy * (w/2 - rf - 0.4)]) circle(r=rf, $fn=28);
        }
    }
}

// Helper: Lofted Xcelsior Body Slice from z0..z1 with authentic subtle windshield rake & side tumblehome
module mb_band(z0, z1, inset_bot=0, inset_top=0, pull_bot=0, pull_top=0, hollow=true, wall=mb_wall) {
    difference() {
        hull() {
            translate([0, 0, z0])
                linear_extrude(height=0.08)
                    mb_plan_2d(mb_l - 2*inset_bot, mb_w - 2*inset_bot, mb_r_rear, mb_r_front, pull_bot);
            translate([0, 0, z1 - 0.08])
                linear_extrude(height=0.08)
                    mb_plan_2d(mb_l - 2*inset_top, mb_w - 2*inset_top, mb_r_rear, mb_r_front, pull_top);
        }
        if (hollow) {
            hull() {
                translate([0, 0, z0 - 0.25])
                    linear_extrude(height=0.1)
                        mb_plan_2d(mb_l - 2*wall - 2*inset_bot, mb_w - 2*wall - 2*inset_bot,
                                   max(1.0, mb_r_rear - 1.0), max(1.6, mb_r_front - 1.5), pull_bot);
                translate([0, 0, z1 + 0.15])
                    linear_extrude(height=0.1)
                        mb_plan_2d(mb_l - 2*wall - 2*inset_top, mb_w - 2*wall - 2*inset_top,
                                   max(1.0, mb_r_rear - 1.0), max(1.6, mb_r_front - 1.5), pull_top);
            }
        }
    }
}

// Helper: Integrated Registration Step Lip (overlaps 1.0mm into parent shell -> WT? YES!)
module mb_reg_lip(z_base, inset_parent=0, pull_parent=0) {
    outer_l = mb_l - 2*mb_wall - 2*inset_parent + 1.4;
    outer_w = mb_w - 2*mb_wall - 2*inset_parent + 1.4;
    inner_l = mb_l - 2*mb_wall - 2*inset_parent - 2.0;
    inner_w = mb_w - 2*mb_wall - 2*inset_parent - 2.0;
    translate([0, 0, z_base - 0.8])
        difference() {
            linear_extrude(height=2.0) mb_plan_2d(outer_l, outer_w, 1.4, 2.6, pull_parent);
            translate([0, 0, -0.2])
                linear_extrude(height=2.4) mb_plan_2d(inner_l, inner_w, 1.0, 2.0, pull_parent);
        }
}

// Helper: Cleanly Recessed Round Wheel-Well Arch Cutouts (zero tire clipping!)
module mb_wheel_arches(extra_d=2.8) {
    for (ax = [mb_ax_front, mb_ax_rear]) {
        translate([ax, 0, mb_wheel_z])
            rotate([90, 0, 0])
                cylinder(d=mb_wheel_d + extra_d, h=mb_w + 6.0, center=true, $fn=36);
        translate([ax - (mb_wheel_d + extra_d)/2, -mb_w/2 - 3.0, -1.0])
            cube([mb_wheel_d + extra_d, mb_w + 6.0, mb_wheel_z + 1.0]);
    }
}

// =============================================================================
// 1. MBTA XCELSIOR CHASSIS, 4 DEEP-DISH TIRES & SPORTWORKS 2-BIKE RACK (Matte Black PLA!)
//    Cleanly notched around all 4 wheel wells -> ZERO tire clipping! Prints flat on Z=0!
// =============================================================================
module mbta_bus_chassis_black() {
    difference() {
        union() {
            // 1A. Underbody Pan & Alignment Lip cleanly notched around all 4 wheel wells
            difference() {
                union() {
                    translate([0, 0, mb_z_skirt])
                        linear_extrude(height=2.4)
                            mb_plan_2d(mb_l - 4.8, mb_w - 5.2, 1.6, 3.2, 0);
                    translate([0, 0, mb_z_skirt + 2.0])
                        linear_extrude(height=2.4)
                            mb_plan_2d(mb_l - 5.2, mb_w - 5.4, 1.4, 3.0, 0);
                }
                for (ax = [mb_ax_front, mb_ax_rear]) {
                    for (sy = [-1, 1]) {
                        translate([ax - 8.2, sy > 0 ? 7.2 : -mb_w/2 - 2.0, mb_z_skirt - 1.0])
                            cube([16.4, mb_w/2 - 5.2, 10.0]);
                    }
                }
            }

            // 1B. Chunky Xcelsior Heavy-Duty Black Front & Rear Energy-Absorbing Bumpers!
            translate([ mb_l/2 - 4.6, -mb_w/2 + 2.2, mb_z_skirt])
                cube([5.8, mb_w - 4.4, 3.4]);
            translate([-mb_l/2 - 0.8, -mb_w/2 + 2.2, mb_z_skirt])
                cube([4.8, mb_w - 4.4, 3.0]);

            // 1C. Iconic Sportworks Folded 2-Bike Front Rack (matching photo #2085!)
            translate([mb_l/2 + 0.8, -8.4, mb_z_skirt + 0.8]) {
                // Lower hinge bracket embedded cleanly into front bumper
                for (by = [0, 15.6]) translate([-1.6, by, 0]) cube([2.8, 1.2, 5.2]);
                // Twin horizontal stainless-style wheel cradle rails + upper lock bar
                cube([1.4, 16.8, 1.1]);
                translate([0, 0, 2.4]) cube([1.4, 16.8, 1.0]);
                translate([0, 0, 4.6]) cube([1.4, 16.8, 1.1]);
                // Twin vertical cradle struts
                for (by = [4.4, 11.4]) translate([0, by, 0.2]) cube([1.3, 1.1, 5.0]);
            }

            // 1D. 4 Sculpted Transit Wheels (Front Single + Wider Rear Dual Tires — ZERO CLIPPING!)
            for (ax = [mb_ax_front, mb_ax_rear]) {
                tw = (ax == mb_ax_rear) ? 5.2 : 4.0;
                for (sy = [-1, 1]) {
                    translate([ax, sy * (mb_w/2 - tw/2 - 0.7), mb_wheel_z])
                        rotate([90, 0, 0])
                            difference() {
                                cylinder(d=mb_wheel_d, h=tw, center=true, $fn=36);
                                translate([0, 0, sy > 0 ? -tw/2 + 0.45 : tw/2 - 0.45])
                                    cylinder(d=6.4, h=1.5, center=true, $fn=24);
                            }
                    translate([ax, sy * (mb_w/2 - tw/2 - 0.7), mb_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=3.0, h=tw - 0.4, center=true, $fn=16);
                }
                translate([ax - 2.2, -mb_w/2 + 3.2, mb_z_skirt])
                    cube([4.4, mb_w - 6.4, 4.2]);
            }

            // 1E. Interior Raised 5V LED Cradle Spine (Z = 5.4 .. 10.6mm)
            translate([-22.0, -5.0, mb_z_skirt + 2.0])
                difference() {
                    cube([44.0, 10.0, 5.2]);
                    translate([2.0, 2.0, 1.2]) cube([40.0, 6.0, 4.8]);
                }
        }

        // Bottom LED Wire Port (Ø5.8mm -> drops straight through Fenway Park Drive Bridge deck!)
        translate([0, 0, -0.5]) cylinder(d=5.8, h=9.5, $fn=20);
        // Flat tire bottom contact patch
        translate([-mb_l, -mb_w, -1.0]) cube([2*mb_l, 2*mb_w, 1.0]);
    }
}

// =============================================================================
// 2. XCELSIOR LOWER WHITE SKIRT & WHEEL ARCHES (Matte White PLA — Prints flat on Z=0!)
// =============================================================================
module mbta_bus_lower_white() {
    difference() {
        union() {
            mb_band(mb_z_skirt, mb_z_yel0, inset_bot=0, inset_top=0, pull_bot=0, pull_top=0.1, hollow=true);

            // Sculpted round wheel-well fender flares
            for (ax = [mb_ax_front, mb_ax_rear]) {
                for (sy = [-1, 1]) {
                    translate([ax, sy * (mb_w/2 - 0.85), mb_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=mb_wheel_d + 4.4, h=2.1, center=true, $fn=36);
                }
            }

            // Crisp lower black-trim reveal groove channel right below yellow band
            mb_reg_lip(mb_z_yel0, inset_parent=0, pull_parent=0.1);
        }

        mb_wheel_arches(extra_d=2.8);
        translate([-mb_l, -mb_w, -5.0]) cube([2*mb_l, 2*mb_w, 5.0 + mb_z_skirt]);

        // Rear vertical engine cooling louvers (-X)
        for (ly = [-9.0 : 2.2 : 9.0]) {
            translate([-mb_l/2 - 0.4, ly - 0.4, mb_z_skirt + 1.8])
                cube([1.6, 0.8, mb_z_yel0 - mb_z_skirt - 2.4]);
        }

        // Full-height curb-side (-Y) front entry bi-fold door glazing cutout right down to step!
        for (pair = [[51.2, 54.6], [56.0, 59.4]]) {
            translate([pair[0], -mb_w/2 - 1.5, mb_z_skirt + 1.4])
                cube([pair[1] - pair[0], 5.6, (mb_z_yel0 - mb_z_skirt) + 1.2]);
        }
        // Center exit door seam grooves
        for (dx = [-5.0, 0.2, 5.4]) {
            translate([dx - 0.3, -mb_w/2 - 0.6, mb_z_skirt + 0.6])
                cube([0.6, 1.2, mb_z_yel0 - mb_z_skirt]);
        }
    }
}

// =============================================================================
// 3. ICONIC MBTA YELLOW WRAP BAND & SLANTED XCELSIOR HEADLIGHTS (MBTA Yellow PLA!)
//    Signature bold MBTA Yellow beltline, angled swept headlight pods, & front T roundel!
// =============================================================================
module mbta_bus_stripe_yellow() {
    difference() {
        union() {
            mb_band(mb_z_yel0, mb_z_yel1, inset_bot=0, inset_top=0.1, pull_bot=0.1, pull_top=0.4, hollow=true);
            mb_reg_lip(mb_z_yel1, inset_parent=0.1, pull_parent=0.4);

            // Subtle raised circular MBTA "(T)" Roundel Emblem Boss right on the front nose!
            translate([mb_l/2 - 0.6, 0, mb_z_yel0 + 3.0])
                rotate([0, 90, 0])
                    cylinder(d=4.4, h=0.8, $fn=24);
        }

        // Clean top of front & rear wheel arch clearance (wheel arches reach Z=13.0mm!)
        mb_wheel_arches(extra_d=2.8);

        // Signature Slanted New Flyer Xcelsior Swept-Back LED Headlight Pods (+X nose!)
        for (sy = [-1, 1]) {
            translate([mb_l/2 - 2.6, sy * 9.8, mb_z_yel0 + 1.8])
                rotate([sy * -12, 90, 0])
                    scale([0.58, 1.45, 1.0])
                        cylinder(d=3.6, h=4.0, $fn=24);
        }

        // Uninterrupted full-height glazed curb-side (-Y) front entry & center exit door cutouts!
        for (pair = [[51.2, 54.6], [56.0, 59.4]]) {
            translate([pair[0], -mb_w/2 - 1.5, mb_z_yel0 - 0.2])
                cube([pair[1] - pair[0], 5.8, (mb_z_yel1 - mb_z_yel0) + 2.2]);
        }
        for (dx = [-5.0, 0.2, 5.4]) {
            translate([dx - 0.3, -mb_w/2 - 0.6, mb_z_yel0 - 0.1])
                cube([0.6, 1.4, (mb_z_yel1 - mb_z_yel0) + 0.2]);
        }
    }
}

// =============================================================================
// 4. NEW FLYER XCELSIOR PANORAMIC WINDOWS, SPLIT WINDSHIELD & HIGH MIRRORS (Matte Black PLA!)
//    Features authentic upper side window transom bars, central windshield post, & high A-pillar mirrors!
// =============================================================================
module mbta_bus_upper_black() {
    win_z0 = mb_z_yel1 + 0.8;
    win_z1 = mb_z_win_top - 1.0;
    win_h  = win_z1 - win_z0;

    difference() {
        union() {
            // Smooth aerodynamic Xcelsior upper cabin (gently raked 2.2mm aft on front windshield!)
            mb_band(mb_z_yel1, mb_z_win_top, inset_bot=0.1, inset_top=0.6, pull_bot=0.4, pull_top=2.6, hollow=true);
            mb_reg_lip(mb_z_win_top, inset_parent=0.6, pull_parent=2.6);

            // Signature High-Mounted Extended Xcelsior Side-View Mirrors perched near top of A-pillars!
            for (sy = [-1, 1]) {
                translate([mb_l/2 - 6.8, sy * (mb_w/2 - 1.0), mb_z_win_top - 3.6]) {
                    hull() {
                        translate([0.0, -sy * 0.8,  0.4]) cube([1.5, 2.0, 1.8], center=true);
                        translate([2.2,  sy * 2.4, -1.0]) cube([1.5, 1.8, 4.2], center=true);
                    }
                }
            }
        }

        // 5 Wide Xcelsior Side Passenger Windows w/ Authentic Horizontal Upper Transom Mullion Bar!
        for (wx = [-52.0, -31.0, -10.5, 11.5, 32.5]) {
            // Lower main viewing pane (70% height)
            translate([wx - 8.6, -mb_w/2 - 2.0, win_z0])
                cube([17.2, mb_w + 4.0, win_h * 0.65]);
            // Upper transom vent pane (25% height — signature MBTA New Flyer detail!)
            translate([wx - 8.6, -mb_w/2 - 2.0, win_z0 + win_h * 0.74])
                cube([17.2, mb_w + 4.0, win_h * 0.26]);
        }

        // Front entry bi-parting full-height glazed doors (curb side -Y) & driver window (+Y)
        translate([51.2, -mb_w/2 - 2.0, mb_z_yel1 - 0.2]) cube([3.4, 5.6, win_h + 1.0]);
        translate([56.0, -mb_w/2 - 2.0, mb_z_yel1 - 0.2]) cube([3.4, 5.6, win_h + 1.0]);
        translate([47.5,  mb_w/2 - 3.5, win_z0])          cube([12.2, 5.6, win_h]);

        // Signature Split-Pane Curved New Flyer Xcelsior Panoramic Front Windshield (+X)
        // Leaves a crisp 1.4mm central vertical windshield divider post matching photo #2085!
        for (sy = [-1, 1]) {
            y0 = sy > 0 ? 0.7 : -(mb_w/2 - 3.8);
            yw = (mb_w/2 - 3.8) - 0.7;
            translate([mb_l/2 - 9.0, y0, win_z0 - 0.2])
                cube([12.0, yw, win_h - 3.2]);
        }

        // Massive Full-Width Amber LED Destination Sign Window right above split windshield!
        translate([mb_l/2 - 9.0, -(mb_w/2 - 4.0), mb_z_win_top - 3.4])
            cube([12.0, mb_w - 8.0, 2.8]);

        // Rear Transit Window (-X)
        translate([-mb_l/2 - 2.0, -mb_w/2 + 4.8, win_z0 + 1.2])
            cube([6.0, mb_w - 9.6, win_h - 2.4]);
    }
}

// =============================================================================
// 5. XCELSIOR XDE40 WHITE UPPER FRIEZE + SCULPTED HYBRID ROOF FAIRING (Matte White PLA!)
//    Signature full-length rounded rooftop hybrid battery/HVAC shroud matching #2085 photo!
// =============================================================================
module mbta_bus_roof_white() {
    difference() {
        union() {
            // 1. White Upper Side Frieze Band above windows (Z = 28.6 .. 32.8mm — exact match to photo!)
            hull() {
                translate([0, 0, mb_z_win_top])
                    linear_extrude(height=1.6)
                        mb_plan_2d(mb_l - 1.2, mb_w - 1.2, mb_r_rear, mb_r_front, 2.6);
                translate([0, 0, mb_z_roof - 0.5])
                    linear_extrude(height=0.5)
                        mb_plan_2d(mb_l - 4.4, mb_w - 4.4, mb_r_rear, mb_r_front, 4.2);
            }

            // 2. ICONIC NEW FLYER XCELSIOR XDE40 FULL-LENGTH SCULPTED ROOFTOP HYBRID FAIRING!
            //    Multi-section smoothly sloped aerodynamic nose dome sweeping continuously to the rear!
            hull() {
                // Base footprint hugging the white roof deck (Z = 32.3mm)
                translate([0, 0, mb_z_roof - 0.5]) linear_extrude(0.4) hull() {
                    translate([38.5, 0]) circle(r=10.6, $fn=32);
                    translate([-63.5, -10.6]) square([102.0, 21.2]);
                }
                // Mid-height smooth aerodynamic contour curving back from roof brow (Z = 35.0mm)
                translate([0, 0, mb_z_roof + 2.2]) linear_extrude(0.4) hull() {
                    translate([32.5, 0]) circle(r=9.2, $fn=32);
                    translate([-62.5, -9.2]) square([95.0, 18.4]);
                }
                // Upper tapered shoulder (Z = 37.1mm)
                translate([0, 0, mb_z_roof + 4.3]) linear_extrude(0.3) hull() {
                    translate([24.5, 0]) circle(r=7.0, $fn=32);
                    translate([-60.8, -7.0]) square([85.3, 14.0]);
                }
                // Soft aerodynamic top crown ridge (Z = 37.8mm)
                translate([0, 0, mb_z_roof + 4.8]) linear_extrude(0.2) hull() {
                    translate([21.5, 0]) circle(r=5.2, $fn=32);
                    translate([-59.5, -5.2]) square([81.0, 10.4]);
                }
            }
        }

        // Hollow underside ceiling recess (leaves room for internal 5V warm-white LED strip!)
        translate([0, 0, mb_z_win_top - 0.2])
            linear_extrude(height=2.8)
                mb_plan_2d(mb_l - 8.0, mb_w - 8.0, 1.4, 2.4, 3.0);

        // Recessed top HVAC & hybrid battery cooling fan grilles along the fairing crown
        for (fx = [-44.0, -26.0, -8.0, 10.0]) {
            translate([fx - 5.5, -4.0, mb_z_roof + 4.3])
                cube([11.0, 8.0, 1.2]);
        }
    }
}

// =============================================================================
// 6. TRANSLUCENT CABIN & DESTINATION LIGHT DIFFUSER LINER (Matte White PLA — 0.6mm thin!)
// =============================================================================
module mbta_bus_diffuser_white() {
    d_h = (mb_z_win_top - mb_z_yel0) - 1.0;
    difference() {
        linear_extrude(height=d_h)
            mb_plan_2d(mb_l - 2*mb_wall - 2.0, mb_w - 2*mb_wall - 1.8, 1.4, 2.4, 2.6);
        translate([0, 0, -0.2])
            linear_extrude(height=d_h + 0.4)
                mb_plan_2d(mb_l - 2*mb_wall - 3.2, mb_w - 2*mb_wall - 3.0, 1.0, 2.0, 2.6);
    }
}

// =============================================================================
// CLI EXPORT SELECTOR (All parts translated flat onto Z=0 -> ZERO supports on Prusa MINI+!)
// =============================================================================
part = "none";
if (part == "mbta_bus_chassis")       mbta_bus_chassis_black();
if (part == "mbta_bus_lower_white")   translate([0, 0, -mb_z_skirt])   mbta_bus_lower_white();
if (part == "mbta_bus_stripe_yellow") translate([0, 0, -mb_z_yel0])    mbta_bus_stripe_yellow();
if (part == "mbta_bus_upper_black")   translate([0, 0, -mb_z_yel1])    mbta_bus_upper_black();
if (part == "mbta_bus_roof_white")    translate([0, 0, -mb_z_win_top]) mbta_bus_roof_white();
if (part == "mbta_bus_diffuser")      mbta_bus_diffuser_white();
