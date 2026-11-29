// =============================================================================
// Full Assembly, Exploded View & Mechanical Cutaway Preview
// Used to visually verify clearances, livery proportions, and alignment!
// =============================================================================
include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <train_body.scad>;

// Official MBTA Green Line Palette
col_green     = [0.00, 0.52, 0.24]; // #00843D MBTA Green
col_white     = [0.95, 0.96, 0.97]; // Crisp White
col_silver    = [0.74, 0.76, 0.78]; // Stainless Silver-Gray
col_darkgray  = [0.24, 0.26, 0.28]; // Roof / Bogies / Bellows
col_track     = [0.30, 0.30, 0.32]; // Dark Charcoal Track
col_red       = [0.82, 0.12, 0.14]; // Holiday Bow / Taillights
col_yellow    = [0.95, 0.78, 0.10]; // Adafruit TT Motor (#3777)
col_lipo      = [0.78, 0.80, 0.85]; // LiPo foil pouch
col_pcb       = [0.10, 0.35, 0.70]; // Adafruit / PWM PCBs

view_mode = "assembled"; // "assembled" | "exploded" | "cutaway"

module wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_darkgray)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0])
                    idler_wheel();
    }
    // 3mm Steel Axle Rod
    color([0.85, 0.85, 0.88])
        translate([ax_x, 0, axle_z])
            rotate([90, 0, 0])
                cylinder(d=axle_d, h=axle_len, center=true);
}

module wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_darkgray)
            translate([ax_x, sy * 17.5, axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0])
                    drive_wheel();
        // Black Rubber O-Ring Traction Tire
        color([0.1, 0.1, 0.1])
            translate([ax_x, sy * rail_center_half, axle_z])
                rotate([90, 0, 0])
                    rotate_extrude()
                        translate([wheel_tread_d/2, 0])
                            circle(r=0.75, $fn=16);
    }
}

module car_section_body(is_car_b=false, explode=0) {
    // Assembles the 4 color-separated bands in local coords (X = 0..sec_len)
    color(col_silver)
        translate([0, 0, z_skirt_bot + explode * 0.4])
            skirt_silver(is_car_b=is_car_b);

    color(col_green)
        translate([0, 0, z_silver_top + explode * 1.1])
            band_green();

    color(col_white)
        translate([0, 0, z_green_top + explode * 1.9])
            upper_white();

    color(col_darkgray)
        translate([0, 0, z_white_top + explode * 2.8])
            roof_dark_gray(is_car_b=is_car_b);

    if (!is_car_b) {
        // Raised Diamond Pantograph on Car A roof!
        color(col_darkgray)
            translate([96.0, 0, z_roof_top + 1.5 + explode * 3.6]) {
                for (py = [-7.0, 7.0]) {
                    translate([0, py - 0.9, 0])
                        rotate([90, 0, 0])
                            pantograph_side_arm();
                }
                translate([8.0, 0, 14.5 + explode * 0.4])
                    pantograph_shoe();
            }
        // Snap-On Holiday Wreath on Car A front nose!
        translate([sec_len + 2.8 + explode * 0.8, 0, z_silver_top + 1.5 + explode * 1.1])
            rotate([0, 90, 0]) {
                color([0.05, 0.42, 0.16]) christmas_wreath_green();
                color(col_red) translate([4.5, 0, 2.0]) rotate([0, 0, 90]) christmas_wreath_bow_red();
            }
    } else {
        // Disguised HVAC Fan PWM Speed Knob on Car B roof!
        color(col_darkgray)
            translate([-pwm_knob_x - sec_x_start, 0, z_roof_top + 2.2 + explode * 3.5])
                hvac_speed_knob();
    }
}

module full_train(explode=0, cutaway=false) {
    // Track underneath (3 straights centered under train!)
    color(col_track)
        translate([-210, 0, -rail_top_z]) {
            track_straight(straight_len);
            translate([straight_len, 0, 0]) track_straight(straight_len);
            translate([2*straight_len, 0, 0]) track_straight(straight_len);
        }

    // --- 3 BOGIES ---
    // 1. Front Powered Bogie (at X = +bogie_pivot_x = +110)
    translate([bogie_pivot_x, 0, 0]) {
        color(col_darkgray) bogie_powered_half(side=-1);
        color(col_darkgray) bogie_powered_half(side=1);
        wheelset_drive(drive_axle_dx);
        wheelset_idler(trail_axle_dx);
        // Adafruit TT Motor (#3777 Yellow!)
        color(col_yellow) tt_motor_envelope(clearance=0);
    }

    // 2. Center Jacobs Articulation Bogie (at X = 0)
    translate([0, 0, 0]) {
        color(col_darkgray) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }

    // 3. Rear Trailing Bogie (at X = -110)
    translate([-bogie_pivot_x, 0, 0]) {
        color(col_darkgray) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }

    // --- CHASSIS DECKS & INTERNAL ELECTRONICS ---
    color([0.38, 0.40, 0.42]) chassis_car_a();
    color([0.38, 0.40, 0.42]) chassis_car_b();
    color([0.38, 0.40, 0.42]) translate([0, 0, explode * 0.6]) pwm_shelf_car_b();

    // Electronics Mockups in Car B (Verify zero interference!)
    // Adafruit #258 1200mAh LiPo (62x34x6.2mm)
    color(col_lipo)
        translate([-84.0, -17.0, z_deck_top + 0.3])
            cube([62.0, 34.0, 6.2]);
    // 1803BK PWM Speed Controller (32x32x15mm)
    color(col_pcb)
        translate([pwm_knob_x - 16.0, -16.0, 24.2 + explode * 0.6])
            cube([32.0, 32.0, 14.0]);
    // Potentiometer shaft rising to roof knob
    color([0.85, 0.85, 0.88])
        translate([pwm_knob_x, 0, 38.0 + explode * 0.6])
            cylinder(d=6.0, h=18.0);
    // Adafruit #4410 USB-C Micro-Lipo Charger (24x19x7.2mm)
    color(col_pcb)
        translate([-156.0, -9.5, z_deck_top + 3.2])
            cube([24.0, 19.0, 7.2]);

    // --- CENTER ACCORDION BELLOWS ---
    color(col_darkgray)
        translate([0, 0, explode * 0.5])
            articulation_bellows();

    // --- CAR A & CAR B BODY SHELLS ---
    if (!cutaway) {
        // Car A (+X)
        translate([sec_x_start, 0, 0])
            car_section_body(is_car_b=false, explode=explode);
        // Car B (-X, mirrored 180 deg around Z!)
        translate([-sec_x_start, 0, 0])
            rotate([0, 0, 180])
                car_section_body(is_car_b=true, explode=explode);
    } else {
        // Cutaway: slice away the front (+Y < 0) half of the body shells to reveal drivetrain & electronics!
        difference() {
            union() {
                translate([sec_x_start, 0, 0])
                    car_section_body(is_car_b=false, explode=0);
                translate([-sec_x_start, 0, 0])
                    rotate([0, 0, 180])
                        car_section_body(is_car_b=true, explode=0);
            }
            translate([-200, -40, 0])
                cube([400, 40.5, 90]);
        }
    }
}

if (view_mode == "assembled") full_train(explode=0, cutaway=false);
if (view_mode == "exploded")  full_train(explode=10, cutaway=false);
if (view_mode == "cutaway")   full_train(explode=0, cutaway=true);
