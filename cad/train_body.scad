// =============================================================================
// MBTA Green Line Kinki Sharyo Type 7 (#3656) — 1:64 Photorealistic Body CAD
// Matched directly to real Boston car #3656 (v3.0 — Curved Streamlined Edition!)
// Single-Extruder Click-Together Multi-Color System for Prusa MINI+
//
// Photo-Exact #3656 Color Stack (Zero Painting Needed!):
//   1. MBTA GREEN (#00843D)   : Full Lower Body & Rounded Cab Nose (Z = 10.2 .. 28.0) + Wreath
//   2. CRISP WHITE            : Raked Window Band, Asymmetric Doors & Split Windshield (Z = 28.0 .. 43.2) + Diffusers
//   3. SILVER / LIGHT GRAY    : Smoothly Arched Streamlined Roof, Forehead Brow & HVAC Pods (Z = 43.2 .. 51.2+)
//   4. DARK CHARCOAL / BLACK  : Snap-in Destination Sign Pods (x2), Ribbed Anti-Climber Bumpers & Couplers (x2),
//                               Slanted Roof Louver Panels (x2), Single-Arm Z-Pantograph, Arched Bellows,
//                               HVAC Speed Knob, Bogies, Chassis, Wheels & Track!
//   5. RED (Optional <1g)     : Holiday Wreath Bow
// =============================================================================
include <params.scad>;

// =============================================================================
// SHARED SCULPTURAL GEOMETRY HELPERS (Rounded Wrap-Around Corners + Arched Roof)
// =============================================================================

// 2D Horizontal Plan Footprint at a given length L, width W, and front corner radius R
// X = 0 is the articulated (inner) end; X = L is the rounded cab nose!
module section_plan_2d(l=sec_len, w=car_w, r=nose_corner_r) {
    hw = w / 2;
    rr = min(r, hw - 0.5);
    hull() {
        translate([0, -hw]) square([l - rr, w]);
        translate([l - rr, -(hw - rr)]) circle(r=rr);
        translate([l - rr,  (hw - rr)]) circle(r=rr);
    }
}

// Smoothly raked outer shell between z0 (length l0, width w0) and z1 (length l1, width w1)
module lofted_band_solid(z0, z1, l0, l1, w0, w1, r0=nose_corner_r, r1=nose_corner_r) {
    hull() {
        translate([0, 0, z0])
            linear_extrude(height=0.05)
                section_plan_2d(l=l0, w=w0, r=r0);
        translate([0, 0, z1 - 0.05])
            linear_extrude(height=0.05)
                section_plan_2d(l=l1, w=w1, r=r1);
    }
}

// Hollow lofted shell (open articulated end at X = 0!)
module lofted_band_hollow(z0, z1, l0, l1, w0, w1, wall=wall_t, r0=nose_corner_r, r1=nose_corner_r) {
    difference() {
        lofted_band_solid(z0, z1, l0, l1, w0, w1, r0, r1);
        translate([-1.0, 0, 0])
            lofted_band_solid(z0 - 0.5, z1 + 0.5,
                              l0 - wall + 1.0, l1 - wall + 1.0,
                              w0 - 2*wall, w1 - 2*wall,
                              max(1.2, r0 - wall), max(1.2, r1 - wall));
    }
}

// Registration lip running along the wall centerline of a section_plan_2d
module registration_lip_plan(l, w, r, h=lip_h, clearance=0) {
    outer_w = w - 2*(wall_t/2 - 0.45) + 2*clearance;
    inner_w = w - 2*(wall_t/2 + 0.45) - 2*clearance;
    outer_l = l - (wall_t/2 - 0.45) + clearance;
    inner_l = l - (wall_t/2 + 0.45) - clearance;
    difference() {
        linear_extrude(height=h)
            section_plan_2d(l=outer_l, w=outer_w, r=max(1.5, r - 0.5));
        translate([-1.0, 0, -0.5])
            linear_extrude(height=h + 1.0)
                section_plan_2d(l=inner_l + 1.0, w=inner_w, r=max(1.0, r - 1.5));
    }
}

