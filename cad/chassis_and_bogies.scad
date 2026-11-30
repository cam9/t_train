// =============================================================================
// MBTA Green Line Kinki Sharyo Type 7 (#3656) — 1:87 HO Drivetrain, Bogies & Chassis (v4.0)
// 2-Section Articulated Architecture with Center Jacobs Bogie (X = 0)
//   - Front Powered Bogie (X = +80.3): 2-piece clamshell for GW1812-N20 Double-Shaft Worm Motor
//     (sits 100% BELOW window sill — completely invisible through laser-cut smoked windows!)
//   - Center Jacobs Bogie (X = 0): Shared M3 kingpin linking Car A, Car B & Bellows
//   - Rear Trailing Bogie (X = -80.3): Identical to Center Jacobs Bogie
//   - Car A Chassis: GW1812-N20 cutout + Adafruit #3898 Slim 400mAh LiPo + Belly Reed Switch
//   - Car B Chassis: QT Py #4600 + Charger BFF #5397 + DRV8833 #3297 + Optional Ø22mm Brass Bell!
// =============================================================================
include <params.scad>;

// =============================================================================
// 1. 1:87 HO WHEELS (Ø11.6 mm Tread, Ø13.8 mm Flange, True 16.5 mm HO Gauge)
// =============================================================================

// Drive Wheel (Qty 2): Press-fits directly onto GW1812-N20 Ø3.0mm D-shaft (2.5mm flat)!
// Includes 8mm ID x 1.5mm CS silicone O-ring traction groove for quiet grip on plastic rail.
module drive_wheel() {
    hub_inner = 1.4; // Inner spacer offset so flange inner face sits at Y = ±7.35mm from Y=±6.0mm gearbox
    total_w = hub_inner + wheel_flange_w + wheel_tread_w; // 5.55mm
    groove_z = hub_inner + wheel_flange_w + wheel_tread_w * 0.52;

    difference() {
        union() {
            // Inner standoff hub clearing GW1812-N20 gearbox face (Y = ±6.0mm -> ±7.4mm)
            cylinder(d=7.2, h=hub_inner + 0.2);
            // Tapered wheel flange (sits on inner side facing rail inner edge)
            translate([0, 0, hub_inner])
                cylinder(d1=wheel_flange_d - 0.4, d2=wheel_flange_d, h=wheel_flange_w);
            // Main wheel tread
            translate([0, 0, hub_inner + wheel_flange_w])
                cylinder(d=wheel_tread_d, h=wheel_tread_w);
        }
        // Silicone O-ring traction tire groove
        translate([0, 0, groove_z])
            rotate_extrude()
                translate([wheel_tread_d/2, 0])
                    circle(r=oring_groove_w/2, $fn=20);
        // Ø3.0 mm D-cut bore matching GW1812-N20 dual output shafts (2.5 mm across flat)
        translate([0, 0, -0.1])
            linear_extrude(height=total_w + 0.2)
                intersection() {
                    circle(d=n20_shaft_d + tol_press);
                    translate([-(n20_shaft_d/2 + 0.5), -(n20_shaft_d/2 + 0.5)])
                        square([n20_shaft_d + 1.0, n20_shaft_flat + tol_press + 0.5]);
                }
        // Decorative recessed transit wheel face (outer side)
        translate([0, 0, total_w - 0.8])
            difference() {
                cylinder(d=8.6, h=1.0);
                cylinder(d=5.4, h=1.2);
            }
    }
}

// Idler Wheel (Qty 10): Spins freely on Ø2.0mm stainless steel dowel pin (or M2 screw / 1.75mm filament!)
module idler_wheel() {
    total_w = wheel_flange_w + wheel_tread_w; // 4.15mm
    difference() {
        union() {
            cylinder(d1=wheel_tread_d - 0.25, d2=wheel_tread_d, h=wheel_tread_w);
            translate([0, 0, wheel_tread_w])
                cylinder(d1=wheel_flange_d, d2=wheel_flange_d - 0.4, h=wheel_flange_w);
            translate([0, 0, total_w])
                cylinder(d=4.4, h=0.35);
        }
        // Smooth free-running bore for Ø2.0 mm steel pin
        translate([0, 0, -0.1]) cylinder(d=idler_axle_d + tol_loose, h=total_w + 0.6);
        // Recessed transit wheel web
        translate([0, 0, -0.1])
            difference() {
                cylinder(d=8.4, h=0.8);
                cylinder(d=4.8, h=1.0);
            }
    }
}

