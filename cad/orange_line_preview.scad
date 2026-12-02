// =============================================================================
// Photorealistic Multi-Color Preview — MBTA Orange Line All 3 Historical Eras (v2.0)
//   3RD-RAIL ONLY HEAVY RAIL (NO PANTOGRAPHS!)
//   - Era 1: 01100 Series (Pullman-Standard #11, 1957-1981, #01100) — 192.7 mm
//   - Era 2: 01200 Series (Hawker Siddeley #12, 1980-2022, #01200)  — 227.7 mm
//   - Era 3: 01400 Series (CRRC #14, 2019-Present, #1458)           — 227.7 mm
// =============================================================================

include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <orange_line_fleet.scad>;

// Authentic MBTA Orange Line Era Color Palette (calibrated to Wikimedia reference photos!)
col_e1_orange  = [0.76, 0.34, 0.14]; // Vintage 1957 MBTA/MTA burnt-orange sides (#01100)
col_e1_grey    = [0.60, 0.62, 0.64]; // Classic industrial flat grey front face, upper band & bottom sill
col_e1_silver  = [0.73, 0.75, 0.77]; // Smooth metallic silver-grey arched roof
col_e1_gate    = [0.23, 0.24, 0.26]; // Dark weathered steel/charcoal contrasting lattice safety gates!

col_e2_orange  = [0.91, 0.38, 0.04]; // Vibrant classic 1980 MBTA Orange wrap (#01200)
col_e2_white   = [0.95, 0.95, 0.94]; // Crisp glossy white upper window band
col_e2_grey    = [0.58, 0.59, 0.57]; // Industrial warm-grey deepened arched roof cap & brow
col_e2_silver  = [0.78, 0.80, 0.82]; // Corrugated stainless lower skirts, bumper cages & silver lamp plates

col_e3_orange  = [0.96, 0.44, 0.02]; // Vibrant modern CRRC MBTA Orange U-arch, corner tabs & waist (#1458)
col_e3_black   = [0.12, 0.13, 0.15]; // Sleek gloss-black curved front mask, unbroken window band & HVAC grilles
col_e3_silver  = [0.77, 0.80, 0.83]; // Longitudinally corrugated stainless roof, skirt, cages & U-stirrups

col_black      = [0.16, 0.17, 0.19]; // Matte black bogies, chassis, anti-climbers, gaskets & WABCO couplers
col_dark_glass = [0.09, 0.13, 0.18, 0.86]; // Smoked acrylic window glass
col_amber      = [1.00, 0.72, 0.14]; // Amber LED destination signs & door-status LEDs
col_red_lamp   = [0.96, 0.14, 0.10]; // Bright red LED / incandescent marker & tail lamps
col_headlight  = [1.00, 0.98, 0.88]; // Warm/cool LED headlights
col_white_txt  = [0.96, 0.97, 0.98]; // High-contrast white/silver plaque text, (T) disc & "1458"
col_plaque     = [0.84, 0.38, 0.04]; // Iconic MBTA Orange museum trackside plaque plinth

// Local copies of v2 geometry constants (OpenSCAD `use<>` imports modules only)
ol1_l = 192.7; ol1_half_l = ol1_l/2; ol1_w = 32.7; ol1_z_bot = 7.4; ol1_z_belt = 19.8; ol1_z_cant = 32.6; ol1_z_roof = 41.4; ol1_bogie_x = 58.0;
ol2_l = 227.7; ol2_half_l = ol2_l/2; ol2_w = 32.4; ol2_z_bot = 7.4; ol2_z_skirt = 10.6; ol2_z_belt = 21.0; ol2_z_cant = 35.8; ol2_z_roof = 44.4; ol2_bogie_x = 72.0;
ol3_l = 227.7; ol3_half_l = ol3_l/2; ol3_w = 32.4; ol3_z_bot = 7.4; ol3_z_stripe0 = 13.2; ol3_z_stripe1 = 19.2; ol3_z_cant = 34.4; ol3_z_roof = 42.0; ol3_bogie_x = 72.0;

