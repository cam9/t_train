// =============================================================================
// MBTA Commuter Rail — ERA 3 (2014–Present) in 1:87 HO Scale (v2.0 Precision Pass)
//   1. MPI HSP46 Sculpted Cowl Locomotive (#2034): 248.7 x 35.0 x 53.9 mm (2 halves <= 133 mm)
//      - Broadened de-pinched faceted purple nose (~30mm front face, gentle ~10-deg V-angle)
//      - Wide rounded cab windshields (12.5x6.8mm each) + clean horizontal black stadium 2034 pods
//      - Continuous 72x5.6mm recessed louvered rear radiator grille band + 18mm vertical silver
//        access door behind the massive 26.5mm oversized (T) roundel!
//      - Authentic yellow stripe curving UPWARD behind cab door through (T) and stepping up at rear
//      - Prominent black 5-chime rooftop horn cluster right behind front brow headlight pod!
//   2. Hyundai Rotem Bi-Level Cab Car (#1803 CTC-5): 240.0 x 35.0 x 54.3 mm (2 halves = 120 mm)
//      - Bright brushed-stainless CTC-5 cab front wall w/ ONLY arched dark brow cap & black
//        center diaphragm dark; purple+yellow stripe, 3 rounded silver-framed cab windows,
//        corner red markers, center headlights, lower ditch lights, black 1803 & SILVER V-snowplow!
//      - 8 wide, tall rounded-corner windows/deck (14.5x7.2mm, R=1.2mm, 2.8mm pillars) + slim
//        7.8x2.3mm horizontal upper mezzanine slit window!
//      - Smooth curved roof shoulders (R~4.5mm), center-roof fluting & 2.5mm drop-belly skirt!
//   3. Angled Trackside Museum Display Plaque (Ready for M600 white swap)
//
// Zero-support Prusa MINI+ printable (<= 180 mm per STL), 100% Watertight (WT? YES)
// =============================================================================

include <params.scad>;
include <commuter_rail_common.scad>;

$fn = 36;

// --- Era 3 HSP46 (#2034) Master Dimensions ---
hsp_l         = 248.7;
hsp_half_l    = hsp_l / 2;   // 124.35 mm
hsp_w         = 35.0;        // Sleek aerodynamic modern cowl width
hsp_nose_v    = 1.9;         // Gentle ~10-deg shallow V-angle (broadened 30mm front face!)
hsp_bogie_x   = 76.0;
hsp_z_bot     = 12.6;
hsp_z_pilot1  = 21.0;        // Top of matte-black lower nose pilot face (below yellow V-chevron)
hsp_z_band1   = 24.5;        // Mid-section purple band top through giant (T) logo!
hsp_z_rear1   = 31.0;        // Rear stepped-up purple band top (X = -124.35..-28)
hsp_z_win0    = 39.0;        // Bottom of wide twin cab windshields
hsp_z_win1    = 46.8;        // Top of windshields / start of sloped purple brow
hsp_z_roof    = 52.4;        // Main cowl roof crown (horn cluster reaches 55.2 mm!)
hsp_wall      = 1.60;

// --- Era 3 Hyundai Rotem Bi-Level Cab Car (#1803 CTC-5) Master Dimensions ---
rt_l          = 240.0;
rt_half_l     = rt_l / 2;    // 120.0 mm
rt_w          = 35.0;        // Tall smooth-sided stainless bi-level
rt_bogie_x    = 84.0;
rt_z_bot      = 12.6;        // Skirt over bogies
rt_z_belly    = 10.1;        // 2.5mm drop-belly stainless skirt between bogies!
rt_z_band0    = 27.4;        // Center bi-level purple band bottom
rt_z_band1    = 36.2;        // Center bi-level purple band top
rt_step_x     = 70.0;        // Front cab vestibule transition (band steps UP +1.8mm at cab!)
rt_z_eave0    = 45.4;        // Start of smooth curved R~4.5mm upper roof shoulders
rt_z_roof     = 54.3;        // Matches HSP46 height!
rt_wall       = 1.60;


// =============================================================================
// PART A: MPI HSP46 LOCOMOTIVE (#2034) — v2.0
// =============================================================================

// Helper: Broadened De-Pinched Faceted HSP46 Plan (30mm wide flat-faceted front, tight 2.2mm corner chamfers!)
module hsp_broad_nose_2d(len, w=hsp_w, v_apex=hsp_nose_v, chamfer=2.2) {
    hw = w / 2;
    polygon([
        [0, -hw],
        [len - v_apex - chamfer, -hw],
        [len - v_apex, -(hw - chamfer)],
        [len, 0],
        [len - v_apex,  (hw - chamfer)],
        [len - v_apex - chamfer,  hw],
        [0,  hw]
    ]);
}

// --- 1A. HSP46 Front Chassis & Matte-Black Lower Nose Pilot Face (Black PLA, X = 0..+124.35) ---
module cr_era3_hsp46_chassis_front_black() {
    difference() {
        union() {
            translate([0, 0, 11.4])
                linear_extrude(height=2.2)
                    hsp_broad_nose_2d(hsp_half_l - 0.5, hsp_w - 0.8, hsp_nose_v, 2.0);
            // Black lower side valance beam (Z = 11.0..16.2)
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? hsp_w/2 - 2.2 : -hsp_w/2, 11.0])
                    cube([hsp_half_l - 4.0, 2.2, 5.2]);
            }
            // Matte-black lower nose pilot face (X = +96..+124.35, Z = 11.8..21.0, broadened shallow-V!)
            translate([96.0, 0, 11.8])
                linear_extrude(height=hsp_z_pilot1 - 11.8)
                    hsp_broad_nose_2d(hsp_half_l - 96.0, hsp_w, hsp_nose_v, 2.2);
            cr_bogie_bolster(hsp_bogie_x);
            cr_fuel_tank(0.2, 38.0, w=23.0, z_bot=3.4);
            cr_snowplow(hsp_half_l - 2.0, w=33.2, z_top=12.4, z_bot=2.6, rake=4.8);
            translate([-4.2, -7.5, 11.6]) cube([4.6, 15.0, 1.8]);
        }
        translate([95.0, 0, 13.6])
            linear_extrude(height=hsp_z_pilot1 - 12.0)
                hsp_broad_nose_2d(hsp_half_l - 98.2, hsp_w - 4.4, hsp_nose_v, 1.6);
        for (sy = [-1, 1]) {
            translate([hsp_half_l - 2.2, sy * 10.2, 17.0])
                rotate([0, 90, 0]) cylinder(d=3.6, h=4.0, center=true, $fn=20);
        }
        cr_underframe_stamp(54.0, 11.4, "ERA 3: HSP46", "MBTA #2034", depth=0.65);
        translate([hsp_bogie_x, 0, 11.2]) cube([38.0, 24.0, 1.8], center=true);
    }
}

// --- 1B. HSP46 Rear Chassis (Black PLA, X = -124.35..0) ---
module cr_era3_hsp46_chassis_rear_black() {
    difference() {
        union() {
            mirror([1, 0, 0])
                translate([0, 0, 11.4])
                    linear_extrude(height=2.2)
                        cr_half_plan_2d(hsp_half_l - 0.6, hsp_w - 0.8, 1.4);
            for (sy = [-1, 1]) {
                translate([-hsp_half_l + 2.0, sy > 0 ? hsp_w/2 - 2.2 : -hsp_w/2, 11.0])
                    cube([hsp_half_l - 2.0, 2.2, 5.2]);
            }
            cr_bogie_bolster(-hsp_bogie_x);
            cr_fuel_tank(-38.0, -0.2, w=23.0, z_bot=3.4);
            translate([-hsp_half_l + 0.4, -16.2, 5.8]) cube([3.8, 32.4, 6.8]);
            cr_coach_coupler(-hsp_half_l + 0.5, dir=-1, z_c=8.6);
        }
        cr_underframe_stamp(-54.0, 11.4, "COMMUTER RAIL", "2014-PRESENT", depth=0.65);
        translate([-4.5, -7.8, 11.3]) cube([4.8, 15.6, 2.6]);
        translate([-hsp_bogie_x, 0, 11.2]) cube([38.0, 24.0, 1.8], center=true);
    }
}