// =============================================================================
// 2. FRONT POWERED BOGIE (2-Piece Clamshell for GW1812-N20 Double-Shaft Worm Motor)
//    Motor sits HORIZONTALLY & LENGTHWISE at Z = 0.7..11.0 mm — 100% below window sill!
// =============================================================================
module n20_worm_envelope(clearance=0.22) {
    // Output shaft axis at X = drive_axle_dx (+11mm), Z = axle_z (5.8mm)
    // Gearbox extends -X from shaft (+11mm -> -4.5mm), N20 motor tail extends further -X (-4.5mm -> -20.5mm)
    translate([drive_axle_dx, 0, axle_z]) {
        // Metal worm gearbox (18.1 x 12.0 x 10.2 mm; shaft is ~4.5mm from front face)
        translate([-13.6 - clearance, -(n20_gb_w/2 + clearance), -(n20_gb_h/2 + clearance)])
            cube([n20_gb_l + 2*clearance, n20_gb_w + 2*clearance, n20_gb_h + 2*clearance]);
        // N20 micro motor body behind gearbox (16 x 12 x 10 mm)
        translate([-(13.6 + n20_motor_l) - clearance, -(n20_gb_w/2 + clearance), -(5.0 + clearance)])
            cube([n20_motor_l + 2*clearance, n20_gb_w + 2*clearance, 10.0 + 2*clearance]);
        // Dual Ø3mm output shaft clearance tunnel
        rotate([90, 0, 0])
            cylinder(d=n20_shaft_d + 1.2, h=n20_shaft_span + 2.0, center=true);
    }
}

module bogie_powered_half(side=1) {
    // Inner frame hugs the 12mm wide GW1812-N20 gearbox -> total inner width = 14.0mm (Y = ±7.0mm)
    // Leaves crisp clearance for wheel flanges at Y = ±7.35mm and tread out to Y = ±11.5mm!
    w_inner = 7.0;
    sf_in   = 12.2; // Outer sculpted transit sideframe starts outside wheels at Y = ±12.2mm!
    sf_out  = 13.4;