view_mode = "lineup"; // "era1_iso" | "era2_iso" | "era3_iso" | "lineup" | "side_all"

module ol_wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    }
    color([0.82, 0.84, 0.86])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=idler_axle_d, h=idler_axle_len, center=true);
}

module ol_wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_black)
            translate([ax_x, sy * 6.0, axle_z])
                rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
    }
}

module ol_bogies_and_track(bogie_x, show_track=true) {
    if (show_track) {
        color([0.22, 0.23, 0.25])
            translate([-straight_len, 0, -rail_top_z]) {
                track_straight(straight_len);
                translate([straight_len, 0, 0]) track_straight(straight_len);
            }
    }
    // Front Powered Bogie (+X)
    translate([bogie_x, 0, 0]) {
        color(col_black) bogie_powered_half(side=-1);
        color(col_black) bogie_powered_half(side=1);
        ol_wheelset_drive(drive_axle_dx);
        ol_wheelset_idler(trail_axle_dx);
    }
    // Rear Trailing Bogie (-X)
    translate([-bogie_x, 0, 0]) {
        color(col_black) bogie_trailing();
        ol_wheelset_idler(-bogie_wb_trail/2);
        ol_wheelset_idler( bogie_wb_trail/2);
    }
}

module ol_both_halves() {
    children();
    rotate([0, 0, 180]) children();
}

// High-Contrast White/Black Side MBTA (T) Roundel Highlight (white disc + crisp black ring & T!)
module ol_high_contrast_t_side(x, y, z, d=5.2, dir_y=1) {
    translate([x, y + dir_y * 0.14, z])
        rotate([dir_y > 0 ? -90 : 90, 0, 0]) {
            color(col_white_txt)
                cylinder(d=d, h=0.22, $fn=28);
            color([0.08, 0.08, 0.09]) {
                translate([0, 0, 0.18])
                    difference() {
                        cylinder(d=d * 0.96, h=0.26, $fn=28);
                        translate([0, 0, -0.1]) cylinder(d=d * 0.78, h=0.5, $fn=24);
                    }
                translate([0, dir_y > 0 ? -d*0.16 : d*0.16, 0.31])
                    cube([d * 0.56, d * 0.17, 0.26], center=true);
                translate([0, dir_y > 0 ?  d*0.09 : -d*0.09, 0.31])
                    cube([d * 0.18, d * 0.50, 0.26], center=true);
            }
        }
}

// Two-Tone Museum Trackside Plaque (MBTA Orange plinth + crisp White/Silver raised text, border & (T)!)
module ol_plaque_two_tone(line1, line2, line3) {
    color(col_plaque) ol_era_plaque(line1, line2, line3);
    // Top 0.45 mm filament color-swap highlight layer in crisp white/silver!
    color(col_white_txt)
        translate([0, -0.08, 0.12])
            ol_era_plaque_text(line1, line2, line3);
}

// =============================================================================
// ASSEMBLED ERA 1: 01100 SERIES (PULLMAN-STANDARD #11, 1957-1981, #01100)
// =============================================================================
module assembled_orange_era1(show_track=true, show_plaque=true) {
    ol_bogies_and_track(ol1_bogie_x, show_track);

    color(col_black)     orange_era1_chassis_a_black();
    color(col_black)     orange_era1_chassis_b_black();
    color(col_e1_orange) ol_both_halves() orange_era1_lower_orange_half();
    color(col_e1_grey)   ol_both_halves() orange_era1_upper_grey_half();
    color(col_e1_silver) ol_both_halves() orange_era1_roof_silver_half();
    color(col_e1_grey)   ol_both_halves() orange_era1_front_grey();

    // Smoked laser-cut acrylic glazing backing
    color(col_dark_glass)
        translate([0, 0, (ol1_z_belt + ol1_z_cant)/2 + 0.1])
            cube([ol1_l - 4.4, ol1_w - 3.6, 10.6], center=true);

