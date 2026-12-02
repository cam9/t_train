// =============================================================================
// Photorealistic Multi-Color Preview v2.0 — MBTA Mattapan High-Speed Line (1:87 HO)
//   - Era 1: MTA Wartime PCC (#3003, 1945-1968) — Tall single-tier windows (NO standee!),
//            dark-grey rear rooftop blower box, white (T) roundel, silver bumper & rub-rail,
//            dark maroon "3003", narrow 0.95mm maroon beltline!
//   - Era 2: MBTA Green/White PCC (#3268, 1968-1999) — Symmetrical dark roof louver pads,
//            white "3268", white (T) roundel, silver 3-rib bumper & skirt trim!
//   - Era 3: Heritage Refurb PCC (#3263, 2000-Present) — Silver forehead mask wrapping
//            "MATTAPAN-ASHMONT" capsule, maroon eyebrow pinstripe, fuller forward-shifted
//            bulky WHITE HVAC pod, dark "3263", cream MTA heritage seal!
//   - Raised Timber Boarding Platform (Butler / Capen St) — Slim 1.85mm canopy posts,
//            portrait silver diamond-plate bridge plate, bright white CAPEN ST sign!
//   - High-contrast WHITE/CREAM lettering & (T) on ALL trackside museum plaques!
// =============================================================================

include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <mattapan_pcc_and_platform.scad>;

// --- Authentic Mattapan Historical Color Palette ---
col_e1_orange   = [0.76, 0.27, 0.11]; // Burnt-orange / terracotta MTA Classic (#3003)
col_e1_maroon   = [0.36, 0.06, 0.08]; // Deep MTA maroon beltline & "3003"
col_e1_cream    = [0.95, 0.92, 0.82]; // Vintage warm cream window band & clean roof
col_e1_blower   = [0.25, 0.27, 0.29]; // Dark-charcoal/grey rear rooftop blower box!

col_e2_green    = [0.11, 0.36, 0.19]; // Classic MBTA forest green (#3268)
col_e2_white    = [0.97, 0.98, 0.99]; // Crisp white window band, "3268", (T) disc
col_e2_grey     = [0.60, 0.63, 0.65]; // Medium-grey roof & central vent spine
col_e2_louver   = [0.18, 0.20, 0.22]; // Dark charcoal symmetrical roof louver pads!

col_e3_orange   = [0.92, 0.44, 0.06]; // Vibrant Mattapan Heritage tangerine (#3263)
col_e3_maroon   = [0.38, 0.07, 0.09]; // Deep heritage maroon beltline, pinstripe & "3263"
col_e3_cream    = [0.95, 0.91, 0.80]; // Warm heritage cream window band & heritage seal
col_e3_silver   = [0.71, 0.74, 0.77]; // Metallic silver-grey forehead mask & domed roof
col_e3_hvac     = [0.97, 0.98, 0.99]; // Fuller forward-shifted bulky WHITE HVAC pod!

col_black       = [0.14, 0.15, 0.17]; // Matte black chassis, bogies, anti-climber, trolley pole
col_silver_trim = [0.80, 0.83, 0.86]; // Light grey/silver 3-rib bumpers & rub-rails
col_chrome      = [0.88, 0.90, 0.92]; // Winged chrome headlight bezel
col_dark_glass  = [0.09, 0.14, 0.21, 0.88]; // Smoked acrylic panoramic glazing
col_headlight   = [1.00, 0.96, 0.78]; // Warm glowing Art Deco headlight lens
col_dest_bg     = [0.10, 0.11, 0.13]; // Dark capsule destination rollsign box
col_plaque_red  = [0.68, 0.11, 0.11]; // MBTA Red Line museum display plaque body
col_plaque_txt  = [0.98, 0.97, 0.94]; // Crisp bright WHITE/CREAM plaque lettering & (T)!

// Platform Palette
col_concrete    = [0.68, 0.69, 0.68];
col_asphalt     = [0.34, 0.35, 0.36];
col_tactile     = [0.96, 0.78, 0.08];
col_timber      = [0.27, 0.17, 0.11];
col_steel_rail  = [0.78, 0.81, 0.84];
col_sign_red    = [0.84, 0.12, 0.14];
col_sign_white  = [0.99, 0.99, 0.99];

