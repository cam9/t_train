// =============================================================================
// Photorealistic Multi-Color Preview — MBTA Commuter Rail All 3 Historical Eras (v2.0, 1:87 HO)
//   - Era 1 (1978-1990s):   EMD F40PH (#1011) + Single-Level Fluted Coach (#354 BTC-1)
//   - Era 2 (1997-2014):    GMD GP40MC (#1138) + Kawasaki Bi-Level Coach (#746 BTC-4)
//   - Era 3 (2014-Present): MPI HSP46 (#2034) + Hyundai Rotem Bi-Level Cab Car (#1803 CTC-5)
// =============================================================================

include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <commuter_rail_common.scad>;
use <commuter_rail_era1.scad>;
use <commuter_rail_era2.scad>;
use <commuter_rail_era3.scad>;

$fn = 36;

// --- Authentic High-Contrast MBTA Commuter Rail Palette ---
col_silver       = [0.81, 0.83, 0.85]; // Bright brushed stainless steel
col_silver_dark  = [0.68, 0.70, 0.73]; // Slightly weathered stainless roof / bumper accents
col_e1_purple    = [0.47, 0.14, 0.34]; // Classic Era 1 deep burgundy-purple (#1011 / #354)
col_e2_purple    = [0.56, 0.17, 0.46]; // Vibrant Era 2 MBTA Commuter Rail purple (#1138 / #746)
col_e3_purple    = [0.70, 0.19, 0.56]; // Bright modern Era 3 HSP46 magenta-purple (#2034)
col_e3_rt_purple = [0.54, 0.15, 0.44]; // Rich Rotem Bi-Level purple (#1803)
col_yellow       = [0.98, 0.82, 0.06]; // High-contrast MBTA safety yellow pinstripes & chevrons
col_black        = [0.13, 0.14, 0.16]; // Matte charcoal black chassis, snowplow, grilles, brow
col_dark_glass   = [0.06, 0.08, 0.11]; // Deep dark smoked acrylic window glazing
col_white        = [0.99, 0.99, 1.00]; // Crisp pure-white (T) roundels, numbers & plaque text
col_headlight    = [1.00, 0.96, 0.82]; // Bright warm-white headlight & ditch-light lenses
col_red_lamp     = [0.95, 0.12, 0.10]; // High-contrast red marker lights
col_brass        = [0.88, 0.74, 0.34]; // Brass bell on F40PH #1011
col_ada_blue     = [0.05, 0.38, 0.78]; // Authentic MBTA blue ADA emblem accent
col_plaque_bg    = [0.38, 0.11, 0.33]; // Deep museum-purple display plaque wedge
col_track        = [0.22, 0.23, 0.25]; // Matte charcoal HO track & ties

view_mode = "era1_consist";

// --- Shared Heavy-Rail Bogies & HO Track ---
module cr_wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    }
    color([0.78, 0.80, 0.82])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=idler_axle_d, h=idler_axle_len, center=true);
}

module cr_heavy_bogie(bx) {
    translate([bx, 0, 0]) {
        color(col_black) bogie_trailing();
        color([0.18, 0.19, 0.21])
            for (sy = [-1, 1])
                translate([0, sy * 12.6, 6.2])
                    cube([30.0, 1.4, 4.4], center=true);
        cr_wheelset_idler(-bogie_wb_trail/2);
        cr_wheelset_idler( bogie_wb_trail/2);
    }
}

module cr_track_span(n_segs=4, x_start=-290.0) {
    color(col_track)
        translate([x_start, 0, -rail_top_z]) {
            for (i = [0 : n_segs - 1])
                translate([i * straight_len, 0, 0])
                    track_straight(straight_len);
        }
}

// =============================================================================
// ERA 1 VEHICLES: EMD F40PH (#1011) + SINGLE-LEVEL FLUTED COACH (#354)
// =============================================================================
module assembled_f40ph() {
    cr_heavy_bogie( 56.0);
    cr_heavy_bogie(-56.0);

    color(col_black)     cr_era1_f40ph_chassis_front_black();
    color(col_black)     cr_era1_f40ph_chassis_rear_black();
    color(col_silver)    cr_era1_f40ph_lower_front_silver();
    color(col_silver)    cr_era1_f40ph_lower_rear_silver();
    color(col_e1_purple) cr_era1_f40ph_band_front_purple();
    color(col_e1_purple) cr_era1_f40ph_band_rear_purple();
    color(col_silver)    cr_era1_f40ph_upper_front_silver();
    color(col_silver)    cr_era1_f40ph_upper_rear_silver();
    color(col_yellow)    cr_era1_f40ph_trim_yellow_assembled();
    color(col_black)     cr_era1_f40ph_details_black_assembled();
    color(col_white)     cr_era1_f40ph_accents_white_assembled();

