// =============================================================================
// MBTA Green Line Kinki Sharyo Type 7 (#3656) — 1:64 Photorealistic Body CAD
// Matched directly to real Boston car #3656 (v3.1 — Museum-Grade Realism!)
// Single-Extruder Click-Together Multi-Color System for Prusa MINI+
//
// Photo-Exact #3656 Color Stack (Zero Painting Needed!):
//   1. MBTA GREEN (#00843D)   : Full Lower Body & Rounded Cab Nose (Z = 10.2 .. 26.8) + Wreath
//   2. CRISP WHITE            : Tall Panoramic Window Band, Split Windshield & Wipers (Z = 26.8 .. 43.0) + Diffusers
//   3. SILVER / LIGHT GRAY    : Sleek Arched Streamlined Roof, Brow Collar & Detailed HVAC Pods (Z = 43.0 .. 50.4+)
//   4. DARK CHARCOAL / BLACK  : Curved Destination Sign Pods (x2), Full-Width Curved Anti-Climber Bumpers +
//                               Couplers + Pilot Mask (x2), Slanted Roof Louver Panels (x2), Tall Z-Pantograph,
//                               8-Pleat Arched Bellows, HVAC Speed Knob, Optional Cab Mirrors (x4), Bogies & Track!
//   5. RED (Optional <1g)     : Holiday Wreath Bow
// =============================================================================
include <params.scad>;

// =============================================================================
// SHARED SCULPTURAL GEOMETRY HELPERS (Rounded Wrap-Around Corners + Arched Roof)
// =============================================================================