// Rounded-corner rectangular window cutout on ONE side (side = -1 for -Y, +1 for +Y, 0 for both!)
module side_window_cut(cx, cz, w, h, r=1.5, side=0, depth=12.0) {
    if (side == 0) {
        translate([cx, 0, cz])
            rotate([90, 0, 0])
                linear_extrude(height=car_w + 6, center=true)
                    offset(r=r) square([w - 2*r, h - 2*r], center=true);
    } else {
        translate([cx, side * (car_w/2 - depth/2 + 2.0), cz])
            rotate([90, 0, 0])
                linear_extrude(height=depth, center=true)
                    offset(r=r) square([w - 2*r, h - 2*r], center=true);
    }
}

// =============================================================================
// 1. MBTA GREEN FULL LOWER BODY (Z = 10.2 .. 28.0 mm — Photo-Exact #3656!)
//    Asymmetric Left (-Y) / Right (+Y) doors -> 180-deg rotation makes Car B photo-exact!
// =============================================================================
module body_green_lower(is_car_b=false) {
    // Note: Only difference between Car A & Car B is Car B's rear USB-C cutout!
    difference() {
        union() {
            // Main hollow MBTA Green lower shell with rounded wrap-around nose corners!
            lofted_band_hollow(z_skirt_bot, z_green_top, sec_len, sec_len, car_w, car_w, wall_t);

            // Subtle stainless/molded horizontal beltline rub-rail right below white transition (Z=27.2)
            translate([0, 0, z_green_top - 0.9])
                difference() {
                    linear_extrude(height=0.8) section_plan_2d(sec_len + 0.35, car_w + 0.7, nose_corner_r + 0.35);
                    translate([-1, 0, -0.5])
                        linear_extrude(height=2.0) section_plan_2d(sec_len - wall_t + 1, car_w - 2*wall_t, nose_corner_r - wall_t);
                }

            // Iconic #3656 Vertically Stacked Twin Round Light Pod Bezels (Front Nose!)
            for (sy = [-1, 1]) {
                // Upper Red Marker / Taillight Pod (Z = 22.8mm)
                translate([sec_len - 1.0, sy * 14.8, 22.8])
                    rotate([0, 90, 0]) cylinder(d=4.4, h=1.8);
                // Lower Main Headlight Pod (Z = 18.0mm -> 3mm LED!)
                translate([sec_len - 1.0, sy * 14.8, 18.0])
                    rotate([0, 90, 0]) cylinder(d=4.8, h=1.8);
            }

            // Embossed side 'T' roundel medallion on both sides (just below beltline!)
            // On -Y (cab-window side): below quarter window at X = 112.5mm
            translate([112.5, -car_w/2, 23.8]) rotate([90, 0, 0]) cylinder(d=5.8, h=0.5, center=true);
            // On +Y (front-door side): right ahead of 3-pane window bank at X = 112.5mm
            translate([112.5,  car_w/2, 23.8]) rotate([90, 0, 0]) cylinder(d=5.8, h=0.5, center=true);

            // Subtle vertical bi-fold door center leaf ribs on both center doors (X=31..52) + right front door (X=122..142)
            for (sy = [-1, 1]) {
                for (dx = [31.5, 36.5, 41.5, 46.5, 51.5]) {
                    translate([dx - 0.3, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.35, z_skirt_bot + 1.0])
                        cube([0.6, 0.45, z_green_top - z_skirt_bot - 1.8]);
                }
            }
            for (dx = [122.5, 127.5, 132.5, 137.5, 142.5]) {
                translate([dx - 0.3, car_w/2 - 0.1, z_skirt_bot + 1.0])
                    cube([0.6, 0.45, z_green_top - z_skirt_bot - 1.8]);
            }

            // Top interlocking registration ridge (clicks straight into White Window Band!)
            translate([0, 0, z_green_top - 0.05])
                registration_lip_plan(sec_len, car_w, nose_corner_r, h=lip_h, clearance=0);

            // Internal M3 chassis retention bosses (4 corners matching chassis_car_a / chassis_car_b)
            for (mx = [15.0, sec_len - 11.0])
                for (my = [-13.5, 13.5])
                    translate([mx, my, z_skirt_bot])
                        cylinder(d=6.2, h=4.8);
        }

        // Authentic Vertical Side Air-Intake Louver Grille beneath the 'T' roundel (-Y side, X=109..116, Z=14..20)!
        for (lz = [14.6:1.0:19.6]) {
            translate([109.5, -car_w/2 - 0.5, lz]) cube([6.0, 1.1, 0.5]);
        }

        // Subtle vertical body-panel seam grooves (adds crisp scale realism!)
        for (sx = [29.0, 54.0, 106.5]) {
            for (sy = [-1, 1]) {
                translate([sx - 0.25, sy > 0 ? car_w/2 - 0.35 : -car_w/2 - 0.25, z_skirt_bot + 1.0])
                    cube([0.5, 0.6, z_green_top - z_skirt_bot - 2.0]);
            }
        }

        // Bogie Wheel-Arch Cutouts (clean rectangular transit cutouts like #3656!)
        // Front/Rear bogie (pivot at local X = 110 - 7 = 103mm -> cutout X = 73 .. 135mm)
        translate([73.0, -car_w/2 - 2.0, z_skirt_bot - 0.5])
            cube([62.0, car_w + 4.0, 5.2]);
        // Center Jacobs bogie clearance at articulated end (X = 0 .. 22mm)
        translate([-1.0, -car_w/2 - 2.0, z_skirt_bot - 0.5])
            cube([23.0, car_w + 4.0, 4.8]);

        // Recessed Front Bottom Slot for Snap-In Dark Charcoal Ribbed Anti-Climber Bumper!
        translate([sec_len - 2.5, -17.5, z_skirt_bot - 0.5])
            cube([4.0, 35.0, 4.4]);

        // Headlight / Taillight Bores
        for (sy = [-1, 1]) {
            // Lower pod: 3mm LED through-bore!
            translate([sec_len - 5.0, sy * 14.8, 18.0])
                rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=9.0);
            // Upper red marker pod: realistic lens dimple (or drill through if adding 2nd LED!)
            translate([sec_len - 0.2, sy * 14.8, 22.8])
                rotate([0, 90, 0]) cylinder(d=2.6, h=2.0);
        }

