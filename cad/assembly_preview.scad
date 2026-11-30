// =============================================================================
// Photorealistic MBTA Kinki Sharyo Type 7 (#3656) — Full Assembly Preview (v3.0)
// Matched directly to /home/antigravity/image.jpeg (#3656)!
// =============================================================================
include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <train_body.scad>;

// Photo-Exact #3656 Palette
col_green     = [0.04, 0.49, 0.25]; // Rich MBTA #3656 Green lower body
col_white     = [0.95, 0.96, 0.97]; // Crisp White upper window band
col_silver    = [0.64, 0.69, 0.74]; // Iconic Type 7 light metallic blue-silver curved roof!
col_charcoal  = [0.20, 0.22, 0.24]; // Dark Charcoal sign pod, bumper, coupler, Z-pantograph, bellows
col_bellows   = [0.34, 0.36, 0.39]; // Medium-dark ribbed bellows
col_track     = [0.28, 0.29, 0.31]; // Track
col_red       = [0.85, 0.12, 0.14]; // Red marker lights & holiday bow
col_headlight = [1.00, 0.96, 0.80]; // Warm-white LED headlights
col_yellow    = [0.95, 0.78, 0.10]; // Adafruit #3777 TT Motor
col_lipo      = [0.78, 0.80, 0.85]; // LiPo pouch
col_pcb       = [0.10, 0.35, 0.70]; // Electronics PCBs

view_mode = "assembled"; // "assembled" | "exploded" | "cutaway"

module wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    }
    color([0.85, 0.85, 0.88])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=axle_d, h=axle_len, center=true);
}

module wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([ax_x, sy * 17.5, axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) drive_wheel();
        color([0.08, 0.08, 0.08])
            translate([ax_x, sy * rail_center_half, axle_z])
                rotate([90, 0, 0]) rotate_extrude()
                    translate([wheel_tread_d/2, 0]) circle(r=0.75, $fn=16);
    }
}

module car_section_body(is_car_b=false, explode=0) {
    l_base = sec_len - nose_rake_x;

    // 1. MBTA Green Full Lower Body (Z = 10.2 .. 28.0)
    color(col_green)
        translate([0, 0, explode * 0.4])
            body_green_lower(is_car_b=is_car_b);

    // 2. Vertically Stacked Twin Round Light Lenses (Upper Red Marker + Lower Headlight!)
    for (sy = [-1, 1]) {
        color(col_red)
            translate([sec_len + 0.75, sy * 15.2, 22.0 + explode * 0.4])
                rotate([0, 90, 0]) cylinder(d=2.8, h=0.6);
        color(is_car_b ? col_red : col_headlight)
            translate([sec_len + 0.75, sy * 15.2, 17.5 + explode * 0.4])
                rotate([0, 90, 0]) cylinder(d=3.1, h=0.6);
    }

    // 3. Snap-In Dark Charcoal Full-Width Curved Bumper + Tomlinson Coupler + Pilot Mask!
    color(col_charcoal)
        translate([sec_len - 2.2 + explode * 1.4, 0, z_skirt_bot + 1.8 + explode * 0.4])
            rotate([90, 0, 90])
                bumper_dark_gray();

    // 4. Crisp White Raked Upper Window Band (Z = 26.8 .. 43.0)
    color(col_white)
        translate([0, 0, explode * 1.3])
            body_white_upper();

    // 4B. Optional Snap-In Dark Charcoal Operator Cab Side-View Mirrors (2 per cab!)
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([l_base - 3.6, sy * (car_w_roof/2 - 1.5 + explode * 0.9), 35.6 + explode * 1.3])
                rotate([90, 0, sy > 0 ? 90 : -90])
                    mirror_dark_gray();
    }

    // 5. Sleek Arched Silver-Gray Streamlined Roof & Detailed HVAC Pods (Z = 43.0 .. 50.4+)
    color(col_silver)
        translate([0, 0, explode * 2.4])
            roof_silver_type7(is_car_b=is_car_b);

    // 6. Snap-In Dark Charcoal Wide Curved Destination Sign Pod (Front Forehead Brow!)
    color(col_charcoal)
        translate([l_base - 3.3 + explode * 1.4, 0, z_white_top + 2.5 + explode * 2.4])
            rotate([90, 0, 90])
                sign_bezel_dark_gray();
    // Subtle corner marker dots on destination sign pod
    for (sy = [-1, 1]) {
        color(col_red)
            translate([l_base + 0.4 + explode * 1.4, sy * 11.8, z_white_top + 3.75 + explode * 2.4])
                rotate([0, 90, 0]) cylinder(d=1.05, h=0.4);
        color([0.05, 0.85, 0.35])
            translate([l_base + 0.4 + explode * 1.4, sy * 11.8, z_white_top + 1.25 + explode * 2.4])
                rotate([0, 90, 0]) cylinder(d=1.05, h=0.4);
    }

    // 7. Signature Slanted Dark-Gray Roof Louver Panel!
    color([0.22, 0.27, 0.36])
        translate([is_car_b ? 74.0 : 79.0, 0, z_roof_top - 0.2 + explode * 3.1])
            roof_panel_dark_gray();

    if (!is_car_b) {
        // Authentic Tall Lean #3656 Single-Arm Z-Pantograph on Car A roof!
        color(col_charcoal)
            translate([58.0, 0, z_roof_top + 0.9 + explode * 3.3]) {
                translate([0, 5.3, 0])
                    rotate([90, 0, 0])
                        pantograph_z_arm();
                translate([2.2, 0, 22.8 + explode * 0.5])
                    pantograph_shoe();
            }
        // Optional Snap-On Christmas Wreath on Front Green Nose (between stacked headlights!)
        translate([sec_len + 1.9 + explode * 2.0, 0, 19.8 + explode * 0.4])
            rotate([0, 90, 0]) {
                color([0.03, 0.38, 0.14]) christmas_wreath_green();
                color(col_red) translate([4.0, 0, 1.9]) rotate([0, 0, 90]) christmas_wreath_bow_red();
            }
    } else {
        // Disguised Rooftop Circular HVAC Fan PWM Speed Knob on Car B!
        color(col_charcoal)
            translate([-pwm_knob_x - sec_x_start, 0, z_roof_top + 1.4 + explode * 3.3])
                hvac_speed_knob();
    }
}