    difference() {
        union() {
            // Main horizontal gearbox clamshell & trailing axle cradle (X = -22..+18, Z = 2.6..11.6)
            translate([-22.0, side > 0 ? 0.04 : -w_inner, 2.6])
                cube([40.0, w_inner - 0.04, 9.0]);
            // Top kingpin boss (sits at Z = 11.6..14.0 -> mates under Car A's low pivot crossbar at Z=14.2!)
            translate([-5.0, side > 0 ? 0.04 : -5.5, 11.4])
                cube([10.0, 5.46, 2.6]);
            // Rear sideframe bridge arm behind trailing wheel (X = -22..-19.8)
            translate([-22.0, side > 0 ? 0.04 : -sf_out, 4.0])
                cube([2.4, sf_out - 0.04, 4.0]);
            // Front sideframe bridge arm ahead of drive wheel (X = +16.2..+18.4)
            translate([16.2, side > 0 ? 0.04 : -sf_out, 4.0])
                cube([2.2, sf_out - 0.04, 4.0]);

            // Sculpted HO Transit Bogie Sideframe outside wheels (axleboxes, coil springs & equalizer!)
            translate([-22.0, side > 0 ? sf_in : -sf_out, 4.0])
                cube([40.4, sf_out - sf_in, 4.2]);
            translate([-15.0, side > 0 ? sf_in + 0.2 : -sf_out, 3.0])
                cube([30.0, 1.0, 1.5]);
            for (ax = [trail_axle_dx, drive_axle_dx]) {
                translate([ax - 2.4, side > 0 ? sf_in + 0.6 : -(sf_out + 0.6), 3.6])
                    cube([4.8, 1.2, 4.6]);
                translate([ax, side > 0 ? sf_out + 0.5 : -(sf_out + 0.5), axle_z])
                    rotate([90, 0, 0]) cylinder(d=3.2, h=0.8, center=true, $fn=18);
                for (dx = [-3.2, 3.2]) {
                    translate([ax + dx, side > 0 ? sf_out + 0.2 : -(sf_out + 0.2), 4.2])
                        cylinder(d=1.6, h=3.2, $fn=12);
                }
            }
            // Central bolster block & twin secondary springs
            translate([-2.8, side > 0 ? sf_in + 0.6 : -(sf_out + 0.6), 3.4])
                cube([5.6, 1.2, 4.8]);
            for (sx = [-1.3, 1.3]) {
                translate([sx, side > 0 ? sf_out + 0.4 : -(sf_out + 0.4), 3.8])
                    cylinder(d=1.9, h=3.6, $fn=12);
            }
        }

        // Hollow pocket for GW1812-N20 Double-Shaft Worm Motor
        n20_worm_envelope(clearance=0.22);

        // Rear motor wire exit slot (X = -23..-18)
        translate([-23.0, -4.5, 4.0]) cube([6.0, 9.0, 5.5]);

        // 2x M2.5 Clamshell clamping screw holes (front X=+16.5, rear X=-18.5)
        translate([16.5, 0, 9.5])  rotate([90, 0, 0]) cylinder(d=2.7, h=20, center=true);
        translate([-18.5, 0, 9.5]) rotate([90, 0, 0]) cylinder(d=2.7, h=20, center=true);

        // Trailing idler axle bore (Ø2.0 mm steel pin press-fit into inner bogie walls)
        translate([trail_axle_dx, 0, axle_z])
            rotate([90, 0, 0]) cylinder(d=idler_axle_d + tol_press, h=18.0, center=true);

        // Central M3 Kingpin bore + hex nut recess at X = 0
        translate([0, 0, 10.5]) cylinder(d=3.3, h=5.0);

        // Generous wheel clearance wells
        for (ax = [drive_axle_dx, trail_axle_dx]) {
            translate([ax, side * 9.5, axle_z])
                rotate([90, 0, 0]) cylinder(d=wheel_flange_d + 1.6, h=4.8, center=true);
        }
    }
}

module bogie_powered_L_printable() { rotate([-90, 0, 0]) bogie_powered_half(side=-1); }
module bogie_powered_R_printable() { rotate([ 90, 0, 0]) bogie_powered_half(side= 1); }

// =============================================================================
// 3. TRAILING / CENTER JACOBS BOGIE (1:87 HO — Identical for Center & Rear, Qty 2!)
// =============================================================================
module bogie_trailing() {
    half_wb = bogie_wb_trail / 2; // 10.2mm
    frame_w = 13.6;
    sf_in   = 12.2;
    sf_out  = 13.4;