        // M3 Chassis retention screw holes
        for (mx = [15.0, sec_len - 11.0])
            for (my = [-13.5, 13.5])
                translate([mx, my, z_skirt_bot - 0.5])
                    cylinder(d=2.7, h=6.0);

        // Car B ONLY: Discreet USB-C charging port slot right above rear bumper!
        if (is_car_b) {
            translate([sec_len - 5.0, -usbc_w/2, 14.8])
                cube([9.0, usbc_w, usbc_h]);
        }
    }
}

// =============================================================================
// 2. CRISP WHITE RAKED UPPER WINDOW BAND (Z = 28.0 .. 43.2 mm — Print 2x!)
//    180-deg rotationally symmetric -> Car A & Car B match #3656 photo on BOTH sides!
// =============================================================================
module body_white_upper() {
    l_bot = sec_len;               // 150.0mm at beltline Z=28.0
    l_top = sec_len - nose_rake_x; // 147.4mm at cantrail Z=43.2 (sleek 7-deg windshield rake!)
    w_bot = car_w;                 // 42.0mm
    w_top = car_w_roof;            // 40.6mm (subtle aerodynamic inward lean!)

    win_cz = 35.6;
    win_h  = 11.4; // Generous panoramic Type 7 windows!

    union() {
        difference() {
            union() {
                // Smoothly raked & tapered hollow White Window Band!
                lofted_band_hollow(z_green_top, z_white_top, l_bot, l_top, w_bot, w_top, wall_t);

                // Top interlocking registration ridge (clicks straight into Curved Silver Roof!)
                translate([0, 0, z_white_top - 0.05])
                    registration_lip_plan(l_top, w_top, nose_corner_r, h=lip_h, clearance=0);

                // Internal diffuser retainer ledges (holds 0.6mm white translucent diffuser strips!)
                for (sy = [-1, 1]) {
                    translate([8.0, sy > 0 ? car_inner_w/2 - 1.3 : -car_inner_w/2, z_green_top + 1.8])
                        cube([132.0, 1.3, 1.2]);
                }

                // Subtle vertical door trim mullions on center bi-fold doors + right front door
                for (sy = [-1, 1]) {
                    for (dx = [31.5, 41.5, 51.5]) {
                        translate([dx - 0.3, sy > 0 ? w_bot/2 - 0.4 : -w_bot/2 - 0.1, z_green_top + 0.5])
                            cube([0.6, 0.5, z_white_top - z_green_top - 1.0]);
                    }
                }
                for (dx = [122.5, 132.5, 142.5]) {
                    translate([dx - 0.3, w_bot/2 - 0.4, z_green_top + 0.5])
                        cube([0.6, 0.5, z_white_top - z_green_top - 1.0]);
                }
            }

            // Bottom interlocking groove (clicks snugly onto MBTA Green Lower Body!)
            translate([0, 0, z_green_top - 0.1])
                registration_lip_plan(l_bot, w_bot, nose_corner_r, h=lip_h + 0.35, clearance=tol_snap/2);

            // --- COMMON WINDOWS ON BOTH SIDES (Rear + Center Bi-Fold Door + 3-Pane Bank!) ---
            // 1. Single Rear Window next to center bellows (X = 11 .. 25mm)
            side_window_cut(18.0, win_cz, 13.5, win_h, r=1.5, side=0);

            // 2. Center Twin Bi-Fold Boarding Door narrow tall panes (X = 31..52mm, 4 vertical panels!)
            for (dx = [34.2, 39.0, 44.0, 48.8]) {
                side_window_cut(dx, win_cz - 0.4, 3.2, win_h + 0.8, r=0.8, side=0);
            }

            // 3. 3-Pane Main Passenger Window Bank (X = 57..104mm — iconic #3656 trio!)
            for (cx = [64.5, 80.5, 96.5]) {
                side_window_cut(cx, win_cz, 14.2, win_h, r=1.5, side=0);
            }

            // --- ASYMMETRIC CAB ZONE (PHOTO-EXACT #3656!) ---
            // LEFT/VIEWER SIDE of Car A (-Y): Narrow Quarter-Window + Wide Operator Cab Window!
            side_window_cut(112.5, win_cz,  5.5, win_h, r=1.1, side=-1);
            side_window_cut(130.5, win_cz, 19.5, win_h, r=1.8, side=-1);

            // RIGHT SIDE of Car A (+Y, becomes viewer side of Car B when rotated 180 deg!):
            // Front Cab Bi-Fold Boarding Door (4 narrow vertical glass panes!)
            for (dx = [125.2, 130.0, 135.0, 139.8]) {
                side_window_cut(dx, win_cz - 0.4, 3.2, win_h + 0.8, r=0.8, side=1);
            }

            // --- ICONIC #3656 RAKED SPLIT DUAL FRONT WINDSHIELDS! ---
            // Cut perpendicular to the 7-deg raked nose with rounded outer corners & crisp center V-post!
            for (sy = [-1, 1]) {
                translate([l_bot - 1.2, sy * 8.6, 35.2])
                    rotate([0, -7, 0])
                        rotate([0, 90, 0])
                            linear_extrude(height=12.0, center=true)
                                offset(r=1.6)
                                    square([10.6 - 3.2, 13.6 - 3.2], center=true);
            }

            // Subtle recessed dark-gasket reveal groove around all main passenger & cab windows (0.45mm!)
            for (cx = [18.0, 64.5, 80.5, 96.5]) {
                for (sy = [-1, 1]) {
                    side_window_cut(cx, win_cz, 15.2, win_h + 1.0, r=1.8, side=sy, depth=0.9);
                }
            }
            side_window_cut(130.5, win_cz, 20.6, win_h + 1.0, r=2.1, side=-1, depth=0.9);
        }

