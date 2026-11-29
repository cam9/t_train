// =============================================================================
// MBTA Green Line Type 7 (1:64 Scale) — Drivetrain, Bogies, Wheels & Chassis
// Designed for zero-support / minimal-support printing on Prusa MINI+
// =============================================================================
include <params.scad>;

// =============================================================================
// 1. WHEELS & BEARING SPACERS
// =============================================================================

// --- Drive Wheel (press-fits onto Adafruit TT Motor double-flat shaft) ---
// Prints flat with outer cosmetic face down on build plate (Z=0 -> outer face)
module drive_wheel() {
    total_w = 7.9; // Spans y = 9.6..17.5mm (7.9mm engagement on TT shaft)
    tread_z_start = total_w - wheel_flange_w - wheel_tread_w; // 2.8mm
    oring_z_center = total_w - wheel_flange_w - (rail_center_half - wheel_y_flange - wheel_flange_w);
    // Align O-ring groove directly with rail centerline (y = 12.4mm -> 2.5mm from flange inner face)
    groove_z = total_w - (rail_center_half - 9.6); // 7.9 - 2.8 = 5.1mm

    difference() {
        union() {
            // Outer hub boss (faces outward, Z = 0..2.8)
            cylinder(d=10.5, h=total_w - wheel_flange_w);
            // Main wheel tread (Z = total_w - 5.1 .. total_w - 1.1)
            translate([0, 0, total_w - wheel_flange_w - wheel_tread_w])
                cylinder(d=wheel_tread_d, h=wheel_tread_w);
            // Inner flange (Z = total_w - 1.1 .. total_w)
            translate([0, 0, total_w - wheel_flange_w])
                cylinder(d1=wheel_flange_d, d2=wheel_flange_d - 0.6, h=wheel_flange_w);
        }

        // O-ring traction tire groove (for 12mm ID x 1.5mm CS O-ring)
        translate([0, 0, groove_z])
            rotate_extrude()
                translate([wheel_tread_d/2, 0])
                    circle(r=oring_groove_w/2, $fn=24);

        // TT Motor Double-Flat Shaft Bore (from inner flange side, stops 1.5mm from outer face)
        translate([0, 0, 1.5])
            linear_extrude(height=total_w)
                intersection() {
                    circle(d=tt_shaft_d + tol_press);
                    square([tt_shaft_d + 2, tt_shaft_flat + tol_press], center=true);
                }

        // Retaining screw hole (M2.5 / M3 into TT motor shaft end)
        translate([0, 0, -0.1])
            cylinder(d=2.8, h=3.0);

        // Subtle recessed brake-disc holes on outer face
        for (a = [0:60:300]) {
            rotate([0, 0, a])
                translate([5.8, 0, -0.1])
                    cylinder(d=1.6, h=1.2);
        }
    }
}

// --- Free-Rolling Idler Wheel (press-fits onto 3mm steel axle rod) ---
// Prints flat with outer face down on build plate
module idler_wheel() {
    total_w = wheel_flange_w + wheel_tread_w; // 5.1mm (spans y = 9.9..15.0mm)
    difference() {
        union() {
            // Tread with slight 2-deg self-centering rail taper
            cylinder(d1=wheel_tread_d - 0.3, d2=wheel_tread_d, h=wheel_tread_w);
            // Inner flange
            translate([0, 0, wheel_tread_w])
                cylinder(d1=wheel_flange_d, d2=wheel_flange_d - 0.6, h=wheel_flange_w);
            // Slight hub boss on inside (0.4mm standoff so flange clears bearing outer race)
            translate([0, 0, total_w])
                cylinder(d=5.2, h=0.4);
        }
        // 3.0mm press-fit steel axle bore
        translate([0, 0, -0.1])
            cylinder(d=axle_d - 0.05, h=total_w + 0.7);
        // Cosmetic wheel recess on outer face
        translate([0, 0, -0.1])
            difference() {
                cylinder(d=11.5, h=1.0);
                cylinder(d=6.2, h=1.2);
            }
    }
}

// --- Optional 3D-Printed 683ZZ Bearing Replacement Bushing ---
module bearing_spacer_683() {
    difference() {
        cylinder(d=bearing_od - 0.1, h=bearing_w);
        translate([0, 0, -0.1])
            cylinder(d=bearing_id + 0.3, h=bearing_w + 0.2);
    }
}

