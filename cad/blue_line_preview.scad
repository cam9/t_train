// =============================================================================
// Photorealistic Multi-Color Preview — MBTA Blue Line All 3 Historical Eras (v2.0)
//   - Era 1: 0500 Series (St. Louis #3 / Pullman, 1924-1980, #0557)
//   - Era 2: 0600 Series (Hawker Siddeley #4, 1978-2009, #0610)
//   - Era 3: 0700 Series (Siemens #5, 2008-Present, #0700)
// =============================================================================

include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <blue_line_fleet.scad>;

// Authentic MBTA Blue Line Era Color Palette
col_e1_blue    = [0.06, 0.19, 0.40]; // Vintage deep MBTA/MTA royal-navy blue (#0557)
col_e1_white   = [0.94, 0.93, 0.89]; // Classic warm vintage cream-white window band
col_e1_silver  = [0.76, 0.78, 0.80]; // Metallic silver-grey barrel-arch roof
col_e1_grid    = [0.22, 0.24, 0.27]; // Dark charcoal recessed slatted roof resistor grids

col_e2_blue    = [0.00, 0.50, 0.84]; // Bright 1978 MBTA Blue Line cerulean (#0610!)
col_e2_white   = [0.96, 0.97, 0.98]; // Crisp glossy white upper band
col_e2_silver  = [0.76, 0.78, 0.81]; // Brushed aluminum lower sill skirt & tubular silver cages!
col_e2_grey    = [0.58, 0.61, 0.64]; // Industrial medium-grey rounded brow & roof

col_e3_silver  = [0.83, 0.86, 0.89]; // Gleaming brushed stainless steel Siemens #0700 body!
col_e3_white   = [0.95, 0.96, 0.97]; // Crisp white/silver fiberglass domed forehead brow
col_e3_blue    = [0.00, 0.50, 0.86]; // Bold continuous modern MBTA Blue Line waist stripe!
col_e3_black   = [0.11, 0.12, 0.14]; // Pitch-black front cab mask, window gaskets & LED box

col_black      = [0.13, 0.14, 0.16]; // Matte black bogies, chassis, couplers, underbody, pantos
col_dark_glass = [0.08, 0.12, 0.18, 0.90]; // Deep smoked acrylic window glass
col_amber      = [1.00, 0.80, 0.18]; // Amber backlit destination signs & marker lights
col_red_lamp   = [0.92, 0.14, 0.12]; // Red tail/marker lights & red #0610 numerals
col_headlight  = [1.00, 0.98, 0.86]; // Warm white headlights
col_plaque     = [0.08, 0.22, 0.48]; // Museum royal-blue plinth
col_plaque_txt = [0.95, 0.96, 0.98]; // High-contrast M600 white/silver raised plaque lettering!

// Local copies of geometry constants (OpenSCAD `use<>` imports modules only)
e1_l = 169.9; e1_w = 30.1; e1_z_belt = 19.6; e1_z_cant = 32.6; e1_z_roof = 40.4; e1_bogie_x = 50.0;
e2_l = 171.1; e2_w = 32.4; e2_z_sill = 9.6;  e2_z_belt = 20.4; e2_z_cant = 33.4; e2_z_roof = 40.9; e2_bogie_x = 51.0;
e3_l = 168.2; e3_w = 32.4; e3_z_blue0 = 11.4; e3_z_blue1 = 16.9; e3_z_mask0 = 19.2; e3_z_cant = 33.6; e3_z_brow = 40.9; e3_bogie_x = 50.0;

view_mode = "lineup"; // "era1_iso" | "era2_iso" | "era3_iso" | "lineup" | "side_all"

module bl_wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    }
    color([0.82, 0.84, 0.86])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=idler_axle_d, h=idler_axle_len, center=true);
}

module bl_wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * 6.0, axle_z])
                rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
    }
}