        // --- ADDED AFTER WINDOW CUTOUTS FOR RAZOR-CRISP SCALE DETAIL! ---
        // 1. Operator Cab Window vertical sliding-sash divider bar (-Y side at X=130.5)
        translate([130.0, -(w_bot/2 - 1.4), win_cz - win_h/2 - 0.2])
            cube([1.1, 1.2, win_h + 0.4]);

        // 2. Authentic #3656 TOP-MOUNTED Twin Downward-Sweeping Windshield Wipers!
        for (sy = [-1, 1]) {
            // Left & right wipers anchored at upper outer corners, sweeping down-inward across raked glass!
            hull() {
                translate([l_top - 0.6, sy * 12.2, 40.4]) rotate([0, 90, 0]) cylinder(d=1.0, h=1.0);
                translate([l_bot - 1.8, sy *  7.2, 31.8]) rotate([0, 90, 0]) cylinder(d=0.8, h=1.0);
            }
        }
    }
}

// =============================================================================
// 3. SMOOTHLY ARCHED SILVER-GRAY STREAMLINED ROOF & HVAC PODS (Z = 43.2 .. 51.2+)
//    Curved cantrails + rounded forehead brow + snap-in Destination Sign Pod!
// =============================================================================
module arched_roof_solid(inset=0) {
    // Multi-slice smooth curved arch from Z = z_white_top (43.2) to z_roof_top (51.2)!
    // Rounds BOTH the left/right cantrails AND the front forehead brow smoothly like #3656!
    l_base = sec_len - nose_rake_x; // 147.4mm
    w_base = car_w_roof;            // 40.6mm
    h_arch = z_roof_top - z_white_top; // 8.0mm