// =============================================================================
// DECORATED FINISHING OVERLAY (Laser-Cut Smoked Glowing Windows + #3656 Decals!)
// =============================================================================
module mbta_t_roundel_3d() {
    // Faces +Z, Ø5.8 mm!
    color([0.97, 0.97, 0.97]) cylinder(d=5.8, h=0.25, $fn=32);
    color([0.08, 0.08, 0.09]) {
        difference() {
            cylinder(d=5.6, h=0.35, $fn=32);
            translate([0, 0, -0.1]) cylinder(d=4.6, h=0.6, $fn=32);
        }
        // Bold Helvetica 'T'
        translate([-1.75, 0.55, 0]) cube([3.5, 0.95, 0.35]);
        translate([-0.55, -2.0, 0]) cube([1.1, 2.8, 0.35]);
    }
}

module decorated_overlay(is_car_b=false) {
    l_base = sec_len - nose_rake_x;

    // 1. Laser-Cut Smoked Acrylic Side Window Glazing (hides yellow TT motor & blue PCB!)
    // Warm golden-smoked tint as if cabin LEDs are softly glowing behind dark smoked glass!
    for (sy = [-1, 1]) {
        color([0.16, 0.17, 0.16])
            translate([6.0, sy > 0 ? car_inner_w/2 - 1.4 : -(car_inner_w/2 - 0.2), z_green_top + 1.0])
                cube([136.0, 1.2, 14.0]);
        // Warm illuminated inner glow diffuser backing right behind the smoked glass!
        color([0.98, 0.86, 0.56])
            translate([7.0, sy > 0 ? car_inner_w/2 - 2.1 : -(car_inner_w/2 - 1.5), z_green_top + 1.5])
                cube([134.0, 0.5, 13.0]);
    }
    // Front Split Windshield Smoked Acrylic Glazing + Opaque Cab Bulkhead (completely masks yellow TT motor!)
    color([0.14, 0.16, 0.18])
        translate([sec_len - 3.6, 0, 34.8])
            rotate([0, -7.5, 0])
                cube([1.2, 34.0, 13.8], center=true);

    // 2. Backlit Glowing Amber 'D RIVERSIDE' Destination Sign behind Sign Pod!
    color([0.05, 0.06, 0.07])
        translate([l_base - 2.6, -10.4, z_white_top + 0.9])
            cube([1.0, 20.8, 3.2]);
    color([0.98, 0.84, 0.22])
        translate([l_base - 1.55, 0, z_white_top + 2.5])
            rotate([90, 0, 90])
                linear_extrude(height=0.5)
                    text("D RIVERSIDE", size=2.1, halign="center", valign="center", font="DejaVu Sans:style=Bold");

    // 3. MBTA 'T' Side Roundels on Embossed Green Medallions (both sides!)
    translate([112.5, -car_w/2 - 0.22, 22.8]) rotate([90, 0, 0]) mbta_t_roundel_3d();
    translate([112.5,  car_w/2 + 0.22, 22.8]) rotate([-90, 0, 0]) mbta_t_roundel_3d();

    // 4. Crisp '3656' Fleet Numbers (Small black-on-white beside bellows + white on front green nose!)
    color([0.10, 0.10, 0.11]) {
        translate([6.2, -car_w/2 - 0.18, 29.2])
            rotate([90, 0, 0])
                linear_extrude(height=0.25)
                    text("3656", size=2.3, halign="center", valign="center", font="DejaVu Sans:style=Bold");
        translate([6.2,  car_w/2 + 0.18, 29.2])
            rotate([90, 0, 180])
                linear_extrude(height=0.25)
                    text("3656", size=2.3, halign="center", valign="center", font="DejaVu Sans:style=Bold");
    }
    // White '3656' on upper green nose (visible cleanly above wreath or on Car B!)
    color([0.98, 0.98, 0.98])
        translate([sec_len + 0.05, 0, is_car_b ? 21.8 : 24.4])
            rotate([90, 0, 90])
                linear_extrude(height=0.25)
                    text("3656", size=2.6, halign="center", valign="center", font="DejaVu Sans:style=Bold");

