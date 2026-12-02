// =============================================================================
// MBTA Commuter Rail — ERA 2 (1997–2014) in 1:87 HO Scale (v2.0 Precision Pass)
//   1. GMD GP40MC Hood-Unit Locomotive (#1138): 219.6 x 36.2 x 54.0 mm (2 halves <= 122 mm)
//      - 45-deg chamfered Canadian Safety Cab eaves + wide 4-pane horizontal windshields
//      - Sloped 2.6mm V-creased short hood w/ white-bg/black-text 1138 boards, stacked
//        headlights in purple upper cap, centered (T) in silver V-chevron & ditch lights
//      - Full-width silver wrap-around front cross-handrail cage + silver side walkway rails
//        (yellow reserved for front/rear end-stair grab irons, chevrons & sill stripe!)
//      - Stepped +2.6mm/side flared black rear radiator section over rear ~48% of narrow hood
//      - Diagonal purple cab-to-hood slash, tall silver-framed cab side window, V-plow & cylindrical tank
//   2. Kawasaki Bi-Level Coach (#746 BTC-4): 240.0 x 35.0 x 54.3 mm (2 symmetric halves = 120 mm)
//      - 8 wide, tall rounded-corner windows/deck (14.5x7.2mm, R=1.2mm, 2.8mm pillars)
//      - Tall narrow ADA vestibule window (4.6x7.6mm) in stepped-down purple zone
//      - 2.5mm drop-belly stainless skirt w/ 45-deg truck transitions + longitudinal roof fluting
//   3. Angled Trackside Museum Display Plaque (Ready for M600 white swap)
//
// Zero-support Prusa MINI+ printable (<= 180 mm per STL), 100% Watertight (WT? YES)
// =============================================================================

include <params.scad>;
include <commuter_rail_common.scad>;

$fn = 36;

// --- Era 2 GP40MC (#1138) Master Dimensions ---
gp_l          = 219.6;
gp_half_l     = gp_l / 2;    // 109.8 mm
gp_w          = 36.2;        // Full-width Canadian comfort cab & walkway deck
gp_hood_w     = 21.6;        // Signature narrow recessed long engine hood
gp_db_w       = 23.0;        // Narrower forward dynamic-brake roof box ahead of radiator flare
gp_rad_w      = 28.6;        // Stepped +2.8mm/side flared black rear radiator box (rear ~48%!)
gp_nose_v     = 1.8;         // Crisp 1.8mm center V-crease on sloped short hood face
gp_bogie_x    = 62.0;
gp_cab_x0     = 36.0;        // Rear wall of wide Canadian cab
gp_cab_x1     = 68.0;        // Front windshield wall of wide Canadian cab
gp_nose_x1    = 96.5;        // Front face of sloped short nose (13.3mm front porch!)
gp_hood_x0    = -94.0;       // Rear end of narrow long hood (15.8mm rear porch!)

gp_z_deck     = 15.2;        // Top of full-width walkway deck
gp_z_low1     = 21.4;        // Lower purple nose skirt -> silver chevron band
gp_z_mid1     = 33.0;        // Top of silver chevron band -> purple upper sloped short hood
gp_z_nose_hi  = 38.8;        // Short hood top at windshield sill
gp_z_nose_lo  = 36.2;        // Short hood top at nose tip (2.6mm authentic downward slope!)
gp_z_rad0     = 44.6;        // Bottom of dynamic-brake & rear radiator box
gp_z_roof     = 52.8;        // Cab roof crown (3-chime horn reaches 54.0 mm!)

// --- Era 2 Kawasaki Bi-Level Coach (#746 BTC-4) Master Dimensions ---
kw_l          = 240.0;
kw_half_l     = kw_l / 2;    // 120.0 mm
kw_w          = 35.0;        // True 1:87 HO tall double-decker width
kw_bogie_x    = 84.0;
kw_z_bot      = 12.6;        // Standard skirt bottom over trucks
kw_z_belly    = 10.1;        // 2.5mm drop-belly stainless lower skirt between bogies!
kw_z_band0    = 27.4;        // Main center purple band bottom (steps DOWN to 25.0 at ends!)
kw_z_band1    = 36.2;        // Main center purple band top (steps DOWN to 33.8 at ends!)
kw_z_step_x   = 82.0;        // X position where purple band steps down toward vestibule
kw_z_cham0    = 45.4;        // Start of 45-degree chamfered upper roof shoulders
kw_z_cham1    = 50.6;        // Top of 45-degree chamfered shoulders
kw_z_roof     = 54.3;        // Raised corrugated stainless roof spine (matches GP40MC!)
kw_wall       = 1.60;

// =============================================================================
// PART A: GMD GP40MC HOOD-UNIT LOCOMOTIVE (#1138)
// =============================================================================

// Helper: True Rounded Cylindrical Diesel Fuel Tank (Ø10.2 x 46 mm visible between bogies!)
module gp_cylindrical_fuel_tank(x0, x1) {
    len = x1 - x0;
    cx  = (x0 + x1) / 2;
    // Upper mounting saddle joining chassis floor cleanly
    translate([cx, 0, 10.6]) cube([len, 15.0, 4.0], center=true);
    // Twin-side sculpted cylindrical drum profile (Ø10.4mm outer curvature -> crisp rounded tank!)
    hull() {
        for (sy = [-1, 1]) {
            translate([cx, sy * 6.4, 7.6])
                rotate([0, 90, 0]) cylinder(d=9.4, h=len, center=true, $fn=28);
        }
        translate([cx, 0, 11.4]) cube([len, 18.0, 2.0], center=true);
    }
    // Sight gauge & filler cap
    for (sy = [-1, 1]) {
        translate([cx - len*0.2, sy * 11.2, 8.2])
            rotate([90, 0, 0]) cylinder(d=2.2, h=0.7, center=true, $fn=16);
    }
}

// --- 1A. GP40MC Front Chassis & Walkway Deck (Black PLA, X = 0..+109.8) ---
module cr_era2_gp40mc_chassis_front_black() {
    difference() {
        union() {
            // Full-width walkway deck (Z = 12.4..15.2) with crisp front porch
            translate([0, -gp_w/2, 12.4])
                cube([gp_half_l - 0.5, gp_w, 2.8]);
            // Underframe side sill skirt beam
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? gp_w/2 - 2.2 : -gp_w/2, 10.6])
                    cube([gp_half_l - 1.5, 2.2, 2.2]);
            }
            // Front porch corner boarding step wells
            for (sy = [-1, 1]) {
                translate([gp_half_l - 10.0, sy > 0 ? gp_w/2 - 3.0 : -gp_w/2, 5.2])
                    cube([8.5, 3.0, 7.6]);
            }
            cr_bogie_bolster(gp_bogie_x);
            // Front half of rounded cylindrical fuel tank (X = 0.2..+24.0 -> 48mm total span!)
            gp_cylindrical_fuel_tank(0.2, 24.0);
            // Prominent angled matte-black V-snowplow (4.8mm apex projection!)
            cr_snowplow(gp_half_l - 0.8, w=34.4, z_top=12.8, z_bot=2.6, rake=4.8);
            // Male interlocking tongue extending -X
            translate([-4.2, -7.5, 12.7]) cube([4.6, 15.0, 2.0]);
        }
        cr_underframe_stamp(84.0, 12.4, "ERA 2: GP40MC", "MBTA #1138", depth=0.65);
        translate([gp_bogie_x, 0, 11.4]) cube([38.0, 24.0, 2.2], center=true);
    }
}