    // 7-slice quarter-ellipse loft for silky smooth rounded roof silhouette!
    steps = [
        [0.00, 0.00, 0.00],
        [0.20, 0.25, 0.35],
        [0.42, 0.85, 1.05],
        [0.64, 2.00, 2.20],
        [0.82, 3.80, 3.90],
        [0.94, 6.20, 5.80],
        [1.00, 8.80, 7.20]
    ];

    for (i = [0 : len(steps) - 2]) {
        s0 = steps[i];
        s1 = steps[i + 1];
        hull() {
            translate([0, 0, z_white_top + s0[0] * h_arch])
                linear_extrude(height=0.08)
                    section_plan_2d(l=l_base - s0[2] - inset,
                                    w=w_base - 2*s0[1] - 2*inset,
                                    r=max(1.2, nose_corner_r - s0[1]*0.35));
            translate([0, 0, z_white_top + s1[0] * h_arch])
                linear_extrude(height=0.08)
                    section_plan_2d(l=l_base - s1[2] - inset,
                                    w=w_base - 2*s1[1] - 2*inset,
                                    r=max(1.2, nose_corner_r - s1[1]*0.35));
        }
    }
}

module roof_silver_type7(is_car_b=false) {
    l_base = sec_len - nose_rake_x; // 147.4mm
    w_base = car_w_roof;
    // Local X of PWM knob in Car B: X_world = -52 -> X_local = 52 - sec_x_start = 45.0mm!
    pwm_x_local = -pwm_knob_x - sec_x_start; // 45.0mm