    // 1.5 mm tall industrial-grey bottom skirt/sill strip beneath burnt-orange side panels!
    color(col_e1_grey)
        for (sy = [-1, 1]) {
            translate([-(ol1_half_l - 2.6), sy > 0 ? ol1_w/2 - 0.05 : -ol1_w/2 - 0.36, ol1_z_bot])
                cube([ol1_l - 5.2, 0.41, 1.52]);
        }

    // High-contrast white/black side (T) roundel medallions
    for (sx = [-1, 1])
        for (sy = [-1, 1])
            ol_high_contrast_t_side(sx * 32.5, sy * (ol1_w/2 + 0.08), (ol1_z_bot + ol1_z_belt)/2 + 0.4, d=5.2, dir_y=sy);

    // Dark weathered steel/charcoal contrasting arched front lattice safety gates + glowing lamps!
    for (sx = [-1, 1]) {
        for (sy = [-1, 1]) {
            gy = sy * 10.2;
            // Contrasting dark charcoal curved-top lattice safety gate overlay (exact match to CAD geometry!)
            color(col_e1_gate) {
                for (dy = [-3.6, 3.6]) {
                    translate([sx > 0 ? ol1_half_l - 0.02 : -(ol1_half_l + 1.12), gy + dy - 0.36, ol1_z_bot + 1.5])
                        cube([1.14, 0.72, 10.1]);
                }
                translate([sx > 0 ? ol1_half_l - 0.02 : -(ol1_half_l + 1.12), gy, ol1_z_bot + 11.3])
                    rotate([0, 90, 0])
                        difference() {
                            cylinder(r=3.98, h=1.14, $fn=24);
                            translate([0, 0, -0.3]) cylinder(r=3.12, h=1.8, $fn=24);
                            translate([0.20, -5.0, -0.3]) cube([5.0, 10.0, 1.8]);
                        }
                for (gz = [ol1_z_bot + 2.4, ol1_z_bot + 8.6]) {
                    translate([sx > 0 ? ol1_half_l - 0.02 : -(ol1_half_l + 0.88), gy - 3.6, gz])
                        cube([0.90, 7.2, 0.58]);
                }
                for (sa = [-1, 1]) {
                    translate([sx * (ol1_half_l + 0.36), gy, ol1_z_bot + 5.6])
                        rotate([sa * 36, 0, 0])
                            cube([0.84, 7.2, 0.50], center=true);
                }
            }
            // Repositioned upper brow marker lamp lenses directly over cab windows w/ crisp bezel contrast!
            color(col_amber)
                translate([sx * (ol1_half_l + 0.72), sy * 9.0, ol1_z_cant + 1.4])
                    rotate([0, 90, 0]) cylinder(d=1.85, h=0.25, center=true, $fn=20);
            // Lower circular red marker lamps centered inside dark lattice gates
            color(col_red_lamp)
                translate([sx * (ol1_half_l + 1.16), gy, ol1_z_bot + 5.4])
                    rotate([0, 90, 0]) cylinder(d=1.65, h=0.30, center=true, $fn=18);
        }
    }

    if (show_plaque) {
        translate([16.0, -35.5, -rail_top_z])
            ol_plaque_two_tone("ORANGE LINE - ERA 1", "01100 SERIES", "1957-1981 PULLMAN");
    }
}

// =============================================================================
// ASSEMBLED ERA 2: 01200 SERIES (HAWKER SIDDELEY #12, 1980-2022, #01200)
// =============================================================================
module assembled_orange_era2(show_track=true, show_plaque=true) {
    ol_bogies_and_track(ol2_bogie_x, show_track);