    difference() {
        union() {
            // Central axlebox spine
            translate([-half_wb - 5.5, -frame_w/2, 3.0])
                cube([bogie_wb_trail + 11.0, frame_w, 6.2]);
            // Top kingpin bearing pad (Z = 9.2..10.6 -> supports Car A & Car B tongues cleanly!)
            translate([0, 0, 9.0]) cylinder(d=10.5, h=1.8);
            // Cross end-beams supporting outer sculpted sideframes
            for (sx = [-1, 1]) {
                translate([sx * (half_wb + 8.0) - 1.1, -sf_out, 4.0])
                    cube([2.2, 2 * sf_out, 4.0]);
            }
            for (sy = [-1, 1]) {
                translate([-(half_wb + 9.1), sy > 0 ? sf_in : -sf_out, 4.0])
                    cube([bogie_wb_trail + 18.2, sf_out - sf_in, 4.2]);
                translate([-(half_wb + 3.5), sy > 0 ? sf_in + 0.2 : -sf_out, 3.0])
                    cube([bogie_wb_trail + 7.0, 1.0, 1.5]);
                for (ax = [-half_wb, half_wb]) {
                    translate([ax - 2.4, sy > 0 ? sf_in + 0.6 : -(sf_out + 0.6), 3.6])
                        cube([4.8, 1.2, 4.6]);
                    translate([ax, sy > 0 ? sf_out + 0.5 : -(sf_out + 0.5), axle_z])
                        rotate([90, 0, 0]) cylinder(d=3.2, h=0.8, center=true, $fn=18);
                    for (dx = [-3.1, 3.1]) {
                        translate([ax + dx, sy > 0 ? sf_out + 0.2 : -(sf_out + 0.2), 4.2])
                            cylinder(d=1.6, h=3.2, $fn=12);
                    }
                }
                translate([-2.8, sy > 0 ? sf_in + 0.6 : -(sf_out + 0.6), 3.4])
                    cube([5.6, 1.2, 4.8]);
                for (sx = [-1.3, 1.3]) {
                    translate([sx, sy > 0 ? sf_out + 0.4 : -(sf_out + 0.4), 3.8])
                        cylinder(d=1.9, h=3.6, $fn=12);
                }
            }
        }
        // Ø2.0 mm axle pin bores
        for (ax = [-half_wb, half_wb]) {
            translate([ax, 0, axle_z])
                rotate([90, 0, 0]) cylinder(d=idler_axle_d + tol_press, h=frame_w + 2.0, center=true);
        }
        // Central M3 Kingpin bore + hex nut capture pocket
        translate([0, 0, 2.5]) cylinder(d=3.3, h=9.0);
        translate([0, 0, 2.8]) cylinder(d=6.4, h=2.6, $fn=6);
    }
}

module bogie_trailing_printable() { translate([0, 0, -3.0]) bogie_trailing(); }

// =============================================================================
// 4. CAR A CHASSIS DECK (1:87 HO Front Section: X = +5.1 .. +114.6)
//    - Front cutout + LOW pivot crossbar for GW1812-N20 (100% below window line!)
//    - Slim Adafruit #3898 400mAh LiPo cradle (36 x 17 x 7.8 mm)
//    - Recessed belly pocket for 14mm Glass Reed Switch (station stop sensor!)
// =============================================================================
module chassis_car_a() {
    deck_w = car_inner_w - 2 * tol_snap; // 27.3 mm
    deck_t = 1.8;

