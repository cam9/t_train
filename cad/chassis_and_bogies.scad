// =============================================================================
// MBTA Green Line Kinki Sharyo Type 7 (#3656) — 1:64 Drivetrain, Bogies & Chassis
// 2-Section Articulated Architecture with Center Jacobs Bogie (X = 0)
//   - Front Powered Bogie (X = +110): 2-piece bolt-together TT Motor clamshell
//   - Center Jacobs Bogie (X = 0): Shared kingpin linking Car A, Car B & Bellows
//   - Rear Trailing Bogie (X = -110): Identical to Center Jacobs Bogie
// =============================================================================
include <params.scad>;

// =============================================================================
// 1. WHEELS & BEARING SPACERS
// =============================================================================

module drive_wheel() {
    total_w = 7.9;
    groove_z = total_w - (rail_center_half - 9.6);

    difference() {
        union() {
            cylinder(d=10.5, h=total_w - wheel_flange_w);
            translate([0, 0, total_w - wheel_flange_w - wheel_tread_w])
                cylinder(d=wheel_tread_d, h=wheel_tread_w);
            translate([0, 0, total_w - wheel_flange_w])
                cylinder(d1=wheel_flange_d, d2=wheel_flange_d - 0.6, h=wheel_flange_w);
        }
        translate([0, 0, groove_z])
            rotate_extrude()
                translate([wheel_tread_d/2, 0])
                    circle(r=oring_groove_w/2, $fn=24);
        translate([0, 0, 1.5])
            linear_extrude(height=total_w)
                intersection() {
                    circle(d=tt_shaft_d + tol_press);
                    square([tt_shaft_d + 2, tt_shaft_flat + tol_press], center=true);
                }
        translate([0, 0, -0.1]) cylinder(d=2.8, h=3.0);
        for (a = [0:60:300]) {
            rotate([0, 0, a]) translate([5.8, 0, -0.1]) cylinder(d=1.6, h=1.2);
        }
    }
}

module idler_wheel() {
    total_w = wheel_flange_w + wheel_tread_w;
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
            translate([-21.0, side > 0 ? 0.05 : -w_inner, 3.5])
                cube([32.0, w_inner - 0.05, 10.0]);
            translate([-2.0, side > 0 ? 0.05 : -w_clamp, 6.0])
                cube([13.5, w_clamp - 0.05, 32.0]);
            hull() {
                translate([-16.0, side > 0 ? 0.05 : -w_inner, 6.0])
                    cube([15.0, w_inner - 0.05, 7.5]);
                translate([-2.0, side > 0 ? 0.05 : -w_inner, 10.0])
                    cube([12.0, w_inner - 0.05, 14.0]);
            }
            translate([-6.0, side > 0 ? 0.05 : -7.5, 33.5])
                cube([12.0, 7.45, 6.0]);
            // Sculpted Transit Bogie Sideframe outside wheels (axleboxes, coil springs & equalizer beam!)
            translate([-23.5, side > 0 ? 0.05 : -17.0, 5.5])
                cube([2.8, 16.95, 5.0]);
            // Main outer sideframe bar with stepped lower equalizer chord
            translate([-23.5, side > 0 ? 15.6 : -17.0, 5.4])
                cube([50.5, 1.4, 5.8]);
            translate([-16.0, side > 0 ? 15.8 : -17.0, 4.0])
                cube([38.0, 1.2, 2.2]);
            // Rounded Axlebox Journal Housings + Center Caps
            for (ax = [trail_axle_dx, drive_axle_dx]) {
                translate([ax - 3.4, side > 0 ? 16.5 : -17.9, 5.0])
                    cube([6.8, 1.4, 6.2]);
                translate([ax, side > 0 ? 17.6 : -17.6, axle_z])
                    rotate([90, 0, 0]) cylinder(d=4.4, h=1.0, center=true, $fn=20);
                // Primary Suspension Coil Springs flanking axlebox
                for (dx = [-4.4, 4.4]) {
                    translate([ax + dx, side > 0 ? 17.1 : -17.1, 5.8])
                        cylinder(d=2.2, h=4.4, $fn=12);
                }
            }
            // Central Bolster Suspension Block & Twin Secondary Coil Springs
            translate([1.5, side > 0 ? 16.4 : -17.8, 4.6])
                cube([7.0, 1.4, 6.4]);
            for (sx = [3.4, 6.6]) {
                translate([sx, side > 0 ? 17.5 : -17.5, 5.2])
                    cylinder(d=2.6, h=4.8, $fn=14);
            }
        }

        tt_motor_envelope(clearance=0.25);

        translate([drive_axle_dx, 0, axle_z])
            rotate([0, tt_tilt_deg, 0])
                for (hz = [-tt_mount_dz/2, tt_mount_dz/2]) {
                    translate([-tt_mount_dx, 0, hz])
                        rotate([90, 0, 0]) cylinder(d=3.3, h=30, center=true);
                }

        translate([-18.5, 0, 8.0]) rotate([90, 0, 0]) cylinder(d=3.3, h=25, center=true);

        translate([trail_axle_dx, 0, axle_z]) {
            rotate([90, 0, 0]) cylinder(d=4.4, h=20, center=true);
            translate([0, side * 7.5, 0])
                rotate([90, 0, 0]) cylinder(d=bearing_od + tol_press, h=bearing_w + 0.3, center=true);
        }

        translate([0, 0, 32.0]) cylinder(d=3.4, h=10.0);
        translate([0, 0, 34.5]) cylinder(d=6.6, h=2.8, $fn=6);

        translate([drive_axle_dx, side * 12.6, axle_z])
            rotate([90, 0, 0]) cylinder(d=wheel_flange_d + 2.0, h=6.2, center=true);
        translate([trail_axle_dx, side * 12.6, axle_z])
            rotate([90, 0, 0]) cylinder(d=wheel_flange_d + 2.0, h=5.8, center=true);
    }
}

