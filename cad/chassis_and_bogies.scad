// =============================================================================
// MBTA Green Line AnsaldoBreda Type 8 (Pininfarina) — 1:64 Drivetrain & Chassis
// 3-Section Articulated (Mc-T-Mc) Architecture:
//   - Car A (Front Motorized): Swiveling TT Powered Bogie + Joint A at X=+31
//   - Center Section C (Low-Floor): Rigidly mounted on Center Bogie at X=0 + Dual Tongues at X=±31
//   - Car B (Power/Control): Swiveling Rear Bogie + LiPo/PWM/USB-C + Joint B at X=-31
// =============================================================================
include <params.scad>;

// =============================================================================
// 1. WHEELS & BEARING SPACERS
// =============================================================================

module drive_wheel() {
    total_w = 7.9; // Spans y = 9.6..17.5mm on Adafruit TT double-flat shaft
    groove_z = total_w - (rail_center_half - 9.6); // Aligns O-ring directly over rail centerline!

    difference() {
        union() {
            cylinder(d=10.5, h=total_w - wheel_flange_w);
            translate([0, 0, total_w - wheel_flange_w - wheel_tread_w])
                cylinder(d=wheel_tread_d, h=wheel_tread_w);
            translate([0, 0, total_w - wheel_flange_w])
                cylinder(d1=wheel_flange_d, d2=wheel_flange_d - 0.6, h=wheel_flange_w);
        }
        // O-ring traction tire groove (12mm ID x 1.5mm CS O-ring)
        translate([0, 0, groove_z])
            rotate_extrude()
                translate([wheel_tread_d/2, 0])
                    circle(r=oring_groove_w/2, $fn=24);
        // TT Motor Double-Flat Shaft Bore
        translate([0, 0, 1.5])
            linear_extrude(height=total_w)
                intersection() {
                    circle(d=tt_shaft_d + tol_press);
                    square([tt_shaft_d + 2, tt_shaft_flat + tol_press], center=true);
                }
        // End screw bore (M2.5 / M3)
        translate([0, 0, -0.1]) cylinder(d=2.8, h=3.0);
        // Subtle brake rotor vents on outer face
        for (a = [0:60:300]) {
            rotate([0, 0, a]) translate([5.8, 0, -0.1]) cylinder(d=1.6, h=1.2);
        }
    }
}

module idler_wheel() {
    total_w = wheel_flange_w + wheel_tread_w; // 5.1mm
    difference() {
        union() {
            cylinder(d1=wheel_tread_d - 0.3, d2=wheel_tread_d, h=wheel_tread_w);
            translate([0, 0, wheel_tread_w])
                cylinder(d1=wheel_flange_d, d2=wheel_flange_d - 0.6, h=wheel_flange_w);
            translate([0, 0, total_w])
                cylinder(d=5.2, h=0.4);
        }
        translate([0, 0, -0.1]) cylinder(d=axle_d - 0.05, h=total_w + 0.7);
        translate([0, 0, -0.1])
            difference() {
                cylinder(d=11.5, h=1.0);
                cylinder(d=6.2, h=1.2);
            }
    }
}

module bearing_spacer_683() {
    difference() {
        cylinder(d=bearing_od - 0.1, h=bearing_w);
        translate([0, 0, -0.1]) cylinder(d=bearing_id + 0.3, h=bearing_w + 0.2);
    }
}

// =============================================================================
// 2. FRONT POWERED BOGIE (2-Piece Bolt-Together Clamshell for Adafruit TT Motor)
// =============================================================================
module tt_motor_envelope(clearance=0.25) {
    translate([drive_axle_dx, 0, axle_z])
        rotate([0, tt_tilt_deg, 0]) {
            rotate([90, 0, 0])
                cylinder(d=tt_gearbox_h + 2*clearance, h=tt_body_w + 2*clearance, center=true);
            translate([-38.0 - clearance, -(tt_body_w/2 + clearance), -(tt_gearbox_h/2 + clearance)])
                cube([38.0 + clearance, tt_body_w + 2*clearance, tt_gearbox_h + 2*clearance]);
            translate([-tt_total_len - clearance, -(8.0 + clearance), -(10.2 + clearance)])
                cube([28.0 + 2*clearance, 16.0 + 2*clearance, 20.4 + 2*clearance]);
            rotate([90, 0, 0])
                cylinder(d=tt_shaft_d + 1.0, h=tt_shaft_span + 2, center=true);
        }
}