    // 5. Blue Accessibility Icon Badge (lower-left front green nose + beside front boarding door!)
    color([0.05, 0.34, 0.72])
        translate([sec_len + 0.05, -10.8, 16.4])
            cube([0.25, 3.4, 4.0], center=true);
    color([0.98, 0.98, 0.98])
        translate([sec_len + 0.22, -10.8, 16.4])
            rotate([90, 0, 90])
                linear_extrude(height=0.18)
                    circle(r=1.0, $fn=16);

    // 6. Iconic #3656 Thin Vertical Red Safety Stripe on Front Boarding Door Leading Edge (+Y side!)
    color([0.82, 0.10, 0.12])
        translate([121.6, car_w/2 - 0.15, z_skirt_bot + 4.4])
            cube([1.6, 0.45, z_white_top - z_skirt_bot - 6.0]);

    // 7. Chrome / Silver Outer Rings around Stacked Headlights!
    for (sy = [-1, 1]) {
        color([0.85, 0.88, 0.91]) {
            translate([sec_len + 0.35, sy * 15.2, 22.0])
                rotate([0, 90, 0]) difference() { cylinder(d=4.5, h=0.45); translate([0,0,-0.1]) cylinder(d=3.3, h=0.7); }
            translate([sec_len + 0.35, sy * 15.2, 17.5])
                rotate([0, 90, 0]) difference() { cylinder(d=4.7, h=0.45); translate([0,0,-0.1]) cylinder(d=3.5, h=0.7); }
        }
    }
}

module car_section_body_decorated(is_car_b=false, explode=0, decorated=false) {
    car_section_body(is_car_b=is_car_b, explode=explode);
    if (decorated) decorated_overlay(is_car_b=is_car_b);
}

module full_train(explode=0, cutaway=false, decorated=false) {
    // Track underneath (3 straights)
    color(col_track)
        translate([-210, 0, -rail_top_z]) {
            track_straight(straight_len);
            translate([straight_len, 0, 0]) track_straight(straight_len);
            translate([2*straight_len, 0, 0]) track_straight(straight_len);
        }

    // --- 3 BOGIES ---
    translate([bogie_pivot_x, 0, 0]) {
        color(col_charcoal) bogie_powered_half(side=-1);
        color(col_charcoal) bogie_powered_half(side=1);
        wheelset_drive(drive_axle_dx);
        wheelset_idler(trail_axle_dx);
        if (!decorated) color(col_yellow) tt_motor_envelope(clearance=0);
    }
    translate([0, 0, 0]) {
        color(col_charcoal) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }
    translate([-bogie_pivot_x, 0, 0]) {
        color(col_charcoal) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }

    // --- CHASSIS DECKS & INTERNAL ELECTRONICS ---
    color([0.36, 0.38, 0.40]) chassis_car_a();
    color([0.36, 0.38, 0.40]) chassis_car_b();
    color([0.36, 0.38, 0.40]) translate([0, 0, explode * 0.6]) pwm_shelf_car_b();

    if (!decorated) {
        color(col_lipo)
            translate([-83.0, -17.0, z_deck_top + 0.3]) cube([62.0, 34.0, 6.2]);
        color(col_pcb)
            translate([pwm_knob_x - 16.0, -16.0, 24.2 + explode * 0.6]) cube([32.0, 32.0, 14.0]);
        color([0.85, 0.85, 0.88])
            translate([pwm_knob_x, 0, 38.0 + explode * 0.6]) cylinder(d=6.0, h=16.5);
        color(col_pcb)
            translate([-153.5, -9.5, z_deck_top + 3.2]) cube([24.0, 19.0, 7.2]);
    }

    // --- CENTER ARCHED ACCORDION BELLOWS ---
    color(col_bellows)
        translate([0, 0, explode * 0.5])
            articulation_bellows();

    // --- 2-SECTION ARTICULATED #3656 TYPE 7 BODIES ---
    if (!cutaway) {
        translate([sec_x_start, 0, 0])
            car_section_body_decorated(is_car_b=false, explode=explode, decorated=decorated);
        translate([-sec_x_start, 0, 0])
            rotate([0, 0, 180])
                car_section_body_decorated(is_car_b=true, explode=explode, decorated=decorated);
    } else {
        difference() {
            union() {
                translate([sec_x_start, 0, 0]) car_section_body(is_car_b=false, explode=0);
                translate([-sec_x_start, 0, 0]) rotate([0, 0, 180]) car_section_body(is_car_b=true, explode=0);
            }
            translate([-200, -40, 0]) cube([400, 40.5, 90]);
        }
    }
}

if (view_mode == "assembled") full_train(explode=0, cutaway=false, decorated=false);
if (view_mode == "decorated") full_train(explode=0, cutaway=false, decorated=true);
if (view_mode == "exploded")  full_train(explode=9, cutaway=false, decorated=false);
if (view_mode == "cutaway")   full_train(explode=0, cutaway=true,  decorated=false);