    difference() {
        union() {
            // Main floor plate (rounded front corners match HO nose_corner_r!)
            translate([sec_x_start + 0.4, 0, z_deck_top - deck_t])
                linear_extrude(height=deck_t)
                    hull() {
                        translate([0, -deck_w/2]) square([sec_len - 5.5, deck_w]);
                        for (sy = [-1, 1])
                            translate([sec_len - 3.8, sy * (deck_w/2 - 2.6)]) circle(r=2.6);
                    }

            // Side stiffening rails (low profile — stays below window sill!)
            for (sy = [-1, 1]) {
                translate([sec_x_start + 1.5, sy > 0 ? deck_w/2 - 1.6 : -deck_w/2, z_deck_top])
                    cube([sec_len - 7.0, 1.6, 3.2]);
            }

            // Rear Jacobs Articulation Tongue (extends to X = 0, Z = 10.8..12.8)
            translate([sec_x_start, -5.2, z_deck_top - deck_t])
                cube([10.0, 10.4, 5.4]);
            hull() {
                translate([sec_x_start + 1.5, 0, 10.8]) cylinder(d=9.6, h=2.0);
                translate([0, 0, 10.8]) cylinder(d=8.4, h=2.0);
            }

            // Sleek LOW Overhead Pivot Crossbar at X = +bogie_pivot_x (+80.3mm, Z = 14.2..16.8mm!)
            // Completely hidden below the Z = 19.6mm window sill!
            for (sy = [-1, 1]) {
                translate([bogie_pivot_x - 3.5, sy > 0 ? deck_w/2 - 2.0 : -deck_w/2, z_deck_top])
                    cube([7.0, 2.0, 7.7]);
            }
            translate([bogie_pivot_x - 3.5, -deck_w/2, 14.2])
                cube([7.0, deck_w, 2.6]);
            translate([bogie_pivot_x, 0, 14.0])
                cylinder(d=8.8, h=3.0);

            // Slim LiPo Battery Cradle (Adafruit #3898: 36 x 17 x 7.8 mm at X = +14..+52 mm)
            translate([13.0, -lipo_w/2 - 1.2, z_deck_top]) cube([1.6, lipo_w + 2.4, 5.2]);
            translate([52.0, -lipo_w/2 - 1.2, z_deck_top]) cube([1.6, lipo_w + 2.4, 5.2]);
            for (sy = [-1, 1]) {
                translate([14.6, sy > 0 ? lipo_w/2 : -lipo_w/2 - 1.2, z_deck_top])
                    cube([37.4, 1.2, 4.0]);
            }

            // Belly Boss for 14mm Glass Reed Switch (sits just 2.2mm above track ties for crisp magnet trigger!)
            translate([24.0, -2.8, z_deck_top - deck_t - 2.2])
                cube([18.0, 5.6, 2.4]);
        }

        // Front Powered Bogie + GW1812-N20 cutout (X = +56 .. +104 mm)
        translate([56.0, -11.8, z_deck_top - deck_t - 1.0])
            cube([48.0, 23.6, 8.0]);

        // Kingpin holes (Front pivot + Center Jacobs)
        translate([bogie_pivot_x, 0, 13.0]) cylinder(d=3.3, h=5.0);
        translate([0, 0, 9.5]) cylinder(d=3.3, h=5.0);

        // Recessed 14mm Glass Reed Switch channel underneath Car A belly (X = +25..+41 mm)
        translate([25.0, -1.5, z_deck_top - deck_t - 2.4])
            cube([16.0, 3.0, 2.6]);
        // Wire pass-through holes from reed switch into cabin
        translate([25.5, 0, z_deck_top - 4.5]) cylinder(d=2.4, h=6.0);
        translate([40.5, 0, z_deck_top - 4.5]) cylinder(d=2.4, h=6.0);

        // Wire pass-through slot into bellows
        translate([sec_x_start + 2.0, -4.0, z_deck_top - 3.0])
            cube([8.0, 8.0, 6.0]);

        // 4x M2.5 Chassis-to-Skirt retention screw holes
        for (mx = [sec_x_start + 11.0, sec_x_end - 8.0])
            for (my = [-9.8, 9.8])
                translate([mx, my, z_deck_top - 3.5])
                    cylinder(d=2.7, h=7.0);
    }
}

module chassis_car_a_printable() {
    translate([-sec_x_start, 0, -(z_deck_top - 1.8 - 2.2)]) chassis_car_a();
}

// =============================================================================
// 5. CAR B CHASSIS DECK (1:87 HO Rear Section: X = -114.6 .. -5.1)
//    - Front Bay (X = -12..-36): Stacked QT Py SAMD21 #4600 + LiPo Charger BFF #5397
//      with bottom USB-C hatch (charge & drag-and-drop code.py without opening shell!)
//    - Middle Bay (X = -39..-67): Adafruit DRV8833 #3297 Dual H-Bridge Motor Driver
//    - Rear Bay (X = -69..-110): Open bay for optional Ø22mm Brass Bell + #2776 Solenoid!
// =============================================================================
module chassis_car_b() {
    deck_w = car_inner_w - 2 * tol_snap; // 27.3 mm
    deck_t = 1.8;