module bogie_powered_half(side=1) {
    w_inner = 9.0;
    w_clamp = 12.6;

    difference() {
        union() {
            // Lower trailing-axle spine block
            translate([-21.0, side > 0 ? 0.05 : -w_inner, 3.5])
                cube([32.0, w_inner - 0.05, 10.0]);
            // Motor cradle cheek plates between front & rear wheels
            translate([-2.0, side > 0 ? 0.05 : -w_clamp, 6.0])
                cube([13.5, w_clamp - 0.05, 32.0]);
            // Diagonal structural arm
            hull() {
                translate([-16.0, side > 0 ? 0.05 : -w_inner, 6.0])
                    cube([15.0, w_inner - 0.05, 7.5]);
                translate([-2.0, side > 0 ? 0.05 : -w_inner, 10.0])
                    cube([12.0, w_inner - 0.05, 14.0]);
            }
            // Overhead Pivot Tower centered at X=0, Z=33.5..39.5
            translate([-6.0, side > 0 ? 0.05 : -7.5, 33.5])
                cube([12.0, 7.45, 6.0]);
            // Decorative Breda transit bogie sideframe outside wheels
            translate([-23.5, side > 0 ? 0.05 : -17.0, 5.5])
                cube([2.8, 16.95, 5.0]);
            translate([-23.5, side > 0 ? 15.6 : -17.0, 4.5])
                cube([50.0, 1.4, 7.0]);
            for (ax = [trail_axle_dx, drive_axle_dx]) {
                translate([ax - 3.2, side > 0 ? 16.6 : -18.0, 4.8])
                    cube([6.4, 1.4, 6.4]);
            }
            // Coil spring & damper detail between axles
            translate([4.0, side > 0 ? 16.6 : -17.8, 5.2])
                cube([6.0, 1.2, 5.4]);
        }

        tt_motor_envelope(clearance=0.25);

        // Two M3 mounting holes aligned with TT motor factory holes
        translate([drive_axle_dx, 0, axle_z])
            rotate([0, tt_tilt_deg, 0])
                for (hz = [-tt_mount_dz/2, tt_mount_dz/2]) {
                    translate([-tt_mount_dx, 0, hz])
                        rotate([90, 0, 0])
                            cylinder(d=3.3, h=30, center=true);
                }

        // Lower clamshell clamping bolt
        translate([-18.5, 0, 8.0]) rotate([90, 0, 0]) cylinder(d=3.3, h=25, center=true);

        // Trailing axle 683ZZ bearing pocket
        translate([trail_axle_dx, 0, axle_z]) {
            rotate([90, 0, 0]) cylinder(d=4.4, h=20, center=true);
            translate([0, side * 7.5, 0])
                rotate([90, 0, 0])
                    cylinder(d=bearing_od + tol_press, h=bearing_w + 0.3, center=true);
        }

        // Central Kingpin Vertical Hole + M3 hex nut trap
        translate([0, 0, 32.0]) cylinder(d=3.4, h=10.0);
        translate([0, 0, 34.5]) cylinder(d=6.6, h=2.8, $fn=6);

        // Wheel hub clearance relief
        translate([drive_axle_dx, side * 12.6, axle_z])
            rotate([90, 0, 0]) cylinder(d=wheel_flange_d + 2.0, h=6.2, center=true);
        translate([trail_axle_dx, side * 12.6, axle_z])
            rotate([90, 0, 0]) cylinder(d=wheel_flange_d + 2.0, h=5.8, center=true);
    }
}

module bogie_powered_L_printable() { rotate([-90, 0, 0]) bogie_powered_half(side=-1); }
module bogie_powered_R_printable() { rotate([ 90, 0, 0]) bogie_powered_half(side= 1); }

// =============================================================================
// 3. TRAILING / CENTER BOGIE (Identical for Center Section C & Rear Car B — Qty 2!)
// =============================================================================
module bogie_trailing() {
    half_wb = bogie_wb_trail / 2; // 14.0mm
    frame_w = 18.0;