// --- 1C. HSP46 Broadened Faceted PURPLE Nose & Front Lower Side Band (Purple PLA, X = 0..+124.35) ---
module cr_era3_hsp46_nose_front_purple() {
    difference() {
        union() {
            // 1. Lower purple side band through giant (T) zone (X = 0..+64, Z = 15.8..24.5)
            translate([0, -hsp_w/2, 15.8])
                cube([64.5, hsp_w, hsp_z_band1 - 15.8]);
            // Smooth upward-curving purple transition behind cab door (X = +64..+78)
            hull() {
                translate([63.5, -hsp_w/2, 15.8]) cube([1.5, hsp_w, hsp_z_band1 - 15.8]);
                translate([76.0, -hsp_w/2, 15.8]) cube([4.5, hsp_w, 21.0 - 15.8]);
            }
            // 2. BROADENED DE-PINCHED FACETED PURPLE CAB NOSE (X = +78..+124.35, 30mm wide front, ~10-deg V!)
            // Lower nose face (Z = 21.0..39.0, gentle rake!)
            hull() {
                translate([78.0, 0, hsp_z_pilot1])
                    linear_extrude(height=1.0)
                        hsp_broad_nose_2d(hsp_half_l - 78.0, hsp_w, hsp_nose_v, 2.2);
                translate([78.0, 0, hsp_z_win0])
                    linear_extrude(height=0.8)
                        hsp_broad_nose_2d(hsp_half_l - 80.2, hsp_w - 0.5, hsp_nose_v * 0.92, 2.2);
            }
            // Raked windshield cab face (Z = 39.0..46.8)
            hull() {
                translate([78.0, 0, hsp_z_win0])
                    linear_extrude(height=0.8)
                        hsp_broad_nose_2d(hsp_half_l - 80.2, hsp_w - 0.5, hsp_nose_v * 0.92, 2.2);
                translate([78.0, 0, hsp_z_win1])
                    linear_extrude(height=0.8)
                        hsp_broad_nose_2d(hsp_half_l - 82.8, hsp_w - 1.4, hsp_nose_v * 0.80, 2.2);
            }
            // Aerodynamic sloped purple forehead brow & chamfered roof (Z = 46.8..52.4)
            hull() {
                translate([78.0, 0, hsp_z_win1])
                    linear_extrude(height=0.8)
                        hsp_broad_nose_2d(hsp_half_l - 82.8, hsp_w - 1.4, hsp_nose_v * 0.80, 2.2);
                translate([78.0, 0, hsp_z_roof - 1.8])
                    linear_extrude(height=0.8)
                        hsp_broad_nose_2d(hsp_half_l - 88.2, hsp_w - 6.8, hsp_nose_v * 0.55, 2.0);
                translate([78.0, 0, hsp_z_roof - 0.5])
                    linear_extrude(height=0.5)
                        hsp_broad_nose_2d(hsp_half_l - 91.8, hsp_w - 14.5, 1.0, 1.5);
            }
            // Top interlocking lip along lower side band
            translate([0.2, -(hsp_w/2 - hsp_wall - 0.3), hsp_z_band1 - 0.1])
                cube([63.0, hsp_w - 2*hsp_wall - 0.6, cr_lip_h + 0.1]);
            cr_bulkhead_keys_male(hsp_w, 15.8, hsp_z_band1, 0);
        }
        // Hollow interior (stops 3mm below roof -> 0 supports!)
        translate([-0.5, -(hsp_w/2 - hsp_wall - 0.8), 15.2])
            cube([82.0, hsp_w - 2*hsp_wall - 1.6, hsp_z_band1 - 13.8]);
        translate([78.0, 0, 20.5])
            linear_extrude(height=hsp_z_roof - 23.8)
                hsp_broad_nose_2d(hsp_half_l - 86.0, hsp_w - 2*hsp_wall - 2.6, 1.2, 1.5);
        // WIDE ROUNDED CAB WINDSHIELDS (12.5mm W x 6.8mm H each, 2.0mm center mullion -> 27mm span!)
        for (sy = [-1, 1]) {
            translate([hsp_half_l - 4.4, sy * 7.25, 42.8])
                rotate([0, -16, sy * -6])
                    rotate([0, 90, 0])
                        linear_extrude(height=9.0, center=true)
                            cr_rrect_2d(6.8, 12.5, 1.0);
        }
        // Rectangular cab side windows (X = +85..+99)
        for (sy = [-1, 1]) {
            translate([92.0, sy * (hsp_w/2 - 0.6), 42.8])
                rotate([90, 0, 0])
                    linear_extrude(height=5.0, center=true)
                        cr_rrect_2d(12.8, 6.6, 0.9);
        }
        // Recessed trapezoidal brow headlight pod pocket on sloped purple forehead
        translate([hsp_half_l - 6.8, 0, 49.4])
            rotate([0, -40, 0])
                cube([4.0, 8.6, 3.8], center=true);
    }
}

// --- 1D. HSP46 Rear Stepped Purple Lower Side Band (Purple PLA, X = -124.35..0) ---
module cr_era3_hsp46_band_rear_purple() {
    difference() {
        union() {
            // Mid-rear lower purple band (X = -28..0, Z = 15.8..24.5)
            translate([-28.0, -hsp_w/2, 15.8])
                cube([28.0, hsp_w, hsp_z_band1 - 15.8]);
            // Rear STEPPED-UP purple band (X = -124.35..-28.0, Z = 15.8..31.0!)
            mirror([1, 0, 0])
                translate([28.0, 0, 15.8])
                    linear_extrude(height=hsp_z_rear1 - 15.8)
                        cr_half_plan_2d(hsp_half_l - 28.0, hsp_w, 1.4);
            translate([-27.8, -(hsp_w/2 - hsp_wall - 0.3), hsp_z_band1 - 0.1])
                cube([27.4, hsp_w - 2*hsp_wall - 0.6, cr_lip_h + 0.1]);
        }
        mirror([1, 0, 0])
            translate([-0.5, 0, 15.2])
                linear_extrude(height=18.0)
                    cr_half_plan_2d(hsp_half_l - hsp_wall - 1.2, hsp_w - 2*hsp_wall - 1.8, 0.8);
        cr_bulkhead_keys_male(hsp_w, 15.8, hsp_z_band1, cr_tol_snap);
    }
}