module bl_bogies_and_track(bogie_x, show_track=true) {
    if (show_track) {
        color([0.22, 0.23, 0.25])
            translate([-straight_len, 0, -rail_top_z]) {
                track_straight(straight_len);
                translate([straight_len, 0, 0]) track_straight(straight_len);
            }
    }
    translate([bogie_x, 0, 0]) {
        color(col_black) bogie_powered_half(side=-1);
        color(col_black) bogie_powered_half(side=1);
        bl_wheelset_drive(drive_axle_dx);
        bl_wheelset_idler(trail_axle_dx);
    }
    translate([-bogie_x, 0, 0]) {
        color(col_black) bogie_trailing();
        bl_wheelset_idler(-bogie_wb_trail/2);
        bl_wheelset_idler( bogie_wb_trail/2);
    }
}

module preview_plaque(line1, line2, line3) {
    color(col_plaque)     bl_era_plaque_base();
    color(col_plaque_txt) bl_era_plaque_relief(line1, line2, line3);
}

// Helper: Crisp 0.45mm matte-black rubber window gasket frame ring on ±Y sides
module side_window_gaskets(car_w, win_cz, wins, thick=0.45) {
    color(col_e3_black)
        for (sy = [-1, 1]) {
            for (w = wins) {
                translate([w[0], sy * (car_w/2 + 0.04), win_cz])
                    rotate([90, 0, 0])
                        linear_extrude(0.32, center=true)
                            difference() {
                                offset(r=w[3] + thick) square([w[1] - 2*w[3], w[2] - 2*w[3]], center=true);
                                offset(r=w[3])         square([w[1] - 2*w[3], w[2] - 2*w[3]], center=true);
                            }
            }
        }
}

// =============================================================================
// ASSEMBLED ERA 1: 0500 SERIES (#0557, 1951-1980 ST. LOUIS)
// =============================================================================
module assembled_era1(show_track=true, show_plaque=true) {
    bl_bogies_and_track(e1_bogie_x, show_track);
    color(col_black)     blue_era1_chassis_black();
    // Mounted central 34x18x3.5mm dark underbody equipment box between trucks!
    color(col_black)     translate([0, 0, 3.9]) blue_era1_underbody_box();
    color(col_e1_blue)   blue_era1_lower_blue();
    color(col_e1_white)  blue_era1_upper_white();
    color(col_e1_silver) blue_era1_roof_silver();
    // High-contrast dark gunmetal/charcoal slatted roof resistor grids on barrel arch!
    color(col_e1_grid)   translate([0, 0, 0.08]) e1_roof_resistor_grids_only();
    color(col_black)     translate([-58.0, 0, e1_z_roof + 0.35]) blue_era1_diamond_panto_black();

    // Tinted acrylic glazing backing
    color(col_dark_glass)
        translate([0, 0, (e1_z_belt + e1_z_cant)/2 - 0.25])
            cube([e1_l - 4.0, e1_w - 3.6, 11.2], center=true);

