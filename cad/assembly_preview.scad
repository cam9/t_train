// =============================================================================
// Pininfarina MBTA AnsaldoBreda Type 8 (1:64 Scale) — Full Assembly Preview
// Renders Assembled 3/4 Hero, Side Elevation, Front Nose, Exploded & Cutaway!
// =============================================================================
include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <train_body.scad>;

// Official Pininfarina MBTA Type 8 Palette (matched directly to real Boston #3840/#3882!)
col_green     = [0.00, 0.52, 0.28]; // #00843D MBTA Green lower skirt & sculpted nose prow
col_silver    = [0.76, 0.78, 0.80]; // Metallic Silver-Gray Pininfarina body & wedge roof cowls
col_charcoal  = [0.19, 0.21, 0.23]; // Dark Charcoal cab face mask, roof grilles, bellows, Z-pantograph
col_track     = [0.28, 0.29, 0.31]; // Track
col_yellowbar = [0.92, 0.84, 0.08]; // Windshield yellow safety accent bar
col_red       = [0.82, 0.12, 0.14]; // Holiday Bow & Marker lights
col_headlight = [1.00, 0.96, 0.80]; // Warm-white LED headlights
col_yellow    = [0.95, 0.78, 0.10]; // Adafruit #3777 TT Motor
col_lipo      = [0.78, 0.80, 0.85]; // LiPo pouch
col_pcb       = [0.10, 0.35, 0.70]; // Electronics PCBs

view_mode = "assembled"; // "assembled" | "exploded" | "cutaway"

module wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0])
                    idler_wheel();
    }
    color([0.85, 0.85, 0.88])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=axle_d, h=axle_len, center=true);
}

module wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([ax_x, sy * 17.5, axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0])
                    drive_wheel();
        color([0.08, 0.08, 0.08])
            translate([ax_x, sy * rail_center_half, axle_z])
                rotate([90, 0, 0]) rotate_extrude()
                    translate([wheel_tread_d/2, 0]) circle(r=0.75, $fn=16);
    }
}

module end_section_body(is_car_b=false, explode=0) {
    // 1. MBTA Green Lower Skirt
    color(col_green)
        translate([0, 0, explode * 0.3])
            skirt_green_end();

    // 2. Sculpted Metallic Silver Tumblehome Upper Body
    color(col_silver)
        translate([0, 0, explode * 1.1])
            body_silver_end();

    // 3. Pininfarina Dark Charcoal Cab Face Mask
    color(col_charcoal)
        translate([explode * 1.4, 0, explode * 1.1])
            cab_face_dark_gray(is_car_b=is_car_b);

    // 4. Illuminated Headlight / Taillight LED Lenses inside upper outer pods!
    for (sy = [-1, 1]) {
        color(is_car_b ? col_red : col_headlight)
            translate([end_len + 0.2 + explode * 1.4, sy * 15.2, 21.6 + explode * 1.1])
                rotate([0, 90, 0]) cylinder(d=3.0, h=0.8);
        // Upper corner green/red marker lens glow
        color(is_car_b ? col_red : [0.05, 0.82, 0.35])
            translate([end_len + 0.2 + explode * 1.4, sy * 13.8, 43.9 + explode * 1.1])
                rotate([0, 90, 0]) cylinder(d=1.8, h=0.6);
    }

    // 5. Iconic Sculpted MBTA Green Trapezoid Nose Prow!
    color(col_green)
        translate([explode * 2.5, 0, explode * 1.1])
            nose_prow_green(is_car_b=is_car_b);

    // 6. Sculpted Silver Pininfarina Wedge Roof Fairing / HVAC Cowl!
    color(col_silver)
        translate([0, 0, explode * 2.2])
            roof_silver_end(is_car_b=is_car_b);

    // 7. Dark Charcoal Louvered Roof Cowl Front Grille!
    color(col_charcoal)
        translate([111.4 + explode * 1.2, 0, z_roof_top + 0.9 + explode * 2.2])
            rotate([90, 0, 90])
                roof_grille_dark_gray();