// Local copies of geometry constants
pcc_l         = 162.7;
pcc_w         = 29.2;
pcc_bogie_x   = 43.0;
pcc_z_bot     = 7.4;
pcc_z_cant_e1 = 31.2;
pcc_z_cant_e2 = 30.8;
pcc_z_cant_e3 = 29.8;
pcc_pole_x    = -50.0;
plat_l        = 176.0;
plat_y0       = 14.5;
plat_pad_h    = 4.6;
plat_crest_z  = 15.6;

view_mode = "era3_iso";

module mp_wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    }
    color([0.82, 0.84, 0.86])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=idler_axle_d, h=idler_axle_len, center=true);
}

module mp_wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * 6.0, axle_z])
                rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
    }
}

module mp_bogies_and_track(show_track=true) {
    if (show_track) {
        color([0.24, 0.25, 0.27])
            translate([-straight_len, 0, -rail_top_z]) {
                track_straight(straight_len);
                translate([straight_len, 0, 0]) track_straight(straight_len);
            }
    }
    translate([pcc_bogie_x, 0, 0]) {
        color(col_black) bogie_powered_half(side=-1);
        color(col_black) bogie_powered_half(side=1);
        mp_wheelset_drive(drive_axle_dx);
        mp_wheelset_idler(trail_axle_dx);
    }
    translate([-pcc_bogie_x, 0, 0]) {
        color(col_black) bogie_trailing();
        mp_wheelset_idler(-bogie_wb_trail/2);
        mp_wheelset_idler( bogie_wb_trail/2);
    }
}

// High-Contrast Trackside Plaque Preview (Red Plinth + Crisp White/Cream Relief!)
module mp_plaque_preview(l1, l2, l3) {
    translate([16.0, -34.5, -rail_top_z]) {
        color(col_plaque_red)  mp_era_plaque_base();
        color(col_plaque_txt)  mp_era_plaque_relief(l1, l2, l3);
    }
}

// High-Contrast White-Disc + Black-(T) Side Roundel Visual Overlay (Ø 6.5 mm!)
module pcc_white_t_roundel_preview(x_pos, z_pos) {
    for (sy = [-1, 1]) {
        translate([x_pos, sy * (pcc_w/2 + 0.02), z_pos])
            rotate([0, 0, sy > 0 ? 0 : 180])
                rotate([-90, 0, 0]) {
                    color(col_e2_white)
                        cylinder(d=6.55, h=0.34, $fn=36);
                    color(col_black) {
                        difference() {
                            cylinder(d=6.55, h=0.58, $fn=36);
                            translate([0, 0, -0.2]) cylinder(d=5.50, h=0.95, $fn=32);
                        }
                        translate([0, -6.5*0.16, 0.30]) cube([6.5*0.58, 6.5*0.17, 0.58], center=true);
                        translate([0,  6.5*0.09, 0.30]) cube([6.5*0.19, 6.5*0.50, 0.58], center=true);
                    }
                }
    }
}

// High-Contrast Silver 3-Rib Front Anticlimber + 1.0mm Lower Rub-Rail Visual Overlay
module pcc_silver_bumper_and_rubrail_preview() {
    color(col_silver_trim) {
        translate([0, 0, pcc_z_bot + 0.65])
            difference() {
                linear_extrude(1.02) pcc_plan_2d(pcc_l + 0.48, pcc_w + 0.48, 0.35);
                translate([0, 0, -0.3])
                    linear_extrude(1.65) pcc_plan_2d(pcc_l, pcc_w, 1.85);
            }
        intersection() {
            union() {
                for (rz = [0.55, 1.35, 2.15]) {
                    translate([0, 0, pcc_z_bot + rz])
                        linear_extrude(0.49)
                            pcc_plan_2d(pcc_l + 1.12, pcc_w + 0.56, 0.15);
                }
            }
            translate([65.5, -20.0, pcc_z_bot - 0.2])
                cube([20.0, 40.0, 3.2]);
        }
    }
}

// Shared Panoramic Smoked Glazing Core + Winged Chrome Headlight + Capsule Destination Box
module pcc_preview_glass_and_lights(z_hl=13.0, z_cant=30.8, h_dome=4.4, cap_z_off=1.55, dest_text="ASHMONT") {
    cap_z  = z_cant + cap_z_off;
    lamp_z = min(cap_z + 2.8/2 + 1.5, z_cant + h_dome - 0.35);
    nf_c   = 2.65;