    difference() {
        union() {
            translate([-half_wb - 7.5, -frame_w/2, 4.0])
                cube([bogie_wb_trail + 15.0, frame_w, 8.5]);
            // Raised pivot / mounting bolster (top at Z=14.5mm)
            translate([0, 0, 12.0]) cylinder(d=14.0, h=2.5);
            // Anti-rotation keying flat bosses (used when mounted rigidly under Center Section C!)
            for (sx = [-1, 1]) {
                translate([sx * (half_wb + 11.2) - 1.5, -17.0, 5.5])
                    cube([3.0, 34.0, 5.5]);
            }
            for (sy = [-1, 1]) {
                translate([-(half_wb + 12.7), sy > 0 ? 15.6 : -17.0, 5.0])
                    cube([bogie_wb_trail + 25.4, 1.4, 6.5]);
                for (ax = [-half_wb, half_wb]) {
                    translate([ax - 3.0, sy > 0 ? 16.6 : -17.8, 5.2])
                        cube([6.0, 1.2, 6.0]);
                }
                translate([-3.5, sy > 0 ? 16.6 : -17.8, 5.5])
                    cube([7.0, 1.2, 5.0]);
            }
        }
        for (ax = [-half_wb, half_wb]) {
            translate([ax, 0, axle_z]) {
                rotate([90, 0, 0]) cylinder(d=4.4, h=20, center=true);
                for (sy = [-1, 1]) {
                    translate([0, sy * (frame_w/2 - bearing_w/2 + 0.1), 0])
                        rotate([90, 0, 0])
                            cylinder(d=bearing_od + tol_press, h=bearing_w + 0.3, center=true);
                }
            }
        }
        translate([0, 0, 3.0]) cylinder(d=3.4, h=13.0);
        translate([0, 0, 3.8]) cylinder(d=6.6, h=3.2, $fn=6);
    }
}

module bogie_trailing_printable() { translate([0, 0, -4.0]) bogie_trailing(); }

// =============================================================================
// 4. CENTER SECTION C CHASSIS DECK (X = -26 .. +26, rigid on Center Bogie + Dual Joints!)
// =============================================================================
module chassis_center_c() {
    deck_w = car_inner_w - 2 * tol_snap; // 37.5mm
    deck_t = 2.2;