// =============================================================================
// 2. FRONT POWERED BOGIE (2-Piece Bolt-Together Clamshell for Adafruit TT Motor)
// =============================================================================
// Local bogie coords:
//   X = 0 is Bogie Pivot Kingpin
//   X = +drive_axle_dx (+22mm) is Driven TT Shaft
//   X = +trail_axle_dx (-10mm) is Trailing 3mm Axle
//   Z = 0 is Railhead; axle centerlines at Z = axle_z (8.0mm)
//   Y = 0 is track centerline; Left half is Y <= 0, Right half is Y >= 0

module tt_motor_envelope(clearance=0.25) {
    // Models the true Adafruit TT motor (#3777/#3802) at +tt_tilt_deg tilt around driven shaft
    // Real TT gearbox has a ROUNDED Ø22.4mm cylindrical front nose centered on the output shaft!
    translate([drive_axle_dx, 0, axle_z])
        rotate([0, tt_tilt_deg, 0]) {
            // Rounded cylindrical front nose around output shaft (clears ties by +3.0mm!)
            rotate([90, 0, 0])
                cylinder(d=tt_gearbox_h + 2*clearance, h=tt_body_w + 2*clearance, center=true);
            // Rectangular gearbox body extending rearward from shaft (X = -38..0)
            translate([-38.0 - clearance, -(tt_body_w/2 + clearance), -(tt_gearbox_h/2 + clearance)])
                cube([38.0 + clearance,
                      tt_body_w + 2*clearance,
                      tt_gearbox_h + 2*clearance]);
            // Rear 130 DC motor can (L = -38..-65, 15.5mm wide x 20.5mm tall)
            translate([-tt_total_len - clearance, -(8.0 + clearance), -(10.2 + clearance)])
                cube([28.0 + 2*clearance, 16.0 + 2*clearance, 20.4 + 2*clearance]);
            // Dual output shafts
            rotate([90, 0, 0])
                cylinder(d=tt_shaft_d + 1.0, h=tt_shaft_span + 2, center=true);
        }
}

module bogie_powered_half(side=1) {
    // side = +1 for Right (+Y), -1 for Left (-Y)
    w_inner = 9.0;  // Half-width of inner spine (total 18.0mm, fits between wheel flanges at ±9.9mm)
    w_clamp = 12.6; // Half-width in middle motor-clamp zone (X = -2..+11.5mm, between front & rear wheels!)