    difference() {
        union() {
            // Main floor plate (mirrored rounded rear corners!)
            translate([-sec_x_start - 0.4, 0, z_deck_top - deck_t])
                rotate([0, 0, 180])
                    linear_extrude(height=deck_t)
                        hull() {
                            translate([0, -deck_w/2]) square([sec_len - 5.5, deck_w]);
                            for (sy = [-1, 1])
                                translate([sec_len - 3.8, sy * (deck_w/2 - 2.6)]) circle(r=2.6);
                        }

            // Side stiffening rails
            for (sy = [-1, 1]) {
                translate([-sec_x_end + 5.5, sy > 0 ? deck_w/2 - 1.6 : -deck_w/2, z_deck_top])
                    cube([sec_len - 7.0, 1.6, 3.2]);
            }

            // Front Jacobs Articulation Tongue (extends to X = 0, Z = 13.0..15.0)
            translate([-sec_x_start - 10.0, -5.2, z_deck_top - deck_t])
                cube([10.0, 10.4, 7.6]);
            hull() {
                translate([-sec_x_start - 1.5, 0, 13.0]) cylinder(d=9.6, h=2.0);
                translate([0, 0, 13.0]) cylinder(d=8.4, h=2.0);
            }

            // Rear Bogie Pivot Boss at X = -bogie_pivot_x (-80.3mm)
            translate([-bogie_pivot_x, 0, z_deck_top - deck_t])
                cylinder(d=10.5, h=3.4);

            // QT Py #4600 + Charger BFF #5397 Snap-In Retaining Walls (X = -12.5 .. -35.5)
            for (sy = [-1, 1]) {
                translate([qtpy_x - qtpy_len/2, sy > 0 ? qtpy_w/2 : -qtpy_w/2 - 1.3, z_deck_top])
                    cube([qtpy_len, 1.3, 4.5]);
            }
            translate([qtpy_x - qtpy_len/2 - 1.3, -qtpy_w/2 - 1.3, z_deck_top])
                cube([1.3, qtpy_w + 2.6, 4.5]);

            // DRV8833 #3297 Motor Driver Retaining Walls (X = -39.5 .. -66.5)
            for (sy = [-1, 1]) {
                translate([drv_x - drv_len/2, sy > 0 ? drv_w/2 : -drv_w/2 - 1.3, z_deck_top])
                    cube([drv_len, 1.3, 3.8]);
            }
            translate([drv_x - drv_len/2 - 1.3, -drv_w/2 - 1.3, z_deck_top])
                cube([1.3, drv_w + 2.6, 3.8]);
        }

        // Jacobs & Rear Bogie M3 kingpin bores
        translate([0, 0, 11.5]) cylinder(d=3.3, h=5.0);
        translate([-bogie_pivot_x, 0, z_deck_top - 3.0]) cylinder(d=3.3, h=8.0);

        // Belly USB-C & Charger BFF ON/OFF Switch Hatch under QT Py (X = -14..-33mm)
        translate([qtpy_x - 9.0, -6.0, z_deck_top - deck_t - 1.0])
            cube([18.0, 12.0, 4.0]);

        // Rear wheel clearance slots above Rear Bogie
        for (sy = [-1, 1]) {
            translate([-bogie_pivot_x - 18.0, sy > 0 ? 7.2 : -12.2, z_deck_top - deck_t - 1.0])
                cube([36.0, 5.0, 3.5]);
        }

        // 4x M2.5 Chassis-to-Skirt retention screw holes
        for (mx = [-sec_x_start - 11.0, -sec_x_end + 8.0])
            for (my = [-9.8, 9.8])
                translate([mx, my, z_deck_top - 3.5])
                    cylinder(d=2.7, h=7.0);
    }
}

module chassis_car_b_printable() {
    translate([sec_x_end, 0, -(z_deck_top - 1.8)]) chassis_car_b();
}

// =============================================================================
// 6. CENTER ARTICULATION ACCORDION BELLOWS (1:87 HO — Matches Curved Roof!)
// =============================================================================
module bellows_arch_yz(inset=0) {
    hw = (car_w - 1.9) / 2 - inset;
    h_a = z_roof_top - z_white_top;
    polygon([
        [-hw,        z_deck_top + 0.6],
        [ hw,        z_deck_top + 0.6],
        [ hw,        z_white_top],
        [ hw - 0.65, z_white_top + h_a * 0.35],
        [ hw - 2.0,  z_white_top + h_a * 0.68],
        [ hw - 4.4,  z_white_top + h_a * 0.90],
        [ hw - 6.4,  z_roof_top - 0.3],
        [-(hw - 6.4), z_roof_top - 0.3],
        [-(hw - 4.4), z_white_top + h_a * 0.90],
        [-(hw - 2.0), z_white_top + h_a * 0.68],
        [-(hw - 0.65), z_white_top + h_a * 0.35],
        [-hw,        z_white_top]
    ]);
}

module articulation_bellows() {
    bl = 12.8;
    num_ribs = 7;
    rib_pitch = bl / num_ribs;