    color(col_dark_glass) {
        translate([74.0, 0, 43.0]) cube([27.0, 34.4, 6.8], center=true);
        for (sy = [-1, 1])
            translate([87.6, sy * 7.6, 43.2])
                rotate([0, -14, sy * -6]) cube([1.4, 10.6, 5.6], center=true);
    }
    color(col_brass)
        translate([98.4 - 10.2, 0, 49.4])
            rotate([0, 90, 0]) cylinder(d1=3.9, d2=2.3, h=3.2, $fn=20);
    for (hz = [27.0, 30.6]) {
        color(col_headlight)
            translate([99.3, 0, hz])
                rotate([0, 90, 0]) cylinder(d=2.4, h=0.6, center=true, $fn=20);
    }
    for (sy = [-1, 1]) {
        color(col_headlight)
            translate([97.7, sy * 13.8, 17.0])
                rotate([0, 90, 0]) cylinder(d=2.3, h=0.5, center=true, $fn=20);
        color(col_red_lamp)
            translate([88.4, sy * 14.2, 49.6])
                rotate([0, 90, 0]) cylinder(d=2.0, h=0.8, center=true, $fn=18);
    }
}

module assembled_single_coach() {
    cr_heavy_bogie( 78.0);
    cr_heavy_bogie(-78.0);

    for (ang = [0, 180]) {
        rotate([0, 0, ang]) {
            color(col_black)     cr_era1_coach_chassis_half_black();
            color(col_black)     cr_era1_coach_diaphragm_black();
            color(col_silver)    cr_era1_coach_lower_half_silver();
            color(col_e1_purple) cr_era1_coach_band_half_purple();
            color(col_silver)    cr_era1_coach_roof_half_silver();
        }
    }
    color(col_yellow) cr_era1_coach_trim_yellow_assembled();
    color(col_white)  cr_era1_coach_accents_white_assembled();
    color(col_black)  cr_era1_coach_numbers_black_assembled();
    // High-contrast black (T) emblem dropped cleanly into silver lower skirt (Z = 18.0!)
    for (sy = [-1, 1]) {
        color(col_black)
            translate([0, sy * (35.0/2 + 0.55), 18.0])
                rotate([sy > 0 ? -90 : 90, 0, 0])
                    cr_mbta_roundel_black_T(d=6.8, h=0.4);
    }
    color(col_dark_glass)
        translate([0, 0, 29.0])
            cube([222.0, 32.2, 10.6], center=true);
}

// =============================================================================
// ERA 2 VEHICLES: GMD GP40MC (#1138) + KAWASAKI BI-LEVEL COACH (#746) — v2.0
// =============================================================================
module assembled_gp40mc() {
    cr_heavy_bogie( 62.0);
    cr_heavy_bogie(-62.0);

    color(col_black)     cr_era2_gp40mc_chassis_front_black();
    color(col_black)     cr_era2_gp40mc_chassis_rear_black();
    color(col_e2_purple) cr_era2_gp40mc_hood_front_purple();
    color(col_e2_purple) cr_era2_gp40mc_hood_rear_purple();
    color(col_silver)    cr_era2_gp40mc_mid_front_silver();
    color(col_silver)    cr_era2_gp40mc_mid_rear_silver();
    color(col_silver)    cr_era2_gp40mc_rails_silver_assembled();
    color(col_black)     cr_era2_gp40mc_radiator_rear_black_assembled();
    color(col_yellow)    cr_era2_gp40mc_trim_yellow_assembled();
    color(col_white)     cr_era2_gp40mc_accents_white_assembled();