    difference() {
        union() {
            // 1. Lower trailing-axle spine block (spans X = -21 .. +11, Z = 3.5 .. 13.5, Y = 0..9.0)
            translate([-21.0, side > 0 ? 0.05 : -w_inner, 3.5])
                cube([32.0, w_inner - 0.05, 10.0]);

            // 2. Motor cradle cheek plates in the open mid-zone between front & rear wheels
            translate([-2.0, side > 0 ? 0.05 : -w_clamp, 6.0])
                cube([13.5, w_clamp - 0.05, 32.0]);

            // 3. Diagonal bridge arm connecting trailing spine to motor cradle cheeks
            hull() {
                translate([-16.0, side > 0 ? 0.05 : -w_inner, 6.0])
                    cube([15.0, w_inner - 0.05, 7.5]);
                translate([-2.0, side > 0 ? 0.05 : -w_inner, 10.0])
                    cube([12.0, w_inner - 0.05, 14.0]);
            }

            // 4. Overhead Pivot Tower centered at X = 0, Z = 33.5..39.5 (mates with Car A Pivot Arch at Z=40)
            translate([-6.0, side > 0 ? 0.05 : -7.5, 33.5])
                cube([12.0, 7.45, 6.0]);

            // 5. Rear Decorative Sideframe Arm (outside trailing wheel, connects cleanly at X=-23.5)
            translate([-23.5, side > 0 ? 0.05 : -17.0, 5.5])
                cube([2.8, 16.95, 5.0]);
            translate([-23.5, side > 0 ? 15.6 : -17.0, 4.5])
                cube([50.0, 1.4, 7.0]);
            // Decorative journal boxes on outer sideframe
            for (ax = [trail_axle_dx, drive_axle_dx]) {
                translate([ax - 3.0, side > 0 ? 16.6 : -17.8, 4.8])
                    cube([6.0, 1.2, 6.4]);
            }
        }

        // Cutout for TT Motor body (exact 26-deg pocket + clearance!)
        tt_motor_envelope(clearance=0.25);

        // Two M3 mounting through-holes aligned with TT motor factory holes!
        translate([drive_axle_dx, 0, axle_z])
            rotate([0, tt_tilt_deg, 0])
                for (hz = [-tt_mount_dz/2, tt_mount_dz/2]) {
                    translate([-tt_mount_dx, 0, hz])
                        rotate([90, 0, 0])
                            cylinder(d=3.3, h=30, center=true);
                }

        // Lower clamshell clamping M3 bolt hole (behind trailing axle at X=-18.5, Z=8.0)
        translate([-18.5, 0, 8.0])
            rotate([90, 0, 0])
                cylinder(d=3.3, h=25, center=true);

        // Trailing Axle 683ZZ Bearing Seat (at X = trail_axle_dx = -10, Z = axle_z = 8.0)
        translate([trail_axle_dx, 0, axle_z]) {
            // Clearance bore for 3mm steel axle
            rotate([90, 0, 0]) cylinder(d=4.4, h=20, center=true);
            // Precision 683ZZ bearing pocket (Y = ±5.8..±9.1)
            translate([0, side * 7.5, 0])
                rotate([90, 0, 0])
                    cylinder(d=bearing_od + tol_press, h=bearing_w + 0.3, center=true);
        }

        // Central Kingpin Vertical Hole (X = 0, Y = 0, Z = 33..40)
        translate([0, 0, 32.0])
            cylinder(d=3.4, h=10.0);
        // M3 Hex Nut Trap inside Pivot Tower (Z = 34.5..37.2)
        translate([0, 0, 34.5])
            cylinder(d=6.6, h=2.8, $fn=6);

        // Clearance slot for front drive wheel outer hub (ensures outer decorative bar never rubs drive wheel!)
        translate([drive_axle_dx, side * 12.6, axle_z])
            rotate([90, 0, 0])
                cylinder(d=wheel_flange_d + 2.0, h=6.2, center=true);
        // Clearance slot for trailing wheel
        translate([trail_axle_dx, side * 12.6, axle_z])
            rotate([90, 0, 0])
                cylinder(d=wheel_flange_d + 2.0, h=5.8, center=true);
    }
}

// Printable orientation: flat on split plane Y=0!
module bogie_powered_L_printable() {
    rotate([-90, 0, 0])
        bogie_powered_half(side=-1);
}
module bogie_powered_R_printable() {
    rotate([90, 0, 0])
        bogie_powered_half(side=1);
}

// =============================================================================
// 3. TRAILING / CENTER JACOBS BOGIE (Identical for Center & Rear — Qty 2!)
// =============================================================================
// Local coords: X = 0 pivot, axles at X = ±14.0mm, Z = 0 railhead, Z = 8.0 axle
module bogie_trailing() {
    half_wb = bogie_wb_trail / 2; // 14.0mm
    frame_w = 18.0; // Fits cleanly between inner wheel flanges (±9.9mm)

    difference() {
        union() {
            // Central inner spine carrying both axles + kingpin tower
            translate([-half_wb - 7.5, -frame_w/2, 4.0])
                cube([bogie_wb_trail + 15.0, frame_w, 8.5]);

            // Raised pivot bolster (top at Z = 14.5mm, mates with chassis tongue / floor)
            translate([0, 0, 12.0])
                cylinder(d=14.0, h=2.5);

            // End transom beams connecting inner spine to outer cosmetic sideframes (clear Ø19mm wheels!)
            for (sx = [-1, 1]) {
                translate([sx * (half_wb + 11.2) - 1.5, -17.0, 5.5])
                    cube([3.0, 34.0, 5.5]);
            }

            // Outer decorative MBTA transit truck sideframes (Y = ±15.6..±17.0)
            for (sy = [-1, 1]) {
                translate([-(half_wb + 12.7), sy > 0 ? 15.6 : -17.0, 5.0])
                    cube([bogie_wb_trail + 25.4, 1.4, 6.5]);
                // Journal bearing caps & coil spring details
                for (ax = [-half_wb, half_wb]) {
                    translate([ax - 3.0, sy > 0 ? 16.6 : -17.8, 5.2])
                        cube([6.0, 1.2, 6.0]);
                }
                // Center spring bolster detail
                translate([-3.5, sy > 0 ? 16.6 : -17.8, 5.5])
                    cube([7.0, 1.2, 5.0]);
            }
        }

        // Two 3mm Axle passages + 683ZZ Bearing Pockets (open on bottom for easy drop-in OR press from side!)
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

        // Central M3 Kingpin vertical hole + hex nut trap on underside
        translate([0, 0, 3.0])
            cylinder(d=3.4, h=13.0);
        translate([0, 0, 3.8])
            cylinder(d=6.6, h=3.2, $fn=6);
    }
}