    if (!is_car_b) {
        // Authentic Single-Arm European Z-Pantograph on Car A roof!
        color(col_charcoal)
            translate([26.0, 0, z_roof_top + 1.5 + explode * 3.1]) {
                translate([0, 5.3, 0])
                    rotate([90, 0, 0])
                        pantograph_z_arm();
                translate([2.0, 0, 17.5 + explode * 0.5])
                    pantograph_shoe();
            }
        // Optional Snap-On Christmas Wreath on Front Green Prow!
        translate([end_len + 4.3 + explode * 3.4, 0, 19.2 + explode * 1.1])
            rotate([0, 76, 0]) {
                color([0.04, 0.40, 0.16]) christmas_wreath_green();
                color(col_red) translate([4.2, 0, 2.0]) rotate([0, 0, 90]) christmas_wreath_bow_red();
            }
    } else {
        // Disguised Dark Charcoal HVAC Fan PWM Speed Knob on Car B roof!
        color(col_charcoal)
            translate([-pwm_knob_x - end_x_start, 0, z_roof_top + 2.2 + explode * 3.1])
                hvac_speed_knob();
    }
}

module center_section_body(explode=0) {
    color(col_green)
        translate([0, 0, explode * 0.3])
            skirt_green_center();
    color(col_silver)
        translate([0, 0, explode * 1.1])
            body_silver_center();
    color(col_silver)
        translate([0, 0, explode * 2.2])
            roof_silver_center();
}

module full_train(explode=0, cutaway=false) {
    // Track underneath (3 straights)
    color(col_track)
        translate([-210, 0, -rail_top_z]) {
            track_straight(straight_len);
            translate([straight_len, 0, 0]) track_straight(straight_len);
            translate([2*straight_len, 0, 0]) track_straight(straight_len);
        }

    // --- 3 BOGIES ---
    // 1. Front Powered Bogie (at X = +bogie_pivot_x = +116)
    translate([bogie_pivot_x, 0, 0]) {
        color(col_charcoal) bogie_powered_half(side=-1);
        color(col_charcoal) bogie_powered_half(side=1);
        wheelset_drive(drive_axle_dx);
        wheelset_idler(trail_axle_dx);
        color(col_yellow) tt_motor_envelope(clearance=0);
    }
    // 2. Center Bogie (rigidly mounted under Center Section C at X = 0!)
    translate([0, 0, 0]) {
        color(col_charcoal) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }
    // 3. Rear Trailing Bogie (at X = -116)
    translate([-bogie_pivot_x, 0, 0]) {
        color(col_charcoal) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }

    // --- 3 CHASSIS DECKS & INTERNAL ELECTRONICS ---
    color([0.36, 0.38, 0.40]) chassis_car_a();
    color([0.36, 0.38, 0.40]) chassis_center_c();
    color([0.36, 0.38, 0.40]) chassis_car_b();
    color([0.36, 0.38, 0.40]) translate([0, 0, explode * 0.5]) pwm_shelf_car_b();

    // Electronics Mockups in Car B (Verify zero interference!)
    color(col_lipo)
        translate([-102.0, -17.0, z_deck_top + 0.3]) cube([62.0, 34.0, 6.2]);
    color(col_pcb)
        translate([pwm_knob_x - 16.0, -16.0, 24.2 + explode * 0.5]) cube([32.0, 32.0, 14.0]);
    color([0.85, 0.85, 0.88])
        translate([pwm_knob_x, 0, 38.0 + explode * 0.5]) cylinder(d=6.0, h=17.0);
    color(col_pcb)
        translate([-152.5, -9.5, z_deck_top + 3.2]) cube([24.0, 19.0, 7.2]);

    // --- DUAL ARTICULATION BELLOWS (at X = ±31.0 mm!) ---
    for (sx = [-1, 1]) {
        color(col_charcoal)
            translate([sx * joint_x, 0, explode * 0.5])
                articulation_bellows();
    }

    // --- 3-SECTION PININFARINA TYPE 8 BODY SHELLS ---
    if (!cutaway) {
        // Section A (+X)
        translate([end_x_start, 0, 0])
            end_section_body(is_car_b=false, explode=explode);
        // Center Section C (X = -26..+26)
        center_section_body(explode=explode);
        // Section B (-X, mirrored 180 deg around Z!)
        translate([-end_x_start, 0, 0])
            rotate([0, 0, 180])
                end_section_body(is_car_b=true, explode=explode);
    } else {
        difference() {
            union() {
                translate([end_x_start, 0, 0]) end_section_body(is_car_b=false, explode=0);
                center_section_body(explode=0);
                translate([-end_x_start, 0, 0]) rotate([0, 0, 180]) end_section_body(is_car_b=true, explode=0);
            }
            translate([-200, -40, 0]) cube([400, 40.5, 90]);
        }
    }
}

if (view_mode == "assembled") full_train(explode=0, cutaway=false);
if (view_mode == "exploded")  full_train(explode=9, cutaway=false);
if (view_mode == "cutaway")   full_train(explode=0, cutaway=true);