module bogie_powered_L_printable() { rotate([-90, 0, 0]) bogie_powered_half(side=-1); }
module bogie_powered_R_printable() { rotate([ 90, 0, 0]) bogie_powered_half(side= 1); }

// =============================================================================
// 3. TRAILING / CENTER JACOBS BOGIE (Identical for Center & Rear — Qty 2!)
// =============================================================================
module bogie_trailing() {
    half_wb = bogie_wb_trail / 2;
    frame_w = 18.0;

    difference() {
        union() {
            translate([-half_wb - 7.5, -frame_w/2, 4.0])
                cube([bogie_wb_trail + 15.0, frame_w, 8.5]);
            translate([0, 0, 12.0]) cylinder(d=14.0, h=2.5);
            for (sx = [-1, 1]) {
                translate([sx * (half_wb + 11.2) - 1.5, -17.0, 5.5])
                    cube([3.0, 34.0, 5.5]);
            }
            for (sy = [-1, 1]) {
                // Main sculpted outer sideframe bar + lower equalizer bar
                translate([-(half_wb + 12.7), sy > 0 ? 15.6 : -17.0, 5.6])
                    cube([bogie_wb_trail + 25.4, 1.4, 5.6]);
                translate([-(half_wb + 5.0), sy > 0 ? 15.8 : -17.0, 4.2])
                    cube([bogie_wb_trail + 10.0, 1.2, 2.0]);
                // Axlebox journal blocks + circular end caps + primary springs
                for (ax = [-half_wb, half_wb]) {
                    translate([ax - 3.2, sy > 0 ? 16.5 : -17.9, 5.0])
                        cube([6.4, 1.4, 6.0]);
                    translate([ax, sy > 0 ? 17.6 : -17.6, axle_z])
                        rotate([90, 0, 0]) cylinder(d=4.4, h=1.0, center=true, $fn=20);
                    for (dx = [-4.2, 4.2]) {
                        translate([ax + dx, sy > 0 ? 17.1 : -17.1, 5.8])
                            cylinder(d=2.2, h=4.2, $fn=12);
                    }
                }
                // Central bolster housing + twin secondary springs
                translate([-3.8, sy > 0 ? 16.4 : -17.8, 4.8])
                    cube([7.6, 1.4, 6.2]);
                for (sx = [-1.8, 1.8]) {
                    translate([sx, sy > 0 ? 17.5 : -17.5, 5.2])
                        cylinder(d=2.6, h=4.8, $fn=14);
                }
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
// 4. CAR A CHASSIS DECK (Motorized Front Section: X = +7 .. +157)
// =============================================================================
module chassis_car_a() {
    deck_w = car_inner_w - 2 * tol_snap; // 37.5mm
    deck_t = 2.2;

    difference() {
        union() {
            // Main floor plate (rounded front corners match nose_corner_r!)
            translate([sec_x_start + 0.5, 0, z_deck_top - deck_t])
                linear_extrude(height=deck_t)
                    hull() {
                        translate([0, -deck_w/2]) square([sec_len - 8.0, deck_w]);
                        for (sy = [-1, 1])
                            translate([sec_len - 5.5, sy * (deck_w/2 - 3.5)]) circle(r=3.5);
                    }

            // Side stiffening rails
            for (sy = [-1, 1]) {
                translate([sec_x_start + 2.0, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([sec_len - 10.0, 2.0, 4.0]);
            }

            // Rear Jacobs Articulation Tongue (extends to X = 0, Z = 14.8..17.4)
            translate([sec_x_start, -7.0, z_deck_top - deck_t])
                cube([14.0, 14.0, 7.1]);
            hull() {
                translate([sec_x_start + 2.0, 0, 14.8]) cylinder(d=13.0, h=2.6);
                translate([0, 0, 14.8]) cylinder(d=11.0, h=2.6);
            }

            // Overhead Pivot Arch at X = +bogie_pivot_x (+110mm)
            for (sy = [-1, 1]) {
                translate([bogie_pivot_x - 4.5, sy > 0 ? deck_w/2 - 2.6 : -deck_w/2, z_deck_top])
                    cube([9.0, 2.6, 31.5]); // Reaches Z = 44.0mm
            }
            translate([bogie_pivot_x - 4.5, -deck_w/2, 40.0])
                cube([9.0, deck_w, 4.0]);
            translate([bogie_pivot_x, 0, 39.8])
                cylinder(d=11.0, h=4.4);
        }

        // Large cutout in floor for Front Powered Bogie + 26-deg TT motor
        translate([66.0, -16.5, z_deck_top - deck_t - 1.0])
            cube([80.0, 33.0, 10.0]);

        translate([bogie_pivot_x, 0, 38.0]) cylinder(d=3.4, h=8.0);
        translate([0, 0, 13.0]) cylinder(d=3.4, h=8.0);

        // Wire pass-through slot behind TT motor into bellows
        translate([sec_x_start + 3.0, -5.0, z_deck_top - 3.0])
            cube([12.0, 10.0, 10.0]);

        // 4x M3 Chassis-to-Skirt retention screw holes
        for (mx = [sec_x_start + 15.0, sec_x_end - 11.0])
            for (my = [-13.5, 13.5])
                translate([mx, my, z_deck_top - 4.0])
                    cylinder(d=3.2, h=8.0);
    }
}

module chassis_car_a_printable() {
    translate([-sec_x_start, 0, -(z_deck_top - 2.2)]) chassis_car_a();
}

// =============================================================================
// 5. CAR B CHASSIS DECK (Battery, USB-C Charger & PWM Bay: X = -157 .. -7)
// =============================================================================
module chassis_car_b() {
    deck_w = car_inner_w - 2 * tol_snap;
    deck_t = 2.2;

    difference() {
        union() {
            // Main floor plate (mirrored rounded rear corners!)
            translate([-sec_x_start - 0.5, 0, z_deck_top - deck_t])
                rotate([0, 0, 180])
                    linear_extrude(height=deck_t)
                        hull() {
                            translate([0, -deck_w/2]) square([sec_len - 8.0, deck_w]);
                            for (sy = [-1, 1])
                                translate([sec_len - 5.5, sy * (deck_w/2 - 3.5)]) circle(r=3.5);
                        }

            // Side stiffening rails + PWM shelf pillars
            for (sy = [-1, 1]) {
                translate([-sec_x_end + 8.0, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([sec_len - 10.0, 2.0, 4.0]);
                translate([-72.0, sy > 0 ? deck_w/2 - 2.2 : -deck_w/2, z_deck_top])
                    cube([40.0, 2.2, 9.5]);
            }

            // Front Jacobs Articulation Tongue (extends to X = 0, Z = 17.8..20.4)
            translate([-sec_x_start - 14.0, -7.0, z_deck_top - deck_t])
                cube([14.0, 14.0, 10.1]);
            hull() {
                translate([-sec_x_start - 2.0, 0, 17.8]) cylinder(d=13.0, h=2.6);
                translate([0, 0, 17.8]) cylinder(d=11.0, h=2.6);
            }

            // Rear Bogie Pivot Boss at X = -bogie_pivot_x (-110mm)
            translate([-bogie_pivot_x, 0, z_deck_top - deck_t])
                cylinder(d=14.0, h=4.5);

            // LiPo Battery Retaining End-Stops (Adafruit #258: X = -18..-84)
            translate([-18.0, -14.0, z_deck_top]) cube([2.0, 28.0, 6.5]);
            translate([-86.0, -14.0, z_deck_top]) cube([2.0, 28.0, 6.5]);

            // Adafruit #4410 USB-C Micro-Lipo Charger Cradle (at rear X = -130..-155, Z=15.5)
            translate([-154.5, -chg_w/2 - 1.5, z_deck_top])
                cube([chg_len + 1.0, chg_w + 3.0, 3.0]);
            for (sy = [-1, 1]) {
                translate([-154.5, sy > 0 ? chg_w/2 : -chg_w/2 - 1.5, z_deck_top + 3.0])
                    cube([chg_len + 1.0, 1.5, 4.5]);
            }
            translate([-129.5, -chg_w/2 - 1.5, z_deck_top + 3.0])
                cube([2.0, chg_w + 3.0, 4.5]);
        }

        translate([0, 0, 16.0]) cylinder(d=3.4, h=8.0);
        translate([-bogie_pivot_x, 0, z_deck_top - 4.0]) cylinder(d=3.4, h=10.0);

        for (sy = [-1, 1]) {
            translate([-bogie_pivot_x - 24.0, sy > 0 ? 9.5 : -16.5, z_deck_top - deck_t - 1.0])
                cube([48.0, 7.0, 4.0]);
        }
        for (sx = [-35.0, -68.0])
            for (sy = [-16.0, 16.0])
                translate([sx - 2.0, sy - 1.2, z_deck_top - 3.0])
                    cube([4.0, 2.4, 5.0]);

        for (mx = [-sec_x_start - 15.0, -sec_x_end + 11.0])
            for (my = [-13.5, 13.5])
                translate([mx, my, z_deck_top - 4.0])
                    cylinder(d=3.2, h=8.0);
    }
}

module chassis_car_b_printable() {
    translate([sec_x_end, 0, -(z_deck_top - 2.2)]) chassis_car_b();
}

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
// 6. CENTER ARTICULATION ACCORDION BELLOWS (Matches Type 7 Curved Roof Silhouette!)
// =============================================================================
module bellows_arch_yz(inset=0) {
    // Matches the exact Type 7 side-wall + sleek arched roof cross-section!
    hw = (car_w - 2.6) / 2 - inset;
    h_a = z_roof_top - z_white_top; // 7.4mm
    polygon([
        [-hw,        z_deck_top + 0.8],
        [ hw,        z_deck_top + 0.8],
        [ hw,        z_white_top],
        [ hw - 0.9,  z_white_top + h_a * 0.35],
        [ hw - 2.8,  z_white_top + h_a * 0.68],
        [ hw - 6.0,  z_white_top + h_a * 0.90],
        [ hw - 8.8,  z_roof_top - 0.4],
        [-(hw - 8.8), z_roof_top - 0.4],
        [-(hw - 6.0), z_white_top + h_a * 0.90],
        [-(hw - 2.8), z_white_top + h_a * 0.68],
        [-(hw - 0.9), z_white_top + h_a * 0.35],
        [-hw,        z_white_top]
    ]);
}

module articulation_bellows() {
    bl = 17.5; // Spans the 14mm gap with subtle tuck into Car A & Car B
    num_ribs = 8;
    rib_pitch = bl / num_ribs;

    difference() {
        union() {
            // Core arched bellows body
            rotate([90, 0, 90])
                linear_extrude(height=bl, center=true)
                    bellows_arch_yz(1.1);
            // 8 fine, razor-crisp fluted accordion pleats wrapping smoothly over the curved roof!
            for (i = [0 : num_ribs - 1]) {
                rx = -bl/2 + (i + 0.5) * rib_pitch;
                translate([rx, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height=1.15, center=true)
                            bellows_arch_yz(0);
            }
            // Lower kingpin anchor bar at Z = 21.0..23.2 (above Car B tongue!)
            translate([-5.5, -17.0, 21.0])
                cube([11.0, 34.0, 2.2]);
        }
        // Hollow interior wire tunnel
        translate([-bl/2 - 1.0, -14.0, 23.2])
            cube([bl + 2.0, 28.0, 21.0]);
        // Lower clearance cutout so Car A & Car B articulation tongues swing freely!
        translate([-bl/2 - 1.0, -14.0, z_deck_top])
            cube([bl + 2.0, 28.0, 8.5]);
        // Central M3 Jacobs Kingpin Bore
        translate([0, 0, 20.0]) cylinder(d=3.5, h=5.0);
    }
}

module articulation_bellows_printable() {
    translate([0, 0, -(z_deck_top + 0.8)]) articulation_bellows();
}

// =============================================================================
// 7. OPTIONAL DROP-IN REAL BELL + MICRO-SOLENOID CRADLE (Car B Rear Bay!)
//    Fits cleanly between PWM shelf (X=-71) & USB-C charger (X=-129) over rear bogie!
//    Holds Adafruit #2776 5V Mini Solenoid (20x12x11mm) + Ø23–33mm spun brass bell dome!
// =============================================================================
module bell_solenoid_mount_car_b() {
    // Printed flat on Z=0! Drops onto Car B's side stiffening rails at X = -86..-125mm!
    base_l = 38.0;
    base_w = car_inner_w - 2 * tol_snap - 0.4; // 37.1mm
    difference() {
        union() {
            // Slotted acoustic soundboard deck (sits at Z = 17.5mm above rear bogie pivot screw!)
            cube([base_l, base_w, 2.2], center=true);
            // Side support legs resting cleanly on Car B floor inside stiffening rails
            for (sy = [-1, 1]) {
                translate([0, sy * (base_w/2 - 1.5), -2.6])
                    cube([base_l, 3.0, 4.0], center=true);
            }
            // Adafruit #2776 Mini Solenoid Cradle (20.6 x 12.4 mm body pocket aimed at bell rim!)
            translate([-8.5, 0, 5.5])
                difference() {
                    cube([23.0, 15.6, 10.0], center=true);
                    translate([0, 0, 1.2]) cube([20.6, 12.6, 10.5], center=true);
                    // Open plunger exit window facing +X toward the brass bell rim
                    translate([10.5, 0, 1.5]) cube([5.0, 8.0, 8.0], center=true);
                    // Open rear wire pass-through slot
                    translate([-10.5, 0, 2.0]) cube([5.0, 8.0, 7.0], center=true);
                }
            // Elevated M3 Center Standoff Post for Ø23-33mm Spun Brass Bike-Bell Dome
            // Positioned so bell rim sits ~1.5mm in front of solenoid plunger tip!
            translate([12.5, 0, 6.0])
                cylinder(d=7.0, h=11.0, center=true);
        }
        // M3 through-hole in bell standoff (bolt brass bell dome upright/inverted with M3 screw!)
        translate([12.5, 0, 5.0])
            cylinder(d=3.2, h=20.0, center=true);
        // Acoustic sound vent slots so brass chime rings loudly out through Car B!
        for (vy = [-11.5, 11.5]) {
            translate([0, vy, 0])
                cube([24.0, 4.2, 6.0], center=true);
        }
        // Zip-tie retention slots under solenoid cradle
        for (sx = [-13.0, -4.0]) {
            translate([sx, 0, 0]) cube([2.4, 17.5, 6.0], center=true);
        }
    }
}

module bell_solenoid_mount_printable() {
    translate([0, 0, 4.6]) bell_solenoid_mount_car_b();
}

// --- CLI Export Selector ---
part = "none";
if (part == "drive_wheel")           drive_wheel();
if (part == "idler_wheel")           idler_wheel();
if (part == "bearing_spacer_683")    bearing_spacer_683();
if (part == "bogie_powered_L")       bogie_powered_L_printable();
if (part == "bogie_powered_R")       bogie_powered_R_printable();
if (part == "bogie_trailing")        bogie_trailing_printable();
if (part == "chassis_car_a")         chassis_car_a_printable();
if (part == "chassis_car_b")         chassis_car_b_printable();
if (part == "pwm_shelf_car_b")       pwm_shelf_printable();
if (part == "articulation_bellows")  articulation_bellows_printable();
if (part == "bell_solenoid_mount")   bell_solenoid_mount_printable();