// Printable orientation: flipped upside down so top Z=14.5? Actually bottom Z=4.0 is flat!
// Wait: outer sideframes start at Z=5.0, spine at Z=4.0 -> flip flat on Z=12.5 or make sideframes flush at Z=4.5!
module bogie_trailing_printable() {
    // Flip so flat top bolster & spine print cleanly, or shift Z so Z=4.0 sits at Z=0
    translate([0, 0, -4.0])
        bogie_trailing();
}

// =============================================================================
// 4. CAR A CHASSIS DECK (Motorized Section: X = +8 .. +158)
// =============================================================================
// Holds Overhead Pivot Arch at X = +110, Rear Jacobs Tongue to X = 0, and Front Coupler
module chassis_car_a() {
    deck_w = car_inner_w - 2 * tol_snap; // 37.5mm
    deck_t = 2.2;

    difference() {
        union() {
            // Main floor plate (Z = z_deck_top - deck_t .. z_deck_top -> 10.3..12.5)
            translate([sec_x_start + 0.5, -deck_w/2, z_deck_top - deck_t])
                cube([sec_len - 1.0, deck_w, deck_t]);

            // Side stiffening rails (slide snugly inside lower silver body skirt)
            for (sy = [-1, 1]) {
                translate([sec_x_start + 2.0, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([sec_len - 4.0, 2.0, 4.0]);
            }

            // Rear Jacobs Articulation Tongue (extends from X = +8 to X = 0, Z = 14.8..17.4)
            translate([sec_x_start, -7.0, z_deck_top - deck_t])
                cube([14.0, 14.0, 7.1]); // Step riser from floor to tongue height
            hull() {
                translate([sec_x_start + 2.0, 0, 14.8]) cylinder(d=13.0, h=2.6);
                translate([0, 0, 14.8]) cylinder(d=11.0, h=2.6);
            }

            // Overhead Pivot Arch at X = +bogie_pivot_x (+110mm)
            // Two vertical legs rising along inner walls (Y = ±16.0..±18.75, clear of ±16.5mm TT swivel!)
            for (sy = [-1, 1]) {
                translate([bogie_pivot_x - 4.5, sy > 0 ? deck_w/2 - 2.6 : -deck_w/2, z_deck_top])
                    cube([9.0, 2.6, 31.5]); // Reaches Z = 44.0mm
            }
            // Horizontal top kingpin bridge spanning across Y at Z = 40.0..44.0mm
            translate([bogie_pivot_x - 4.5, -deck_w/2, 40.0])
                cube([9.0, deck_w, 4.0]);
            // Reinforced kingpin boss on top bridge
            translate([bogie_pivot_x, 0, 39.8])
                cylinder(d=11.0, h=4.4);

            // Front & rear M3 body-shell mounting tabs
            for (mx = [sec_x_start + 12.0, sec_x_end - 10.0]) {
                translate([mx, -deck_w/2, z_deck_top])
                    cube([8.0, deck_w, 2.5]);
            }
        }

        // Large cutout in floor for Front Powered Bogie + 28-deg TT motor (X = +66..+148, width 33mm)
        translate([66.0, -16.5, z_deck_top - deck_t - 1.0])
            cube([82.0, 33.0, 10.0]);

        // Overhead Pivot Arch M3 Kingpin Bore (X = +110, Y = 0)
        translate([bogie_pivot_x, 0, 38.0])
            cylinder(d=3.4, h=8.0);

        // Rear Jacobs Tongue M3 Kingpin Bore (X = 0, Y = 0)
        translate([0, 0, 13.0])
            cylinder(d=3.4, h=8.0);

        // Wire pass-through slot behind TT motor into articulation bellows
        translate([sec_x_start + 3.0, -5.0, z_deck_top - 3.0])
            cube([12.0, 10.0, 10.0]);

        // 4x M3 Chassis-to-Skirt retention screw holes on underside
        for (mx = [sec_x_start + 16.0, sec_x_end - 6.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, z_deck_top - 4.0])
                    cylinder(d=3.2, h=8.0);
    }
}

module chassis_car_a_printable() {
    // Flip onto side? No! Print flat on bottom Z=10.3? Wait: the Overhead Pivot Arch bridge spans 32mm at Z=40mm
    // A 32mm straight bridge prints cleanly on Prusa MINI with bridging OR 1 tiny support!
    // Even cleaner: print it as-is flat at Z=0!
    translate([-sec_x_start, 0, -(z_deck_top - 2.2)])
        chassis_car_a();
}

// =============================================================================
// 5. CAR B CHASSIS DECK (Battery, USB-C Charger & PWM Bay: X = -158 .. -8)
// =============================================================================
module chassis_car_b() {
    deck_w = car_inner_w - 2 * tol_snap; // 37.5mm
    deck_t = 2.2;

    difference() {
        union() {
            // Main floor plate (Z = 10.3..12.5)
            translate([-sec_x_end + 0.5, -deck_w/2, z_deck_top - deck_t])
                cube([sec_len - 1.0, deck_w, deck_t]);

            // Side stiffening rails (with ledge at Z=22mm to support snap-in PWM electronics shelf!)
            for (sy = [-1, 1]) {
                translate([-sec_x_end + 2.0, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([sec_len - 4.0, 2.0, 4.0]);
                // Elevated shelf-support pillars around LiPo bay (X = -72..-32, Z = 12.5..22.0)
                translate([-72.0, sy > 0 ? deck_w/2 - 2.2 : -deck_w/2, z_deck_top])
                    cube([40.0, 2.2, 9.5]);
            }

            // Front Jacobs Articulation Tongue (extends from X = -8 to X = 0, Z = 17.8..20.4)
            // Stacks right on top of Car A's tongue (14.8..17.4) with 0.4mm axial clearance!
            translate([-sec_x_start - 14.0, -7.0, z_deck_top - deck_t])
                cube([14.0, 14.0, 10.1]);
            hull() {
                translate([-sec_x_start - 2.0, 0, 17.8]) cylinder(d=13.0, h=2.6);
                translate([0, 0, 17.8]) cylinder(d=11.0, h=2.6);
            }

            // Rear Bogie Pivot Boss at X = -bogie_pivot_x (-110mm), raised slightly so bogie clears deck
            translate([-bogie_pivot_x, 0, z_deck_top - deck_t])
                cylinder(d=14.0, h=4.5);

            // LiPo Battery Retaining End-Stops (Adafruit #258: 62 x 34 x 6.2mm, bay X = -19..-85)
            translate([-19.0, -14.0, z_deck_top]) cube([2.0, 28.0, 6.5]);
            translate([-87.0, -14.0, z_deck_top]) cube([2.0, 28.0, 6.5]);

            // Adafruit #4410 USB-C Micro-Lipo Charger Cradle (at rear X = -132..-157, Z = 15.0)
            // Elevated 2.5mm above deck so charger sits clean above rear bogie swing
            translate([-156.5, -chg_w/2 - 1.5, z_deck_top])
                cube([chg_len + 2.0, chg_w + 3.0, 3.0]);
            for (sy = [-1, 1]) {
                translate([-156.5, sy > 0 ? chg_w/2 : -chg_w/2 - 1.5, z_deck_top + 3.0])
                    cube([chg_len + 2.0, 1.5, 4.5]);
            }
            translate([-131.5, -chg_w/2 - 1.5, z_deck_top + 3.0])
                cube([2.0, chg_w + 3.0, 4.5]);
        }

        // Front Jacobs Tongue M3 Kingpin Bore (X = 0)
        translate([0, 0, 16.0])
            cylinder(d=3.4, h=8.0);

        // Rear Bogie M3 Kingpin Bore (X = -110)
        translate([-bogie_pivot_x, 0, z_deck_top - 4.0])
            cylinder(d=3.4, h=10.0);

        // Rear Bogie Wheel Relief Slots (allows ±15 deg swivel of 19mm flanged wheels!)
        for (sy = [-1, 1]) {
            translate([-bogie_pivot_x - 24.0, sy > 0 ? 9.5 : -16.5, z_deck_top - deck_t - 1.0])
                cube([48.0, 7.0, 4.0]);
        }

        // Velcro / Zip-tie strap slots under LiPo battery bay
        for (sx = [-35.0, -68.0])
            for (sy = [-16.0, 16.0])
                translate([sx - 2.0, sy - 1.2, z_deck_top - 3.0])
                    cube([4.0, 2.4, 5.0]);

        // 4x M3 Chassis-to-Skirt retention holes
        for (mx = [-sec_x_start - 14.0, -sec_x_end + 8.0])
            for (my = [-14.0, 14.0])
                translate([mx, my, z_deck_top - 4.0])
                    cylinder(d=3.2, h=8.0);
    }
}

module chassis_car_b_printable() {
    translate([sec_x_end, 0, -(z_deck_top - 2.2)])
        chassis_car_b();
}

// --- Snap-in PWM Controller Shelf (holds 1803BK board above LiPo in Car B) ---
module pwm_shelf_car_b() {
    shelf_w = car_inner_w - 2 * tol_snap - 0.3; // 37.2mm
    shelf_l = 38.0;
    difference() {
        union() {
            translate([pwm_knob_x - shelf_l/2, -shelf_w/2, 22.0])
                cube([shelf_l, shelf_w, 2.0]);
            // Retaining rim around 32x32mm 1803BK PCB
            for (sy = [-1, 1]) {
                translate([pwm_knob_x - pwm_len/2 - 1.5, sy > 0 ? pwm_w/2 : -pwm_w/2 - 1.5, 24.0])
                    cube([pwm_len + 3.0, 1.5, 4.0]);
            }
            for (sx = [-1, 1]) {
                translate([pwm_knob_x + sx*(pwm_len/2 + 0.75) - 0.75, -pwm_w/2, 24.0])
                    cube([1.5, pwm_w, 4.0]);
            }
        }
        // Wire cutouts on front/rear edges for terminal block leads
        translate([pwm_knob_x - shelf_l/2 - 1, -8.0, 21.0]) cube([5.0, 16.0, 8.0]);
        translate([pwm_knob_x + shelf_l/2 - 4, -8.0, 21.0]) cube([5.0, 16.0, 8.0]);
    }
}

module pwm_shelf_printable() {
    translate([-pwm_knob_x, 0, -22.0])
        pwm_shelf_car_b();
}

// =============================================================================
// 6. CENTER ARTICULATION ACCORDION BELLOWS (Dark Gray, pivots on Center Jacobs)
// =============================================================================
module articulation_bellows() {
    bw = car_w - 4.0; // 38.0mm wide (tucks cleanly inside Car A & B end portals!)
    bh = z_white_top - z_deck_top; // 36.0mm tall (Z = 12.5..48.5)
    bl = 19.0; // Overlaps slightly into both car ends (gap is 16mm)
    num_ribs = 5;
    rib_pitch = bl / num_ribs;

    difference() {
        union() {
            // Core smooth oval/rounded bellows shell
            translate([-bl/2, -bw/2 + 2.0, z_deck_top + 1.0])
                cube([bl, bw - 4.0, bh - 1.5]);
            // Ribbed accordion pleats (signature Type 7 look!)
            for (i = [0 : num_ribs - 1]) {
                rx = -bl/2 + (i + 0.5) * rib_pitch;
                translate([rx - 1.1, -bw/2, z_deck_top + 1.0])
                    cube([2.2, bw, bh - 1.0]);
            }
            // Lower kingpin anchor bar at Z = 21.0..23.2 (sits above Car B tongue on shared kingpin!)
            translate([-5.5, -bw/2 + 2.0, 21.0])
                cube([11.0, bw - 4.0, 2.2]);
        }
        // Hollow interior wire-routing tunnel (ample room for flexible 26 AWG wires!)
        translate([-bl/2 - 1.0, -bw/2 + 4.5, 23.2])
            cube([bl + 2.0, bw - 9.0, bh - 13.0]);
        // Lower clearance cutout so Car A & Car B articulation tongues swing freely up to ±16 deg!
        translate([-bl/2 - 1.0, -14.0, z_deck_top])
            cube([bl + 2.0, 28.0, 8.5]);
        // Central M3 Jacobs Kingpin Bore
        translate([0, 0, 20.0])
            cylinder(d=3.5, h=5.0);
    }
}

module articulation_bellows_printable() {
    // Print upright on flat bottom face
    translate([0, 0, -(z_deck_top + 1.0)])
        articulation_bellows();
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