module section_plan_2d(l=sec_len, w=car_w, r=nose_corner_r) {
    hw = w / 2;
    rr = min(r, hw - 0.5);
    hull() {
        translate([0, -hw]) square([l - rr, w]);
        translate([l - rr, -(hw - rr)]) circle(r=rr);
        translate([l - rr,  (hw - rr)]) circle(r=rr);
    }
}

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
// 1. MBTA GREEN FULL LOWER BODY (Z = 10.2 .. 26.8 mm — Photo-Exact #3656!)
//    Asymmetric Left (-Y) / Right (+Y) doors -> 180-deg rotation makes Car B photo-exact!
// =============================================================================
module body_green_lower(is_car_b=false) {
    difference() {
        union() {
            // Main hollow MBTA Green lower shell with rounded wrap-around nose corners!
            lofted_band_hollow(z_skirt_bot, z_green_top, sec_len, sec_len, car_w, car_w, wall_t);

            // Crisp horizontal stainless-style beltline reveal molding (Z = z_green_top - 0.85)
            translate([0, 0, z_green_top - 0.85])
                difference() {
                    linear_extrude(height=0.75) section_plan_2d(sec_len + 0.35, car_w + 0.7, nose_corner_r + 0.35);
                    translate([-1, 0, -0.5])
                        linear_extrude(height=2.0) section_plan_2d(sec_len - wall_t + 1, car_w - 2*wall_t, nose_corner_r - wall_t);
                }

            // Crisp lower skirt trim molding strip (Z = z_skirt_bot + 0.6)
            translate([0, 0, z_skirt_bot + 0.6])
                difference() {
                    linear_extrude(height=0.65) section_plan_2d(sec_len + 0.25, car_w + 0.5, nose_corner_r + 0.25);
                    translate([-1, 0, -0.5])
                        linear_extrude(height=2.0) section_plan_2d(sec_len - wall_t + 1, car_w - 2*wall_t, nose_corner_r - wall_t);
                }

            // Iconic #3656 Vertically Stacked Twin Round Light Pods with Stepped Chrome-Style Trim Rings!
            for (sy = [-1, 1]) {
                // Upper Red Marker / Taillight Pod (Z = 22.0mm)
                translate([sec_len - 1.0, sy * 15.2, 22.0]) {
                    rotate([0, 90, 0]) cylinder(d=4.6, h=1.35);
                    rotate([0, 90, 0]) cylinder(d=3.7, h=1.95);
                }
                // Lower Main Headlight Pod (Z = 17.5mm -> 3mm Warm-White LED!)
                translate([sec_len - 1.0, sy * 15.2, 17.5]) {
                    rotate([0, 90, 0]) cylinder(d=4.8, h=1.35);
                    rotate([0, 90, 0]) cylinder(d=3.9, h=1.95);
                }
            }

            // Embossed side 'T' roundel medallions on both sides (just below beltline!)
            translate([112.5, -car_w/2, 22.8]) rotate([90, 0, 0]) cylinder(d=5.6, h=0.45, center=true);
            translate([112.5,  car_w/2, 22.8]) rotate([90, 0, 0]) cylinder(d=5.6, h=0.45, center=true);

            // Crisp bi-fold door leaf ribs (center doors on both sides + right front cab door)
            for (sy = [-1, 1]) {
                for (dx = [31.5, 36.5, 41.5, 46.5, 51.5]) {
                    translate([dx - 0.25, sy > 0 ? car_w/2 - 0.1 : -car_w/2 - 0.35, z_skirt_bot + 0.2])
                        cube([0.5, 0.45, z_green_top - z_skirt_bot - 1.0]);
                }
            }
            for (dx = [122.5, 127.5, 132.5, 137.5, 142.5]) {
                translate([dx - 0.25, car_w/2 - 0.1, z_skirt_bot + 0.2])
                    cube([0.5, 0.45, z_green_top - z_skirt_bot - 1.0]);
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

        // Authentic 8-Slat Fine Vertical Air-Intake Louver Grille beneath 'T' roundel (-Y side)!
        for (lz = [13.8:0.75:19.2]) {
            translate([109.5, -car_w/2 - 0.5, lz]) cube([6.0, 1.05, 0.4]);
        }

        // Authentic #3656 Sheet-Metal Recessed Side Body Panel Framing Grooves!
        // Between 'T' panel & center door (X = 55..105) + behind center door (X = 8..28) + under cab window (X = 120..145)
        for (sy = [-1, 1]) {
            // Vertical & horizontal outline seam of main center-flank green body panel (X = 56..104, Z = 13.2..24.8)
            for (sx = [56.0, 104.0]) {
                translate([sx - 0.2, sy > 0 ? car_w/2 - 0.3 : -car_w/2 - 0.25, 13.2])
                    cube([0.4, 0.55, 11.6]);
            }
            for (sz = [13.2, 24.4]) {
                translate([56.0, sy > 0 ? car_w/2 - 0.3 : -car_w/2 - 0.25, sz])
                    cube([48.0, 0.55, 0.4]);
            }
            // Rear bellows-end body panel outline (X = 8..28, Z = 13.2..24.8)
            for (sx = [8.5, 28.0]) {
                translate([sx - 0.2, sy > 0 ? car_w/2 - 0.3 : -car_w/2 - 0.25, 13.2])
                    cube([0.4, 0.55, 11.6]);
            }
            for (sz = [13.2, 24.4]) {
                translate([8.5, sy > 0 ? car_w/2 - 0.3 : -car_w/2 - 0.25, sz])
                    cube([19.5, 0.55, 0.4]);
            }
            // Vertical door frame seams
            for (sx = [30.5, 52.5]) {
                translate([sx - 0.2, sy > 0 ? car_w/2 - 0.35 : -car_w/2 - 0.25, z_skirt_bot - 0.8])
                    cube([0.4, 0.6, z_green_top - z_skirt_bot]);
            }
        }
        // Lower cab panel framing under operator window (-Y side, X = 120..144)
        for (sx = [120.0, 143.5]) {
            translate([sx - 0.2, -car_w/2 - 0.25, 14.5]) cube([0.4, 0.55, 10.2]);
        }
        translate([120.0, -car_w/2 - 0.25, 24.4]) cube([23.5, 0.55, 0.4]);

        // Bogie Wheel-Arch Cutouts (clean transit skirt notches like #3656!)
        // Front/Rear bogie (pivot at local X = 103mm -> cutout X = 75 .. 133mm, 4.6mm high)
        translate([75.0, -car_w/2 - 2.0, z_skirt_bot - 1.0])
            cube([58.0, car_w + 4.0, 5.4]);
        // Center Jacobs bogie clearance at articulated end (X = 0 .. 20mm)
        translate([-1.0, -car_w/2 - 2.0, z_skirt_bot - 1.0])
            cube([21.0, car_w + 4.0, 5.0]);

        // Recessed Front Bottom Slot for Full-Width Snap-In Dark Charcoal Anti-Climber Bumper!
        translate([sec_len - 2.5, -18.4, z_skirt_bot - 1.0])
            cube([4.0, 36.8, 4.6]);

        // Headlight / Taillight Bores
        for (sy = [-1, 1]) {
            // Lower pod: 3mm LED through-bore!
            translate([sec_len - 5.0, sy * 15.2, 17.5])
                rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=9.5);
            // Upper red marker pod: recessed lens cup
            translate([sec_len - 0.1, sy * 15.2, 22.0])
                rotate([0, 90, 0]) cylinder(d=2.6, h=2.0);
        }

        // M3 Chassis retention screw holes
        for (mx = [15.0, sec_len - 11.0])
            for (my = [-13.5, 13.5])
                translate([mx, my, z_skirt_bot - 0.5])
                    cylinder(d=2.7, h=6.0);

        // Car B ONLY: Discreet USB-C charging port slot right above rear bumper!
        if (is_car_b) {
            translate([sec_len - 5.0, -usbc_w/2, 14.5])
                cube([9.0, usbc_w, usbc_h]);
        }
    }
}

// =============================================================================
// 2. CRISP WHITE RAKED UPPER WINDOW BAND (Z = 26.8 .. 43.0 mm — Print 2x!)
//    180-deg rotationally symmetric -> Car A & Car B match #3656 photo on BOTH sides!
// =============================================================================
module body_white_upper() {
    l_bot = sec_len;               // 150.0mm at beltline Z=26.8
    l_top = sec_len - nose_rake_x; // 147.2mm at cantrail Z=43.0 (authentic ~7.5-deg windshield rake!)
    w_bot = car_w;                 // 42.0mm
    w_top = car_w_roof;            // 40.6mm