    // Panoramic dark smoked acrylic cabin glazing core
    color(col_dark_glass)
        hull() {
            translate([0, 0, 20.1])
                linear_extrude(0.1) pcc_plan_2d(pcc_l, pcc_w, 1.85, 0.2, 0.2);
            translate([0, 0, z_cant - 0.8])
                linear_extrude(0.1) pcc_plan_2d(pcc_l, pcc_w, 2.30, 2.5, 1.4);
        }
    // Crisp metallic chrome Art Deco winged headlight bezel
    color(col_chrome)
        translate([0.06, 0, 0])
            pcc_winged_headlight(z_hl=z_hl);
    // Glowing warm circular headlight lens
    color(col_headlight)
        translate([pcc_l/2 + 0.56, 0, z_hl])
            rotate([0, 90, 0]) cylinder(d=2.25, h=0.35, center=true, $fn=24);

    // Wide Rounded Capsule Destination Glass Backing (13.8 x 2.05 mm) + Bright White Text!
    color(col_dest_bg)
        translate([pcc_l/2 - nf_c - 0.15, 0, cap_z])
            hull() {
                for (sy = [-1, 1])
                    translate([0, sy * 5.95, 0])
                        rotate([0, 90, 0]) cylinder(r=0.92, h=0.35, center=true, $fn=20);
            }
    dest_sz = (len(dest_text) > 10) ? 0.80 : 1.05;
    color(col_plaque_txt)
        translate([pcc_l/2 - nf_c - 0.10, 0, cap_z])
            rotate([90, 0, 90])
                linear_extrude(0.40)
                    text(dest_text, size=dest_sz, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");

    // Hooded circular rooftop bullseye marker lamp lens (1.5 mm above capsule!)
    color(col_black)
        translate([pcc_l/2 - nf_c - 4.1, 0, lamp_z])
            rotate([0, 82, 0]) cylinder(d1=2.95, d2=2.55, h=2.82, $fn=24);
    color(col_headlight)
        translate([pcc_l/2 - nf_c - 1.38, 0, lamp_z + 0.36])
            rotate([0, 82, 0]) cylinder(d=1.80, h=0.35, center=true, $fn=20);
}

// =============================================================================
// ASSEMBLED ERA 1: MTA WARTIME AIR-ELECTRIC PCC (#3003, 1945-1968)
// =============================================================================
module assembled_era1(show_track=true, show_plaque=true) {
    mp_bogies_and_track(show_track);
    color(col_black)     mattapan_era1_chassis_black();
    color(col_e1_orange) mattapan_era1_lower_orange();
    color(col_e1_maroon) mattapan_era1_belt_maroon();
    color(col_e1_cream)  mattapan_era1_upper_cream();
    color(col_e1_cream)  mattapan_era1_roof_cream();
    color(col_black)     translate([pcc_pole_x, 0, pcc_z_cant_e1 + 4.35]) mattapan_trolley_pole_black();
    pcc_preview_glass_and_lights(z_hl=12.6, z_cant=pcc_z_cant_e1, h_dome=3.9, cap_z_off=1.35, dest_text="ASHMONT");

    // Era 1 High-Contrast Livery Accents (Photo 1 #3003!):
    // 1. Dark-grey/charcoal rear rooftop blower/vent box (16 x 9 x 2.5 mm)
    color(col_e1_blower)
        hull() {
            translate([-33.0, 0, pcc_z_cant_e1 + 3.25]) cube([16.1, 9.1, 0.5], center=true);
            translate([-33.0, 0, pcc_z_cant_e1 + 5.12]) cube([15.3, 8.3, 0.5], center=true);
            translate([-33.0, 0, pcc_z_cant_e1 + 5.80]) cube([13.7, 6.9, 0.3], center=true);
        }
    // 2. White Ø 6.5 mm circular (T) side roundel w/ black 'T'
    pcc_white_t_roundel_preview(x_pos=25.0, z_pos=13.0);
    // 3. Silver/light-grey front 3-rib anticlimber & 1.0 mm lower rub-rail stripe
    pcc_silver_bumper_and_rubrail_preview();
    // 4. Dark maroon/black embossed "3003" nose digits
    color(col_e1_maroon)
        translate([0.08, 0, 0]) pcc_nose_number("3003", z_num=15.9);