    difference() {
        union() {
            // 1. Smoothly Arched Streamlined Silver-Gray Roof Shell!
            arched_roof_solid(inset=0);

            // 2. Downward snap-fit retention tabs (click inside White Window Band!)
            for (tx = [24.0, 76.0, 126.0]) {
                for (sy = [-1, 1]) {
                    translate([tx - 6.0, sy > 0 ? w_base/2 - wall_t - 1.8 - tol_snap : -(w_base/2 - wall_t) + tol_snap, z_white_top - 2.4])
                        cube([12.0, 1.8, 2.6]);
                }
            }

            // 3. Underside 3mm LED Ceiling Mount Clips (2 per car for warm Christmas cabin glow!)
            for (lx = [45.0, 108.0]) {
                translate([lx - 3.0, -4.5, z_white_top - 2.2])
                    cube([6.0, 9.0, 5.0]);
            }

            // 4. Authentic #3656 Rooftop Silver Equipment Pods (matched directly to image.jpeg!)
            if (!is_car_b) {
                // Car A Front Heavy-Duty HVAC Condenser Box (X = 88..134mm) with circular fan rings!
                translate([88.0, -11.5, z_roof_top - 1.2]) cube([46.0, 23.0, 4.4]);
                // Front angled screen cowl on HVAC box
                hull() {
                    translate([134.0, -10.5, z_roof_top - 1.0]) cube([0.5, 21.0, 4.2]);
                    translate([138.0, -9.5,  z_roof_top - 1.0]) cube([0.5, 19.0, 1.2]);
                }
                // Twin circular condenser fan shrouds on top of front HVAC pod!
                for (fx = [100.0, 120.0]) {
                    translate([fx, 0, z_roof_top + 3.0]) cylinder(d=14.0, h=1.4);
                }
                // Mid-roof Single-Arm Z-Pantograph Base Platform (X = 48..76mm)
                translate([48.0, -10.0, z_roof_top - 1.0]) cube([28.0, 20.0, 2.2]);
                // Rear auxiliary resistor box near center bellows (X = 8..40mm)
                translate([8.0, -10.0, z_roof_top - 1.0]) cube([32.0, 20.0, 3.0]);
            } else {
                // Car B: Front/Mid HVAC Shroud at X = 25..65mm (houses disguised PWM Speed Knob at X=45!)
                translate([25.0, -12.0, z_roof_top - 1.2]) cube([40.0, 24.0, 4.4]);
                // Rear Heavy-Duty HVAC Box (X = 86..134mm) mirroring Car A's silhouette!
                translate([86.0, -11.5, z_roof_top - 1.2]) cube([48.0, 23.0, 4.4]);
                hull() {
                    translate([134.0, -10.5, z_roof_top - 1.0]) cube([0.5, 21.0, 4.2]);
                    translate([138.0, -9.5,  z_roof_top - 1.0]) cube([0.5, 19.0, 1.2]);
                }
                for (fx = [100.0, 120.0]) {
                    translate([fx, 0, z_roof_top + 3.0]) cylinder(d=14.0, h=1.4);
                }
            }

            // Internal destination-sign paper card retainer guides behind front brow!
            for (sy = [-1, 1]) {
                translate([l_base - 6.8, sy > 0 ? 11.2 : -13.0, z_white_top + 0.4])
                    cube([2.0, 1.8, 5.4]);
            }
        }

        // Hollow arched underside ceiling pocket (gives generous headroom for TT motor & PWM!)
        translate([-1.0, 0, -0.2])
            arched_roof_solid(inset=2.6);

        // Bottom interlocking groove (clicks onto White Window Band!)
        translate([0, 0, z_white_top - 0.1])
            registration_lip_plan(l_base, w_base, nose_corner_r, h=lip_h + 0.35, clearance=tol_snap/2);

        // Front Forehead Recessed Socket for Snap-In Dark Charcoal Curved Destination Sign Pod!
        translate([l_base - 4.8, 0, z_white_top + 2.7])
            rotate([0, 90, 0])
                linear_extrude(height=10.0, center=true)
                    offset(r=1.8)
                        square([4.6 + tol_snap - 3.6, 25.0 + tol_snap - 3.6], center=true);
        // Through-window behind sign pod so warm cabin LEDs backlight 'D RIVERSIDE' / 'NORTH POLE EXP'!
        translate([l_base - 6.0, -10.5, z_white_top + 1.0])
            cube([12.0, 21.0, 3.6]);

        // Recessed fan hollows on top of circular HVAC shrouds
        for (fx = [100.0, 120.0]) {
            translate([fx, 0, z_roof_top + 3.5]) cylinder(d=11.0, h=1.5);
        }

        // 3mm Cabin LED bores
        for (lx = [45.0, 108.0]) {
            translate([lx - 4.0, 0, z_white_top - 0.2])
                rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=8.0);
        }