    color(col_black)     orange_era2_chassis_a_black();
    color(col_black)     orange_era2_chassis_b_black();
    color(col_e2_silver) ol_both_halves() orange_era2_skirt_silver_half();
    color(col_e2_orange) ol_both_halves() orange_era2_lower_orange_half();
    color(col_e2_white)  ol_both_halves() orange_era2_upper_white_half();
    color(col_e2_grey)   ol_both_halves() orange_era2_roof_grey_half();

    // Smoked laser-cut acrylic glazing backing
    color(col_dark_glass)
        translate([0, 0, (ol2_z_belt + ol2_z_cant)/2])
            cube([ol2_l - 4.2, ol2_w - 3.6, 12.2], center=true);

    // High-contrast white/black side (T) roundel centered on mid-pillar (X = +-43.0)
    for (sx = [-1, 1])
        for (sy = [-1, 1])
            ol_high_contrast_t_side(sx * 43.0, sy * (ol2_w/2 + 0.08), ol2_z_skirt + 6.4, d=5.0, dir_y=sy);

    // Bold black rubber window gasket trim highlights on 1-D-2-D-2-D-1 panoramic side windows!
    z_w2 = (ol2_z_belt + ol2_z_cant) / 2;
    color(col_black)
        for (sx = [-1, 1])
            for (sy = [-1, 1])
                for (wspec = [[25.0, 24.5, 1.5], [61.0, 24.5, 1.5], [103.0, 11.5, 1.4]]) {
                    translate([sx * wspec[0], sy * (ol2_w/2 - 0.05), z_w2])
                        rotate([90, 0, 0])
                            difference() {
                                linear_extrude(1.16, center=true)
                                    offset(r=wspec[2] + 0.25) square([wspec[1] + 1.0 - 2*(wspec[2]+0.25), 11.5 - 2*(wspec[2]+0.25)], center=true);
                                linear_extrude(1.60, center=true)
                                    offset(r=wspec[2] - 0.05) square([wspec[1] - 0.1 - 2*(wspec[2]-0.05), 10.4 - 2*(wspec[2]-0.05)], center=true);
                            }
                }

    // Front bold black cab gaskets + OAK GROVE sign + enlarged O2.6mm red markers + O1.2mm horn port + silver-plate lamps!
    for (sx = [-1, 1]) {
        // Bold 0.6mm black rubber gasket frames around tall 8.0x11.5mm cab windows & 5.0x11.2mm center door!
        color(col_black) {
            for (sy = [-1, 1]) {
                translate([sx * (ol2_half_l + 0.05), sy * 9.8, z_w2])
                    rotate([0, 90, 0])
                        difference() {
                            linear_extrude(0.84, center=true)
                                offset(r=1.40) square([12.9 - 2.8, 9.4 - 2.8], center=true);
                            linear_extrude(1.4, center=true)
                                offset(r=1.15) square([11.4 - 2.3, 7.9 - 2.3], center=true);
                        }
            }
            translate([sx * (ol2_half_l + 0.05), 0, z_w2])
                rotate([0, 90, 0])
                    difference() {
                        linear_extrude(0.84, center=true)
                            offset(r=1.10) square([12.6 - 2.2, 6.4 - 2.2], center=true);
                        linear_extrude(1.4, center=true)
                            offset(r=0.85) square([11.1 - 1.7, 4.9 - 1.7], center=true);
                    }
        }

        // Dark rounded-corner bezel backing + glowing amber "OAK GROVE" lettering centered in deepened grey brow!
        color([0.11, 0.11, 0.10])
            translate([sx * (ol2_half_l - 0.12), 0, ol2_z_cant + 4.3])
                rotate([0, 90, 0])
                    linear_extrude(0.45, center=true)
                        offset(r=0.65) square([2.6 - 1.3, 14.0 - 1.3], center=true);
        color(col_amber)
            translate([sx * (ol2_half_l + 0.14), 0, ol2_z_cant + 4.3])
                rotate([90, 0, sx > 0 ? 90 : -90])
                    linear_extrude(0.22)
                        text("OAK GROVE", size=1.68, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");

        // Dark O1.2mm air-horn port right of OAK GROVE sign
        color([0.09, 0.09, 0.10])
            translate([sx * (ol2_half_l + 0.18), sx > 0 ? 7.6 : -7.6, ol2_z_cant + 4.1])
                rotate([0, 90, 0]) cylinder(d=1.2, h=0.30, center=true, $fn=16);

        for (sy = [-1, 1]) {
            // Enlarged O2.6 mm bright red circular brow corner marker lights!
            color(col_red_lamp)
                translate([sx * (ol2_half_l + 0.25), sy * 10.4, ol2_z_cant + 3.2])
                    rotate([0, 90, 0]) cylinder(d=2.6, h=0.35, center=true, $fn=22);
            // O2.2 mm warm white upper headlight mounted on flush silver vertical plate inside stainless cage!
            color(col_headlight)
                translate([sx * (ol2_half_l + 0.88), sy * 10.2, 16.4])
                    rotate([0, 90, 0]) cylinder(d=2.2, h=0.32, center=true, $fn=20);
            // O1.6 mm bright red lower taillight on silver plate
            color(col_red_lamp)
                translate([sx * (ol2_half_l + 0.88), sy * 10.2, 13.4])
                    rotate([0, 90, 0]) cylinder(d=1.6, h=0.32, center=true, $fn=18);
        }
    }

    if (show_plaque) {
        translate([16.0, -35.5, -rail_top_z])
            ol_plaque_two_tone("ORANGE LINE - ERA 2", "01200 SERIES", "1980-2022 HAWKER SIDDELEY");
    }
}

// =============================================================================
// ASSEMBLED ERA 3: 01400 SERIES (CRRC #14, 2019-PRESENT, #1458)
// =============================================================================
module assembled_orange_era3(show_track=true, show_plaque=true) {
    ol_bogies_and_track(ol3_bogie_x, show_track);