    if (show_plaque) {
        mp_plaque_preview("MATTAPAN - ERA 1", "MTA PCC #3003", "1945-1968  PULLMAN-STD");
    }
}

// =============================================================================
// ASSEMBLED ERA 2: MBTA GREEN/WHITE POSTWAR PCC (#3268, 1968-1999)
// =============================================================================
module assembled_era2(show_track=true, show_plaque=true) {
    mp_bogies_and_track(show_track);
    color(col_black)    mattapan_era2_chassis_black();
    color(col_e2_green) mattapan_era2_lower_green();
    color(col_e2_white) mattapan_era2_upper_white();
    color(col_e2_grey)  mattapan_era2_roof_grey();
    color(col_black)    translate([pcc_pole_x, 0, pcc_z_cant_e2 + 4.85]) mattapan_trolley_pole_black();
    pcc_preview_glass_and_lights(z_hl=12.9, z_cant=pcc_z_cant_e2, h_dome=4.4, cap_z_off=1.55, dest_text="PARK ST.");

    // Era 2 High-Contrast Livery Accents (Photo 2 #3268!):
    // 1. 100% SYMMETRICAL dark charcoal louver pads on BOTH left & right roof slopes!
    color(col_e2_louver)
        for (sy = [-1, 1])
            for (px = [-32.0, -16.0, 0.0, 16.0, 32.0, 48.0])
                translate([px, sy * 7.4, pcc_z_cant_e2 + 3.97])
                    rotate([sy * 22, 0, 0])
                        cube([11.6, 3.25, 0.94], center=true);
    // 2. Crisp WHITE embossed "3268" nose digits
    color(col_e2_white)
        translate([0.08, 0, 0]) pcc_nose_number("3268", z_num=16.5);
    // 3. Silver/light-grey front 3-rib anticlimber & lower skirt trim
    pcc_silver_bumper_and_rubrail_preview();
    // 4. White Ø 6.5 mm circular (T) side roundel w/ black 'T'
    pcc_white_t_roundel_preview(x_pos=48.5, z_pos=13.4);

    if (show_plaque) {
        mp_plaque_preview("MATTAPAN - ERA 2", "MBTA PCC #3268", "1968-1999  GREEN-WHITE");
    }
}

// =============================================================================
// ASSEMBLED ERA 3: HERITAGE REFURB PCC (#3263, 2000-PRESENT)
// =============================================================================
module assembled_era3(show_track=true, show_plaque=true) {
    mp_bogies_and_track(show_track);
    color(col_black)     mattapan_era3_chassis_black();
    color(col_e3_orange) mattapan_era3_lower_orange();
    color(col_e3_maroon) mattapan_era3_belt_maroon();
    color(col_e3_cream)  mattapan_era3_upper_cream();
    color(col_e3_silver) mattapan_era3_roof_silver();
    color(col_e3_hvac)   mattapan_era3_hvac_white();
    color(col_black)     translate([pcc_pole_x, 0, pcc_z_cant_e3 + 6.0]) mattapan_trolley_pole_black();
    pcc_preview_glass_and_lights(z_hl=13.1, z_cant=pcc_z_cant_e3, h_dome=5.6, cap_z_off=2.15, dest_text="MATTAPAN-ASHMONT");

    // Era 3 High-Contrast Livery Accents (Photo 3 #3263!):
    // 1. Thin dark maroon curved eyebrow pinstripe at base of Silver Forehead Mask!
    color(col_e3_maroon)
        translate([0, 0, pcc_z_cant_e3 - 0.02])
            difference() {
                linear_extrude(0.48) pcc_plan_2d(pcc_l + 0.44, pcc_w + 0.44, 0.55, 2.65, 1.45);
                translate([0, 0, -0.3])
                    linear_extrude(1.10) pcc_plan_2d(pcc_l, pcc_w, 2.1, 2.65, 1.45);
            }
    // 2. Dark maroon/black embossed "3263" nose digits
    color(col_e3_maroon)
        translate([0.08, 0, 0]) pcc_nose_number("3263", z_num=16.2);
    // 3. Cream/white-backed Ø 6.5 mm circular MTA Heritage Seal on tangerine lower side!
    for (sy = [-1, 1]) {
        translate([25.5, sy * (pcc_w/2 + 0.02), 13.0])
            rotate([0, 0, sy > 0 ? 0 : 180])
                rotate([-90, 0, 0]) {
                    color(col_e3_cream) cylinder(d=6.55, h=0.36, $fn=36);
                    color(col_e3_maroon) {
                        difference() {
                            cylinder(d=6.55, h=0.58, $fn=36);
                            translate([0, 0, -0.2]) cylinder(d=5.55, h=0.95, $fn=32);
                        }
                        difference() {
                            cylinder(d=3.9, h=0.56, $fn=28);
                            translate([0, 0, -0.2]) cylinder(d=2.4, h=0.95, $fn=24);
                        }
                        translate([0, 0, 0.29]) cube([4.8, 1.15, 0.56], center=true);
                    }
                }
    }