    win_cz = 35.0;
    win_h  = 12.2; // Tall, airy, exact-proportion Type 7 panoramic windows!

    union() {
        difference() {
            union() {
                // Smoothly raked & tapered hollow White Window Band!
                lofted_band_hollow(z_green_top, z_white_top, l_bot, l_top, w_bot, w_top, wall_t);

                // Top interlocking registration ridge (clicks straight into Sleek Silver Roof!)
                translate([0, 0, z_white_top - 0.05])
                    registration_lip_plan(l_top, w_top, nose_corner_r, h=lip_h, clearance=0);

                // Internal diffuser retainer ledges (holds 0.6mm white translucent diffuser strips!)
                for (sy = [-1, 1]) {
                    translate([8.0, sy > 0 ? car_inner_w/2 - 1.3 : -car_inner_w/2, z_green_top + 1.8])
                        cube([132.0, 1.3, 1.2]);
                }

                // Subtle vertical door frame trims on center bi-fold doors + right front door
                for (sy = [-1, 1]) {
                    for (dx = [31.2, 41.5, 51.8]) {
                        translate([dx - 0.25, sy > 0 ? w_bot/2 - 0.4 : -w_bot/2 - 0.1, z_green_top + 0.4])
                            cube([0.5, 0.45, z_white_top - z_green_top - 0.8]);
                    }
                }
                for (dx = [122.2, 132.5, 142.8]) {
                    translate([dx - 0.25, w_bot/2 - 0.4, z_green_top + 0.4])
                        cube([0.5, 0.45, z_white_top - z_green_top - 0.8]);
                }
            }

            // Bottom interlocking groove (clicks snugly onto MBTA Green Lower Body!)
            translate([0, 0, z_green_top - 0.1])
                registration_lip_plan(l_bot, w_bot, nose_corner_r, h=lip_h + 0.35, clearance=tol_snap/2);

            // --- COMMON WINDOWS ON BOTH SIDES (Rear + Center Bi-Fold Door + 3-Pane Bank!) ---
            // 1. Single Rear Window next to center bellows (X = 11 .. 25mm)
            side_window_cut(18.0, win_cz, 14.0, win_h, r=1.5, side=0);

            // 2. Center Twin Bi-Fold Boarding Door 4 tall slim vertical glass panes (X = 31..52mm)
            for (dx = [34.1, 39.0, 44.0, 48.9]) {
                side_window_cut(dx, win_cz - 0.3, 3.1, win_h + 0.9, r=0.75, side=0);
            }

            // 3. 3-Pane Main Passenger Window Bank (X = 56..105mm — sleek narrow 1.6mm mullions!)
            for (cx = [64.0, 80.4, 96.8]) {
                side_window_cut(cx, win_cz, 14.8, win_h, r=1.4, side=0);
            }

            // --- ASYMMETRIC CAB ZONE (PHOTO-EXACT #3656!) ---
            // LEFT/VIEWER SIDE of Car A (-Y): Narrow Quarter-Window + Wide Operator Cab Window!
            side_window_cut(112.6, win_cz,  5.6, win_h, r=1.0, side=-1);
            side_window_cut(131.0, win_cz, 20.6, win_h, r=1.7, side=-1);

            // RIGHT SIDE of Car A (+Y, becomes viewer side of Car B when rotated 180 deg!):
            // Front Cab Bi-Fold Boarding Door (4 tall slim vertical glass panes!)
            for (dx = [125.1, 130.0, 135.0, 139.9]) {
                side_window_cut(dx, win_cz - 0.3, 3.1, win_h + 0.9, r=0.75, side=1);
            }

            // --- ICONIC #3656 BIG BRIGHT RAKED SPLIT DUAL FRONT WINDSHIELDS! ---
            // Wider & taller with a crisp narrow 2.0mm center V-pillar and sleek outer A-pillars!
            for (sy = [-1, 1]) {
                translate([l_bot - 1.3, sy * 8.2, 34.8])
                    rotate([0, -7.5, 0])
                        rotate([0, 90, 0])
                            linear_extrude(height=12.0, center=true)
                                offset(r=1.5)
                                    square([12.2 - 3.0, 14.4 - 3.0], center=true);
                // Recessed rubber-gasket outer step bezel (0.5mm deep)
                translate([l_bot - 0.1, sy * 8.2, 34.8])
                    rotate([0, -7.5, 0])
                        rotate([0, 90, 0])
                            linear_extrude(height=1.2, center=true)
                                offset(r=1.7)
                                    square([13.0 - 3.4, 15.2 - 3.4], center=true);
            }

            // Subtle recessed dark-gasket reveal groove around all main passenger & cab windows!
            for (cx = [18.0, 64.0, 80.4, 96.8]) {
                for (sy = [-1, 1]) {
                    side_window_cut(cx, win_cz, 15.6, win_h + 0.9, r=1.7, side=sy, depth=0.85);
                }
            }
            side_window_cut(131.0, win_cz, 21.5, win_h + 0.9, r=2.0, side=-1, depth=0.85);

            // Optional Snap-In Cab Side-View Mirror mounting sockets (right beside front windshields!)
            for (sy = [-1, 1]) {
                translate([l_top - 3.8, sy > 0 ? w_top/2 - 1.8 : -(w_top/2 + 0.2), 34.5])
                    cube([1.6 + tol_snap, 2.2, 2.2 + tol_snap]);
            }
        }