    color(col_black)     orange_era3_chassis_a_black();
    color(col_black)     orange_era3_chassis_b_black();
    color(col_e3_silver) ol_both_halves() orange_era3_lower_silver_half();
    color(col_e3_orange) ol_both_halves() orange_era3_stripe_orange_half();
    color(col_e3_black)  ol_both_halves() orange_era3_upper_black_half();
    color(col_e3_black)  ol_both_halves() orange_era3_front_mask_black();
    color(col_e3_orange) ol_both_halves() orange_era3_front_arch_orange();
    color(col_e3_silver) ol_both_halves() orange_era3_roof_silver_half();
    color(col_e3_black)  ol_both_halves() orange_era3_roof_hvac_black_half();

    // Smoked laser-cut acrylic glazing backing
    color(col_dark_glass)
        translate([0, 0, (ol3_z_stripe1 + ol3_z_cant)/2 - 0.1])
            cube([ol3_l - 4.4, ol3_w - 3.6, 12.0], center=true);

    // NO orange door header stripes! ONLY tiny 1.2 x 0.5 mm amber door-status LED above each of the 3 side doors!
    color(col_amber)
        for (sy = [-1, 1]) {
            for (dx = [-86.0, 0.0, 86.0]) {
                translate([dx - 0.6, sy > 0 ? ol3_w/2 - 0.45 : -ol3_w/2 + 0.12, ol3_z_cant - 1.15])
                    cube([1.2, 0.35, 0.50]);
            }
        }

    // Stainless highlight on twin hanging U-shaped lower corner guard stirrups (matching #1458 photo!)
    color(col_e3_silver)
        for (sx = [-1, 1])
            for (sy = [-1, 1]) {
                sy_c = sy * 11.4;
                for (dy = [-1.5, 1.5]) {
                    translate([sx > 0 ? ol3_half_l - 3.45 : -(ol3_half_l - 1.20), sy_c + dy - 0.37, ol3_z_bot - 1.55])
                        cube([2.28, 0.74, 3.0]);
                }
                translate([sx > 0 ? ol3_half_l - 3.45 : -(ol3_half_l - 1.20), sy_c - 1.87, ol3_z_bot - 1.55])
                    cube([2.28, 3.74, 0.74]);
            }