    if (show_plaque) {
        mp_plaque_preview("MATTAPAN - ERA 3", "HERITAGE PCC #3263", "2000-PRESENT  MATTAPAN");
    }
}

// =============================================================================
// ASSEMBLED MATTAPAN LINE RAISED BOARDING PLATFORM (BUTLER / CAPEN ST — v2 Polish)
// =============================================================================
module assembled_mattapan_platform(show_track=true) {
    if (show_track) {
        color([0.26, 0.27, 0.29])
            translate([-straight_len, 0, 0]) {
                track_straight(straight_len);
                translate([straight_len, 0, 0]) track_straight(straight_len);
            }
    }

    color(col_concrete) mattapan_platform_base();
    color(col_asphalt)
        translate([-plat_l/2 + 0.2, plat_y0 + 0.1, plat_pad_h + 0.28])
            cube([plat_l - 0.4, 0.65, 0.12]);
    color(col_black)
        translate([-46.0, 46.5, plat_pad_h - 0.05]) {
            for (lx = [-6.5, 6.5])
                translate([lx, 0, 2.2]) cube([1.48, 4.68, 4.45], center=true);
            translate([0, 0, 4.5]) cube([18.1, 5.48, 1.18], center=true);
            for (ax = [-3.2, 3.2])
                translate([ax, 0, 5.1])
                    rotate([90, 0, 0])
                        difference() {
                            cylinder(d=3.68, h=1.08, center=true, $fn=20);
                            cylinder(d=1.92, h=1.7, center=true, $fn=18);
                            translate([0, -2.5, 0]) cube([5.2, 5.2, 2.2], center=true);
                        }
        }

    color(col_tactile) mattapan_platform_tactile_yellow();
    color(col_timber)  mattapan_raised_timber_ramp();

    color(col_steel_rail)
        for (ry = [23.7, 50.1]) {
            hull() {
                translate([ry < 35 ? 6.5 : -24.3, ry, plat_crest_z + 8.6]) sphere(d=1.42, $fn=16);
                translate([8.5, ry, plat_crest_z + 8.6]) sphere(d=1.42, $fn=16);
            }
            hull() {
                translate([8.5, ry, plat_crest_z + 8.6]) sphere(d=1.42, $fn=16);
                translate([81.5, ry, plat_pad_h + 8.6]) sphere(d=1.42, $fn=16);
            }
        }

    color(col_steel_rail) mattapan_bridge_plate_silver();
    color(col_steel_rail) mattapan_platform_canopy_silver();

    color(col_black) mattapan_station_sign();
    color(col_sign_red)
        translate([-67.0, 48.0 - 1.38, plat_pad_h + 27.2])
            cube([17.4, 0.24, 4.5], center=true);
    // Pure bright WHITE "CAPEN ST" text with crisp ~1.2mm margins inside red bar!
    color(col_sign_white)
        translate([-67.0, 48.0 - 1.50, plat_pad_h + 27.2])
            rotate([90, 0, 0])
                linear_extrude(0.68)
                    text("CAPEN ST", size=2.12, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
    color(col_sign_white)
        translate([-67.0, 48.0 - 1.30, plat_pad_h + 22.8])
            cube([17.4, 0.24, 3.5], center=true);
}

// --- Dispatch Active Preview View Mode ---
if (view_mode == "era1_iso")      assembled_era1(show_track=true, show_plaque=true);
if (view_mode == "era2_iso")      assembled_era2(show_track=true, show_plaque=true);
if (view_mode == "era3_iso")      assembled_era3(show_track=true, show_plaque=true);
if (view_mode == "platform_hero") assembled_mattapan_platform(show_track=true);