// --- 1B. GP40MC Rear Chassis & Walkway Deck (Black PLA, X = -109.8..0) ---
module cr_era2_gp40mc_chassis_rear_black() {
    difference() {
        union() {
            translate([-gp_half_l + 0.5, -gp_w/2, 12.4])
                cube([gp_half_l - 0.5, gp_w, 2.8]);
            for (sy = [-1, 1]) {
                translate([-gp_half_l + 1.5, sy > 0 ? gp_w/2 - 2.2 : -gp_w/2, 10.6])
                    cube([gp_half_l - 1.5, 2.2, 2.2]);
            }
            for (sy = [-1, 1]) {
                translate([-gp_half_l + 1.5, sy > 0 ? gp_w/2 - 3.0 : -gp_w/2, 5.2])
                    cube([8.5, 3.0, 7.6]);
            }
            cr_bogie_bolster(-gp_bogie_x);
            gp_cylindrical_fuel_tank(-24.0, -0.2);
            // Rear air reservoir box behind fuel tank (X = -38..-25)
            translate([-31.5, 0, 8.6]) cube([11.0, 20.0, 6.2], center=true);
            // Rear pilot beam & coupler
            translate([-gp_half_l + 0.4, -16.8, 5.8]) cube([3.8, 33.6, 7.0]);
            cr_coach_coupler(-gp_half_l + 0.5, dir=-1, z_c=8.6);
        }
        cr_underframe_stamp(-84.0, 12.4, "COMMUTER RAIL", "1997-2014", depth=0.65);
        translate([-4.5, -7.8, 12.4]) cube([4.8, 15.6, 2.8]);
        translate([-gp_bogie_x, 0, 11.4]) cube([38.0, 24.0, 2.2], center=true);
    }
}

// --- 1C. GP40MC Front Purple Sculpted Canadian Cab & Sloped V-Creased Nose (Purple PLA) ---
module cr_era2_gp40mc_hood_front_purple() {
    difference() {
        union() {
            // 1. Lower purple band of narrow 21.6mm long hood (X = 0..+36.5, Z = 15.2..30.6)
            translate([0, -gp_hood_w/2, gp_z_deck])
                cube([gp_cab_x0 + 0.8, gp_hood_w, 30.6 - gp_z_deck]);
            // Diagonal purple paint slash transitioning from rear cab top down to lower hood band!
            for (sy = [-1, 1]) {
                hull() {
                    translate([gp_cab_x0 - 0.8, sy * (gp_hood_w/2 - 0.4), 42.5]) cube([2.0, 1.4, 2.0], center=true);
                    translate([gp_cab_x0 - 0.8, sy * (gp_hood_w/2 - 0.4), 30.2]) cube([2.0, 1.4, 2.0], center=true);
                    translate([gp_cab_x0 - 11.5, sy * (gp_hood_w/2 - 0.4), 30.2]) cube([2.0, 1.4, 2.0], center=true);
                }
            }
            // 2. Wide Canadian Cab lower purple skirt (X = +36.0..+96.5, Z = 15.2..21.4, crisp 1.8mm V-nose!)
            translate([gp_cab_x0, 0, gp_z_deck])
                linear_extrude(height=gp_z_low1 - gp_z_deck)
                    cr_vnose_half_plan_2d(gp_nose_x1 - gp_cab_x0, gp_w - 0.6, gp_nose_v, 1.4);
            // Internal structural core pillar behind silver chevron band
            translate([gp_cab_x0 + 2.0, -(gp_w/2 - 2.6), gp_z_low1 - 0.2])
                cube([gp_nose_x1 - gp_cab_x0 - 4.8, gp_w - 5.2, gp_z_mid1 - gp_z_low1 + 0.6]);
            // 3. SLOPED & V-CREASED PURPLE UPPER SHORT HOOD (slopes down 2.6mm from cab sill 38.8 to nose 36.2!)
            hull() {
                // Base at Z = 33.0 matching full nose V-crease
                translate([gp_cab_x0, 0, gp_z_mid1])
                    linear_extrude(height=1.0)
                        cr_vnose_half_plan_2d(gp_nose_x1 - gp_cab_x0, gp_w - 0.6, gp_nose_v, 1.4);
                // Front sloped nose peak at Z = 36.2 (lower at front!)
                translate([gp_nose_x1 - 5.0, 0, gp_z_nose_lo - 0.5])
                    linear_extrude(height=0.5)
                        cr_vnose_half_plan_2d(5.0, gp_w - 2.4, gp_nose_v * 0.9, 1.2);
                // Rear short-hood sill at cab face X = 68, Z = 38.8 (+2.6mm higher at windshield!)
                translate([gp_cab_x0, -(gp_w - 2.4)/2, gp_z_nose_hi - 0.6])
                    cube([gp_cab_x1 - gp_cab_x0 + 1.0, gp_w - 2.4, 0.6]);
            }
            // 4. WIDE CANADIAN SAFETY CAB WITH 45-DEG CHAMFERED UPPER ROOF EAVES (4.5mm W x 4.0mm H bevels!)
            hull() {
                // Vertical cab walls from Z = 33.0 up to 48.2
                translate([gp_cab_x0, -(gp_w - 0.8)/2, gp_z_mid1])
                    cube([gp_cab_x1 - gp_cab_x0, gp_w - 0.8, 48.2 - gp_z_mid1]);
                // 45-deg chamfered upper cab roof eaves: tapers 4.5mm/side inward over 4.0mm vertical!
                translate([gp_cab_x0, -(gp_w - 9.8)/2, gp_z_roof - 0.6])
                    cube([gp_cab_x1 - gp_cab_x0 - 1.8, gp_w - 9.8, 0.6]);
            }
            // Subtle roof crown ridge on Canadian safety cab
            hull() {
                translate([gp_cab_x0 + 0.4, -(gp_w - 10.4)/2, gp_z_roof - 0.4])
                    cube([gp_cab_x1 - gp_cab_x0 - 2.2, gp_w - 10.4, 0.4]);
                translate([gp_cab_x0 + 0.8, -(gp_w - 16.5)/2, gp_z_roof + 0.4])
                    cube([gp_cab_x1 - gp_cab_x0 - 3.0, gp_w - 16.5, 0.4]);
            }
            // Angled rear cab-to-narrow-hood transition fairing
            hull() {
                translate([gp_cab_x0 - 0.4, -(gp_w - 1.2)/2, gp_z_deck])
                    cube([1.6, gp_w - 1.2, 47.2 - gp_z_deck]);
                translate([gp_cab_x0 - 5.5, -gp_hood_w/2, gp_z_deck])
                    cube([1.6, gp_hood_w, gp_z_rad0 - gp_z_deck + 0.6]);
            }
            // Twin lower ditch-light pods on lower purple nose corners (Y = ±10.4, Z = 18.4!)
            for (sy = [-1, 1]) {
                translate([gp_nose_x1 - 0.8, sy * 10.4, 18.4])
                    rotate([0, 90, 0]) cylinder(d=3.3, h=2.4, center=true, $fn=18);
            }
            // Center bell boss right beneath 3-chime horn on cab brow!
            translate([gp_cab_x1 - 0.4, 0, 49.0])
                rotate([0, 90, 0]) cylinder(d1=3.0, d2=2.0, h=2.4, $fn=18);
            // Male interlocking key into rear hood at X = 0
            cr_bulkhead_keys_male(gp_hood_w, gp_z_deck, 30.6, 0);
        }
        // WIDE 4-PANE HORIZONTAL CANADIAN CAB WINDSHIELDS (26mm total span, 2.0mm center post!)
        // Left & right openings each 11.8mm W x 6.5mm H!
        for (sy = [-1, 1]) {
            translate([gp_cab_x1 - 2.2, sy * 7.2, 43.2])
                rotate([0, 90, 0])
                    linear_extrude(height=8.0, center=true)
                        cr_rrect_2d(6.5, 11.8, 0.9);
        }
        // TALL RECTANGULAR CAB SIDE WINDOWS (9.2mm W x 7.2mm H, silver-framed!)
        for (sy = [-1, 1]) {
            translate([52.0, sy * (gp_w/2 - 1.2), 42.6])
                rotate([90, 0, 0])
                    linear_extrude(height=5.0, center=true)
                        cr_rrect_2d(9.2, 7.2, 0.8);
        }
        // Hollow interior relief under cab & hood (0 supports!)
        translate([-0.5, -(gp_hood_w/2 - 2.4), gp_z_deck - 0.5])
            cube([gp_cab_x0 + 2.0, gp_hood_w - 4.8, 13.8]);
        translate([gp_cab_x0 + 4.0, -(gp_w/2 - 4.8), gp_z_deck - 0.5])
            cube([gp_nose_x1 - gp_cab_x0 - 9.2, gp_w - 9.6, 19.5]);
    }
    // Thin 0.65mm vertical center mullions dividing EACH windshield into 2 crisp panes (4 panes total!)
    for (sy = [-1, 1]) {
        translate([gp_cab_x1 - 0.5, sy * 7.2, 43.2])
            cube([1.2, 0.65, 6.7], center=true);
    }
}