        // Snap-in slot for Signature Slanted Dark-Gray Roof Louver Panel (at X = 76mm on Car A, 72mm on Car B!)
        px_panel = is_car_b ? 72.0 : 77.0;
        translate([px_panel, -9.5, z_roof_top - 0.2])
            cube([4.0 + tol_snap, 19.0 + tol_snap, 2.5]);

        if (!is_car_b) {
            // Single-Arm Z-Pantograph mounting socket (at X = 60mm, Y = 0)
            translate([60.0 - 4.5, -5.5, z_roof_top - 0.2])
                cube([9.0 + tol_snap, 11.0 + tol_snap, 2.6]);
        } else {
            // PWM Controller Potentiometer Shaft Hole (X = 45.0mm, Y = 0)
            translate([pwm_x_local, 0, z_white_top - 1.0])
                cylinder(d=pwm_shaft_d, h=16.0);
            // Recessed circular well for disguised HVAC Fan Speed Knob!
            translate([pwm_x_local, 0, z_roof_top + 1.8])
                cylinder(d=18.5, h=4.0);
        }
    }
}

// =============================================================================
// 4. DARK CHARCOAL SNAP-IN TRIM PARTS (Prints Flat, Zero Supports!)
// =============================================================================

// 4A. Iconic #3656 Curved Dark Destination Sign Pod (Clicks into Silver Roof Brow — Print 2x!)
module sign_bezel_dark_gray() {
    // Printed flat back-down on build plate!
    difference() {
        union() {
            // Outer rounded-pill dark charcoal housing (24.8 x 4.5 mm)
            linear_extrude(height=3.6)
                offset(r=1.7)
                    square([24.8 - 3.4, 4.5 - 3.4], center=true);
        }
        // Central backlit destination sign cutout (17.8 x 2.8 mm)
        translate([0, 0, -0.5])
            linear_extrude(height=5.0)
                offset(r=0.5)
                    square([17.8 - 1.0, 2.8 - 1.0], center=true);
        // 4 tiny corner marker dot dimples flanking the sign (just like #3656 in image.jpeg!)
        for (sx = [-1, 1])
            for (sy = [-1, 1])
                translate([sx * 10.6, sy * 1.15, 2.6])
                    cylinder(d=1.1, h=1.5);
    }
}

// 4B. Lower Ribbed Anti-Climber Bumper + Tomlinson Coupler (Clicks into Green Nose — Print 2x!)
module bumper_dark_gray() {
    // Printed flat back-down!
    union() {
        // Rear snap-in tongue fitting Green Lower Body slot (34.6 x 4.0mm)
        translate([-17.2, -2.0, 0]) cube([34.4, 4.0, 2.2]);
        // Protruding curved-end bumper beam with 3 crisp anti-climber ribs!
        translate([-17.6, -2.1, 2.0]) cube([35.2, 4.2, 1.6]);
        for (ry = [-1.4, 0.0, 1.4]) {
            translate([-16.8, ry - 0.3, 3.4]) cube([33.6, 0.6, 0.65]);
        }
        // Center Tomlinson Mechanical Coupler box hanging cleanly below bumper!
        translate([-4.4, -4.4, 0.8]) cube([8.8, 3.0, 4.2]);
        translate([-3.4, -4.1, 4.6]) cube([6.8, 2.4, 1.2]);
    }
}