        // --- ADDED AFTER WINDOW CUTOUTS FOR RAZOR-CRISP SCALE DETAIL! ---
        // 1. Operator Cab Window vertical sliding-sash bar + upper transom bar (-Y side)
        translate([130.6, -(w_bot/2 - 1.3), win_cz - win_h/2 - 0.2])
            cube([0.9, 1.1, win_h + 0.4]);
        translate([120.7, -(w_bot/2 - 1.3), win_cz + 3.0])
            cube([20.6, 1.0, 0.75]);

        // 2. Authentic #3656 TOP-MOUNTED Sleek Twin Downward-Sweeping Windshield Wipers!
        for (sy = [-1, 1]) {
            // Pivot boss at top outer brow
            translate([l_top - 0.7, sy * 11.8, 40.8])
                rotate([0, 90, 0]) cylinder(d=1.2, h=0.9);
            // Slender downward wiper arm
            hull() {
                translate([l_top - 0.6, sy * 11.8, 40.8]) rotate([0, 90, 0]) cylinder(d=0.75, h=0.8);
                translate([l_bot - 1.7, sy *  7.8, 31.2]) rotate([0, 90, 0]) cylinder(d=0.65, h=0.8);
            }
            // Sculpted wiper rubber blade tip
            hull() {
                translate([l_bot - 1.5, sy * 8.9, 34.2]) rotate([0, 90, 0]) cylinder(d=0.75, h=0.7);
                translate([l_bot - 1.8, sy * 6.9, 30.2]) rotate([0, 90, 0]) cylinder(d=0.75, h=0.7);
            }
        }
    }
}

// =============================================================================
// 3. SLEEK ARCHED SILVER-GRAY STREAMLINED ROOF & HVAC PODS (Z = 43.0 .. 50.4+)
//    Curved cantrails + raised sign brow collar + detailed condenser fans!
// =============================================================================
module arched_roof_solid(inset=0) {
    l_base = sec_len - nose_rake_x; // 147.2mm
    w_base = car_w_roof;            // 40.6mm
    h_arch = z_roof_top - z_white_top; // 7.4mm (sleek low-profile #3656 crown!)