// --- 1D. GP40MC Rear Purple Lower Long Hood (Purple PLA, X = -94.0..0, Narrow 21.6mm!) ---
module cr_era2_gp40mc_hood_rear_purple() {
    difference() {
        union() {
            translate([gp_hood_x0, -gp_hood_w/2, gp_z_deck])
                cube([-gp_hood_x0, gp_hood_w, 30.6 - gp_z_deck]);
            translate([gp_hood_x0 + 1.8, -(gp_hood_w/2 - 1.8), 30.5])
                cube([-gp_hood_x0 - 2.2, gp_hood_w - 3.6, cr_lip_h]);
        }
        translate([gp_hood_x0 + 2.6, -(gp_hood_w/2 - 2.6), gp_z_deck - 0.5])
            cube([-gp_hood_x0 - 2.0, gp_hood_w - 5.2, 13.8]);
        cr_bulkhead_keys_male(gp_hood_w, gp_z_deck, 30.6, cr_tol_snap);
        for (sy = [-1, 1], gx = [-12, -26, -40, -54, -68, -82]) {
            translate([gx, sy > 0 ? gp_hood_w/2 - 0.35 : -gp_hood_w/2 - 0.35, gp_z_deck + 1.5])
                cube([0.55, 0.7, 12.6]);
        }
    }
}

// --- 1E. GP40MC Front Silver Middle Chevron Band, Tall Cab Window Frames, Twin Headlight Bezel & Front/Side Silver Handrails! ---
module cr_era2_gp40mc_mid_front_silver() {
    difference() {
        union() {
            // Bright SILVER wrap-around middle chevron band on wide V-creased nose & cab sides (Z = 21.4..33.0)
            translate([gp_cab_x0 + 0.2, 0, gp_z_low1])
                linear_extrude(height=gp_z_mid1 - gp_z_low1)
                    cr_vnose_half_plan_2d(gp_nose_x1 - gp_cab_x0 - 0.2, gp_w - 0.4, gp_nose_v, 1.4);
            // Upper silver louvered section of narrow long hood (X = 0..+36.0, Z = 30.6..44.8)
            translate([0, -gp_hood_w/2, 30.6])
                cube([gp_cab_x0 + 0.4, gp_hood_w, gp_z_rad0 - 30.6 + 0.2]);
            // Vertical silver TWIN STACKED HEADLIGHT BEZEL (3.0 x 5.6mm) centered in purple upper nose above chevron!
            translate([gp_nose_x1 - 0.5, 0, 35.0])
                cube([2.4, 3.2, 5.8], center=true);
        }
        // Cut out interior of wide silver nose/cab band so it slides cleanly over purple core!
        translate([gp_cab_x0 + 1.6, -(gp_w/2 - 2.2), gp_z_low1 - 0.5])
            cube([gp_nose_x1 - gp_cab_x0 - 3.6, gp_w - 4.4, gp_z_mid1 - gp_z_low1 + 1.0]);
        translate([-0.5, -(gp_hood_w/2 - 2.2), 30.2])
            cube([gp_cab_x0 - 1.5, gp_hood_w - 4.4, gp_z_rad0 - 29.8]);
        // Louver grooves on narrow upper silver hood
        for (sy = [-1, 1], gx = [6, 14, 22]) {
            translate([gx, sy > 0 ? gp_hood_w/2 - 0.35 : -gp_hood_w/2 - 0.35, 33.2])
                cube([4.4, 0.7, 8.6]);
        }
    }
}