    difference() {
        union() {
            rotate([90, 0, 90])
                linear_extrude(height=bl, center=true)
                    bellows_arch_yz(0.8);
            for (i = [0 : num_ribs - 1]) {
                rx = -bl/2 + (i + 0.5) * rib_pitch;
                translate([rx, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height=0.9, center=true)
                            bellows_arch_yz(0);
            }
            // Lower kingpin anchor bar at Z = 15.4..17.2 (above Car B tongue!)
            translate([-4.2, -12.5, 15.4])
                cube([8.4, 25.0, 1.8]);
        }
        // Hollow interior wire tunnel
        translate([-bl/2 - 1.0, -10.2, 17.2])
            cube([bl + 2.0, 20.4, 15.5]);
        // Lower clearance cutout so Car A & Car B tongues swing freely
        translate([-bl/2 - 1.0, -10.2, z_deck_top])
            cube([bl + 2.0, 20.4, 6.2]);
        // Central M3 Jacobs Kingpin Bore
        translate([0, 0, 14.5]) cylinder(d=3.4, h=4.5);
    }
}

module articulation_bellows_printable() {
    translate([0, 0, -(z_deck_top + 0.6)]) articulation_bellows();
}

// =============================================================================
// 7. OPTIONAL DROP-IN MINI BRASS BELL + SOLENOID CRADLE (Car B Rear Bay, 1:87 HO!)
//    Holds Adafruit #2776 5V Mini Solenoid (20x12x11mm) + Ø22mm Brass Mini Bell Dome!
// =============================================================================
module bell_solenoid_mount_car_b() {
    base_l = 36.0;
    base_w = car_inner_w - 2 * tol_snap - 0.5; // 26.8 mm
    difference() {
        union() {
            // Slotted acoustic soundboard deck
            cube([base_l, base_w, 1.8], center=true);
            // Side support legs resting cleanly on Car B floor inside stiffening rails
            for (sy = [-1, 1]) {
                translate([0, sy * (base_w/2 - 1.2), -2.2])
                    cube([base_l, 2.4, 3.2], center=true);
            }
            // Adafruit #2776 Mini Solenoid Cradle aimed at Ø22mm brass bell rim
            translate([-7.0, 0, 5.2])
                difference() {
                    cube([22.4, 14.8, 9.6], center=true);
                    translate([0, 0, 1.1]) cube([20.4, 12.4, 10.0], center=true);
                    translate([10.2, 0, 1.4]) cube([4.5, 7.6, 7.6], center=true);
                    translate([-10.2, 0, 1.8]) cube([4.5, 7.6, 6.6], center=true);
                }
            // M3 Bell Dome Standoff Post (for Ø22 mm solid brass dome!)
            translate([11.8, 0, 5.4])
                cylinder(d=6.2, h=9.8, center=true);
        }
        translate([11.8, 0, 4.5]) cylinder(d=3.1, h=18.0, center=true);
        // Acoustic sound vent slots
        for (vy = [-9.2, 9.2]) {
            translate([0, vy, 0]) cube([22.0, 3.2, 5.0], center=true);
        }
        // Zip-tie slots under solenoid cradle
        for (sx = [-11.5, -2.5]) {
            translate([sx, 0, 0]) cube([2.2, 16.5, 5.0], center=true);
        }
    }
}

module bell_solenoid_mount_printable() {
    translate([0, 0, 3.8]) bell_solenoid_mount_car_b();
}

// --- CLI Export Selector ---
part = "none";
if (part == "drive_wheel")           drive_wheel();
if (part == "idler_wheel")           idler_wheel();
if (part == "bogie_powered_L")       bogie_powered_L_printable();
if (part == "bogie_powered_R")       bogie_powered_R_printable();
if (part == "bogie_trailing")        bogie_trailing_printable();
if (part == "chassis_car_a")         chassis_car_a_printable();
if (part == "chassis_car_b")         chassis_car_b_printable();
if (part == "articulation_bellows")  articulation_bellows_printable();
if (part == "bell_solenoid_mount")   bell_solenoid_mount_printable();