// --- 1E. HSP46 Silver Upper Side Cowl & Sleek Chamfered Roof — Front & Rear (Silver PLA) ---
module cr_era3_hsp46_body_front_silver() {
    difference() {
        union() {
            // Smooth metallic silver upper side cowl (X = 0..+78.4, Z = 24.5..47.4)
            translate([0, -hsp_w/2, hsp_z_band1])
                cube([78.4, hsp_w, 47.4 - hsp_z_band1]);
            // Fill small triangular pocket behind cab door where purple curves down (X = +64..+78.4, Z = 21.0..24.5)
            hull() {
                translate([64.0, -hsp_w/2, hsp_z_band1 - 0.2]) cube([14.4, hsp_w, 0.6]);
                translate([76.0, -hsp_w/2, 21.0]) cube([2.4, hsp_w, 0.6]);
            }
            // Sleek chamfered modern cowl roof (Z = 47.4..52.4)
            hull() {
                translate([0, -hsp_w/2, 47.2])          cube([78.4, hsp_w, 0.6]);
                translate([0, -(hsp_w - 6.8)/2, 50.6])  cube([78.4, hsp_w - 6.8, 0.6]);
                translate([0, -(hsp_w - 14.5)/2, hsp_z_roof - 0.5]) cube([78.4, hsp_w - 14.5, 0.5]);
            }
            translate([24.0, 0, hsp_z_roof - 0.2]) cube([18.0, 11.0, 1.1], center=true);
            cr_bulkhead_keys_male(hsp_w, hsp_z_band1 + 1.0, 46.5, 0);
        }
        translate([-0.5, -(hsp_w/2 - hsp_wall - 0.8), hsp_z_band1 - 0.5])
            cube([79.5, hsp_w - 2*hsp_wall - 1.6, (hsp_z_roof - hsp_z_band1) - 2.6]);
        translate([-0.5, -(hsp_w/2 - hsp_wall), hsp_z_band1 - 0.2])
            cube([64.5, hsp_w - 2*hsp_wall, cr_lip_h + 0.4]);
    }
}

module cr_era3_hsp46_body_rear_silver() {
    difference() {
        union() {
            // Mid-rear silver wall (X = -28..0, Z = 24.5..47.4)
            translate([-28.2, -hsp_w/2, hsp_z_band1])
                cube([28.2, hsp_w, 47.4 - hsp_z_band1]);
            // Rear silver wall above stepped purple band (X = -124.35..-28.0, Z = 31.0..47.4)
            mirror([1, 0, 0])
                translate([28.0, 0, hsp_z_rear1])
                    linear_extrude(height=47.4 - hsp_z_rear1)
                        cr_half_plan_2d(hsp_half_l - 28.0, hsp_w, 1.4);
            // Sleek chamfered rear cowl roof
            hull() {
                mirror([1, 0, 0]) translate([0, 0, 47.2]) linear_extrude(height=0.6) cr_half_plan_2d(hsp_half_l, hsp_w, 1.4);
                mirror([1, 0, 0]) translate([0, 0, 50.6]) linear_extrude(height=0.6) cr_half_plan_2d(hsp_half_l - 1.2, hsp_w - 6.8, 1.2);
                mirror([1, 0, 0]) translate([0, 0, hsp_z_roof - 0.5]) linear_extrude(height=0.5) cr_half_plan_2d(hsp_half_l - 2.0, hsp_w - 14.5, 1.0);
            }
            // 3 flush rooftop cooling fan housings
            for (fx = [-28.0, -62.0, -96.0]) {
                translate([fx, 0, hsp_z_roof - 0.2])
                    difference() {
                        cylinder(d=16.0, h=1.1, $fn=30);
                        translate([0, 0, 0.5]) cylinder(d=13.2, h=0.8, $fn=30);
                    }
            }
        }
        // Hollow interior
        mirror([1, 0, 0])
            translate([-0.5, 0, hsp_z_band1 - 0.5])
                linear_extrude(height=(hsp_z_roof - hsp_z_band1) - 2.6)
                    cr_half_plan_2d(hsp_half_l - hsp_wall - 1.2, hsp_w - 2*hsp_wall - 1.8, 0.8);
        translate([-28.5, -(hsp_w/2 - hsp_wall), hsp_z_band1 - 0.2])
            cube([29.0, hsp_w - 2*hsp_wall, cr_lip_h + 0.4]);
        cr_bulkhead_keys_male(hsp_w, hsp_z_band1 + 1.0, 46.5, cr_tol_snap);
        // CONTINUOUS RECESSED HORIZONTAL LOUVERED RADIATOR GRILLE BAND (72mm L x 5.6mm H, NO boxy windows!)
        for (sy = [-1, 1]) {
            translate([-78.0, sy * (hsp_w/2 - 0.45), 43.2])
                cube([72.0, 1.3, 5.6], center=true);
            // FLUSH RECESSED VERTICAL SILVER RADIATOR-ACCESS DOOR PANEL (18mm wide, X = -38..-20) right behind giant (T)!
            for (dx = [-38.0, -29.0, -20.0]) {
                translate([dx, sy * (hsp_w/2 - 0.15), 37.5])
                    cube([0.65, 0.7, 17.5], center=true);
            }
            translate([-29.0, sy * (hsp_w/2 - 0.15), 46.2])
                cube([18.4, 0.7, 0.65], center=true);
        }
    }
}

// --- 1F. HSP46 Matte-Black Sculpted Details Kit (Black PLA) ---
module cr_era3_hsp46_details_black_assembled() {
    // 1. PROMINENT BLACK 5-CHIME ROOFTOP HORN CLUSTER right behind front brow headlight pod!
    translate([hsp_half_l - 17.5, 0, hsp_z_roof + 0.7])
        scale([1.15, 0.85, 1.15]) cr_air_horn(chimes=5);
    // 2. Brow-mounted dark trapezoidal dual-headlight pod on sloped purple forehead
    translate([hsp_half_l - 6.3, 0, 49.5])
        rotate([0, -40, 0])
            cube([2.2, 8.4, 3.6], center=true);
    // 3. CLEAN HORIZONTAL BLACK STADIUM/OVAL 2034 PODS (11.6x4.2mm) seated cleanly on broadened shallow-V nose!
    for (sy = [-1, 1]) {
        translate([hsp_half_l - 2.0, sy * 7.6, 34.6])
            rotate([0, -6, sy * -6])
                rotate([0, 90, 0])
                    linear_extrude(height=1.9, center=true)
                        cr_rrect_2d(4.2, 11.6, 1.95);
    }
    // 4. MASSIVE OVERSIZED BLACK (T) CORE & OUTER RING (26.5 mm tall!) on BOTH sides!
    for (sy = [-1, 1]) {
        translate([32.0, sy * (hsp_w/2 + 0.55), 33.8])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_black_T(d=26.5, h=0.45);
    }
    // 5. CONTINUOUS HORIZONTAL LOUVERED RADIATOR GRILLE BAND (72mm L x 5.4mm H w/ crisp 0.8mm louvers!)
    for (sy = [-1, 1]) {
        translate([-78.0, sy * (hsp_w/2 - 0.3), 43.2])
            cube([71.6, 0.8, 5.4], center=true);
        // Fine horizontal louver slats
        for (lz = [41.2, 42.5, 43.8, 45.1]) {
            translate([-78.0, sy * (hsp_w/2 + 0.12), lz])
                cube([71.0, 0.45, 0.75], center=true);
        }
    }
}

module print_cr_era3_hsp46_details_black() {
    translate([-44.0, 16.0, 0.8]) scale([1.15, 0.85, 1.15]) cr_air_horn(chimes=5);
    translate([-24.0, 16.0, 0.9]) cube([8.4, 3.6, 1.8], center=true);
    for (i = [0:1]) {
        translate([-8.0 + i * 14.0, 16.0, 0])
            linear_extrude(height=1.8) cr_rrect_2d(11.6, 4.2, 1.95);
    }
    for (i = [0:1]) translate([-18.0 + i * 32.0, -16.0, 0]) cr_mbta_roundel_black_T(d=26.5, h=0.85);
    for (i = [0:1]) translate([0, 28.0 + i * 7.5, 0.55]) cube([71.6, 5.4, 1.1], center=true);
}