    // Purple "MBTA" & rear "1138" lettering on narrow upper silver long engine hood!
    for (sy = [-1, 1]) {
        color(col_e2_purple) {
            translate([-12.0, sy * (21.6/2 + 0.25), 37.6])
                rotate([90, 0, sy > 0 ? 180 : 0])
                    linear_extrude(height=0.5)
                        text("MBTA", size=4.6, font="DejaVu Sans:style=Bold", halign="center", valign="center");
            translate([-62.0, sy * (21.6/2 + 0.25), 37.6])
                rotate([90, 0, sy > 0 ? 180 : 0])
                    linear_extrude(height=0.5)
                        text("1138", size=4.2, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
    }

    // Dark smoked glazing behind WIDE 4-PANE horizontal Canadian cab windshields & tall cab side windows!
    color(col_dark_glass) {
        translate([53.5, 0, 42.8]) cube([27.5, 33.4, 7.6], center=true);
        for (sy = [-1, 1])
            translate([67.6, sy * 7.2, 43.2])
                cube([1.0, 11.4, 6.2], center=true);
    }
    // Silver windshield rubber/chrome outer frames on wide 4-pane windshields
    color(col_silver_dark) {
        for (sy = [-1, 1]) {
            translate([68.05, sy * 7.2, 43.2])
                rotate([0, 90, 0])
                    linear_extrude(height=0.45, center=true)
                        difference() {
                            cr_rrect_2d(7.1, 12.4, 1.0);
                            cr_rrect_2d(6.3, 11.6, 0.8);
                        }
        }
    }
    // Center silver/brass bell right below 3-chime horn on beveled brow!
    color(col_silver_dark)
        translate([68.0, 0, 49.0])
            rotate([0, 90, 0]) cylinder(d1=3.0, d2=2.0, h=2.6, $fn=18);
    // Dual stacked warm-white nose headlights inside vertical silver bezel (in purple upper nose above chevron!)
    for (hz = [33.8, 36.2]) {
        color(col_headlight)
            translate([97.3, 0, hz])
                rotate([0, 90, 0]) cylinder(d=2.2, h=0.6, center=true, $fn=20);
    }
    // Twin lower nose ditch lights (Ø2.2mm on lower purple corners) & 2 round white/silver upper brow marker lights!
    for (sy = [-1, 1]) {
        color(col_headlight)
            translate([96.8, sy * 10.4, 18.4])
                rotate([0, 90, 0]) cylinder(d=2.2, h=0.6, center=true, $fn=20);
        // Beveled upper cab brow round white/silver marker lights!
        color(col_white)
            translate([67.4, sy * 10.6, 49.2])
                rotate([0, 90, 0]) cylinder(d=2.4, h=0.9, center=true, $fn=18);
        color(col_headlight)
            translate([67.7, sy * 10.6, 49.2])
                rotate([0, 90, 0]) cylinder(d=1.8, h=0.6, center=true, $fn=18);
        // Red MU caps on lower front pilot beam
        color(col_red_lamp)
            translate([109.2, sy * 10.5, 7.2])
                rotate([0, 90, 0]) cylinder(d=1.8, h=0.9, center=true, $fn=16);
    }
}

module assembled_kawasaki() {
    cr_heavy_bogie( 84.0);
    cr_heavy_bogie(-84.0);

    for (ang = [0, 180]) {
        rotate([0, 0, ang]) {
            color(col_black)     cr_era2_kawasaki_chassis_half_black();
            color(col_silver)    cr_era2_kawasaki_lower_half_silver();
            color(col_e2_purple) cr_era2_kawasaki_band_half_purple();
            color(col_silver)    cr_era2_kawasaki_upper_half_silver();
        }
    }
    color(col_yellow) cr_era2_kawasaki_trim_yellow_assembled();
    color(col_white)  cr_era2_kawasaki_accents_white_assembled();
    color(col_black)  cr_era2_kawasaki_numbers_black_assembled();
    for (sy = [-1, 1]) {
        color(col_black)
            translate([0, sy * (35.0/2 + 0.55), 31.8])
                rotate([sy > 0 ? -90 : 90, 0, 0])
                    cr_mbta_roundel_black_T(d=6.8, h=0.4);
        // Authentic small blue ADA badge right next to the tall narrow ADA vestibule window!
        for (sx = [-1, 1]) {
            color(col_ada_blue)
                translate([sx * 81.2, sy * (35.0/2 + 0.22), 30.8])
                    cube([2.8, 0.4, 3.2], center=true);
        }
    }
    // Dark smoked acrylic glazing behind 8 wide upper/lower windows, tall ADA windows & vestibule doors!
    color(col_dark_glass) {
        translate([0, 0, 41.0]) cube([232.0, 32.2, 8.2], center=true);
        translate([0, 0, 22.0]) cube([232.0, 32.2, 8.2], center=true);
        translate([0, 0, 30.8]) cube([232.0, 32.2, 8.4], center=true);
    }
    for (sx = [-1, 1]) {
        color(col_black)
            translate([sx * 120.2, 0, 28.0])
                difference() {
                    cube([2.2, 13.0, 26.0], center=true);
                    translate([sx * 0.5, 0, 0]) cube([2.2, 9.0, 22.0], center=true);
                }
    }
}

// =============================================================================
// ERA 3 VEHICLES: MPI HSP46 (#2034) + HYUNDAI ROTEM BI-LEVEL CAB CAR (#1803) — v2.0
// =============================================================================
module assembled_hsp46() {
    cr_heavy_bogie( 76.0);
    cr_heavy_bogie(-76.0);

    color(col_black)     cr_era3_hsp46_chassis_front_black();
    color(col_black)     cr_era3_hsp46_chassis_rear_black();
    color(col_e3_purple) cr_era3_hsp46_nose_front_purple();
    color(col_e3_purple) cr_era3_hsp46_band_rear_purple();
    color(col_silver)    cr_era3_hsp46_body_front_silver();
    color(col_silver)    cr_era3_hsp46_body_rear_silver();
    color(col_black)     cr_era3_hsp46_details_black_assembled();
    color(col_yellow)    cr_era3_hsp46_trim_yellow_assembled();
    color(col_white)     cr_era3_hsp46_roundels_white_assembled();

    // Dark smoked glazing behind WIDE rounded cab windshields (12.5x6.8mm each) & cab side windows!
    color(col_dark_glass) {
        translate([98.0, 0, 42.8]) cube([38.0, 32.2, 7.6], center=true);
        for (sy = [-1, 1])
            translate([120.8, sy * 7.25, 42.8])
                rotate([0, -16, sy * -6])
                    rotate([0, 90, 0])
                        linear_extrude(height=1.2, center=true)
                            cr_rrect_2d(6.5, 12.2, 0.9);
    }
    // Crisp brushed-silver windshield gasket trim frames on broadened HSP46 nose!
    color(col_silver) {
        for (sy = [-1, 1])
            translate([121.45, sy * 7.25, 42.8])
                rotate([0, -16, sy * -6])
                    rotate([0, 90, 0])
                        linear_extrude(height=0.45, center=true)
                            difference() {
                                cr_rrect_2d(7.2, 13.0, 1.1);
                                cr_rrect_2d(6.4, 12.2, 0.9);
                            }
    }
    // Horizontal brushed-silver bumper bar across matte-black lower pilot face
    color(col_silver_dark)
        translate([123.7, 0, 13.2]) cube([1.2, 18.4, 1.8], center=true);
    // Brow-mounted twin warm-white headlights inside sloped brow pod!
    for (sy = [-1, 1]) {
        color(col_headlight)
            translate([118.9, sy * 2.0, 49.7])
                rotate([0, 50, 0]) cylinder(d=2.2, h=0.7, center=true, $fn=18);
        // Twin circular bright ditch lights recessed in matte-black lower pilot
        color(col_headlight)
            translate([123.3, sy * 10.2, 17.0])
                rotate([0, 90, 0]) cylinder(d=2.6, h=0.6, center=true, $fn=20);
        // Outboard red marker lights seated cleanly inside broadened horizontal black stadium 2034 pods!
        color(col_red_lamp)
            translate([124.35 - 2.0, sy * 7.6, 34.6])
                rotate([0, -6, sy * -6])
                    translate([0.98, sy * 3.8, 0])
                        rotate([0, 90, 0]) cylinder(d=2.1, h=0.55, center=true, $fn=18);
    }
}

module assembled_rotem() {
    cr_heavy_bogie( 84.0);
    cr_heavy_bogie(-84.0);

    color(col_black)        cr_era3_rotem_chassis_front_black();
    color(col_black)        cr_era3_rotem_chassis_rear_black();
    color(col_silver)       cr_era3_rotem_lower_front_silver();
    color(col_silver)       cr_era3_rotem_lower_rear_silver();
    color(col_e3_rt_purple) cr_era3_rotem_band_front_purple();
    color(col_e3_rt_purple) cr_era3_rotem_band_rear_purple();
    color(col_silver)       cr_era3_rotem_upper_front_silver();
    color(col_silver)       cr_era3_rotem_upper_rear_silver();
    color(col_black)        cr_era3_rotem_cab_brow_black_assembled();
    color(col_yellow)       cr_era3_rotem_trim_yellow_assembled();
    color(col_white)        cr_era3_rotem_accents_white_assembled();
    color(col_black)        cr_era3_rotem_numbers_black_assembled();

    for (sy = [-1, 1]) {
        color(col_black)
            translate([0, sy * (35.0/2 + 0.55), 31.8])
                rotate([sy > 0 ? -90 : 90, 0, 0])
                    cr_mbta_roundel_black_T(d=7.0, h=0.4);
        // Authentic small blue ADA badge next to front mezzanine windows
        color(col_ada_blue)
            translate([72.0, sy * (35.0/2 + 0.22), 33.4])
                cube([2.6, 0.4, 3.0], center=true);
    }
    // Dark smoked acrylic glazing backing behind 8 wide windows/deck, mezzanine + upper slit, & 3 CTC-5 cab windows!
    color(col_dark_glass) {
        translate([0, 0, 41.2]) cube([236.5, 32.2, 8.2], center=true);
        translate([0, 0, 22.0]) cube([236.5, 32.2, 8.2], center=true);
        translate([0, 0, 33.4]) cube([236.5, 32.2, 8.6], center=true);
        // Front CTC-5 cab window glazing backing (behind 3 silver-framed windows!)
        translate([119.2, 0, 37.8]) cube([1.2, 30.8, 8.2], center=true);
    }
    // CTC-5 BRIGHT SILVER CAB FRONT LIGHTS:
    //   - 2 Red marker lights (Ø2.1mm) near upper left/right corners of SILVER cab face (Z = 44.8)!
    //   - 2 Small round headlights (Ø1.9mm) centered right above diaphragm on SILVER cab face (Z = 44.6)!
    //   - 2 Round ditch lights (Ø2.2mm) in lower silver skirt (Z = 22.4)!
    for (sy = [-1, 1]) {
        color(col_red_lamp)
            translate([120.2, sy * 13.2, 44.8])
                rotate([0, 90, 0]) cylinder(d=2.2, h=0.7, center=true, $fn=18);
        color(col_black)
            translate([120.05, sy * 2.1, 44.6])
                rotate([0, 90, 0]) cylinder(d=2.4, h=0.5, center=true, $fn=18);
        color(col_headlight)
            translate([120.3, sy * 2.1, 44.6])
                rotate([0, 90, 0]) cylinder(d=1.9, h=0.6, center=true, $fn=18);
        color(col_headlight)
            translate([121.2, sy * 11.4, 22.4])
                rotate([0, 90, 0]) cylinder(d=2.2, h=0.6, center=true, $fn=18);
    }
}

// =============================================================================
// HIGH-CONTRAST MUSEUM DISPLAY PLAQUES (Deep Purple Wedge + Crisp White Letters!)
// =============================================================================
module rendered_plaque(era=1) {
    color(col_plaque_bg) {
        if (era == 1) cr_era1_plaque("base");
        if (era == 2) cr_era2_plaque("base");
        if (era == 3) cr_era3_plaque("base");
    }
    color(col_white) {
        if (era == 1) cr_era1_plaque("letters");
        if (era == 2) cr_era2_plaque("letters");
        if (era == 3) cr_era3_plaque("letters");
    }
}

// =============================================================================
// COMPLETE CONSIST VIEWS (Locomotive + Matching Coach + Track + Museum Plaque!)
// =============================================================================
module era1_consist() {
    cr_track_span(4, -270.0);
    translate([ 112.0, 0, 0]) assembled_f40ph();
    translate([-110.0, 0, 0]) assembled_single_coach();
    translate([   5.0, -44.0, -rail_top_z]) rendered_plaque(1);
}

module era2_consist() {
    cr_track_span(4, -275.0);
    translate([ 122.0, 0, 0]) assembled_gp40mc();
    translate([-118.0, 0, 0]) assembled_kawasaki();
    translate([   5.0, -44.0, -rail_top_z]) rendered_plaque(2);
}

module era3_consist() {
    cr_track_span(4, -280.0);
    translate([ 134.0, 0, 0]) assembled_hsp46();
    translate([-120.0, 0, 0]) rotate([0, 0, 180]) assembled_rotem();
    translate([   8.0, -44.0, -rail_top_z]) rendered_plaque(3);
}

if (view_mode == "era1_consist")      era1_consist();
if (view_mode == "era2_consist")      era2_consist();
if (view_mode == "era3_consist")      era3_consist();

if (view_mode == "f40ph_hero") {
    cr_track_span(3, -180.0);
    assembled_f40ph();
    translate([-218.0, 0, 0]) assembled_single_coach();
}
if (view_mode == "single_coach_hero") {
    cr_track_span(3, -200.0);
    assembled_single_coach();
    translate([236.0, 0, 0]) assembled_single_coach();
}
if (view_mode == "gp40mc_hero") {
    cr_track_span(3, -190.0);
    assembled_gp40mc();
    translate([-236.0, 0, 0]) assembled_kawasaki();
}
if (view_mode == "kawasaki_hero") {
    cr_track_span(3, -200.0);
    assembled_kawasaki();
    translate([236.0, 0, 0]) assembled_gp40mc();
}
if (view_mode == "hsp46_hero") {
    cr_track_span(3, -200.0);
    assembled_hsp46();
    translate([-250.0, 0, 0]) rotate([0, 0, 180]) assembled_rotem();
}
if (view_mode == "rotem_hero") {
    cr_track_span(3, -190.0);
    assembled_rotem();
}