    difference() {
        union() {
            // Main low-floor deck (Z = 10.3..12.5)
            translate([-center_len/2 + 0.5, -deck_w/2, z_deck_top - deck_t])
                cube([center_len - 1.0, deck_w, deck_t]);

            // Side stiffening rails (mate inside Center Green Skirt)
            for (sy = [-1, 1]) {
                translate([-center_len/2 + 2.0, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([center_len - 4.0, 2.0, 3.5]);
            }

            // Center Bogie rigid saddle block (locks onto Center Bogie bolster at X=0 so C never wobbles!)
            translate([-11.0, -9.5, z_deck_top - deck_t])
                cube([22.0, 19.0, 4.8]);
            // Anti-rotation alignment tabs straddling Center Bogie spine
            for (sy = [-1, 1]) {
                translate([-8.0, sy > 0 ? 9.2 : -11.2, 8.5])
                    cube([16.0, 2.0, 4.0]);
            }

            // Dual Articulation Lower Tongues protruding to X = +joint_x (+31) and X = -joint_x (-31)!
            for (sx = [-1, 1]) {
                hull() {
                    translate([sx * (center_len/2 - 3.0), 0, z_deck_top - deck_t])
                        cylinder(d=13.0, h=2.6);
                    translate([sx * joint_x, 0, z_deck_top - deck_t])
                        cylinder(d=11.0, h=2.6);
                }
            }
        }

        // Center Bogie M3 mounting hole
        translate([0, 0, 8.0]) cylinder(d=3.4, h=10.0);

        // Dual Articulation Kingpin M3 holes + recessed underside hex nut traps!
        for (sx = [-1, 1]) {
            translate([sx * joint_x, 0, 8.0]) cylinder(d=3.4, h=8.0);
        }

        // Wheel clearance slots for Center Bogie (axles at X = ±14mm!)
        for (sy = [-1, 1]) {
            translate([-24.0, sy > 0 ? 9.5 : -16.5, z_deck_top - deck_t - 1.0])
                cube([48.0, 7.0, 4.0]);
        }

        // 4x M3 Chassis-to-Skirt retention holes
        for (mx = [-20.0, 20.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, z_deck_top - 4.0])
                    cylinder(d=3.2, h=8.0);
    }
}

module chassis_center_c_printable() {
    translate([0, 0, -8.5]) chassis_center_c();
}

// =============================================================================
// 5. CAR A CHASSIS DECK (Motorized Front Section: X = +36 .. +158)
// =============================================================================
module chassis_car_a() {
    deck_w = car_inner_w - 2 * tol_snap; // 37.5mm
    deck_t = 2.2;

    difference() {
        union() {
            // Main floor deck (spans X = +36.5 .. +153.0, stops cleanly behind dark cab mask!)
            translate([end_x_start + 0.5, -deck_w/2, z_deck_top - deck_t])
                cube([body_end_len - 1.0, deck_w, deck_t]);

            // Side stiffening rails
            for (sy = [-1, 1]) {
                translate([end_x_start + 2.0, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([body_end_len - 4.0, 2.0, 3.8]);
            }

            // Articulation Upper Tongue extending back to Joint A (X = +31.0, Z = 13.2..15.8)
            // Stacks right on top of Center Section C tongue (10.3..12.9) with 0.3mm play!
            translate([end_x_start, -6.5, z_deck_top - deck_t])
                cube([10.0, 13.0, 5.5]);
            hull() {
                translate([end_x_start + 2.0, 0, 13.2]) cylinder(d=13.0, h=2.6);
                translate([joint_x, 0, 13.2]) cylinder(d=11.0, h=2.6);
            }

            // Overhead Pivot Arch at X = +bogie_pivot_x (+116.0mm)
            for (sy = [-1, 1]) {
                translate([bogie_pivot_x - 4.5, sy > 0 ? deck_w/2 - 2.6 : -deck_w/2, z_deck_top])
                    cube([9.0, 2.6, 31.5]); // Reaches Z = 44.0mm
            }
            translate([bogie_pivot_x - 4.5, -deck_w/2, 40.0])
                cube([9.0, deck_w, 4.0]);
            translate([bogie_pivot_x, 0, 39.8])
                cylinder(d=11.0, h=4.4);
        }

        // Large bogie & 26-deg TT motor cutout (X = +72 .. +150, width 33mm)
        translate([72.0, -16.5, z_deck_top - deck_t - 1.0])
            cube([78.0, 33.0, 10.0]);

        // Overhead Pivot Arch M3 Kingpin Bore (X = +116)
        translate([bogie_pivot_x, 0, 38.0]) cylinder(d=3.4, h=8.0);

        // Joint A M3 Kingpin Bore (X = +31)
        translate([joint_x, 0, 11.0]) cylinder(d=3.4, h=8.0);

        // Wire pass-through slot behind motor into Bellows A
        translate([end_x_start + 5.0, -5.0, z_deck_top - 3.0])
            cube([14.0, 10.0, 10.0]);

        // 4x M3 Chassis-to-Skirt retention holes
        for (mx = [end_x_start + 12.0, end_x_start + body_end_len - 8.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, z_deck_top - 4.0])
                    cylinder(d=3.2, h=8.0);
    }
}

module chassis_car_a_printable() {
    translate([-end_x_start, 0, -(z_deck_top - 2.2)]) chassis_car_a();
}

// =============================================================================
// 6. CAR B CHASSIS DECK (Battery, USB-C Charger & PWM Bay: X = -158 .. -36)
// =============================================================================
module chassis_car_b() {
    deck_w = car_inner_w - 2 * tol_snap; // 37.5mm
    deck_t = 2.2;

    difference() {
        union() {
            // Main floor plate (X = -153.5 .. -36.5)
            translate([-(end_x_start + body_end_len) + 0.5, -deck_w/2, z_deck_top - deck_t])
                cube([body_end_len - 1.0, deck_w, deck_t]);

            // Side stiffening rails + PWM shelf support pillars around LiPo bay (X = -92..-52)
            for (sy = [-1, 1]) {
                translate([-(end_x_start + body_end_len) + 2.0, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([body_end_len - 4.0, 2.0, 3.8]);
                translate([-92.0, sy > 0 ? deck_w/2 - 2.2 : -deck_w/2, z_deck_top])
                    cube([40.0, 2.2, 9.5]);
            }

            // Articulation Upper Tongue extending to Joint B (X = -31.0, Z = 13.2..15.8)
            translate([-end_x_start - 10.0, -6.5, z_deck_top - deck_t])
                cube([10.0, 13.0, 5.5]);
            hull() {
                translate([-end_x_start - 2.0, 0, 13.2]) cylinder(d=13.0, h=2.6);
                translate([-joint_x, 0, 13.2]) cylinder(d=11.0, h=2.6);
            }

            // Rear Bogie Pivot Boss at X = -116.0mm
            translate([-bogie_pivot_x, 0, z_deck_top - deck_t])
                cylinder(d=14.0, h=4.5);

            // LiPo Battery Retaining End-Stops (Adafruit #258: 62x34x6.2mm -> X = -39..-103)
            translate([-39.0, -14.0, z_deck_top]) cube([2.0, 28.0, 6.5]);
            translate([-105.0, -14.0, z_deck_top]) cube([2.0, 28.0, 6.5]);

            // Adafruit #4410 USB-C Micro-Lipo Charger Cradle (at rear X = -128..-153.5, elevated Z=15.5)
            translate([-153.0, -chg_w/2 - 1.5, z_deck_top])
                cube([chg_len + 1.0, chg_w + 3.0, 3.0]);
            for (sy = [-1, 1]) {
                translate([-153.0, sy > 0 ? chg_w/2 : -chg_w/2 - 1.5, z_deck_top + 3.0])
                    cube([chg_len + 1.0, 1.5, 4.5]);
            }
            translate([-128.0, -chg_w/2 - 1.5, z_deck_top + 3.0])
                cube([2.0, chg_w + 3.0, 4.5]);
        }

        // Joint B M3 Kingpin Bore (X = -31)
        translate([-joint_x, 0, 11.0]) cylinder(d=3.4, h=8.0);

        // Rear Bogie M3 Kingpin Bore (X = -116)
        translate([-bogie_pivot_x, 0, z_deck_top - 4.0]) cylinder(d=3.4, h=10.0);

        // Rear Bogie Wheel Relief Slots
        for (sy = [-1, 1]) {
            translate([-bogie_pivot_x - 23.0, sy > 0 ? 9.5 : -16.5, z_deck_top - deck_t - 1.0])
                cube([46.0, 7.0, 4.0]);
        }

        // Velcro strap slots under LiPo bay
        for (sx = [-54.0, -88.0])
            for (sy = [-16.0, 16.0])
                translate([sx - 2.0, sy - 1.2, z_deck_top - 3.0])
                    cube([4.0, 2.4, 5.0]);

        // 4x M3 Chassis-to-Skirt retention holes
        for (mx = [-end_x_start - 12.0, -(end_x_start + body_end_len) + 8.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, z_deck_top - 4.0])
                    cylinder(d=3.2, h=8.0);
    }
}

module chassis_car_b_printable() {
    translate([end_x_start + body_end_len, 0, -(z_deck_top - 2.2)]) chassis_car_b();
}

// --- Snap-in PWM Controller Shelf (holds 1803BK board above LiPo in Car B at X = -72) ---
module pwm_shelf_car_b() {
    shelf_w = car_inner_w - 2 * tol_snap - 0.3;
    shelf_l = 38.0;
    difference() {
        union() {
            translate([pwm_knob_x - shelf_l/2, -shelf_w/2, 22.0])
                cube([shelf_l, shelf_w, 2.0]);
            for (sy = [-1, 1]) {
                translate([pwm_knob_x - pwm_len/2 - 1.5, sy > 0 ? pwm_w/2 : -pwm_w/2 - 1.5, 24.0])
                    cube([pwm_len + 3.0, 1.5, 4.0]);
            }
            for (sx = [-1, 1]) {
                translate([pwm_knob_x + sx*(pwm_len/2 + 0.75) - 0.75, -pwm_w/2, 24.0])
                    cube([1.5, pwm_w, 4.0]);
            }
        }
        translate([pwm_knob_x - shelf_l/2 - 1, -8.0, 21.0]) cube([5.0, 16.0, 8.0]);
        translate([pwm_knob_x + shelf_l/2 - 4, -8.0, 21.0]) cube([5.0, 16.0, 8.0]);
    }
}

module pwm_shelf_printable() { translate([-pwm_knob_x, 0, -22.0]) pwm_shelf_car_b(); }

// =============================================================================
// 7. ARTICULATION ACCORDION BELLOWS (Dark Gray — Print 2x for Joint A & Joint B!)
// =============================================================================
module articulation_bellows() {
    bw_bot = car_w - 4.5;     // 37.5mm at bottom
    bw_top = car_w_top - 4.5; // 34.7mm at top (matches Pininfarina tumblehome!)
    bh = z_silver_top - z_deck_top - 0.5; // 34.5mm
    bl = 13.0; // Spans the 10mm articulation gap with 1.5mm tuck into each car end!
    num_ribs = 4;
    rib_pitch = bl / num_ribs;

    difference() {
        union() {
            // Core tapered bellows shell matching Pininfarina body cross-section
            rotate([0, 90, 0])
                linear_extrude(height=bl, center=true)
                    polygon([
                        [-(z_deck_top + 1.0), -(bw_bot/2 - 1.2)],
                        [-(z_deck_top + 1.0),  (bw_bot/2 - 1.2)],
                        [-(z_silver_top - 0.5),  (bw_top/2 - 1.2)],
                        [-(z_silver_top - 0.5), -(bw_top/2 - 1.2)]
                    ]);
            // Sculpted accordion pleats
            for (i = [0 : num_ribs - 1]) {
                rx = -bl/2 + (i + 0.5) * rib_pitch;
                translate([rx, 0, 0])
                    rotate([0, 90, 0])
                        linear_extrude(height=1.9, center=true)
                            polygon([
                                [-(z_deck_top + 1.0), -bw_bot/2],
                                [-(z_deck_top + 1.0),  bw_bot/2],
                                [-(z_silver_top - 0.5),  bw_top/2],
                                [-(z_silver_top - 0.5), -bw_top/2]
                            ]);
            }
            // Lower kingpin anchor bar at Z = 16.2..18.4 (sits cleanly above Car A/B tongue!)
            translate([-4.5, -bw_bot/2 + 2.0, 16.2])
                cube([9.0, bw_bot - 4.0, 2.2]);
        }
        // Hollow interior wire tunnel
        translate([-bl/2 - 1.0, -bw_top/2 + 4.0, 18.4])
            cube([bl + 2.0, bw_top - 8.0, bh - 8.0]);
        // Lower clearance cutout so tongues articulate ±18 deg freely!
        translate([-bl/2 - 1.0, -14.0, z_deck_top])
            cube([bl + 2.0, 28.0, 6.2]);
        // Central M3 Articulation Kingpin Bore
        translate([0, 0, 15.0]) cylinder(d=3.5, h=5.0);
    }
}

module articulation_bellows_printable() {
    translate([0, 0, -(z_deck_top + 1.0)]) articulation_bellows();
}

// --- CLI Export Selector ---
part = "none";
if (part == "drive_wheel")           drive_wheel();
if (part == "idler_wheel")           idler_wheel();
if (part == "bearing_spacer_683")    bearing_spacer_683();
if (part == "bogie_powered_L")       bogie_powered_L_printable();
if (part == "bogie_powered_R")       bogie_powered_R_printable();
if (part == "bogie_trailing")        bogie_trailing_printable();
if (part == "chassis_center_c")      chassis_center_c_printable();
if (part == "chassis_car_a")         chassis_car_a_printable();
if (part == "chassis_car_b")         chassis_car_b_printable();
if (part == "pwm_shelf_car_b")       pwm_shelf_printable();
if (part == "articulation_bellows")  articulation_bellows_printable();