// --- 1E2. GP40MC Silver Handrail Cage, Side Walkway Rails & Tall Cab Side Window Frames (Silver PLA) ---
module cr_era2_gp40mc_rails_silver_assembled() {
    // 1. CONTINUOUS FULL-WIDTH SILVER WRAP-AROUND FRONT CROSS-HANDRAIL CAGE (~33.6mm W at Z = 21.6mm!)
    px_f = gp_half_l - 2.2;
    translate([px_f, 0, 21.6]) cube([0.95, 33.6, 0.95], center=true);
    translate([px_f, 0, 25.0]) cube([0.95, 22.0, 0.95], center=true); // Upper center safety bar
    for (sy_p = [-16.3, -6.2, 6.2, 16.3]) {
        h_p = abs(sy_p) < 10 ? 10.6 : 7.4;
        z_p = abs(sy_p) < 10 ? 20.1 : 18.5;
        translate([px_f, sy_p, z_p]) cube([0.95, 0.95, h_p], center=true);
    }
    // Wrap-around return bars connecting front cage back to nose corners
    for (sy = [-1, 1]) {
        translate([gp_nose_x1 + 5.5, sy * 16.3, 21.6]) cube([11.5, 0.95, 0.95], center=true);
    }
    // 2. SILVER LONG SIDE WALKWAY HANDRAILS & STANCHIONS along BOTH exposed narrow-hood walkways!
    for (sy = [-1, 1]) {
        translate([-36.0, sy * (gp_w/2 - 0.8), 26.2])
            cube([142.0, 0.95, 0.95], center=true);
        for (stx = [-105, -89, -71, -53, -35, -17, 1, 19, 34]) {
            translate([stx, sy * (gp_w/2 - 0.8), 20.6])
                cube([0.9, 0.9, 11.4], center=true);
        }
    }
    // Rear cross handrail (silver center span)
    px_r = -gp_half_l + 2.2;
    translate([px_r, 0, 24.5]) cube([0.95, 33.0, 0.95], center=true);
    for (sy_p = [-16.0, -6.0, 6.0, 16.0]) {
        translate([px_r, sy_p, 19.8]) cube([0.95, 0.95, 10.0], center=true);
    }
    // 3. TALL SILVER-FRAMED CAB SIDE WINDOW BEZELS (left & right, 9.8x7.8mm outer silver frame!)
    for (sy = [-1, 1]) {
        translate([52.0, sy * (gp_w/2 - 0.15), 42.6])
            rotate([90, 0, 0])
                linear_extrude(height=0.8, center=true)
                    difference() {
                        cr_rrect_2d(10.0, 8.0, 0.9);
                        cr_rrect_2d(8.6, 6.6, 0.6);
                    }
    }
}

// --- 1F. GP40MC Rear Silver Upper Narrow Long Hood (Silver PLA, X = -94.0..0, Narrow 21.6mm!) ---
module cr_era2_gp40mc_mid_rear_silver() {
    difference() {
        union() {
            translate([gp_hood_x0, -gp_hood_w/2, 30.6])
                cube([-gp_hood_x0, gp_hood_w, gp_z_rad0 - 30.6 + 0.2]);
            translate([gp_hood_x0 + 2.0, -(gp_hood_w/2 - 2.0), gp_z_rad0])
                cube([-gp_hood_x0 - 2.4, gp_hood_w - 4.0, cr_lip_h]);
        }
        translate([gp_hood_x0 + 2.4, -(gp_hood_w/2 - 2.4), 30.2])
            cube([-gp_hood_x0 - 1.8, gp_hood_w - 4.8, gp_z_rad0 - 29.2]);
        for (sy = [-1, 1], gx = [-14, -28, -42, -56, -70, -84]) {
            translate([gx, sy > 0 ? gp_hood_w/2 - 0.35 : -gp_hood_w/2 - 0.35, 33.2])
                cube([8.0, 0.7, 8.6]);
        }
    }
}