// 4C. Signature Slanted Dark-Gray Roof Louver/Solar Panel (Print 2x, clicks onto roof!)
module roof_panel_dark_gray() {
    // Angled 38-deg louvered roof panel seen right next to the pantograph in image.jpeg!
    union() {
        // Snap-in base foot (3.8 x 18.8 mm)
        translate([-1.9, -9.4, 0]) cube([3.8, 18.8, 2.0]);
        // Slanted louvered housing
        translate([0, 0, 2.0])
            rotate([0, 38, 0]) {
                translate([-6.0, -9.8, 0]) cube([12.0, 19.6, 1.4]);
                for (rx = [-4.5:2.2:4.5]) {
                    translate([rx, -9.0, 1.3]) cube([1.0, 18.0, 0.6]);
                }
            }
    }
}

// 4D. Disguised Rooftop Circular HVAC Fan Speed Knob (fits 6mm 1803BK shaft!)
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

// 4E. Authentic #3656 Single-Arm Z-Pantograph (Prints Flat, Zero Supports!)
module pantograph_z_arm() {
    t = 2.4;
    union() {
        translate([-4.4, -2.0, 0]) cube([8.8, 4.0, 10.6]);
        // Lower boom leaning backward-upward
        hull() {
            translate([-2.0, 1.5, 4.1]) cylinder(d=2.4, h=t);
            translate([-14.5, 9.5, 4.1]) cylinder(d=2.4, h=t);
        }
        // Stabilizer tension rod
        hull() {
            translate([2.5, 1.5, 4.4]) cylinder(d=1.4, h=t - 0.6);
            translate([-11.0, 9.5, 4.4]) cylinder(d=1.4, h=t - 0.6);
        }
        // Upper twin Z-arm leaning forward-upward to collector shoe
        for (dz = [2.2, 6.2]) {
            hull() {
                translate([-14.5, 9.5, dz]) cylinder(d=2.0, h=2.0);
                translate([  2.5, 17.5, dz]) cylinder(d=2.0, h=2.0);
            }
        }
        translate([-14.5, 9.5, 2.0]) cylinder(d=2.8, h=6.4);
        translate([  2.5, 17.5, 2.0]) cylinder(d=2.4, h=6.4);
        translate([  1.2, 17.2, 3.8]) cube([2.6, 2.4, 2.8]);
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
// 5. TRANSLUCENT WINDOW DIFFUSERS & SNAP-ON HOLIDAY WREATH
// =============================================================================
module window_diffuser_strip() { cube([130.0, 12.0, 0.6]); }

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

// --- Printable Pre-Oriented Wrappers (Flat on Z=0!) ---
module body_green_car_a_printable() { translate([0, 0, -z_skirt_bot]) body_green_lower(is_car_b=false); }
module body_green_car_b_printable() { translate([0, 0, -z_skirt_bot]) body_green_lower(is_car_b=true); }
module body_white_upper_printable() { translate([0, 0, -z_green_top]) body_white_upper(); }
module roof_silver_car_a_printable(){ translate([0, 0, -(z_white_top - 2.4)]) roof_silver_type7(is_car_b=false); }
module roof_silver_car_b_printable(){ translate([0, 0, -(z_white_top - 2.4)]) roof_silver_type7(is_car_b=true); }

// --- CLI Export Selector ---
part = "none";
if (part == "body_green_car_a")         body_green_car_a_printable();
if (part == "body_green_car_b")         body_green_car_b_printable();
if (part == "body_white_upper")         body_white_upper_printable();
if (part == "roof_silver_car_a")        roof_silver_car_a_printable();
if (part == "roof_silver_car_b")        roof_silver_car_b_printable();
if (part == "sign_bezel_dark_gray")     sign_bezel_dark_gray();
if (part == "bumper_dark_gray")         bumper_dark_gray();
if (part == "roof_panel_dark_gray")     roof_panel_dark_gray();
if (part == "hvac_speed_knob")          hvac_speed_knob();
if (part == "pantograph_z_arm")         pantograph_z_arm();
if (part == "pantograph_shoe")          pantograph_shoe();
if (part == "window_diffuser_strip")    window_diffuser_strip();
if (part == "christmas_wreath_green")   christmas_wreath_green();
if (part == "christmas_wreath_bow_red") christmas_wreath_bow_red();
