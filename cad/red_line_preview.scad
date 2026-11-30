// =============================================================================
// Photorealistic MBTA Red Line #1900 & Longfellow "Salt-and-Pepper" Bridge Preview (1:87 HO)
// =============================================================================
include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <red_line_train.scad>;
use <longfellow_bridge.scad>;

col_silver   = [0.74, 0.77, 0.80]; // Brushed stainless steel Red Line body
col_red      = [0.85, 0.14, 0.14]; // Iconic MBTA Red Line #DA291C stripe!
col_black    = [0.16, 0.17, 0.19]; // Matte black window band, couplers, bogies, railings
col_white    = [0.95, 0.96, 0.97]; // Window diffusers / glowing backing
col_stone    = [0.72, 0.70, 0.65]; // Boston granite Salt-and-Pepper towers & river pier
col_iron     = [0.30, 0.34, 0.38]; // Longfellow cast-iron/steel arch spans
col_amber    = [0.98, 0.78, 0.18]; // Backlit "ALEWIFE" / "ASHMONT" sign
col_glow     = [1.00, 0.86, 0.48]; // Warm cabin interior glow

// Local copies of geometry constants (OpenSCAD `use<>` imports modules only, not variables)
rl_half_l    = 108.0;
rl_w         = 34.0;
rl_z_bot     = 7.5;
rl_z_red_bot = 14.5;
rl_z_red_top = 20.0;
rl_z_win_top = 32.8;
rl_bogie_x   = 66.0;

lf_deck_z    = 20.4;
lf_deck_t    = 5.8;
lf_track_z   = 22.0;
lf_w         = 78.0;
lf_span_l    = 162.0;
lf_pier_l    = 56.0;
lf_ramp_half = 170.0;

view_mode = "diorama"; // "assembled" | "exploded" | "diorama" | "pylon_closeup"

module rl_wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    }
    color([0.85, 0.85, 0.88])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=idler_axle_d, h=idler_axle_len, center=true);
}

module rl_wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * 6.0, axle_z])
                rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
    }
}