    // 7-slice smooth quarter-ellipse loft for silky Type 7 roofline!
    steps = [
        [0.00, 0.00, 0.00],
        [0.20, 0.25, 0.32],
        [0.42, 0.85, 1.00],
        [0.64, 2.00, 2.15],
        [0.82, 3.85, 3.85],
        [0.94, 6.25, 5.75],
        [1.00, 8.80, 7.10]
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

// Detailed Silver HVAC Condenser Pod Helper (angled front intake screen + twin spoked fans!)
module hvac_condenser_pod(x_start=88.0, len_box=46.0) {
    // Main low-profile equipment shroud
    translate([x_start, -11.8, z_roof_top - 1.2]) cube([len_box, 23.6, 4.2]);
    // Tapered front slatted intake screen cowl (just like #3656!)
    hull() {
        translate([x_start + len_box, -10.8, z_roof_top - 1.0]) cube([0.5, 21.6, 4.0]);
        translate([x_start + len_box + 4.4, -9.8, z_roof_top - 1.0]) cube([0.5, 19.6, 1.0]);
    }
    // Crisp louver ribs along the tapered front intake screen
    for (ly = [-8.0:2.6:8.0]) {
        hull() {
            translate([x_start + len_box + 0.3, ly - 0.3, z_roof_top + 2.8]) cube([0.4, 0.6, 0.5]);
            translate([x_start + len_box + 4.2, ly - 0.3, z_roof_top + 0.1]) cube([0.4, 0.6, 0.5]);
        }
    }
    // Twin circular condenser fan shrouds
    for (fx = [x_start + 12.0, x_start + 32.0]) {
        translate([fx, 0, z_roof_top + 2.8]) cylinder(d=14.4, h=1.4);
    }
}

module roof_silver_type7(is_car_b=false) {
    l_base = sec_len - nose_rake_x; // 147.2mm
    w_base = car_w_roof;
    pwm_x_local = -pwm_knob_x - sec_x_start; // 45.0mm

    union() {
        difference() {
            union() {
                // 1. Sleek Arched Streamlined Silver-Gray Roof Shell!
                arched_roof_solid(inset=0);

                // 2. Iconic #3656 Raised Silver/White Framing Brow Collar around Destination Sign Pod!
                translate([l_base - 1.5, 0, z_white_top + 2.5])
                    rotate([0, 90, 0])
                        linear_extrude(height=2.2, center=true)
                            offset(r=2.1)
                                square([6.2 - 4.2, 29.6 - 4.2], center=true);

                // 3. Downward snap-fit retention tabs (click inside White Window Band!)
                for (tx = [24.0, 76.0, 126.0]) {
                    for (sy = [-1, 1]) {
                        translate([tx - 6.0, sy > 0 ? w_base/2 - wall_t - 1.8 - tol_snap : -(w_base/2 - wall_t) + tol_snap, z_white_top - 2.4])
                            cube([12.0, 1.8, 2.6]);
                    }
                }

                // 4. Underside 3mm LED Ceiling Mount Clips (2 per car for warm Christmas cabin glow!)
                for (lx = [45.0, 108.0]) {
                    translate([lx - 3.0, -4.5, z_white_top - 2.0])
                        cube([6.0, 9.0, 4.8]);
                }

                // 5. Authentic #3656 Rooftop Silver Equipment Pods (matched directly to image.jpeg!)
                if (!is_car_b) {
                    // Car A Front Heavy-Duty HVAC Condenser Box (X = 88..134mm)
                    hvac_condenser_pod(x_start=88.0, len_box=46.0);
                    // Mid-roof Single-Arm Z-Pantograph Platform + Conduit Rails (X = 46..75mm)
                    translate([46.0, -10.0, z_roof_top - 1.0]) cube([29.0, 20.0, 2.0]);
                    for (cy = [-8.2, 8.2]) {
                        translate([10.0, cy - 0.5, z_roof_top + 0.7]) cube([78.0, 1.0, 0.9]);
                    }
                    // Rear auxiliary resistor & air-tank housing near center bellows (X = 8..40mm)
                    translate([8.0, -10.2, z_roof_top - 1.0]) cube([32.0, 20.4, 2.8]);
                    for (rx = [12.0:4.0:36.0]) {
                        translate([rx, -9.2, z_roof_top + 1.7]) cube([1.4, 18.4, 0.5]);
                    }
                } else {
                    // Car B: Front/Mid HVAC Shroud at X = 25..65mm (houses disguised PWM Speed Knob at X=45!)
                    translate([25.0, -12.0, z_roof_top - 1.2]) cube([40.0, 24.0, 4.2]);
                    // Subtle side cooling ribs on Car B HVAC box
                    for (rx = [29.0:4.0:61.0]) {
                        translate([rx, -12.2, z_roof_top + 0.5]) cube([1.4, 24.4, 1.8]);
                    }
                    // Rear Heavy-Duty HVAC Condenser Box (X = 88..134mm) mirroring Car A!
                    hvac_condenser_pod(x_start=88.0, len_box=46.0);
                    // Longitudinal rooftop conduit rails
                    for (cy = [-8.2, 8.2]) {
                        translate([10.0, cy - 0.5, z_roof_top + 0.7]) cube([78.0, 1.0, 0.9]);
                    }
                }

                // Internal destination-sign paper card retainer guides behind front brow!
                for (sy = [-1, 1]) {
                    translate([l_base - 6.6, sy > 0 ? 12.2 : -14.0, z_white_top + 0.3])
                        cube([2.0, 1.8, 5.2]);
                }
            }

            // Hollow arched underside ceiling pocket (generous headroom for TT motor & PWM!)
            translate([-1.0, 0, -0.2])
                arched_roof_solid(inset=2.2);

            // Bottom interlocking groove (clicks onto White Window Band!)
            translate([0, 0, z_white_top - 0.1])
                registration_lip_plan(l_base, w_base, nose_corner_r, h=lip_h + 0.35, clearance=tol_snap/2);

            // Front Forehead Recessed Socket for Wider Snap-In Curved Dark Destination Sign Pod!
            translate([l_base - 4.2, 0, z_white_top + 2.5])
                rotate([0, 90, 0])
                    linear_extrude(height=10.5, center=true)
                        offset(r=1.8)
                            square([5.2 + tol_snap - 3.6, 27.6 + tol_snap - 3.6], center=true);
            // Through-window behind sign pod so warm cabin LEDs backlight 'D RIVERSIDE' / 'NORTH POLE EXP'!
            translate([l_base - 6.0, -11.5, z_white_top + 0.9])
                cube([12.0, 23.0, 3.4]);

            // Recessed circular fan cavities on top of condenser shrouds
            for (fx = [100.0, 120.0]) {
                translate([fx, 0, z_roof_top + 3.0]) cylinder(d=11.4, h=1.8);
            }

            // 3mm Cabin LED bores
            for (lx = [45.0, 108.0]) {
                translate([lx - 4.0, 0, z_white_top - 0.1])
                    rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=8.0);
            }

            // Snap-in slot for Signature Slanted Dark-Gray Roof Louver Panel
            px_panel = is_car_b ? 72.0 : 77.0;
            translate([px_panel, -9.5, z_roof_top - 0.2])
                cube([4.0 + tol_snap, 19.0 + tol_snap, 2.5]);

            if (!is_car_b) {
                // Single-Arm Z-Pantograph mounting socket (at X = 58mm, Y = 0)
                translate([58.0 - 4.5, -5.5, z_roof_top - 0.2])
                    cube([9.0 + tol_snap, 11.0 + tol_snap, 2.6]);
            } else {
                // PWM Controller Potentiometer Shaft Hole (X = 45.0mm, Y = 0)
                translate([pwm_x_local, 0, z_white_top - 1.0])
                    cylinder(d=pwm_shaft_d, h=16.0);
                // Recessed circular well for disguised HVAC Fan Speed Knob!
                translate([pwm_x_local, 0, z_roof_top + 1.4])
                    cylinder(d=18.5, h=4.0);
            }
        }

        // Crisp 4-Spoke Condenser Fan Crossbars + Center Hub inside the recessed circular fan rings!
        for (fx = [100.0, 120.0]) {
            translate([fx, 0, z_roof_top + 3.0]) {
                cylinder(d=3.2, h=0.9);
                for (a = [0, 45, 90, 135]) {
                    rotate([0, 0, a]) translate([-5.5, -0.45, 0]) cube([11.0, 0.9, 0.8]);
                }
            }
        }
    }
}

// =============================================================================
// 4. DARK CHARCOAL SNAP-IN TRIM PARTS (Prints Flat, Zero Supports!)
// =============================================================================

// 4A. Iconic #3656 Wide Curved Dark Destination Sign Pod (Clicks into Silver Brow — Print 2x!)
module sign_bezel_dark_gray() {
    // Printed flat back-down on build plate!
    difference() {
        union() {
            // Outer rounded-pill dark charcoal housing (27.4 x 5.1 mm)
            linear_extrude(height=3.6)
                offset(r=1.7)
                    square([27.4 - 3.4, 5.1 - 3.4], center=true);
        }
        // Central backlit destination sign cutout (20.4 x 3.1 mm -> clearly readable 'D RIVERSIDE'!)
        translate([0, 0, -0.5])
            linear_extrude(height=5.0)
                offset(r=0.55)
                    square([20.4 - 1.1, 3.1 - 1.1], center=true);
        // 4 crisp corner marker-light dimples flanking the sign (2 red top, 2 green/blue bottom!)
        for (sx = [-1, 1])
            for (sy = [-1, 1])
                translate([sx * 11.8, sy * 1.25, 2.5])
                    cylinder(d=1.15, h=1.5);
    }
}

// 4B. Full-Width Curved Anti-Climber Bumper + Detailed Tomlinson Coupler + TT-Motor Pilot Mask (Print 2x!)
module bumper_dark_gray() {
    // Printed flat back-down! (Local X = width, Y = vertical Z on train, Z = forward protrusion!)
    union() {
        // Rear snap-in tongue fitting Green Lower Body slot (36.4 x 4.0mm)
        translate([-18.2, -2.0, 0]) cube([36.4, 4.0, 2.1]);
        // Full-width curved-end bumper beam (37.6mm) matching rounded cab nose corners!
        linear_extrude(height=1.6)
            offset(r=1.2)
                square([37.6 - 2.4, 4.2 - 2.4], center=true);
        translate([0, 0, 2.0])
            linear_extrude(height=1.6)
                offset(r=1.2)
                    square([37.6 - 2.4, 4.2 - 2.4], center=true);
        // 4 razor-crisp horizontal anti-climber ribs!
        for (ry = [-1.45, -0.48, 0.48, 1.45]) {
            translate([-17.6, ry - 0.25, 3.4]) cube([35.2, 0.5, 0.65]);
        }
        // Subtle authentic under-nose dark pilot/deflector skirt (masks yellow TT motor nose cleanly! Clears rails by +5.2mm!)
        translate([-15.5, -5.2, 0.6]) cube([31.0, 3.4, 1.4]);
        // Detailed Center Tomlinson Mechanical Coupler head + draft box + air-hose stubs!
        translate([-4.6, -5.4, 0.8]) cube([9.2, 3.6, 4.4]);
        translate([-3.6, -5.1, 4.8]) cube([7.2, 2.8, 1.4]);
        for (sx = [-1, 1]) {
            translate([sx * 6.2 - 0.7, -5.0, 2.2]) cube([1.4, 3.0, 1.6]);
        }
    }
}

// 4C. Signature Slanted Dark-Gray Roof Louver Panel (Print 2x, clicks onto roof!)
module roof_panel_dark_gray() {
    union() {
        translate([-1.9, -9.4, 0]) cube([3.8, 18.8, 2.0]);
        translate([0, 0, 2.0])
            rotate([0, 36, 0]) {
                translate([-6.4, -9.8, 0]) cube([12.8, 19.6, 1.4]);
                for (rx = [-5.0:2.0:5.0]) {
                    translate([rx, -9.0, 1.3]) cube([0.9, 18.0, 0.6]);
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

// 4E. Authentic Tall, Lean #3656 Single-Arm Z-Pantograph (Prints Flat, Zero Supports!)
module pantograph_z_arm() {
    t = 2.2;
    union() {
        // Base frame + snap-in roof anchor block
        translate([-4.4, -2.0, 0]) cube([8.8, 4.0, 10.6]);
        // 3 cylindrical ceramic insulator feet along the mounting base
        for (iz = [1.5, 5.3, 9.1]) {
            translate([-3.8, 2.2, iz]) rotate([90, 0, 0]) cylinder(d=2.0, h=1.6, center=true, $fn=14);
            translate([ 3.8, 2.2, iz]) rotate([90, 0, 0]) cylinder(d=2.0, h=1.6, center=true, $fn=14);
        }
        // Lean lower boom sweeping rearward-upward
        hull() {
            translate([-1.8, 1.8, 4.2]) cylinder(d=2.2, h=t);
            translate([-16.5, 11.8, 4.2]) cylinder(d=2.2, h=t);
        }
        // Slim parallel stabilizer link rod
        hull() {
            translate([2.6, 1.8, 4.5]) cylinder(d=1.3, h=t - 0.6);
            translate([-12.5, 11.8, 4.5]) cylinder(d=1.3, h=t - 0.6);
        }
        // Tall lean twin upper V-struts sweeping forward-upward to collector head (22.5mm reach!)
        for (dz = [2.2, 6.4]) {
            hull() {
                translate([-16.5, 11.8, dz]) cylinder(d=1.8, h=1.8);
                translate([  2.2, 22.0, dz]) cylinder(d=1.8, h=1.8);
            }
        }
        // Sculpted elbow hinge + top collector pivot cross-pin
        translate([-16.5, 11.8, 2.0]) cylinder(d=2.8, h=6.4);
        translate([  2.2, 22.0, 2.0]) cylinder(d=2.2, h=6.4);
        translate([  0.9, 21.8, 3.8]) cube([2.6, 2.4, 2.8]);
    }
}

module pantograph_shoe() {
    difference() {
        union() {
            // Twin slender carbon contact strips with sleek upturned end horns!
            for (sx = [-3.2, 3.2]) {
                translate([sx - 0.9, -13.5, 0]) cube([1.8, 27.0, 1.5]);
                for (sy = [-1, 1]) {
                    translate([sx - 0.9, sy > 0 ? 13.0 : -16.6, 0])
                        rotate([sy * 28, 0, 0]) cube([1.8, 3.8, 1.3]);
                }
            }
            // Twin lightweight cross-bridges linking the contact strips
            for (cy = [-8.5, 0, 8.5]) {
                translate([-3.6, cy - 1.2, 0]) cube([7.2, 2.4, 1.5]);
            }
            translate([-3.2, -3.2, 0]) cube([6.4, 6.4, 1.6]);
        }
        translate([-(2.6 + tol_snap)/2, -(2.8 + tol_snap)/2, -0.1])
            cube([2.6 + tol_snap, 2.8 + tol_snap, 2.0]);
    }
}

// 4F. Optional Snap-In Operator Cab Side-View Mirrors (Print 4x flat — 2 per cab!)
module mirror_dark_gray() {
    // Printed flat on Z=0! Plugs cleanly into white cab side sockets (optional for kid-proof mode)
    union() {
        // Snap-in mounting plug (1.5 x 2.0 mm, fits cab socket)
        translate([0, -1.0, 0]) cube([2.0, 2.0, 1.5]);
        // Sturdy C-bracket arm extending 3.2mm outward
        translate([1.8, -0.7, 0]) cube([3.0, 1.4, 1.4]);
        // Authentic tall rectangular transit mirror housing (2.2 x 5.2 mm)
        translate([4.2, -2.6, 0]) cube([2.0, 5.2, 1.5]);
    }
}

// =============================================================================
// 5. TRANSLUCENT WINDOW DIFFUSERS & SNAP-ON HOLIDAY WREATH
// =============================================================================
module window_diffuser_strip() { cube([130.0, 12.6, 0.6]); }

module christmas_wreath_green() {
    difference() {
        union() {
            rotate_extrude() translate([5.0, 0]) circle(r=1.9, $fn=20);
            for (a = [0:30:330]) {
                rotate([0, 0, a])
                    translate([5.0, 0, 0.95])
                        rotate([0, 20, 15])
                            scale([1.2, 0.85, 0.75])
                                sphere(r=1.6, $fn=14);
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
if (part == "mirror_dark_gray")         mirror_dark_gray();
if (part == "window_diffuser_strip")    window_diffuser_strip();
if (part == "christmas_wreath_green")   christmas_wreath_green();
if (part == "christmas_wreath_bow_red") christmas_wreath_bow_red();