    // High-Contrast Graphic Overlays (matching #0557 photo!)
    for (sy = [-1, 1]) {
        // Centered White Disc (+0.32mm) + Solid Black (T) Roundel on deep navy lower waist!
        translate([0, sy * (e1_w/2 + 0.05), (7.4 + e1_z_belt)/2 + 0.3])
            rotate([0, 0, sy > 0 ? 0 : 180]) {
                color(col_plaque_txt) mbta_t_roundel_white_disc(d=5.1, h=0.35);
                color(col_e3_black)   mbta_t_roundel_black_glyph(d=5.1, z_off=0.28, h=0.32);
            }
        // Solid Black 0557 Number Board + Crisp White "0557" Digits above front wide window!
        color(col_e3_black)
            translate([59.5, sy * (e1_w/2 + 0.12), e1_z_cant - 0.95])
                cube([7.4, 0.45, 1.75], center=true);
        color(col_plaque_txt)
            translate([59.5, sy * (e1_w/2 + 0.36), e1_z_cant - 0.95])
                rotate([90, 0, sy > 0 ? 180 : 0])
                    linear_extrude(0.22)
                        text("0557", size=1.35, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");
    }

    // Front & Rear Nose High-Contrast Details: Black "REVERE" Box w/ White Text + Silver-Bezel Cyclops Lamp!
    for (sx = [-1, 1]) {
        // Black destination box housing
        color(col_e3_black)
            translate([sx * (e1_l/2 + 0.35), 0, e1_z_cant + 1.3])
                cube([1.15, 12.6, 3.05], center=true);
        // Bright white "REVERE" lettering
        color(col_plaque_txt)
            translate([sx * (e1_l/2 + 0.95), 0, e1_z_cant + 1.3])
                rotate([90, 0, sx > 0 ? 90 : -90])
                    linear_extrude(0.28)
                        text("REVERE", size=1.85, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");
        // Cyclops roof headlight: bright metallic silver bezel ring + dark reflector + warm lens!
        color(col_e1_silver)
            translate([sx * (e1_l/2 + 0.48), 0, e1_z_cant + 5.2])
                rotate([0, 90, 0])
                    difference() {
                        cylinder(d=4.4, h=1.05, center=true, $fn=24);
                        cylinder(d=3.2, h=1.30, center=true, $fn=20);
                    }
        color(col_e3_black)
            translate([sx * (e1_l/2 + 0.65), 0, e1_z_cant + 5.2])
                rotate([0, 90, 0]) cylinder(d=3.15, h=0.45, center=true, $fn=20);
        color(col_headlight)
            translate([sx * (e1_l/2 + 0.90), 0, e1_z_cant + 5.2])
                rotate([0, 90, 0]) cylinder(d=2.2, h=0.25, center=true, $fn=20);
        // Twin upper amber marker lights
        color(col_amber)
            for (sy = [-1, 1])
                translate([sx * (e1_l/2 + 0.88), sy * 9.2, e1_z_cant + 2.8])
                    rotate([0, 90, 0]) cylinder(d=1.5, h=0.28, center=true, $fn=16);
    }

    if (show_plaque) {
        translate([16.0, -35.0, -rail_top_z])
            preview_plaque("BLUE LINE - ERA 1", "0500 SERIES (#0557)", "1951-1980  ST. LOUIS");
    }
}

// =============================================================================
// ASSEMBLED ERA 2: 0600 SERIES (#0610, 1978-2009 HAWKER SIDDELEY)
// =============================================================================
module assembled_era2(show_track=true, show_plaque=true) {
    bl_bogies_and_track(e2_bogie_x, show_track);
    color(col_black)     blue_era2_chassis_black();
    // Mounted central 36x19x3.5mm dark underbody equipment box between trucks!
    color(col_black)     translate([0, 0, 3.9]) blue_era2_underbody_box();
    // Mounted front & rear dark 5.0 x 3.2 mm heavy-rail couplers beneath center sill!
    for (sx = [-1, 1]) {
        color(col_black)
            translate([sx * (e2_l/2 - 0.6), 0, 4.6])
                rotate([0, 0, sx > 0 ? 0 : 180])
                    blue_era2_coupler_head();
    }
    // 2.2mm Brushed Silver Lower Sill Skirt + Slim 0.9mm Tubular Silver Front Bumper Cages!
    color(col_e2_silver) blue_era2_front_cages_silver();
    color(col_e2_blue)   blue_era2_lower_blue();
    color(col_e2_white)  blue_era2_upper_white();
    color(col_e2_grey)   blue_era2_roof_grey();
    color(col_black)     translate([-56.0, 0, e2_z_cant + 6.1]) blue_era2_panto_black();

    // Tinted acrylic glazing backing
    color(col_dark_glass)
        translate([0, 0, (e2_z_belt + e2_z_cant)/2])
            cube([e2_l - 3.8, e2_w - 3.8, 11.4], center=true);

    // 0.45 mm Matte-Black Rubber Window Gasket Frames around Side Windows & Front Windshields!
    e2_wins = [
        [-72.0, 11.4, 10.2, 1.25], [-58.5, 10.8, 10.2, 1.25],
        [-39.2,  4.8, 10.4, 0.95], [-31.8,  4.8, 10.4, 0.95],
        [-15.4, 12.2, 10.2, 1.25], [  0.0, 12.2, 10.2, 1.25], [ 15.4, 12.2, 10.2, 1.25],
        [ 31.8,  4.8, 10.4, 0.95], [ 39.2,  4.8, 10.4, 0.95],
        [ 58.5, 10.8, 10.2, 1.25], [ 72.0, 11.4, 10.2, 1.25]
    ];
    side_window_gaskets(e2_w, (e2_z_belt + e2_z_cant)/2 + 0.05, e2_wins, thick=0.45);
    // Front twin cab windshield matte-black rubber gaskets!
    color(col_e3_black)
        for (sx = [-1, 1]) {
            for (sy = [-1, 1]) {
                translate([sx * (e2_l/2 - 0.05), sy * 10.0, (e2_z_belt + e2_z_cant)/2 + 0.15])
                    rotate([0, 90, 0])
                        linear_extrude(0.45, center=true)
                            difference() {
                                offset(r=1.45) square([10.5 - 2.9, 8.7 - 2.9], center=true);
                                offset(r=1.15) square([9.5 - 2.3,  7.7 - 2.3], center=true);
                            }
            }
        }

    // Solid BLACK (T) Roundels on White Side Panels + Red "0610" Lower Corner Car Number!
    for (sy = [-1, 1]) {
        for (tx = [-48.2, 48.2]) {
            translate([tx, sy * (e2_w/2 - 0.02), (e2_z_belt + e2_z_cant)/2 + 0.4])
                rotate([0, 0, sy > 0 ? 0 : 180])
                    color(col_e3_black) mbta_t_roundel_black_glyph(d=5.3, z_off=0.10, h=0.45);
        }
        // Signature red "0610" on the silver lower sill near cab corner (exact from Airport photo!)
        color(col_red_lamp)
            translate([73.5, sy * (e2_w/2 + 0.14), 7.4 + 1.15])
                rotate([90, 0, sy > 0 ? 180 : 0])
                    linear_extrude(0.25)
                        text("0610", size=1.45, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");
    }

    // Black "BOWDOIN" Brow Box w/ Bright Yellow/Amber Lettering + Glowing Lamps behind Silver Cages!
    for (sx = [-1, 1]) {
        x_brow = sx * (e2_l/2 - 1.25);
        // Pitch-black recessed destination box
        color(col_e3_black)
            translate([sx > 0 ? x_brow - 0.95 : x_brow - 0.45, -6.9, e2_z_cant + 1.05])
                cube([1.45, 13.8, 3.2]);
        // Bright amber/yellow "BOWDOIN" lettering!
        color(col_amber)
            translate([sx > 0 ? x_brow + 0.55 : x_brow - 0.55, 0, e2_z_cant + 2.65])
                rotate([90, 0, sx > 0 ? 90 : -90])
                    linear_extrude(0.28)
                        text("BOWDOIN", size=1.75, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");
        for (sy = [-1, 1]) {
            // Glowing orange/amber brow marker lights
            color(col_amber)
                translate([sx * (e2_l/2 - 0.50), sy * 10.6, e2_z_cant + 2.1])
                    rotate([0, 90, 0]) cylinder(d=2.2, h=0.42, center=true, $fn=18);
            // Dark recessed twin-lamp bezel behind slim silver rectangular bumper cage!
            color(col_e3_black)
                translate([sx * (e2_l/2 + 0.42), sy * 10.2, 7.4 + 6.2])
                    cube([0.85, 5.1, 7.8], center=true);
            color(col_headlight)
                translate([sx * (e2_l/2 + 0.88), sy * 10.2, 7.4 + 8.1])
                    rotate([0, 90, 0]) cylinder(d=2.1, h=0.35, center=true, $fn=18);
            color(col_red_lamp)
                translate([sx * (e2_l/2 + 0.88), sy * 10.2, 7.4 + 4.3])
                    rotate([0, 90, 0]) cylinder(d=2.1, h=0.35, center=true, $fn=18);
        }
    }

    if (show_plaque) {
        translate([16.0, -36.5, -rail_top_z])
            preview_plaque("BLUE LINE - ERA 2", "0600 SERIES (#0610)", "1978-2009  HAWKER SIDDELEY");
    }
}

// =============================================================================
// ASSEMBLED ERA 3: 0700 SERIES (#0700, 2008-PRESENT SIEMENS)
// =============================================================================
module assembled_era3(show_track=true, show_plaque=true) {
    bl_bogies_and_track(e3_bogie_x, show_track);
    color(col_black)     blue_era3_chassis_black();
    // Mounted central 35x19x3.5mm dark underbody equipment box between trucks!
    color(col_black)     translate([0, 0, 3.9]) blue_era3_underbody_box();
    // Chunky 5.5 x 3.8 x 4.0 mm black automatic couplers hanging beneath front/rear anti-climber sill!
    for (sx = [-1, 1]) {
        color(col_black)
            translate([sx * (e3_l/2 - 0.5), 0, 3.9])
                rotate([0, 0, sx > 0 ? 0 : 180])
                    blue_era3_coupler_head();
    }
    // Gleaming Brushed Stainless Lower Skirt + Continuous Bright Royal-Blue Waist Stripe +
    // Gleaming Brushed Stainless UPPER SIDE BODY (with 2.3mm silver/white belt strip!) +
    // Snap-In Sculpted Matte-Black Front Cab Mask + Tall Domed White/Silver Forehead Roof!
    color(col_e3_silver) blue_era3_lower_silver();
    color(col_e3_blue)   blue_era3_stripe_blue();
    color(col_e3_silver) blue_era3_upper_silver();
    color(col_e3_black)  blue_era3_upper_black_mask();
    color(col_e3_white)  blue_era3_roof_silver();
    color(col_black)     translate([36.0, 0, e3_z_brow + 0.15]) blue_era3_single_panto_black();

    // Deep tinted acrylic window glazing backing
    color(col_dark_glass)
        translate([0, 0, (e3_z_mask0 + e3_z_cant)/2])
            cube([e3_l - 4.2, e3_w - 4.0, 11.6], center=true);

    // 0.5 mm Matte-Black Rubber Window Gaskets + 0.5 mm Dark Vertical Sliding Door Edge Seals!
    e3_wins = [
        [-70.5, 11.8, 10.2, 1.2], [-55.8, 12.6, 10.2, 1.2],
        [-39.2,  5.6, 10.4, 0.9], [-30.8,  5.6, 10.4, 0.9],
        [-14.8, 12.6, 10.2, 1.2], [  0.0, 12.6, 10.2, 1.2], [ 14.8, 12.6, 10.2, 1.2],
        [ 30.8,  5.6, 10.4, 0.9], [ 39.2,  5.6, 10.4, 0.9],
        [ 55.8, 12.6, 10.2, 1.2], [ 70.5, 11.8, 10.2, 1.2]
    ];
    side_window_gaskets(e3_w - 0.5, (e3_z_mask0 + e3_z_cant)/2 + 0.05, e3_wins, thick=0.50);
    // Crisp 0.5 mm dark rubber vertical sliding door edge seals on the gleaming stainless doors!
    color(col_e3_black)
        for (sy = [-1, 1]) {
            for (dx = [-43.0, -35.0, -27.0, 27.0, 35.0, 43.0]) {
                translate([dx, sy * (e3_w/2 - 0.12), (e3_z_bot + e3_z_cant)/2])
                    cube([0.50, 0.45, e3_z_cant - e3_z_bot - 1.2], center=true);
            }
        }

    // High-Contrast White Disc + Solid Black (T) Roundel centered on the Bright Royal-Blue Waist Stripe!
    for (sy = [-1, 1]) {
        translate([0, sy * (e3_w/2 + 0.05), (e3_z_blue0 + e3_z_blue1)/2])
            rotate([0, 0, sy > 0 ? 0 : 180]) {
                color(col_plaque_txt) mbta_t_roundel_white_disc(d=4.9, h=0.35);
                color(col_e3_black)   mbta_t_roundel_black_glyph(d=4.9, z_off=0.28, h=0.32);
            }
        // Dark crisp "0700" car number on stainless belt strip near front corner
        color(col_e3_black)
            translate([73.0, sy * (e3_w/2 + 0.08), e3_z_blue1 + 1.15])
                rotate([90, 0, sy > 0 ? 180 : 0])
                    linear_extrude(0.24)
                        text("0700", size=1.40, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");
    }

    // Pitch-Black "WONDERLAND" LED Brow Box w/ Bright Amber-White LED Text + Twin Circular Nose Lamps!
    for (sx = [-1, 1]) {
        // Pitch-black LED housing on tall domed white forehead
        translate([sx * (e3_l/2 - 2.60), 0, e3_z_cant + 3.55])
            rotate([0, sx * -25, 0]) {
                color(col_e3_black)
                    cube([1.68, 16.8, 3.5], center=true);
                color(col_amber)
                    translate([sx * 0.90, 0, 0])
                        rotate([90, 0, sx > 0 ? 90 : -90])
                            linear_extrude(0.26)
                                text("WONDERLAND", size=1.44, font="DejaVu Sans:style=Bold",
                                     halign="center", valign="center");
            }
        // Twin circular white headlight + red taillight clusters behind stainless anti-climber rails!
        for (sy = [-1, 1]) {
            color(col_headlight)
                translate([sx * (e3_l/2 + 0.35), sy * 10.8, 14.15])
                    rotate([0, 90, 0]) cylinder(d=1.65, h=0.38, center=true, $fn=16);
            color(col_red_lamp)
                translate([sx * (e3_l/2 + 0.35), sy * 7.6, 14.15])
                    rotate([0, 90, 0]) cylinder(d=1.65, h=0.38, center=true, $fn=16);
            // Tiny red Siemens corner brow marker lamps
            color(col_red_lamp)
                translate([sx * (e3_l/2 - 1.15), sy * 11.4, e3_z_cant + 1.15])
                    rotate([0, 90, 0]) cylinder(d=1.40, h=0.35, center=true, $fn=16);
        }
    }

    if (show_plaque) {
        translate([16.0, -36.5, -rail_top_z])
            preview_plaque("BLUE LINE - ERA 3", "0700 SERIES (#0700)", "2008-PRESENT  SIEMENS");
    }
}

// =============================================================================
// 3-ERA HISTORICAL LINEUP & SIDE ELEVATION COMPARISONS
// =============================================================================
module blue_line_all_3_lineup() {
    translate([0,  74.0, 0]) assembled_era1(show_track=true, show_plaque=true);
    translate([0,   0.0, 0]) assembled_era2(show_track=true, show_plaque=true);
    translate([0, -74.0, 0]) assembled_era3(show_track=true, show_plaque=true);
}

module blue_line_side_all() {
    translate([-192.0, 0, 0]) assembled_era1(show_track=true, show_plaque=true);
    translate([   0.0, 0, 0]) assembled_era2(show_track=true, show_plaque=true);
    translate([ 192.0, 0, 0]) assembled_era3(show_track=true, show_plaque=true);
}

if (view_mode == "era1_iso") assembled_era1(show_track=true, show_plaque=true);
if (view_mode == "era2_iso") assembled_era2(show_track=true, show_plaque=true);
if (view_mode == "era3_iso") assembled_era3(show_track=true, show_plaque=true);
if (view_mode == "lineup")   blue_line_all_3_lineup();
if (view_mode == "side_all") blue_line_side_all();