module red_line_half_body(explode=0) {
    color(col_silver) translate([0, 0, explode * 0.4]) red_line_lower_silver();
    color(col_red)    translate([0, 0, explode * 1.1]) red_line_stripe_red();
    color(col_black)  translate([0, 0, explode * 1.9]) red_line_upper_black();
    color(col_silver) translate([0, 0, explode * 2.8]) red_line_roof_silver();
    color(col_black)  translate([rl_half_l - 2.2 + explode * 0.9, 0, rl_z_bot + 0.2 + explode * 0.4]) red_line_bumper_black();
    if (explode == 0) {
        // Warm glowing cabin windows & headlights
        for (sy = [-1, 1]) {
            color(col_glow)
                translate([3.0, sy * (rl_w/2 - 2.2), rl_z_red_top + 1.5])
                    cube([rl_half_l - 10.0, 0.5, 9.4]);
            color([1.0, 0.96, 0.82])
                translate([rl_half_l + 0.1, sy * 11.8, rl_z_red_bot + 2.6])
                    rotate([0, 90, 0]) cylinder(d=2.8, h=0.45);
        }
        color(col_amber)
            translate([rl_half_l - 0.6, 0, rl_z_win_top + 2.8])
                rotate([90, 0, 90])
                    linear_extrude(0.2)
                        text("ALEWIFE", size=1.8, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
}

module red_line_full_car(explode=0, show_track=true) {
    if (show_track) {
        color(col_black)
            translate([-straight_len * 1.5, 0, -rail_top_z]) {
                track_straight(straight_len);
                translate([straight_len, 0, 0]) track_straight(straight_len);
                translate([2*straight_len, 0, 0]) track_straight(straight_len);
            }
    }
    // 2 HO Bogies (Powered Front + Trailing Rear)
    translate([rl_bogie_x, 0, 0]) {
        color(col_black) bogie_powered_half(side=-1);
        color(col_black) bogie_powered_half(side=1);
        rl_wheelset_drive(drive_axle_dx);
        rl_wheelset_idler(trail_axle_dx);
    }
    translate([-rl_bogie_x, 0, 0]) {
        color(col_black) bogie_trailing();
        rl_wheelset_idler(-bogie_wb_trail/2);
        rl_wheelset_idler( bogie_wb_trail/2);
    }
    // 2-Piece Interlocking Chassis
    color([0.32, 0.34, 0.36]) {
        red_line_chassis_a();
        red_line_chassis_b();
    }
    // 2 Interlocking Multi-Color Car Halves (Full 216mm / 8.5" Red Line #1900!)
    translate([explode * 0.6, 0, 0]) red_line_half_body(explode=explode);
    translate([-explode * 0.6, 0, 0]) rotate([0, 0, 180]) red_line_half_body(explode=explode);
}

// =============================================================================
// FULL 4-PYLON LONGFELLOW BRIDGE (v3.0) + SMOOTH APPROACH RAMPS + RED LINE #1900!
// Total Length: 954 mm (37.6"!) — Fits right on a 38-39" Credenza or Connects to HO Track!
// =============================================================================
module longfellow_diorama() {
    x_ru_lo = 0.0;                                // 0
    x_ru_hi = x_ru_lo + lf_ramp_half;             // 170
    x_pier1 = x_ru_hi + lf_ramp_half;             // 340
    x_span  = x_pier1 + lf_pier_l;                // 396
    x_pier2 = x_span  + lf_span_l;                // 558
    x_rd_hi = x_pier2 + lf_pier_l;                // 614
    x_rd_lo = x_rd_hi + lf_ramp_half;             // 784
    x_end   = x_rd_lo + lf_ramp_half;             // 954 mm (37.6"!)

    // Optional flat tabletop Z=0 HO track connectors on both ends (showing seamless snap-in!)
    color(col_black) {
        translate([-straight_len, 0, 0]) track_straight(straight_len);
        translate([x_end, 0, 0])         track_straight(straight_len);
    }

    // Left & Right 2-Piece Graded Approach Ramps + Center Ribbed Steel Arch Span (Dark Cast Iron!)
    color(col_iron) {
        translate([x_ru_lo, 0, 0]) longfellow_ramp_up_lower();
        translate([x_ru_hi, 0, 0]) longfellow_ramp_up_upper();
        translate([x_span,  0, 0]) longfellow_bridge_span();
        translate([x_rd_hi, 0, 0]) longfellow_ramp_down_upper();
        translate([x_rd_lo, 0, 0]) longfellow_ramp_down_lower();
    }

    // 2 Monumental Granite Cutwater Piers + ALL 4 Authentic 8-Sided Salt-and-Pepper Pylons!
    color(col_stone) {
        for (xp = [x_pier1, x_pier2]) {
            translate([xp, 0, 0]) longfellow_bridge_pier();
            for (sy = [-1, 1]) {
                translate([xp + lf_pier_l/2, sy * (lf_w/2 + 12.5), lf_deck_z + lf_deck_t])
                    longfellow_salt_pepper_tower();
            }
        }
    }

    // Ornate Cast-Iron Balustrade Railings along both sides of the Center Arch Span
    color(col_black) {
        for (sy = [-1, 1]) {
            translate([x_span + 4.0, sy > 0 ? lf_w/2 - 2.0 : -lf_w/2 + 1.2, lf_deck_z + lf_deck_t - 0.6])
                rotate([90, 0, 0]) longfellow_bridge_railing();
        }
    }

    // MBTA Red Line #1900 Gliding Right Across the Center Arch Between All 4 Pylons!
    translate([x_span + lf_span_l/2, 0, lf_track_z + rail_top_z])
        red_line_full_car(explode=0, show_track=false);
}

if (view_mode == "assembled")     red_line_full_car(explode=0, show_track=true);
if (view_mode == "exploded")      red_line_full_car(explode=11.0, show_track=true);
if (view_mode == "diorama")       longfellow_diorama();
if (view_mode == "pylon_closeup") longfellow_diorama();