    // Photorealistic LED lighting & center door badge highlights on BOTH cab ends!
    for (sx = [-1, 1]) {
        // Amber "FOREST HILLS" LED destination sign text + top center amber clearance marker
        color(col_amber) {
            translate([sx * (ol3_half_l + 0.14), 0, 35.8])
                rotate([90, 0, sx > 0 ? 90 : -90])
                    linear_extrude(0.22)
                        text("FOREST HILLS", size=1.42, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");
            translate([sx * (ol3_half_l + 0.48), 0, 38.5])
                cube([0.25, 3.0, 0.55], center=true);
        }

        // Bold Vibrant Orange (T) Badge & Crisp White "1458" Number on Center Door!
        color(col_e3_orange)
            translate([sx * (ol3_half_l + 0.08), 0, 16.4])
                rotate([0, 0, sx > 0 ? 0 : 180])
                    ol_mbta_t_roundel_x(d=4.6, relief=0.62);
        color(col_white_txt)
            translate([sx * (ol3_half_l + 0.42), 0, 12.2])
                rotate([90, 0, sx > 0 ? 90 : -90])
                    linear_extrude(0.22)
                        text("1458", size=1.85, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");

        // Glowing VERTICAL TRIPLE-BAR RED LED MARKER LIGHTS (Upper & Lower cleanly ABOVE trimmed bumper cages!)
        for (sy = [-1, 1]) {
            color(col_red_lamp) {
                for (bi = [-1, 0, 1]) {
                    translate([sx * (ol3_half_l + 0.55), sy * 10.6 + bi * 0.95, 35.6])
                        cube([0.24, 0.44, 1.95], center=true);
                    translate([sx * (ol3_half_l + 0.55), sy * 10.4 + bi * 0.95, 19.2])
                        cube([0.24, 0.44, 1.95], center=true);
                }
            }
            // Cool-white projector LED headlights cleanly between lower orange corner tab & bumper cage!
            color(col_headlight)
                translate([sx * (ol3_half_l + 0.62), sy * 8.6, 11.4])
                    rotate([0, 90, 0]) cylinder(d=2.1, h=0.35, center=true, $fn=20);
        }
    }

    if (show_plaque) {
        translate([16.0, -35.5, -rail_top_z])
            ol_plaque_two_tone("ORANGE LINE - ERA 3", "01400 SERIES (#1458)", "2019-PRESENT CRRC");
    }
}

// =============================================================================
// 3-ERA HISTORICAL LINEUP COMPARISON (Parallel HO Tracks + Museum Plaques!)
// =============================================================================
module orange_line_all_3_lineup() {
    translate([0,  94.0, 0]) assembled_orange_era1(show_track=true, show_plaque=true);
    translate([0,   0.0, 0]) assembled_orange_era2(show_track=true, show_plaque=true);
    translate([0, -94.0, 0]) assembled_orange_era3(show_track=true, show_plaque=true);
}

// Side-by-side end-to-end elevation (Era 1 left, Era 2 center, Era 3 right)
module orange_line_side_all() {
    translate([-236.0, 0, 0]) assembled_orange_era1(show_track=true, show_plaque=true);
    translate([   0.0, 0, 0]) assembled_orange_era2(show_track=true, show_plaque=true);
    translate([ 252.0, 0, 0]) assembled_orange_era3(show_track=true, show_plaque=true);
}

if (view_mode == "era1_iso") assembled_orange_era1(show_track=true, show_plaque=true);
if (view_mode == "era2_iso") assembled_orange_era2(show_track=true, show_plaque=true);
if (view_mode == "era3_iso") assembled_orange_era3(show_track=true, show_plaque=true);
if (view_mode == "lineup")   orange_line_all_3_lineup();
if (view_mode == "side_all") orange_line_side_all();