// --- 1G. GP40MC STEPPED Flared Black Rear Radiator Box + Narrower Dynamic Brake + 3-Chime Horn (Black PLA!) ---
// Rear ~48% (X = -92..-10) steps DRAMATICALLY outward (+2.8mm/side -> 28.6mm wide!) vs narrower 23.0mm front DB box!
module cr_era2_gp40mc_radiator_rear_black_assembled() {
    difference() {
        union() {
            // 1. Narrower forward dynamic-brake roof box (X = -10..+28, width 23.0mm!)
            hull() {
                translate([-10.5, -gp_hood_w/2, gp_z_rad0 - 0.2]) cube([38.5, gp_hood_w, 1.0]);
                translate([-10.5, -gp_db_w/2,   gp_z_rad0 + 2.2]) cube([38.5, gp_db_w, 4.4]);
                translate([-10.0, -(gp_db_w - 4.0)/2, gp_z_roof - 0.4]) cube([37.5, gp_db_w - 4.0, 0.8]);
            }
            // 2. STEPPED OUTWARD FLARED REAR RADIATOR BOX (X = -92..-10, width 28.6mm = +2.8mm/side flare!)
            hull() {
                translate([-92.0, -gp_hood_w/2, gp_z_rad0 - 0.2]) cube([82.0, gp_hood_w, 1.0]);
                translate([-92.0, -gp_rad_w/2,  gp_z_rad0 + 2.4]) cube([82.0, gp_rad_w, 4.8]);
                translate([-90.0, -(gp_rad_w - 6.0)/2, gp_z_roof - 0.4]) cube([79.0, gp_rad_w - 6.0, 0.8]);
            }
            // 3 large circular rooftop cooling fans (2 over rear radiator flare, 1 over DB box!)
            for (fx = [6.0, -34.0, -68.0]) {
                translate([fx, 0, gp_z_roof + 0.1])
                    difference() {
                        cylinder(d=15.4, h=1.5, $fn=30);
                        translate([0, 0, 0.7]) cylinder(d=12.6, h=1.1, $fn=30);
                    }
            }
            // Exhaust stack fairing ahead of DB fan
            translate([20.0, 0, gp_z_roof + 0.1]) cube([8.0, 5.8, 1.5], center=true);
        }
        // Slatted radiator intake louvers along flared rear radiator walls!
        for (sy = [-1, 1], gx = [-86 : 4.2 : -14]) {
            translate([gx, sy * (gp_rad_w/2 - 0.2), gp_z_rad0 + 4.8])
                cube([1.6, 1.2, 3.8], center=true);
        }
        // Hollow interior cavity for clean light print
        translate([-88.0, -(gp_hood_w/2 - 2.2), gp_z_rad0 - 0.5])
            cube([112.0, gp_hood_w - 4.4, 5.2]);
    }
    // Sculpted 3-chime black air horn (~4.6mm wide) centered atop front beveled Canadian cab brow!
    translate([gp_cab_x1 - 5.2, 0, gp_z_roof + 0.4])
        scale([0.85, 0.78, 0.85]) cr_air_horn(chimes=3);
    // Thin black borders around white-bg 1138 numberboards + crisp BLACK "1138" numerals!
    for (sy = [-1, 1]) {
        translate([gp_nose_x1 - 1.15, sy * 11.2, 29.8])
            rotate([0, 0, sy * -6])
                cube([1.4, 9.0, 3.8], center=true);
        translate([gp_nose_x1 + 0.08, sy * 11.2, 29.8])
            rotate([0, 0, sy * -6])
                rotate([90, 0, 90])
                    linear_extrude(height=0.4)
                        text("1138", size=2.0, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
    // Black (T) outlines on nose center (Ø6.2mm in middle of silver chevron!) & narrow hood sides
    translate([gp_nose_x1 + 0.42, 0, 26.2])
        rotate([0, 90, 0]) rotate([0, 0, 90])
            cr_mbta_roundel_black_T(d=6.2, h=0.45);
    for (sy = [-1, 1]) {
        translate([-6.0, sy * (gp_hood_w/2 + 0.5), 23.0])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_black_T(d=8.0, h=0.45);
    }
}

module print_cr_era2_gp40mc_radiator_rear_black() {
    // Stepped radiator + DB box prints upside-down flat on Z=0 -> ZERO supports!
    translate([0, 0, gp_z_roof + 1.6])
        rotate([180, 0, 0])
            difference() {
                union() {
                    hull() {
                        translate([21.5, -gp_hood_w/2, gp_z_rad0 - 0.2]) cube([38.5, gp_hood_w, 1.0]);
                        translate([21.5, -gp_db_w/2,   gp_z_rad0 + 2.2]) cube([38.5, gp_db_w, 4.4]);
                        translate([22.0, -(gp_db_w - 4.0)/2, gp_z_roof - 0.4]) cube([37.5, gp_db_w - 4.0, 0.8]);
                    }
                    hull() {
                        translate([-60.0, -gp_hood_w/2, gp_z_rad0 - 0.2]) cube([82.0, gp_hood_w, 1.0]);
                        translate([-60.0, -gp_rad_w/2,  gp_z_rad0 + 2.4]) cube([82.0, gp_rad_w, 4.8]);
                        translate([-58.0, -(gp_rad_w - 6.0)/2, gp_z_roof - 0.4]) cube([79.0, gp_rad_w - 6.0, 0.8]);
                    }
                    for (fx = [38.0, -2.0, -36.0]) {
                        translate([fx, 0, gp_z_roof + 0.1])
                            difference() {
                                cylinder(d=15.4, h=1.5, $fn=30);
                                translate([0, 0, 0.7]) cylinder(d=12.6, h=1.1, $fn=30);
                            }
                    }
                }
                translate([-56.0, -(gp_hood_w/2 - 2.2), gp_z_rad0 - 0.5])
                    cube([112.0, gp_hood_w - 4.4, 5.2]);
            }
    translate([-30.0, 22.0, 0.6]) scale([0.85, 0.78, 0.85]) cr_air_horn(chimes=3);
    for (i = [0:1]) translate([5.0 + i * 12.0, 22.0, 0.8]) cube([8.2, 3.6, 1.6], center=true);
}

// --- 1H. GP40MC Yellow Trim (Yellow ONLY on Chevrons, Sill Stripes & Front/Rear End-Stair Grab Irons!) ---
module cr_era2_gp40mc_trim_yellow_assembled() {
    // Upper horizontal yellow nose & cab pinstripe (Z = 33.0)
    for (sy = [-1, 1]) {
        hull() {
            translate([gp_nose_x1 - gp_nose_v + 0.1, sy * (gp_w/2 - 0.6), gp_z_mid1]) cube([0.9, 0.9, 1.1], center=true);
            translate([gp_nose_x1 + 0.1, 0, gp_z_mid1]) cube([0.9, 1.2, 1.1], center=true);
        }
        translate([(gp_cab_x0 + gp_nose_x1)/2, sy * (gp_w/2 + 0.05), gp_z_mid1])
            cube([gp_nose_x1 - gp_cab_x0, 0.8, 1.1], center=true);
        translate([(gp_cab_x0 + gp_nose_x1)/2, sy * (gp_w/2 + 0.05), gp_z_low1])
            cube([gp_nose_x1 - gp_cab_x0, 0.8, 1.1], center=true);
    }
    // Lower Stepped V-Chevron Yellow Nose Stripe! (clean V dip below (T) roundel!)
    for (sy = [-1, 1]) {
        hull() {
            translate([gp_nose_x1 - gp_nose_v + 0.1, sy * (gp_w/2 - 1.0), gp_z_low1]) cube([1.0, 1.0, 1.1], center=true);
            translate([gp_nose_x1 - 0.2, sy * 8.6, gp_z_low1]) cube([1.0, 1.0, 1.1], center=true);
        }
        hull() {
            translate([gp_nose_x1 - 0.2, sy * 8.6, gp_z_low1]) cube([1.0, 1.0, 1.1], center=true);
            translate([gp_nose_x1 + 0.25, 0, gp_z_low1 - 5.0]) cube([1.0, 1.4, 1.1], center=true);
        }
    }
    // Yellow pinstripes bordering purple lower narrow long hood (Z = 16.0 & 30.6)
    for (sy = [-1, 1], pz = [16.0, 30.6]) {
        translate([(gp_hood_x0 + gp_cab_x0)/2, sy * (gp_hood_w/2 + 0.22), pz])
            cube([gp_cab_x0 - gp_hood_x0, 0.7, 1.0], center=true);
    }
    // Diagonal yellow border along purple cab-to-hood slash!
    for (sy = [-1, 1]) {
        hull() {
            translate([gp_cab_x0 - 0.2, sy * (gp_hood_w/2 + 0.22), 42.6]) cube([0.9, 0.7, 1.0], center=true);
            translate([gp_cab_x0 - 11.8, sy * (gp_hood_w/2 + 0.22), 30.6]) cube([0.9, 0.7, 1.0], center=true);
        }
    }
    // Full-length yellow walkway sill safety stripe along outer walkway edges
    for (sy = [-1, 1]) {
        translate([0, sy * (gp_w/2 + 0.2), 14.6])
            cube([gp_l - 2.0, 0.7, 1.0], center=true);
    }
    // BRIGHT YELLOW FRONT & REAR END-STAIR CORNER GRAB IRONS ONLY (matching reference photo!)
    for (sx = [-1, 1], sy = [-1, 1]) {
        ex = sx > 0 ? gp_half_l - 1.2 : -gp_half_l + 1.2;
        translate([ex, sy * (gp_w/2 - 0.4), 14.8]) cube([1.0, 1.0, 13.6], center=true);
        translate([ex - sx * 3.8, sy * (gp_w/2 - 0.4), 21.6]) cube([7.6, 1.0, 1.0], center=true);
    }
}

module print_cr_era2_gp40mc_trim_yellow() {
    // 4x pinstripe bars + 4x end-stair grab irons + silver rail kit compatibility flat on Z=0!
    for (i = [0:3]) translate([0, 26.0 - i * 4.0, 0.45]) cube([108.0, 1.1, 0.9], center=true);
    for (i = [0:3]) translate([-30.0 + i * 20.0, -4.0, 0.45]) {
        cube([1.1, 14.0, 0.9], center=true);
        translate([3.5, 6.5, 0]) cube([7.6, 1.1, 0.9], center=true);
    }
    // Side & front walkway handrail segments (flat-packed cleanly)
    for (i = [0:3]) {
        translate([0, -24.0 - i * 11.5, 0.45]) {
            cube([72.0, 1.0, 0.9], center=true);
            for (sx = [-34 : 17 : 34])
                translate([sx, 5.2, 0]) cube([1.0, 10.8, 0.9], center=true);
        }
    }
}

// --- 1I. GP40MC High-Contrast White Accents (White PLA: (T) Discs & White-Bg 1138 Numberboard Plates!) ---
module cr_era2_gp40mc_accents_white_assembled() {
    // Nose center (T) white disc (Ø6.2mm cleanly centered in middle of silver V-chevron!)
    translate([gp_nose_x1 + 0.08, 0, 26.2])
        rotate([0, 90, 0]) cr_mbta_roundel_white(d=6.2, h=0.42);
    // Side narrow-hood (T) white discs
    for (sy = [-1, 1]) {
        translate([-6.0, sy * (gp_hood_w/2 + 0.15), 23.0])
            rotate([sy > 0 ? -90 : 90, 0, 0]) cr_mbta_roundel_white(d=8.0, h=0.45);
    }
    // Crisp WHITE background plates for 1138 nose numberboards (behind black 1138 text!)
    for (sy = [-1, 1]) {
        translate([gp_nose_x1 - 0.35, sy * 11.2, 29.8])
            rotate([0, 0, sy * -6])
                cube([0.95, 8.4, 3.3], center=true);
    }
}

module print_cr_era2_gp40mc_accents_white() {
    translate([-18.0, 0, 0]) cr_mbta_roundel_white(d=6.2, h=0.9);
    for (i = [0:1]) translate([-6.0 + i * 11.0, 0, 0]) cr_mbta_roundel_white(d=8.0, h=0.9);
    for (i = [0:1]) translate([18.0 + i * 12.0, 0, 0.45]) cube([7.6, 3.0, 0.9], center=true);
}


// =============================================================================
// PART B: KAWASAKI BI-LEVEL COACH (#746 BTC-4) — 240.0 x 35.0 x 54.3 mm (v2.0)
//   - 8 WIDER, TALLER rounded-corner windows/deck (14.5 x 7.2 mm, R = 1.2 mm, 2.8 mm pillars!)
//   - Tall narrow ADA vestibule window (4.6 x 7.6 mm) in stepped purple zone
//   - 2.5 mm drop-belly stainless skirt w/ 45-deg truck transitions + longitudinal roof fluting
// =============================================================================

// --- 2A. Kawasaki Bi-Level Chassis Half (Black PLA, X = 0..+120.0, Qty 2!) ---
module cr_era2_kawasaki_chassis_half_black() {
    difference() {
        union() {
            translate([0, 0, 11.2])
                linear_extrude(height=2.0)
                    cr_half_plan_2d(kw_half_l - 0.5, kw_w - 0.8, 1.3);
            // Lowered bi-level center floor belly box (sits inside drop-belly stainless skirt!)
            translate([0, -kw_w/2 + 2.6, 6.2])
                cube([56.0, kw_w - 5.2, 5.2]);
            cr_bogie_bolster(kw_bogie_x);
            // Open recessed end stairwell steps
            for (sy = [-1, 1], st = [0:2]) {
                translate([101.0, sy > 0 ? kw_w/2 - 4.2 + st*0.6 : -kw_w/2 + 0.6, 6.8 + st*2.0])
                    cube([9.5, 3.6 - st*0.6, 1.2]);
            }
            cr_coach_coupler(kw_half_l - 0.4, dir=1, z_c=8.6);
            translate([-3.6, 3.0, 11.4]) cube([4.0, 6.0, 1.6]);
        }
        translate([-0.2, -9.3, 11.1]) cube([4.2, 6.6, 2.2]);
        cr_underframe_stamp(28.0, 6.2, "ERA 2: KAWASAKI #746", "MBTA BI-LEVEL COACH", depth=0.65);
        translate([kw_bogie_x, 0, 11.0]) cube([36.0, 23.0, 1.6], center=true);
    }
}

// --- 2B. Kawasaki Bi-Level Lower Stainless Body Half (Silver PLA, Drop-Belly + 4 Wide Lower Windows!) ---
module cr_era2_kawasaki_lower_half_silver() {
    difference() {
        union() {
            // Center bi-level zone (X = 0..82.0, Z = 12.6..27.4)
            translate([0, -kw_w/2, kw_z_bot])
                cube([kw_z_step_x + 0.2, kw_w, kw_z_band0 - kw_z_bot]);
            // 2.5mm DROP-BELLY STAINLESS SKIRT BETWEEN BOGIES (X = 0..61.5, drops to Z=10.1 w/ 45-deg transition!)
            hull() {
                translate([0, -kw_w/2, kw_z_belly]) cube([61.5, kw_w, 0.6]);
                translate([0, -kw_w/2, kw_z_bot])   cube([64.5, kw_w, 0.8]);
            }
            // End vestibule zone (X = 82.0..120.0, Z = 12.6..25.0 — 2.4mm lower so purple band STEPS DOWN!)
            translate([kw_z_step_x, 0, kw_z_bot])
                linear_extrude(height=(kw_z_band0 - 2.4) - kw_z_bot)
                    cr_half_plan_2d(kw_half_l - kw_z_step_x, kw_w, 1.4);
            // Subtle horizontal stainless fluting along lower drop-belly skirt!
            for (sy = [-1, 1], rz = [11.2, 12.6, 14.0, 15.4]) {
                len_f = (rz < 12.4) ? 59.0 : 96.0;
                translate([0.5, sy > 0 ? kw_w/2 - 0.05 : -kw_w/2 - 0.35, rz])
                    cube([len_f, 0.40, 0.55]);
            }
            // Top interlocking lip
            translate([0.2, -(kw_w/2 - kw_wall - 0.3), kw_z_band0 - 0.1])
                cube([kw_z_step_x - 0.8, kw_w - 2*kw_wall - 0.6, cr_lip_h + 0.1]);
            translate([-3.2, kw_w/2 - 3.4, kw_z_bot + 3.0]) cube([3.8, 1.6, 8.0]);
        }
        // Hollow interior
        translate([-0.5, 0, kw_z_belly - 0.5])
            linear_extrude(height=(kw_z_band0 - kw_z_belly) + cr_lip_h + 1.5)
                cr_half_plan_2d(kw_half_l - kw_wall - 1.4, kw_w - 2*kw_wall - 2.0, 0.8);
        translate([-0.2, -kw_w/2 + 1.5, kw_z_bot + 2.7]) cube([4.0, 2.2, 8.6]);
        // 4 WIDER, TALLER ROUNDED-CORNER LOWER-DECK WINDOWS per half (8/deck: 14.5 x 7.2 mm, R=1.2, 2.8mm pillars!)
        for (wx = [8.65, 25.95, 43.25, 60.55]) {
            translate([wx, 0, 22.0])
                rotate([90, 0, 0])
                    linear_extrude(height=kw_w + 2.0, center=true)
                        cr_rrect_2d(14.5, 7.2, 1.2);
        }
        // Open recessed end vestibule stairwell doorway cutout
        for (sy = [-1, 1]) {
            translate([105.5, sy * (kw_w/2 - 1.0), kw_z_bot + 5.0])
                cube([9.8, 3.6, 11.0], center=true);
        }
        translate([kw_half_l, 0, 20.0]) cube([4.0, 11.4, 15.0], center=true);
    }
}

// --- 2C. Kawasaki Bi-Level STEPPED Purple Mid-Body Band Half (Purple PLA, Qty 2!) ---
module cr_era2_kawasaki_band_half_purple() {
    difference() {
        union() {
            translate([0, -kw_w/2, kw_z_band0])
                cube([kw_z_step_x + 0.4, kw_w, kw_z_band1 - kw_z_band0]);
            translate([kw_z_step_x, 0, kw_z_band0 - 2.4])
                linear_extrude(height=kw_z_band1 - kw_z_band0)
                    cr_half_plan_2d(kw_half_l - kw_z_step_x, kw_w, 1.4);
            translate([kw_z_step_x - 0.6, -kw_w/2, kw_z_band0 - 2.4])
                cube([1.8, kw_w, kw_z_band1 - kw_z_band0 + 2.4]);
            translate([0.2, -(kw_w/2 - kw_wall - 0.3), kw_z_band1 - 0.1])
                cube([kw_z_step_x - 0.8, kw_w - 2*kw_wall - 0.6, cr_lip_h + 0.1]);
            translate([-3.2, kw_w/2 - 3.4, kw_z_band0 + 1.5]) cube([3.8, 1.6, 5.8]);
        }
        translate([-0.5, 0, kw_z_band0 - 3.0])
            linear_extrude(height=(kw_z_band1 - kw_z_band0) + 5.0)
                cr_half_plan_2d(kw_half_l - kw_wall - 1.4, kw_w - 2*kw_wall - 2.0, 0.8);
        translate([-0.5, -(kw_w/2 - kw_wall), kw_z_band0 - 0.2])
            cube([kw_z_step_x + 0.2, kw_w - 2*kw_wall, cr_lip_h + 0.4]);
        translate([-0.2, -kw_w/2 + 1.5, kw_z_band0 + 1.2]) cube([4.0, 2.2, 6.4]);
        // SIGNATURE TALL NARROW ADA VESTIBULE WINDOW (4.6 x 7.6 mm, R=0.8) in stepped purple zone!
        translate([76.5, 0, 30.8])
            rotate([90, 0, 0])
                linear_extrude(height=kw_w + 2.0, center=true)
                    cr_rrect_2d(4.6, 7.6, 0.8);
        // Recessed end vestibule sliding door window (X = 105.5)
        translate([105.5, 0, 30.6])
            rotate([90, 0, 0])
                linear_extrude(height=kw_w + 2.0, center=true)
                    cr_rrect_2d(7.4, 7.2, 1.0);
        translate([kw_half_l, 0, 30.0]) cube([4.0, 11.4, 12.0], center=true);
    }
}

// --- 2D. Kawasaki Bi-Level Upper Deck (4 Wide Upper Windows + Sharp 45-deg Chamfer + Roof Fluting!) ---
module cr_era2_kawasaki_upper_half_silver() {
    difference() {
        union() {
            translate([0, -kw_w/2, kw_z_band1])
                cube([kw_z_step_x + 0.2, kw_w, kw_z_cham0 - kw_z_band1]);
            translate([kw_z_step_x, 0, kw_z_band1 - 2.4])
                linear_extrude(height=kw_z_cham0 - (kw_z_band1 - 2.4))
                    cr_half_plan_2d(kw_half_l - kw_z_step_x, kw_w, 1.4);
            // Sharp 45-degree chamfered upper roof shoulders (Z = 45.4..50.6)
            hull() {
                translate([0, 0, kw_z_cham0 - 0.1]) linear_extrude(height=0.4) cr_half_plan_2d(kw_half_l, kw_w, 1.4);
                translate([0, 0, kw_z_cham1 - 0.3]) linear_extrude(height=0.4) cr_half_plan_2d(kw_half_l - 0.8, kw_w - 10.6, 1.2);
            }
            // Center roof spine (Z = 50.6..54.0)
            hull() {
                translate([0, 0, kw_z_cham1 - 0.2]) linear_extrude(height=0.5) cr_half_plan_2d(kw_half_l - 1.2, kw_w - 11.0, 1.2);
                translate([0, 0, kw_z_roof - 0.8])  linear_extrude(height=0.6) cr_half_plan_2d(kw_half_l - 3.0, kw_w - 19.5, 1.0);
            }
            // Crisp 0.45mm longitudinal stainless center-roof fluting ribs between end HVAC domes!
            for (ry = [-10.8 : 1.8 : 10.8]) {
                rz = kw_z_roof - 0.72 - (ry * ry) / 40.0;
                translate([0.1, ry - 0.25, rz])
                    cube([80.0, 0.50, 0.48]);
            }
            // Smooth raised silver end HVAC dome over vestibule (X = 81..116)
            hull() {
                translate([81.0, -10.8, kw_z_cham1 - 0.2]) cube([35.0, 21.6, 1.8]);
                translate([83.0, -7.4,  kw_z_roof - 0.4])  cube([30.0, 14.8, 0.8]);
            }
            translate([-3.2, kw_w/2 - 3.4, kw_z_band1 + 1.8]) cube([3.8, 1.6, 5.5]);
        }
        // Hollow interior stops cleanly below 45-deg chamfer -> solid gleaming stainless shoulders!
        translate([-0.5, 0, kw_z_band1 - 2.8])
            linear_extrude(height=(kw_z_cham0 - (kw_z_band1 - 2.8)) - 0.6)
                cr_half_plan_2d(kw_half_l - kw_wall - 1.4, kw_w - 2*kw_wall - 2.2, 0.8);
        translate([-0.5, -(kw_w/2 - kw_wall), kw_z_band1 - 0.2])
            cube([kw_z_step_x + 0.2, kw_w - 2*kw_wall, cr_lip_h + 0.4]);
        translate([-0.2, -kw_w/2 + 1.5, kw_z_band1 + 1.5]) cube([4.0, 2.2, 6.1]);
        // 4 WIDER, TALLER ROUNDED-CORNER UPPER-DECK WINDOWS per half (8/deck: 14.5 x 7.2 mm, R=1.2, 2.8mm pillars!)
        for (wx = [8.65, 25.95, 43.25, 60.55]) {
            translate([wx, 0, 41.0])
                rotate([90, 0, 0])
                    linear_extrude(height=kw_w + 2.0, center=true)
                        cr_rrect_2d(14.5, 7.2, 1.2);
        }
        // Vestibule door upper window continuation
        translate([105.5, 0, 34.4])
            rotate([90, 0, 0])
                linear_extrude(height=kw_w + 2.0, center=true)
                    cr_rrect_2d(7.4, 2.4, 0.6);
    }
}

// --- 2E. Kawasaki Yellow Stepped Pinstripes, Step Nosings, White Roundels & Black 746 Numbers ---
module cr_era2_kawasaki_trim_yellow_assembled() {
    for (sy = [-1, 1]) {
        for (pz = [kw_z_band0, kw_z_band1]) {
            translate([0, sy * (kw_w/2 + 0.22), pz])
                cube([2 * kw_z_step_x, 0.7, 1.05], center=true);
        }
        for (sx = [-1, 1], pz = [kw_z_band0 - 2.4, kw_z_band1 - 2.4]) {
            translate([sx * (kw_z_step_x + 18.0), sy * (kw_w/2 + 0.22), pz])
                cube([36.0, 0.7, 1.05], center=true);
        }
        for (sx = [-1, 1], pz = [kw_z_band0 - 1.2, kw_z_band1 - 1.2]) {
            translate([sx * kw_z_step_x, sy * (kw_w/2 + 0.22), pz])
                cube([1.1, 0.7, 3.4], center=true);
        }
        for (sx = [-1, 1], st = [0:2]) {
            translate([sx * 105.5, sy * (kw_w/2 - 0.1), 7.6 + st*2.0])
                cube([9.2, 0.7, 0.65], center=true);
        }
    }
}

module print_cr_era2_kawasaki_trim_yellow() {
    for (i = [0:3]) translate([0, i * 4.2, 0.45]) cube([118.0, 1.1, 0.9], center=true);
}

module cr_era2_kawasaki_accents_white_assembled() {
    for (sy = [-1, 1]) {
        translate([0, sy * (kw_w/2 + 0.18), 31.8])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_white(d=6.8, h=0.45);
    }
}

module cr_era2_kawasaki_numbers_black_assembled() {
    for (sy = [-1, 1], sx = [-1, 1]) {
        translate([sx * 88.5, sy * (kw_w/2 + 0.20), 20.4])
            rotate([90, 0, sy > 0 ? 180 : 0])
                linear_extrude(height=0.5)
                    text("746", size=4.0, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
}

module print_cr_era2_kawasaki_accents_white() {
    for (i = [0:1]) translate([-8.0 + i * 11.0, 0, 0]) cr_mbta_roundel_white(d=6.8, h=0.85);
    for (i = [0:1]) {
        translate([16.0 + i * 12.0, 0, 0]) {
            cube([9.0, 4.4, 0.6], center=true);
            translate([0, 0, 0.3])
                linear_extrude(height=0.5)
                    text("746", size=3.4, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
    }
}

// =============================================================================
// PART C: ERA 2 MUSEUM DISPLAY PLAQUE
// =============================================================================
module cr_era2_plaque(mode="combined") {
    cr_museum_plaque(
        "COMMUTER RAIL - ERA 2",
        "GP40MC #1138 + KAWASAKI",
        "1997-2014",
        mode=mode, pw=112.0
    );
}

// =============================================================================
// PRINTABLE PRE-ORIENTED WRAPPERS (Flat on Z = 0, Zero Supports, <= 130 mm!)
// =============================================================================
module print_cr_era2_gp40mc_chassis_front_black()  { translate([0, 0, gp_z_deck]) rotate([180, 0, 0]) cr_era2_gp40mc_chassis_front_black(); }
module print_cr_era2_gp40mc_chassis_rear_black()   { translate([0, 0, gp_z_deck]) rotate([180, 0, 0]) cr_era2_gp40mc_chassis_rear_black(); }
module print_cr_era2_gp40mc_hood_front_purple()    { translate([0, 0, -gp_z_deck]) cr_era2_gp40mc_hood_front_purple(); }
module print_cr_era2_gp40mc_hood_rear_purple()     { translate([0, 0, -gp_z_deck]) cr_era2_gp40mc_hood_rear_purple(); }
module print_cr_era2_gp40mc_mid_front_silver()     { translate([0, 0, -gp_z_low1]) cr_era2_gp40mc_mid_front_silver(); }
module print_cr_era2_gp40mc_mid_rear_silver()      { translate([0, 0, -30.6])      cr_era2_gp40mc_mid_rear_silver(); }

module print_cr_era2_kawasaki_chassis_half_black() { translate([0, 0, 13.2])       rotate([180, 0, 0]) cr_era2_kawasaki_chassis_half_black(); }
module print_cr_era2_kawasaki_lower_half_silver()  { translate([0, 0, -kw_z_belly]) cr_era2_kawasaki_lower_half_silver(); }
module print_cr_era2_kawasaki_band_half_purple()   { translate([0, 0, -(kw_z_band0 - 2.4)]) cr_era2_kawasaki_band_half_purple(); }
module print_cr_era2_kawasaki_upper_half_silver()  { translate([0, 0, -(kw_z_band1 - 2.4)]) cr_era2_kawasaki_upper_half_silver(); }
module print_cr_era2_plaque_purple()               { cr_era2_plaque("combined"); }

// =============================================================================
// CLI EXPORT SELECTOR
// =============================================================================
part = "none";

if (part == "cr_era2_gp40mc_chassis_front_black")  print_cr_era2_gp40mc_chassis_front_black();
if (part == "cr_era2_gp40mc_chassis_rear_black")   print_cr_era2_gp40mc_chassis_rear_black();
if (part == "cr_era2_gp40mc_hood_front_purple")    print_cr_era2_gp40mc_hood_front_purple();
if (part == "cr_era2_gp40mc_hood_rear_purple")     print_cr_era2_gp40mc_hood_rear_purple();
if (part == "cr_era2_gp40mc_mid_front_silver")     print_cr_era2_gp40mc_mid_front_silver();
if (part == "cr_era2_gp40mc_mid_rear_silver")      print_cr_era2_gp40mc_mid_rear_silver();
if (part == "cr_era2_gp40mc_radiator_rear_black")  print_cr_era2_gp40mc_radiator_rear_black();
if (part == "cr_era2_gp40mc_trim_yellow")          print_cr_era2_gp40mc_trim_yellow();
if (part == "cr_era2_gp40mc_accents_white")        print_cr_era2_gp40mc_accents_white();

if (part == "cr_era2_kawasaki_chassis_half_black") print_cr_era2_kawasaki_chassis_half_black();
if (part == "cr_era2_kawasaki_lower_half_silver")  print_cr_era2_kawasaki_lower_half_silver();
if (part == "cr_era2_kawasaki_band_half_purple")   print_cr_era2_kawasaki_band_half_purple();
if (part == "cr_era2_kawasaki_upper_half_silver")  print_cr_era2_kawasaki_upper_half_silver();
if (part == "cr_era2_kawasaki_trim_yellow")        print_cr_era2_kawasaki_trim_yellow();
if (part == "cr_era2_kawasaki_accents_white")      print_cr_era2_kawasaki_accents_white();

if (part == "cr_era2_plaque_purple")               print_cr_era2_plaque_purple();