// --- 1G. HSP46 Sharp Yellow V-Chevron & Authentic Upward-Curving Side Stripe (Yellow PLA) ---
module cr_era3_hsp46_trim_yellow_assembled() {
    // 1. SHARP YELLOW V-CHEVRON sweeping across broadened nose (separates purple upper from black pilot!)
    for (sy = [-1, 1]) {
        hull() {
            translate([hsp_half_l - hsp_nose_v - 1.8, sy * (hsp_w/2 - 0.4), hsp_z_pilot1 + 0.4])
                cube([1.1, 1.0, 1.2], center=true);
            translate([hsp_half_l + 0.35, 0, hsp_z_pilot1 - 1.5])
                cube([1.1, 1.4, 1.2], center=true);
        }
    }
    // 2. AUTHENTIC YELLOW SIDE STRIPE PATH:
    //    Lower front black valance (Z=16.5) -> curves smoothly UPWARD behind cab door seam (X=76..64)
    //    to Z=24.5 -> runs straight through giant (T) (X=-28..64) -> steps UP to Z=31.0 at rear!
    for (sy = [-1, 1]) {
        // Lower sill yellow pinstripe
        translate([-14.0, sy * (hsp_w/2 + 0.22), 16.0])
            cube([190.0, 0.7, 1.0], center=true);
        // Front cab lower valance yellow line (X = +76..+121, Z = 21.0 at nose corner -> Z = 16.6 under cab!)
        hull() {
            translate([hsp_half_l - hsp_nose_v - 1.8, sy * (hsp_w/2 + 0.22), hsp_z_pilot1 + 0.4]) cube([1.0, 0.7, 1.1], center=true);
            translate([106.0, sy * (hsp_w/2 + 0.22), 16.6]) cube([1.0, 0.7, 1.1], center=true);
        }
        translate([91.0, sy * (hsp_w/2 + 0.22), 16.6]) cube([30.0, 0.7, 1.1], center=true);
        // Smooth UPWARD curve behind cab entrance door seam (X = +76 -> +64, rising from Z=16.6 up to Z=24.5!)
        hull() {
            translate([76.0, sy * (hsp_w/2 + 0.22), 16.6]) cube([1.1, 0.7, 1.1], center=true);
            translate([64.0, sy * (hsp_w/2 + 0.22), hsp_z_band1]) cube([1.1, 0.7, 1.1], center=true);
        }
        // Mid horizontal yellow pinstripe running straight through giant (T) logo (X = -28..+64, Z = 24.5!)
        translate([18.0, sy * (hsp_w/2 + 0.22), hsp_z_band1])
            cube([92.0, 0.7, 1.1], center=true);
        // Vertical step UP at X = -28 from Z=24.5 to Z=31.0!
        translate([-28.0, sy * (hsp_w/2 + 0.22), (hsp_z_band1 + hsp_z_rear1)/2])
            cube([1.1, 0.7, (hsp_z_rear1 - hsp_z_band1) + 1.1], center=true);
        // Rear stepped-up yellow pinstripe (X = -122..-28, Z = 31.0!)
        translate([-75.0, sy * (hsp_w/2 + 0.22), hsp_z_rear1])
            cube([94.0, 0.7, 1.1], center=true);
        // Vertical yellow cab-door & rear ladder grab irons
        for (gx = [80.0, 72.5, -118.0]) {
            translate([gx, sy * (hsp_w/2 + 0.45), 31.0])
                cube([0.85, 0.85, 28.0], center=true);
        }
        // Rear yellow "2034" road number
        translate([-106.0, sy * (hsp_w/2 + 0.22), 23.5])
            rotate([90, 0, sy > 0 ? 180 : 0])
                linear_extrude(height=0.55)
                    text("2034", size=5.0, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
}

module print_cr_era3_hsp46_trim_yellow() {
    translate([0, 22.0, 0.55]) {
        hull() {
            translate([-17.0, 0, 0]) cube([1.2, 1.2, 1.1], center=true);
            translate([0, 2.4, 0])   cube([1.4, 1.2, 1.1], center=true);
        }
        hull() {
            translate([17.0, 0, 0])  cube([1.2, 1.2, 1.1], center=true);
            translate([0, 2.4, 0])   cube([1.4, 1.2, 1.1], center=true);
        }
    }
    for (i = [0:3]) translate([0, 6.0 - i * 4.2, 0.45]) cube([112.0, 1.1, 0.9], center=true);
    for (i = [0:5]) translate([-30.0 + i * 12.0, -24.0, 0.45]) cube([1.1, 28.0, 0.9], center=true);
}

// --- 1H. HSP46 MASSIVE Oversized White (T) Roundels & Crisp White 2034 Numbers (White PLA) ---
module cr_era3_hsp46_roundels_white_assembled() {
    // MASSIVE 26.5mm OVERSIZED WHITE-RINGED (T) ROUNDEL spanning nearly full side cowl height!
    for (sy = [-1, 1]) {
        translate([32.0, sy * (hsp_w/2 + 0.15), 33.8])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_white(d=26.5, h=0.5);
    }
    // Crisp high-contrast WHITE "2034" numerals seated cleanly on outer face of BOTH black stadium pods!
    for (sy = [-1, 1]) {
        translate([hsp_half_l - 2.0, sy * 7.6, 34.6])
            rotate([0, -6, sy * -6])
                translate([0.96, -sy * 1.4, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height=0.45)
                            text("2034", size=2.3, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
}

module print_cr_era3_hsp46_roundels_white() {
    for (i = [0:1]) translate([-16.0 + i * 32.0, 0, 0]) cr_mbta_roundel_white(d=26.5, h=0.9);
    for (i = [0:1]) {
        translate([-10.0 + i * 20.0, 22.0, 0]) {
            cube([9.0, 3.4, 0.6], center=true);
            translate([0, 0, 0.3])
                linear_extrude(height=0.5)
                    text("2034", size=2.3, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
    }
}


// =============================================================================
// PART B: HYUNDAI ROTEM BI-LEVEL CAB CAR (#1803 CTC-5) — 240.0 x 35.0 x 54.3 mm (v2.0)
//   - BRIGHT BRUSHED STAINLESS CTC-5 CAB FRONT WALL (ONLY roof brow & center diaphragm dark!)
//   - 3 rounded silver-framed cab windows + corner red markers + center headlights + ditch lights + SILVER V-snowplow!
//   - 8 wide, tall rounded-corner windows/deck (14.5x7.2mm, R=1.2mm, 2.8mm pillars) + slim upper mezzanine slit!
//   - Smooth curved roof shoulders (R~4.5mm), center-roof fluting & 2.5mm drop-belly stainless skirt!
// =============================================================================

// --- 2A. Rotem Cab Car Front & Rear Chassis (Black PLA) ---
module cr_era3_rotem_chassis_front_black() {
    difference() {
        union() {
            translate([0, 0, 11.2])
                linear_extrude(height=2.0)
                    cr_half_plan_2d(rt_half_l - 0.5, rt_w - 0.8, 1.0);
            translate([0, -rt_w/2 + 2.6, 6.2])
                cube([56.0, rt_w - 5.2, 5.2]);
            cr_bogie_bolster(rt_bogie_x);
            for (sy = [-1, 1], st = [0:2]) {
                translate([101.0, sy > 0 ? rt_w/2 - 4.2 + st*0.6 : -rt_w/2 + 0.6, 6.8 + st*2.0])
                    cube([9.2, 3.6 - st*0.6, 1.2]);
            }
            // Front cab coupler pocket (stainless V-snowplow is part of lower brushed-silver cab body!)
            cr_coach_coupler(rt_half_l - 0.4, dir=1, z_c=8.6);
            translate([-4.0, -7.0, 11.4]) cube([4.4, 14.0, 1.7]);
        }
        cr_underframe_stamp(28.0, 6.2, "ERA 3: ROTEM #1803", "CTC-5 CAB BI-LEVEL", depth=0.65);
        translate([rt_bogie_x, 0, 11.0]) cube([36.0, 23.0, 1.6], center=true);
    }
}

module cr_era3_rotem_chassis_rear_black() {
    difference() {
        union() {
            mirror([1, 0, 0])
                translate([0, 0, 11.2])
                    linear_extrude(height=2.0)
                        cr_half_plan_2d(rt_half_l - 0.5, rt_w - 0.8, 1.2);
            translate([-56.0, -rt_w/2 + 2.6, 6.2])
                cube([56.0, rt_w - 5.2, 5.2]);
            cr_bogie_bolster(-rt_bogie_x);
            for (sy = [-1, 1], st = [0:2]) {
                translate([-110.2, sy > 0 ? rt_w/2 - 4.2 + st*0.6 : -rt_w/2 + 0.6, 6.8 + st*2.0])
                    cube([9.2, 3.6 - st*0.6, 1.2]);
            }
            cr_coach_coupler(-rt_half_l + 0.4, dir=-1, z_c=8.6);
        }
        cr_underframe_stamp(-28.0, 6.2, "MBTA COMMUTER RAIL", "2014-PRESENT", depth=0.65);
        translate([-4.3, -7.3, 11.1]) cube([4.6, 14.6, 2.4]);
        translate([-rt_bogie_x, 0, 11.0]) cube([36.0, 23.0, 1.6], center=true);
    }
}

// --- 2B. Rotem Smooth Brushed Stainless Lower Body — Front Cab Half & Rear Half (Silver PLA) ---
module cr_era3_rotem_lower_front_silver() {
    difference() {
        union() {
            // Smooth stainless lower body (X = 0..+70, Z = 12.6..27.4)
            translate([0, -rt_w/2, rt_z_bot])
                cube([rt_step_x + 0.2, rt_w, rt_z_band0 - rt_z_bot]);
            // 2.5mm DROP-BELLY STAINLESS SKIRT BETWEEN BOGIES (X = 0..61.5, Z = 10.1 w/ 45-deg transition!)
            hull() {
                translate([0, -rt_w/2, rt_z_belly]) cube([61.5, rt_w, 0.6]);
                translate([0, -rt_w/2, rt_z_bot])   cube([64.5, rt_w, 0.8]);
            }
            // Front cab vestibule lower stainless wall (X = +70..+120, Z = 12.6..29.2 — steps UP +1.8mm!)
            translate([rt_step_x, -rt_w/2, rt_z_bot])
                cube([rt_half_l - rt_step_x, rt_w, (rt_z_band0 + 1.8) - rt_z_bot]);
            // ANGLED BRIGHT BRUSHED-STAINLESS V-SNOWPLOW under CTC-5 cab pilot (4.4mm tall, 3.2mm V-angle!)
            hull() {
                translate([rt_half_l - 2.6, -15.6, 11.4]) cube([2.6, 31.2, 1.4]);
                translate([rt_half_l + 3.0, -1.6,  7.0])  cube([1.0, 3.2, 1.2]);
                for (sy = [-1, 1])
                    translate([rt_half_l - 1.2, sy * 14.6 - 0.8, 7.0]) cube([1.8, 1.6, 1.2]);
            }
            // Top interlocking lip
            translate([0.2, -(rt_w/2 - rt_wall - 0.3), rt_z_band0 - 0.1])
                cube([rt_step_x - 0.8, rt_w - 2*rt_wall - 0.6, cr_lip_h + 0.1]);
            cr_bulkhead_keys_male(rt_w, rt_z_bot, rt_z_band0, 0);
            // Twin lower circular ditch-light housings in lower brushed-silver cab skirt!
            for (sy = [-1, 1]) {
                translate([rt_half_l + 0.35, sy * 11.4, 22.4])
                    rotate([0, 90, 0]) cylinder(d=3.3, h=1.8, center=true, $fn=18);
            }
        }
        // Hollow interior
        translate([-0.5, -(rt_w/2 - rt_wall - 0.8), rt_z_belly - 0.5])
            cube([rt_half_l - rt_wall - 1.2, rt_w - 2*rt_wall - 1.6, 20.5]);
        // 4 WIDER, TALLER ROUNDED-CORNER LOWER-DECK WINDOWS (8/deck: 14.5 x 7.2 mm, R=1.2, 2.8mm pillars!)
        for (wx = [8.65, 25.95, 43.25, 60.55]) {
            translate([wx, 0, 22.0])
                rotate([90, 0, 0])
                    linear_extrude(height=rt_w + 2.0, center=true)
                        cr_rrect_2d(14.5, 7.2, 1.2);
        }
        // Open recessed front cab vestibule side doorway (X = +105.5)
        for (sy = [-1, 1]) {
            translate([105.5, sy * (rt_w/2 - 1.0), rt_z_bot + 7.5])
                cube([9.2, 3.6, 15.5], center=true);
        }
    }
}

module cr_era3_rotem_lower_rear_silver() {
    difference() {
        union() {
            mirror([1, 0, 0])
                translate([0, 0, rt_z_bot])
                    linear_extrude(height=rt_z_band0 - rt_z_bot)
                        cr_half_plan_2d(rt_half_l, rt_w, 1.2);
            // 2.5mm drop-belly stainless skirt (rear half X = -61.5..0)
            mirror([1, 0, 0])
                hull() {
                    translate([0, -rt_w/2, rt_z_belly]) cube([61.5, rt_w, 0.6]);
                    translate([0, -rt_w/2, rt_z_bot])   cube([64.5, rt_w, 0.8]);
                }
            translate([-rt_half_l + rt_wall + 0.5, -(rt_w/2 - rt_wall - 0.3), rt_z_band0 - 0.1])
                cube([rt_half_l - rt_wall - 0.8, rt_w - 2*rt_wall - 0.6, cr_lip_h + 0.1]);
        }
        mirror([1, 0, 0])
            translate([-0.5, 0, rt_z_belly - 0.5])
                linear_extrude(height=(rt_z_band0 - rt_z_belly) + cr_lip_h + 1.5)
                    cr_half_plan_2d(rt_half_l - rt_wall - 1.4, rt_w - 2*rt_wall - 2.0, 0.8);
        cr_bulkhead_keys_male(rt_w, rt_z_bot, rt_z_band0, cr_tol_snap);
        for (wx = [-8.65, -25.95, -43.25, -60.55]) {
            translate([wx, 0, 22.0])
                rotate([90, 0, 0])
                    linear_extrude(height=rt_w + 2.0, center=true)
                        cr_rrect_2d(14.5, 7.2, 1.2);
        }
        for (sy = [-1, 1]) {
            translate([-105.5, sy * (rt_w/2 - 1.0), rt_z_bot + 5.5])
                cube([9.2, 3.6, 11.5], center=true);
        }
    }
}

// --- 2C. Rotem Purple Mid-Band (Steps UP +1.8mm at cab vestibule & wraps straight across silver CTC-5 cab face!) ---
module cr_era3_rotem_band_front_purple() {
    difference() {
        union() {
            // Main bi-level center purple band (X = 0..+70, Z = 27.4..36.2)
            translate([0, -rt_w/2, rt_z_band0])
                cube([rt_step_x + 0.4, rt_w, rt_z_band1 - rt_z_band0]);
            // Front cab vestibule STEPPED-UP purple band (X = +70..+120, Z = 29.2..37.7 — wraps across CTC-5 front!)
            translate([rt_step_x, -rt_w/2, rt_z_band0 + 1.8])
                cube([rt_half_l - rt_step_x, rt_w, 8.5]);
            translate([rt_step_x - 0.6, -rt_w/2, rt_z_band0])
                cube([1.8, rt_w, 8.5 + 1.8]);
            translate([0.2, -(rt_w/2 - rt_wall - 0.3), rt_z_band1 - 0.1])
                cube([rt_step_x - 0.8, rt_w - 2*rt_wall - 0.6, cr_lip_h + 0.1]);
            cr_bulkhead_keys_male(rt_w, rt_z_band0, rt_z_band1, 0);
        }
        translate([-0.5, -(rt_w/2 - rt_wall - 0.8), rt_z_band0 - 0.5])
            cube([rt_half_l - rt_wall - 1.2, rt_w - 2*rt_wall - 1.6, 13.5]);
        translate([-0.5, -(rt_w/2 - rt_wall), rt_z_band0 - 0.2])
            cube([rt_step_x + 0.2, rt_w - 2*rt_wall, cr_lip_h + 0.4]);
        // 2 large square mezzanine windows in the front cab purple band (X = +79, +92)
        for (mx = [79.0, 92.0]) {
            translate([mx, 0, 33.4])
                rotate([90, 0, 0])
                    linear_extrude(height=rt_w + 2.0, center=true)
                        cr_rrect_2d(9.2, 6.2, 0.9);
        }
        // Open front cab vestibule doorway slot
        for (sy = [-1, 1]) {
            translate([105.5, sy * (rt_w/2 - 1.0), 33.6])
                cube([9.2, 3.6, 10.5], center=true);
        }
        // Lower portion of 3 rounded CTC-5 front cab windows (left, right, center door!)
        for (sy = [-1, 1]) {
            translate([rt_half_l, sy * 11.4, 37.8])
                rotate([0, 90, 0])
                    linear_extrude(height=4.5, center=true)
                        cr_rrect_2d(7.6, 6.8, 1.0);
        }
        translate([rt_half_l, 0, 37.8])
            rotate([0, 90, 0])
                linear_extrude(height=4.5, center=true)
                    cr_rrect_2d(7.6, 6.2, 0.9);
    }
}

module cr_era3_rotem_band_rear_purple() {
    difference() {
        union() {
            mirror([1, 0, 0])
                translate([0, 0, rt_z_band0])
                    linear_extrude(height=rt_z_band1 - rt_z_band0)
                        cr_half_plan_2d(rt_half_l, rt_w, 1.2);
            translate([-rt_half_l + rt_wall + 0.5, -(rt_w/2 - rt_wall - 0.3), rt_z_band1 - 0.1])
                cube([rt_half_l - rt_wall - 0.8, rt_w - 2*rt_wall - 0.6, cr_lip_h + 0.1]);
        }
        mirror([1, 0, 0])
            translate([-0.5, 0, rt_z_band0 - 0.5])
                linear_extrude(height=(rt_z_band1 - rt_z_band0) + cr_lip_h + 1.5)
                    cr_half_plan_2d(rt_half_l - rt_wall - 1.4, rt_w - 2*rt_wall - 2.0, 0.8);
        translate([-rt_half_l + rt_wall, -(rt_w/2 - rt_wall), rt_z_band0 - 0.2])
            cube([rt_half_l - rt_wall + 0.5, rt_w - 2*rt_wall, cr_lip_h + 0.4]);
        cr_bulkhead_keys_male(rt_w, rt_z_band0, rt_z_band1, cr_tol_snap);
        for (mx = [-79.0, -92.0]) {
            translate([mx, 0, 31.8])
                rotate([90, 0, 0])
                    linear_extrude(height=rt_w + 2.0, center=true)
                        cr_rrect_2d(9.2, 6.2, 0.9);
        }
    }
}

// --- 2D. Rotem Smooth Stainless Upper Deck, Curved Roof Shoulders (R~4.5mm), Mezzanine Slit & Bright Silver CTC-5 Cab Face! ---
module cr_era3_rotem_upper_front_silver() {
    difference() {
        union() {
            // Main bi-level upper stainless window wall (X = 0..+70, Z = 36.2..45.4)
            translate([0, -rt_w/2, rt_z_band1])
                cube([rt_step_x + 0.2, rt_w, rt_z_eave0 - rt_z_band1]);
            // BRIGHT BRUSHED-STAINLESS CTC-5 CAB FRONT UPPER WALL (X = +70..+120, Z = 37.7..47.6!)
            // Covers ALL of the cab front below the 6.5mm dark arched roof brow!
            translate([rt_step_x, -rt_w/2, rt_z_band0 + 1.8 + 8.5])
                cube([rt_half_l - rt_step_x, rt_w, 47.6 - (rt_z_band0 + 1.8 + 8.5)]);
            // SMOOTH CURVED UPPER ROOF SHOULDERS (R~4.5mm soft arc hull instead of sharp 45-deg bevel!)
            // Runs X = 0..+107, leaving neat recess at X = +107..+120 ONLY for the top 6.5mm dark brow cap!
            hull() {
                translate([0, -rt_w/2,          rt_z_eave0 - 0.1]) cube([107.0, rt_w, 0.5]);
                translate([0, -(rt_w - 1.8)/2,  rt_z_eave0 + 2.2]) cube([107.0, rt_w - 1.8, 0.5]);
                translate([0, -(rt_w - 5.2)/2,  rt_z_eave0 + 4.4]) cube([107.0, rt_w - 5.2, 0.5]);
                translate([0, -(rt_w - 10.6)/2, rt_z_eave0 + 6.4]) cube([107.0, rt_w - 10.6, 0.5]);
                translate([0, -(rt_w - 19.0)/2, rt_z_roof - 0.6])  cube([107.0, rt_w - 19.0, 0.6]);
            }
            // Fine longitudinal center-roof stainless fluting ribs behind smooth silver HVAC shroud!
            for (ry = [-10.5 : 1.75 : 10.5]) {
                rz = rt_z_roof - 0.65 - (ry * ry) / 42.0;
                translate([0.1, ry - 0.24, rz]) cube([82.0, 0.48, 0.45]);
            }
            // Smooth brushed-silver end HVAC roof shroud ahead of fluting (X = 82..107)
            hull() {
                translate([82.0, -11.0, 50.6]) cube([25.0, 22.0, 1.4]);
                translate([83.0, -7.6,  rt_z_roof - 0.4]) cube([23.0, 15.2, 0.6]);
            }
            // Bright silver raised window frames around the 3 CTC-5 cab front windows!
            for (sy = [-1, 1]) {
                translate([rt_half_l + 0.15, sy * 11.4, 37.8])
                    rotate([0, 90, 0])
                        linear_extrude(height=0.65, center=true)
                            difference() {
                                cr_rrect_2d(8.6, 7.8, 1.2);
                                cr_rrect_2d(7.4, 6.6, 0.9);
                            }
            }
            translate([rt_half_l + 0.15, 0, 37.8])
                rotate([0, 90, 0])
                    linear_extrude(height=0.65, center=true)
                        difference() {
                            cr_rrect_2d(8.6, 7.2, 1.1);
                            cr_rrect_2d(7.4, 6.0, 0.8);
                        }
            cr_bulkhead_keys_male(rt_w, rt_z_band1 + 1.0, rt_z_eave0 - 0.8, 0);
        }
        // Hollow interior stops cleanly at Z=44.6 below curved roof -> solid gleaming roof & 0 supports!
        translate([-0.5, -(rt_w/2 - rt_wall - 0.8), rt_z_band1 - 0.5])
            cube([rt_half_l - rt_wall - 1.2, rt_w - 2*rt_wall - 1.6, (rt_z_eave0 - rt_z_band1) - 0.2]);
        translate([-0.5, -(rt_w/2 - rt_wall), rt_z_band1 - 0.2])
            cube([rt_step_x + 0.2, rt_w - 2*rt_wall, cr_lip_h + 0.4]);
        // 4 WIDER, TALLER ROUNDED-CORNER UPPER-DECK WINDOWS (8/deck: 14.5 x 7.2 mm, R=1.2, 2.8mm pillars!)
        for (wx = [8.65, 25.95, 43.25, 60.55]) {
            translate([wx, 0, 41.0])
                rotate([90, 0, 0])
                    linear_extrude(height=rt_w + 2.0, center=true)
                        cr_rrect_2d(14.5, 7.2, 1.2);
        }
        // SIGNATURE SLIM HORIZONTAL UPPER MEZZANINE SLIT WINDOW (7.8 x 2.3 mm) right above the 2 mezzanine windows!
        translate([85.5, 0, 41.8])
            rotate([90, 0, 0])
                linear_extrude(height=rt_w + 2.0, center=true)
                    cr_rrect_2d(7.8, 2.3, 0.7);
        // 3 ROUNDED CTC-5 FRONT CAB WINDOW CUTOUTS (6.8x7.6mm left/right, 6.2x7.6mm center!)
        for (sy = [-1, 1]) {
            translate([rt_half_l, sy * 11.4, 37.8])
                rotate([0, 90, 0])
                    linear_extrude(height=4.5, center=true)
                        cr_rrect_2d(7.6, 6.8, 1.0);
        }
        translate([rt_half_l, 0, 37.8])
            rotate([0, 90, 0])
                linear_extrude(height=4.5, center=true)
                    cr_rrect_2d(7.6, 6.2, 0.9);
        // Upper cab side doorway cutout
        for (sy = [-1, 1]) {
            translate([105.5, sy * (rt_w/2 - 1.0), 40.5])
                cube([9.2, 3.6, 5.2], center=true);
        }
    }
}

module cr_era3_rotem_upper_rear_silver() {
    difference() {
        union() {
            mirror([1, 0, 0])
                translate([0, 0, rt_z_band1])
                    linear_extrude(height=rt_z_eave0 - rt_z_band1)
                        cr_half_plan_2d(rt_half_l, rt_w, 1.2);
            // Smooth curved R~4.5mm upper roof shoulders matching front half!
            hull() {
                mirror([1, 0, 0]) translate([0, 0, rt_z_eave0 - 0.1]) linear_extrude(height=0.5) cr_half_plan_2d(rt_half_l, rt_w, 1.2);
                mirror([1, 0, 0]) translate([0, 0, rt_z_eave0 + 2.2]) linear_extrude(height=0.5) cr_half_plan_2d(rt_half_l - 0.4, rt_w - 1.8, 1.2);
                mirror([1, 0, 0]) translate([0, 0, rt_z_eave0 + 4.4]) linear_extrude(height=0.5) cr_half_plan_2d(rt_half_l - 0.8, rt_w - 5.2, 1.1);
                mirror([1, 0, 0]) translate([0, 0, rt_z_eave0 + 6.4]) linear_extrude(height=0.5) cr_half_plan_2d(rt_half_l - 1.4, rt_w - 10.6, 1.1);
                mirror([1, 0, 0]) translate([0, 0, rt_z_roof - 0.6])  linear_extrude(height=0.6) cr_half_plan_2d(rt_half_l - 2.2, rt_w - 19.0, 1.0);
            }
            for (ry = [-10.5 : 1.75 : 10.5]) {
                rz = rt_z_roof - 0.65 - (ry * ry) / 42.0;
                translate([-82.0, ry - 0.24, rz]) cube([82.0, 0.48, 0.45]);
            }
        }
        mirror([1, 0, 0])
            translate([-0.5, 0, rt_z_band1 - 0.5])
                linear_extrude(height=(rt_z_eave0 - rt_z_band1) - 0.2)
                    cr_half_plan_2d(rt_half_l - rt_wall - 1.4, rt_w - 2*rt_wall - 2.2, 0.8);
        translate([-rt_half_l + rt_wall, -(rt_w/2 - rt_wall), rt_z_band1 - 0.2])
            cube([rt_half_l - rt_wall + 0.5, rt_w - 2*rt_wall, cr_lip_h + 0.4]);
        cr_bulkhead_keys_male(rt_w, rt_z_band1 + 1.0, rt_z_eave0 - 0.8, cr_tol_snap);
        for (wx = [-8.65, -25.95, -43.25, -60.55]) {
            translate([wx, 0, 41.0])
                rotate([90, 0, 0])
                    linear_extrude(height=rt_w + 2.0, center=true)
                        cr_rrect_2d(14.5, 7.2, 1.2);
        }
    }
}

// --- 2E. Rotem Arched Dark Roof Brow Cap (ONLY Top 6.5mm!) + Central Black Rubber Diaphragm Boot + Horn (Black PLA) ---
module cr_era3_rotem_cab_brow_black_assembled() {
    // 1. ARCHED DARK-CHARCOAL UPPER ROOF BROW CAP (ONLY top 6.5mm: Z = 47.6..54.1, X = +106.5..+119.5!)
    hull() {
        translate([106.5, -(rt_w - 3.6)/2,  47.6]) cube([12.8, rt_w - 3.6, 0.8]);
        translate([106.5, -(rt_w - 9.0)/2,  50.8]) cube([12.2, rt_w - 9.0, 0.8]);
        translate([106.5, -(rt_w - 18.6)/2, rt_z_roof - 0.5]) cube([11.2, rt_w - 18.6, 0.5]);
    }
    // Rooftop 3-chime horn mounted on cab brow edge
    translate([115.2, 5.5, 48.6])
        cr_air_horn(chimes=3);
    // 2. CENTRAL BLACK RUBBER DIAPHRAGM BOOT FRAME (12.6 x 24.4 mm, Z = 18.2..42.6) on bright silver cab face!
    translate([rt_half_l + 1.0, 0, 30.4])
        difference() {
            cube([2.4, 12.6, 24.4], center=true);
            translate([0.55, 0, -0.4]) cube([2.4, 9.0, 21.0], center=true);
        }
    // Rear end diaphragm
    translate([-rt_half_l - 0.8, 0, 30.4])
        difference() {
            cube([2.2, 12.6, 24.4], center=true);
            translate([-0.5, 0, -0.4]) cube([2.2, 9.0, 21.0], center=true);
        }
}

module print_cr_era3_rotem_cab_brow_black() {
    translate([-22.0, 0, -47.6]) {
        hull() {
            translate([0, -(rt_w - 3.6)/2,  47.6]) cube([12.8, rt_w - 3.6, 0.8]);
            translate([0, -(rt_w - 9.0)/2,  50.8]) cube([12.2, rt_w - 9.0, 0.8]);
            translate([0, -(rt_w - 18.6)/2, rt_z_roof - 0.5]) cube([11.2, rt_w - 18.6, 0.5]);
        }
    }
    translate([8.0, 0, 1.2])
        difference() {
            cube([24.4, 12.6, 2.4], center=true);
            translate([-0.4, 0, 0.55]) cube([21.0, 9.0, 2.4], center=true);
        }
    translate([8.0, 18.0, 1.1])
        difference() {
            cube([24.4, 12.6, 2.2], center=true);
            translate([-0.4, 0, 0.5]) cube([21.0, 9.0, 2.2], center=true);
        }
    translate([-15.0, 22.0, 0.7]) cr_air_horn(chimes=3);
}

// --- 2F. Rotem Stepped Yellow Pinstripes, White Roundels & Black 1803 Numbers ---
module cr_era3_rotem_trim_yellow_assembled() {
    for (sy = [-1, 1]) {
        for (pz = [rt_z_band0, rt_z_band1]) {
            translate([-24.0, sy * (rt_w/2 + 0.22), pz])
                cube([188.0, 0.7, 1.0], center=true);
        }
        // Front cab vestibule STEPPED-UP yellow pinstripes (+1.8mm -> Z = 29.2 & 37.7!)
        for (pz = [rt_z_band0 + 1.8, rt_z_band0 + 1.8 + 8.5]) {
            translate([95.0, sy * (rt_w/2 + 0.22), pz])
                cube([50.0, 0.7, 1.0], center=true);
        }
        for (pz = [rt_z_band0 + 0.9, rt_z_band1 + 0.9]) {
            translate([rt_step_x, sy * (rt_w/2 + 0.22), pz])
                cube([1.1, 0.7, 2.8], center=true);
        }
    }
    // Straight horizontal yellow pinstripes wrapping across BRIGHT SILVER CTC-5 cab face!
    for (sy = [-1, 1], pz = [rt_z_band0 + 1.8, rt_z_band0 + 1.8 + 8.5]) {
        translate([rt_half_l + 0.2, sy * 11.8, pz])
            cube([0.7, 11.2, 1.0], center=true);
    }
}

module print_cr_era3_rotem_trim_yellow() {
    for (i = [0:3]) translate([0, i * 4.2, 0.45]) cube([118.0, 1.1, 0.9], center=true);
}

module cr_era3_rotem_accents_white_assembled() {
    for (sy = [-1, 1]) {
        translate([0, sy * (rt_w/2 + 0.18), 31.8])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_white(d=7.0, h=0.45);
        translate([113.5, sy * (rt_w/2 + 0.55), 43.4])
            rotate([90, 0, sy > 0 ? 180 : 0])
                linear_extrude(height=0.45)
                    text("1803", size=2.4, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
}

module cr_era3_rotem_numbers_black_assembled() {
    for (sy = [-1, 1]) {
        translate([113.5, sy * (rt_w/2 + 0.25), 43.4])
            cube([8.4, 0.7, 3.6], center=true);
        translate([86.0, sy * (rt_w/2 + 0.22), 24.2])
            rotate([90, 0, sy > 0 ? 180 : 0])
                linear_extrude(height=0.5)
                    text("1803", size=3.6, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
    // Crisp small black "1803" on lower-left bright brushed-silver CTC-5 cab front!
    translate([rt_half_l + 0.25, -12.0, 17.5])
        rotate([90, 0, 90])
            linear_extrude(height=0.5)
                text("1803", size=2.8, font="DejaVu Sans:style=Bold", halign="center", valign="center");
}

module print_cr_era3_rotem_accents_white() {
    for (i = [0:1]) translate([-8.0 + i * 11.0, 0, 0]) cr_mbta_roundel_white(d=7.0, h=0.85);
    for (i = [0:1]) {
        translate([16.0 + i * 13.0, 0, 0]) {
            cube([10.5, 4.4, 0.6], center=true);
            translate([0, 0, 0.3])
                linear_extrude(height=0.5)
                    text("1803", size=3.2, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
    }
}

// =============================================================================
// PART C: ERA 3 MUSEUM DISPLAY PLAQUE
// =============================================================================
module cr_era3_plaque(mode="combined") {
    cr_museum_plaque(
        "COMMUTER RAIL - ERA 3",
        "HSP46 #2034 + ROTEM CAB",
        "2014-PRESENT",
        mode=mode, pw=112.0
    );
}

// =============================================================================
// PRINTABLE PRE-ORIENTED WRAPPERS (Flat on Z = 0, Zero Supports, <= 134 mm!)
// =============================================================================
module print_cr_era3_hsp46_chassis_front_black() { translate([0, 0, hsp_z_pilot1]) rotate([180, 0, 0]) cr_era3_hsp46_chassis_front_black(); }
module print_cr_era3_hsp46_chassis_rear_black()  { translate([0, 0, 16.2])         rotate([180, 0, 0]) cr_era3_hsp46_chassis_rear_black(); }
module print_cr_era3_hsp46_nose_front_purple()   { translate([0, 0, -15.8])        cr_era3_hsp46_nose_front_purple(); }
module print_cr_era3_hsp46_band_rear_purple()    { translate([0, 0, -15.8])        cr_era3_hsp46_band_rear_purple(); }
module print_cr_era3_hsp46_body_front_silver()   { translate([0, 0, -21.0])        cr_era3_hsp46_body_front_silver(); }
module print_cr_era3_hsp46_body_rear_silver()    { translate([0, 0, -hsp_z_band1]) cr_era3_hsp46_body_rear_silver(); }

module print_cr_era3_rotem_chassis_front_black() { translate([0, 0, 13.2]) rotate([180, 0, 0]) cr_era3_rotem_chassis_front_black(); }
module print_cr_era3_rotem_chassis_rear_black()  { translate([0, 0, 13.2]) rotate([180, 0, 0]) cr_era3_rotem_chassis_rear_black(); }
module print_cr_era3_rotem_lower_front_silver()  { translate([0, 0, -7.0])        cr_era3_rotem_lower_front_silver(); }
module print_cr_era3_rotem_lower_rear_silver()   { translate([0, 0, -rt_z_belly]) cr_era3_rotem_lower_rear_silver(); }
module print_cr_era3_rotem_band_front_purple()   { translate([0, 0, -rt_z_band0]) cr_era3_rotem_band_front_purple(); }
module print_cr_era3_rotem_band_rear_purple()    { translate([0, 0, -rt_z_band0]) cr_era3_rotem_band_rear_purple(); }
module print_cr_era3_rotem_upper_front_silver()  { translate([0, 0, -rt_z_band1]) cr_era3_rotem_upper_front_silver(); }
module print_cr_era3_rotem_upper_rear_silver()   { translate([0, 0, -rt_z_band1]) cr_era3_rotem_upper_rear_silver(); }
module print_cr_era3_plaque_purple()             { cr_era3_plaque("combined"); }

// =============================================================================
// CLI EXPORT SELECTOR
// =============================================================================
part = "none";

if (part == "cr_era3_hsp46_chassis_front_black") print_cr_era3_hsp46_chassis_front_black();
if (part == "cr_era3_hsp46_chassis_rear_black")  print_cr_era3_hsp46_chassis_rear_black();
if (part == "cr_era3_hsp46_nose_front_purple")   print_cr_era3_hsp46_nose_front_purple();
if (part == "cr_era3_hsp46_band_rear_purple")    print_cr_era3_hsp46_band_rear_purple();
if (part == "cr_era3_hsp46_body_front_silver")   print_cr_era3_hsp46_body_front_silver();
if (part == "cr_era3_hsp46_body_rear_silver")    print_cr_era3_hsp46_body_rear_silver();
if (part == "cr_era3_hsp46_details_black")       print_cr_era3_hsp46_details_black();
if (part == "cr_era3_hsp46_trim_yellow")         print_cr_era3_hsp46_trim_yellow();
if (part == "cr_era3_hsp46_roundels_white")      print_cr_era3_hsp46_roundels_white();

if (part == "cr_era3_rotem_chassis_front_black") print_cr_era3_rotem_chassis_front_black();
if (part == "cr_era3_rotem_chassis_rear_black")  print_cr_era3_rotem_chassis_rear_black();
if (part == "cr_era3_rotem_lower_front_silver")  print_cr_era3_rotem_lower_front_silver();
if (part == "cr_era3_rotem_lower_rear_silver")   print_cr_era3_rotem_lower_rear_silver();
if (part == "cr_era3_rotem_band_front_purple")   print_cr_era3_rotem_band_front_purple();
if (part == "cr_era3_rotem_band_rear_purple")    print_cr_era3_rotem_band_rear_purple();
if (part == "cr_era3_rotem_upper_front_silver")  print_cr_era3_rotem_upper_front_silver();
if (part == "cr_era3_rotem_upper_rear_silver")   print_cr_era3_rotem_upper_rear_silver();
if (part == "cr_era3_rotem_cab_brow_black")      print_cr_era3_rotem_cab_brow_black();
if (part == "cr_era3_rotem_trim_yellow")         print_cr_era3_rotem_trim_yellow();
if (part == "cr_era3_rotem_accents_white")       print_cr_era3_rotem_accents_white();

if (part == "cr_era3_plaque_purple")             print_cr_era3_plaque_purple();
