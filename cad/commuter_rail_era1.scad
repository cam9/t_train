// =============================================================================
// MBTA Commuter Rail — ERA 1 (1978–1990s) in 1:87 HO Scale
//   1. EMD F40PH Locomotive (#1011): 196.8 x 37.1 x 54.8 mm (2 interlocking halves <= 105 mm)
//   2. Single-Level Fluted Coach (#354 BTC-1): 228.0 x 35.0 x 47.3 mm (2 symmetric halves = 114 mm)
//   3. Angled Trackside Museum Display Plaque (Ready for M600 white swap)
//
// Zero-support Prusa MINI+ printable (<= 180 mm per STL), 100% Watertight (WT? YES)
// =============================================================================

include <params.scad>;
include <commuter_rail_common.scad>;

$fn = 36;

// --- Era 1 F40PH (#1011) Master Dimensions ---
f40_l         = 196.8;
f40_half_l    = f40_l / 2;   // 98.4 mm
f40_w         = 37.1;        // True 1:87 HO wide cowl body
f40_nose_v    = 2.0;         // Classic subtle EMD F40PH center V-crease
f40_bogie_x   = 56.0;
f40_z_sill    = 13.4;        // Bottom of stainless lower cowl
f40_z_band0   = 20.5;        // Bottom of MBTA purple waist band
f40_z_band1   = 33.5;        // Top of MBTA purple waist band
f40_z_hood    = 39.2;        // Top of short nose hood shelf below windshields
f40_z_cant    = 47.2;        // Top of cab windshields / bottom of numberboard brow
f40_z_roof    = 52.8;        // Main cowl roof crown (horn & fans reach 54.8 mm!)
f40_wall      = 1.65;

// --- Era 1 Single-Level Fluted Coach (#354 BTC-1) Master Dimensions ---
sc_l          = 228.0;
sc_half_l     = sc_l / 2;    // 114.0 mm
sc_w          = 35.0;        // True 1:87 HO passenger coach width
sc_bogie_x    = 78.0;
sc_z_bot      = 12.6;
sc_z_band0    = 21.2;        // Bottom of purple window band (fluted silver skirt below)
sc_z_band1    = 36.2;        // Top of purple window band
sc_z_cant     = 40.4;        // Roof cantrail
sc_z_roof     = 47.3;        // Noticeably LOWER 47.3 mm roof vs 54.8 mm F40PH!
sc_wall       = 1.60;

// =============================================================================
// PART A: EMD F40PH LOCOMOTIVE (#1011)
// =============================================================================

// Helper: F40PH Front Half Cowl Profile (X = 0..+98.4, angled V-nose)
module f40_front_shell_solid(z0, z1, x_end=f40_half_l, w=f40_w, nose_v=f40_nose_v) {
    translate([0, 0, z0])
        linear_extrude(height=z1 - z0)
            cr_vnose_half_plan_2d(x_end, w, nose_v, 1.5);
}

// Helper: F40PH Rear Half Cowl Profile (X = -98.4..0, flat squared rear bulkhead)
module f40_rear_shell_solid(z0, z1, x_len=f40_half_l, w=f40_w) {
    mirror([1, 0, 0])
        translate([0, 0, z0])
            linear_extrude(height=z1 - z0)
                cr_half_plan_2d(x_len, w, 1.4);
}

// --- 1A. F40PH Front Chassis (Black PLA, X = 0..+98.4) ---
module cr_era1_f40ph_chassis_front_black() {
    difference() {
        union() {
            // Main rigid underframe deck (Z = 11.4..13.6)
            translate([0, 0, 11.4])
                linear_extrude(height=2.2)
                    cr_vnose_half_plan_2d(f40_half_l - 0.6, f40_w - 0.8, f40_nose_v, 1.4);
            // Side underframe sill beam & battery boxes
            for (sy = [-1, 1]) {
                translate([0.2, sy > 0 ? f40_w/2 - 2.6 : -f40_w/2 + 0.4, 10.0])
                    cube([f40_half_l - 4.0, 2.2, 3.6]);
            }
            // Front bogie pivot bolster at X = +56.0
            cr_bogie_bolster(f40_bogie_x);
            // Front half of heavy cylindrical black diesel fuel tank (X = 0.2..+30.0)
            cr_fuel_tank(0.2, 30.0, w=23.5, z_bot=3.4);
            // Heavy pilot beam & matte-black angled V-snowplow at nose!
            cr_snowplow(f40_half_l - 1.2, w=34.0, z_top=13.4, z_bot=2.6, rake=4.8);
            // Interlocking male joint tongue extending into rear chassis (-X)
            translate([-4.0, -7.5, 11.6]) cube([4.4, 15.0, 1.8]);
        }
        // Embossed underframe era mark (on bottom of front deck between tank & plow!)
        cr_underframe_stamp(76.0, 11.4, "ERA 1: F40PH", "MBTA #1011", depth=0.65);
        // Wheel flange relief pockets around front bogie
        translate([f40_bogie_x, 0, 11.2])
            cube([38.0, 24.0, 1.6], center=true);
    }
}

// --- 1B. F40PH Rear Chassis (Black PLA, X = -98.4..0) ---
module cr_era1_f40ph_chassis_rear_black() {
    difference() {
        union() {
            mirror([1, 0, 0])
                translate([0, 0, 11.4])
                    linear_extrude(height=2.2)
                        cr_half_plan_2d(f40_half_l - 0.6, f40_w - 0.8, 1.4);
            for (sy = [-1, 1]) {
                translate([-f40_half_l + 3.0, sy > 0 ? f40_w/2 - 2.6 : -f40_w/2 + 0.4, 10.0])
                    cube([f40_half_l - 3.2, 2.2, 3.6]);
            }
            cr_bogie_bolster(-f40_bogie_x);
            // Rear half of cylindrical diesel fuel tank (X = -30.0..-0.2)
            cr_fuel_tank(-30.0, -0.2, w=23.5, z_bot=3.4);
            // Rear pilot skirt & coupler pocket
            translate([-f40_half_l + 0.4, -16.5, 6.2]) cube([3.6, 33.0, 7.2]);
            cr_coach_coupler(-f40_half_l + 0.6, dir=-1, z_c=8.6);
        }
        // Embossed underframe era mark
        cr_underframe_stamp(-76.0, 11.4, "COMMUTER RAIL", "1978-1990s", depth=0.65);
        // Matching socket for front chassis tongue
        translate([-4.3, -7.8, 11.3]) cube([4.6, 15.6, 2.6]);
        // Wheel flange relief
        translate([-f40_bogie_x, 0, 11.2])
            cube([38.0, 24.0, 1.6], center=true);
    }
}

// --- 1C. F40PH Lower Stainless Cowl Skirt — Front & Rear (Silver PLA, Z = 13.4..20.5) ---
module cr_era1_f40ph_lower_front_silver() {
    difference() {
        union() {
            f40_front_shell_solid(f40_z_sill, f40_z_band0);
            // Top interlocking lip into purple waist band
            translate([0.2, 0, f40_z_band0 - 0.1])
                linear_extrude(height=cr_lip_h + 0.1)
                    cr_vnose_half_plan_2d(f40_half_l - f40_wall - 0.3, f40_w - 2*f40_wall - 0.5, f40_nose_v, 1.0);
            // Interlocking center bulkhead keys
            cr_bulkhead_keys_male(f40_w, f40_z_sill, f40_z_band0, 0);
        }
        // Hollow interior cavity
        translate([-0.5, 0, f40_z_sill - 0.5])
            linear_extrude(height=(f40_z_band0 - f40_z_sill) + cr_lip_h + 1.5)
                cr_vnose_half_plan_2d(f40_half_l - f40_wall - 1.4, f40_w - 2*f40_wall - 2.2, f40_nose_v, 0.8);
        // Recessed twin corner ditch-light pockets on lower silver pilot corners!
        for (sy = [-1, 1]) {
            translate([f40_half_l - 3.6, sy * 13.8 - 2.1, 15.2])
                cube([4.0, 4.2, 3.6]);
        }
        // Side boarding step notches near front cab door
        for (sy = [-1, 1]) {
            translate([46.0, sy > 0 ? f40_w/2 - 1.2 : -f40_w/2 - 0.4, f40_z_sill - 0.2])
                cube([7.5, 1.6, 5.0]);
        }
    }
}

module cr_era1_f40ph_lower_rear_silver() {
    difference() {
        union() {
            f40_rear_shell_solid(f40_z_sill, f40_z_band0);
            mirror([1, 0, 0])
                translate([0.2, 0, f40_z_band0 - 0.1])
                    linear_extrude(height=cr_lip_h + 0.1)
                        cr_half_plan_2d(f40_half_l - f40_wall - 0.3, f40_w - 2*f40_wall - 0.5, 1.0);
        }
        mirror([1, 0, 0])
            translate([-0.5, 0, f40_z_sill - 0.5])
                linear_extrude(height=(f40_z_band0 - f40_z_sill) + cr_lip_h + 1.5)
                    cr_half_plan_2d(f40_half_l - f40_wall - 1.4, f40_w - 2*f40_wall - 2.2, 0.8);
        // Matching center bulkhead key sockets
        cr_bulkhead_keys_male(f40_w, f40_z_sill, f40_z_band0, cr_tol_snap);
    }
}

// --- 1D. F40PH Iconic MBTA Purple Waist Band — Front & Rear (Purple PLA, Z = 20.5..33.5) ---
module cr_era1_f40ph_band_front_purple() {
    difference() {
        union() {
            f40_front_shell_solid(f40_z_band0, f40_z_band1);
            // Upper interlocking lip into silver upper cowl
            translate([0.2, 0, f40_z_band1 - 0.1])
                linear_extrude(height=cr_lip_h + 0.1)
                    cr_vnose_half_plan_2d(f40_half_l - f40_wall - 0.3, f40_w - 2*f40_wall - 0.5, f40_nose_v, 1.0);
            cr_bulkhead_keys_male(f40_w, f40_z_band0, f40_z_band1, 0);
        }
        // Hollow interior
        translate([-0.5, 0, f40_z_band0 - 0.5])
            linear_extrude(height=(f40_z_band1 - f40_z_band0) + cr_lip_h + 1.5)
                cr_vnose_half_plan_2d(f40_half_l - f40_wall - 1.4, f40_w - 2*f40_wall - 2.2, f40_nose_v, 0.8);
        // Bottom lip socket
        translate([-0.5, 0, f40_z_band0 - 0.2])
            linear_extrude(height=cr_lip_h + 0.4)
                cr_vnose_half_plan_2d(f40_half_l - f40_wall + 0.1, f40_w - 2*f40_wall + 0.2, f40_nose_v, 1.1);
        // Vertical engine-room door seam grooves along cowl sides
        for (sy = [-1, 1], gx = [10, 24, 38, 52, 66]) {
            translate([gx, sy > 0 ? f40_w/2 - 0.35 : -f40_w/2 - 0.35, f40_z_band0 + 1.2])
                cube([0.55, 0.7, 10.6]);
        }
        // Recessed vertical pocket for dual stacked center headlights on nose!
        translate([f40_half_l - 2.2, -2.6, 25.0])
            cube([3.2, 5.2, 7.6]);
    }
}

module cr_era1_f40ph_band_rear_purple() {
    difference() {
        union() {
            f40_rear_shell_solid(f40_z_band0, f40_z_band1);
            mirror([1, 0, 0])
                translate([0.2, 0, f40_z_band1 - 0.1])
                    linear_extrude(height=cr_lip_h + 0.1)
                        cr_half_plan_2d(f40_half_l - f40_wall - 0.3, f40_w - 2*f40_wall - 0.5, 1.0);
        }
        mirror([1, 0, 0])
            translate([-0.5, 0, f40_z_band0 - 0.5])
                linear_extrude(height=(f40_z_band1 - f40_z_band0) + cr_lip_h + 1.5)
                    cr_half_plan_2d(f40_half_l - f40_wall - 1.4, f40_w - 2*f40_wall - 2.2, 0.8);
        mirror([1, 0, 0])
            translate([-0.5, 0, f40_z_band0 - 0.2])
                linear_extrude(height=cr_lip_h + 0.4)
                    cr_half_plan_2d(f40_half_l - f40_wall + 0.1, f40_w - 2*f40_wall + 0.2, 1.1);
        for (sy = [-1, 1], gx = [-12, -26, -40, -54, -68, -82]) {
            translate([gx, sy > 0 ? f40_w/2 - 0.35 : -f40_w/2 - 0.35, f40_z_band0 + 1.2])
                cube([0.55, 0.7, 10.6]);
        }
        cr_bulkhead_keys_male(f40_w, f40_z_band0, f40_z_band1, cr_tol_snap);
    }
}

// --- 1E. F40PH Upper Stainless Cowl, Short Nose Hood, Angled Cab & Roof — Front & Rear (Silver PLA) ---
module cr_era1_f40ph_upper_front_silver() {
    difference() {
        union() {
            // Short nose hood deck (Z = 33.5..39.2, gently slopes upward from nose X=98.4 to cab X=88.5!)
            hull() {
                f40_front_shell_solid(f40_z_band1, f40_z_band1 + 3.2, f40_half_l, f40_w, f40_nose_v);
                f40_front_shell_solid(f40_z_hood - 0.6, f40_z_hood, f40_half_l - 8.2, f40_w - 0.4, f40_nose_v * 0.75);
            }
            // Main cab & upper cowl body from X = 0 to cab windshield face (rakes back X=89.6 -> 86.8!)
            hull() {
                f40_front_shell_solid(f40_z_hood - 1.0, f40_z_hood + 0.4, f40_half_l - 8.4, f40_w - 0.4, f40_nose_v * 0.75);
                f40_front_shell_solid(f40_z_cant - 0.4, f40_z_cant + 0.4, f40_half_l - 10.6, f40_w - 0.8, f40_nose_v * 0.65);
            }
            // Upper cab brow & gently arched stainless cowl roof (Z = 47.2..52.8, chamfered roof shoulders!)
            hull() {
                f40_front_shell_solid(f40_z_cant, f40_z_cant + 1.2, f40_half_l - 10.6, f40_w - 0.8, f40_nose_v * 0.65);
                f40_front_shell_solid(f40_z_roof - 1.8, f40_z_roof - 1.0, f40_half_l - 12.2, f40_w - 5.2, f40_nose_v * 0.4);
                f40_front_shell_solid(f40_z_roof - 0.6, f40_z_roof, f40_half_l - 13.5, f40_w - 13.0, 0.8);
            }
            // Rooftop exhaust stack housing (X = +16) & forward dynamic-brake fan shroud (X = +36)
            translate([16.0, 0, f40_z_roof - 0.4])
                cylinder(d=11.0, h=1.8, $fn=28);
            translate([40.0, 0, f40_z_roof - 0.4])
                cube([14.0, 12.0, 1.5], center=true);
            // Center brass/silver bell dome boss right between the 1011 numberboards!
            translate([f40_half_l - 10.6, 0, 49.4])
                rotate([0, 90, 0]) cylinder(d1=3.8, d2=2.2, h=3.0, $fn=20);
            // Interlocking center keys
            cr_bulkhead_keys_male(f40_w - 1.2, f40_z_band1 + 1.0, f40_z_cant - 1.0, 0);
        }
        // Hollow interior cavity (stops 3.2 mm below roof crown so zero supports!)
        translate([-0.5, 0, f40_z_band1 - 0.5])
            linear_extrude(height=(f40_z_roof - f40_z_band1) - 3.2)
                cr_vnose_half_plan_2d(f40_half_l - 14.5, f40_w - 2*f40_wall - 1.4, 1.0, 0.8);
        // Bottom interlocking lip socket
        translate([-0.5, 0, f40_z_band1 - 0.2])
            linear_extrude(height=cr_lip_h + 0.4)
                cr_vnose_half_plan_2d(f40_half_l - f40_wall + 0.1, f40_w - 2*f40_wall + 0.2, f40_nose_v, 1.1);
        // Twin angled front cab windshield cutouts (recessed cleanly through cab face!)
        for (sy = [-1, 1]) {
            translate([f40_half_l - 12.5, sy * 7.6, 43.2])
                rotate([0, -14, sy * -6])
                    cube([8.0, 11.4, 6.2], center=true);
        }
        // Cab side windows (left & right, X = +62..+79)
        for (sy = [-1, 1]) {
            translate([70.5, sy * (f40_w/2 - 0.5), 43.2])
                rotate([90, 0, 0])
                    linear_extrude(height=5.0, center=true)
                        cr_rrect_2d(15.2, 6.4, 1.0);
        }
        // Recessed pockets for twin 1011 numberboards flanking center bell
        for (sy = [-1, 1]) {
            translate([f40_half_l - 11.4, sy * 7.8, 49.4])
                cube([3.2, 8.8, 3.2], center=true);
        }
        // Side radiator grille channel recesses on upper rear-of-cab cowl (X = 0..+48)
        for (sy = [-1, 1]) {
            translate([24.0, sy * (f40_w/2 - 0.6), 47.4])
                cube([48.5, 1.8, 4.4], center=true);
        }
    }
}

module cr_era1_f40ph_upper_rear_silver() {
    difference() {
        union() {
            // Rear upper cowl body (X = -98.4..0)
            f40_rear_shell_solid(f40_z_band1, f40_z_cant + 0.4, f40_half_l, f40_w - 0.4);
            // Gently arched & chamfered rear cowl roof (matches front half profile seamlessly!)
            hull() {
                f40_rear_shell_solid(f40_z_cant, f40_z_cant + 1.2, f40_half_l, f40_w - 0.8);
                f40_rear_shell_solid(f40_z_roof - 1.8, f40_z_roof - 1.0, f40_half_l - 1.2, f40_w - 5.2);
                f40_rear_shell_solid(f40_z_roof - 0.6, f40_z_roof, f40_half_l - 2.0, f40_w - 13.0);
            }
            // 3 signature circular rooftop radiator cooling fan housings!
            for (fx = [-16.0, -45.0, -74.0]) {
                translate([fx, 0, f40_z_roof - 0.4])
                    difference() {
                        cylinder(d=16.5, h=1.8, $fn=32);
                        translate([0, 0, 0.9]) cylinder(d=13.6, h=1.2, $fn=32);
                    }
                translate([fx, 0, f40_z_roof + 0.2])
                    cylinder(d=4.4, h=0.9, $fn=20);
            }
            // Rear vertical service door frame
            translate([-f40_half_l - 0.3, -4.5, f40_z_band1 + 1.0])
                cube([1.0, 9.0, 14.0]);
        }
        // Hollow interior cavity
        mirror([1, 0, 0])
            translate([-0.5, 0, f40_z_band1 - 0.5])
                linear_extrude(height=(f40_z_roof - f40_z_band1) - 3.2)
                    cr_half_plan_2d(f40_half_l - f40_wall - 1.4, f40_w - 2*f40_wall - 1.8, 0.8);
        // Bottom lip socket
        mirror([1, 0, 0])
            translate([-0.5, 0, f40_z_band1 - 0.2])
                linear_extrude(height=cr_lip_h + 0.4)
                    cr_half_plan_2d(f40_half_l - f40_wall + 0.1, f40_w - 2*f40_wall + 0.2, 1.1);
        // Upper radiator grille recesses along both sides (X = -94..0)
        for (sy = [-1, 1]) {
            translate([-47.0, sy * (f40_w/2 - 0.6), 47.4])
                cube([94.5, 1.8, 4.4], center=true);
        }
        // Matching center keys socket
        cr_bulkhead_keys_male(f40_w - 1.2, f40_z_band1 + 1.0, f40_z_cant - 1.0, cr_tol_snap);
    }
}

// --- 1F. F40PH Yellow Trim Kit (Yellow PLA: Pinstripes + Vertical Grab Irons + Side 1011) ---
// Assembled-position module (for preview) AND flat-packed printable plate (for STL)!
module cr_era1_f40ph_trim_yellow_assembled() {
    // Crisp yellow top & bottom pinstripes along both cowl sides (Z = 20.5 & 33.5)
    for (sy = [-1, 1], pz = [f40_z_band0, f40_z_band1]) {
        translate([0, sy * (f40_w/2 + 0.25), pz])
            cube([f40_l - 3.6, 0.75, 1.15], center=true);
    }
    // Wrap-around V-nose yellow pinstripes across front V-face!
    for (pz = [f40_z_band0, f40_z_band1]) {
        hull() {
            translate([f40_half_l - f40_nose_v + 0.1,  f40_w/2 - 0.6, pz]) cube([0.8, 0.8, 1.15], center=true);
            translate([f40_half_l + 0.2,               0,             pz]) cube([0.9, 1.2, 1.15], center=true);
        }
        hull() {
            translate([f40_half_l - f40_nose_v + 0.1, -f40_w/2 + 0.6, pz]) cube([0.8, 0.8, 1.15], center=true);
            translate([f40_half_l + 0.2,               0,             pz]) cube([0.9, 1.2, 1.15], center=true);
        }
    }
    // Iconic vertical yellow cab-door & side-ladder grab irons!
    for (sy = [-1, 1], gx = [54.5, 45.5, 22.0, 15.0]) {
        translate([gx, sy * (f40_w/2 + 0.45), 29.0])
            cube([0.85, 0.9, 26.5], center=true);
    }
    // Side yellow "1011" road number on purple waist band (right behind white (T) roundel!)
    for (sy = [-1, 1]) {
        translate([-30.0, sy * (f40_w/2 + 0.22), 27.0])
            rotate([90, 0, sy > 0 ? 180 : 0])
                linear_extrude(height=0.55)
                    text("1011", size=5.2, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
}

module print_cr_era1_f40ph_trim_yellow() {
    // 4x side pinstripe halves (96 x 1.2 x 0.9 mm) + 2x V-nose pinstripes + 8x grab irons flat on Z=0!
    for (i = [0:3])
        translate([0, i * 4.5, 0.45]) cube([96.0, 1.2, 0.9], center=true);
    for (i = [0:1]) {
        translate([-25.0 + i * 50.0, 24.0, 0.55]) {
            hull() {
                translate([-18.0, 0, 0]) cube([1.2, 1.2, 1.1], center=true);
                translate([0, 2.2, 0])   cube([1.4, 1.2, 1.1], center=true);
            }
            hull() {
                translate([18.0, 0, 0])  cube([1.2, 1.2, 1.1], center=true);
                translate([0, 2.2, 0])   cube([1.4, 1.2, 1.1], center=true);
            }
        }
    }
    for (i = [0:7])
        translate([-42.0 + i * 12.0, -14.0, 0.45]) cube([1.1, 26.0, 0.9], center=true);
}

// --- 1G. F40PH Black Details Kit (Black PLA: 3-chime horn, headlight/ditch bezels, grilles, numberboards) ---
module cr_era1_f40ph_details_black_assembled() {
    // Rooftop 3-chime air horn right above center bell
    translate([f40_half_l - 15.5, 0, f40_z_roof + 0.5])
        cr_air_horn(chimes=3);
    // Dual stacked center headlight vertical bezel on purple nose
    translate([f40_half_l - 0.1, 0, 28.8])
        cube([2.2, 4.8, 7.6], center=true);
    // Twin corner ditch-light square black bezels on lower silver pilot
    for (sy = [-1, 1]) {
        translate([f40_half_l - 1.7, sy * 13.8, 17.0])
            cube([2.2, 4.0, 3.4], center=true);
    }
    // Recessed black numberboard outer bezel + bold black "1011" numerals on white background!
    for (sy = [-1, 1]) {
        translate([f40_half_l - 10.7, sy * 7.8, 49.4])
            rotate([0, -10, sy * -4])
                cube([1.6, 8.8, 3.2], center=true);
        translate([f40_half_l - 9.55, sy * 7.8, 49.4])
            rotate([0, -10, sy * -4])
                rotate([90, 0, 90])
                    linear_extrude(height=0.45)
                        text("1011", size=2.3, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
    // Dark-charcoal slatted upper radiator/dynamic-brake grilles along both cowl sides!
    for (sy = [-1, 1]) {
        translate([-22.0, sy * (f40_w/2 - 0.4), 47.4])
            cube([140.0, 1.2, 4.2], center=true);
        // Slatted louver ribs
        for (lx = [-88 : 4.5 : 44]) {
            translate([lx, sy * (f40_w/2 + 0.15), 47.4])
                cube([1.0, 0.5, 3.8], center=true);
        }
    }
    // Black (T) ring & T overlay centered between grab pairs #1 (45.5..54.5) and #2 (15.0..22.0) at X = +33.5!
    for (sy = [-1, 1]) {
        translate([33.5, sy * (f40_w/2 + 0.55), 27.0])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_black_T(d=9.4, h=0.45);
    }
}

module print_cr_era1_f40ph_details_black() {
    // 3-chime horn + headlight housing + 2x ditch housings + 2x numberboard frames + 4x grille bars flat on Z=0
    translate([-40.0, 18.0, 0.7]) cr_air_horn(chimes=3);
    translate([-22.0, 18.0, 1.1]) cube([4.8, 7.6, 2.2], center=true);
    for (i = [0:1]) translate([-8.0 + i * 9.0, 18.0, 1.1]) cube([4.0, 3.4, 2.2], center=true);
    for (i = [0:1]) translate([16.0 + i * 12.0, 18.0, 0.8]) cube([8.8, 3.2, 1.6], center=true);
    for (i = [0:3]) translate([0, -6.0 - i * 6.5, 0.6]) cube([70.0, 4.2, 1.2], center=true);
    for (i = [0:1]) translate([42.0 + i * 12.0, 18.0, 0]) cr_mbta_roundel_black_T(d=9.4, h=0.8);
}

// --- 1H. F40PH High-Contrast White Accents (White PLA: (T) Roundels & Crisp White 1011 Numberboard Plates) ---
module cr_era1_f40ph_accents_white_assembled() {
    // High-contrast white (T) roundel discs between grab pairs #1 and #2 (X = +33.5, Z = 27.0)
    for (sy = [-1, 1]) {
        translate([33.5, sy * (f40_w/2 + 0.15), 27.0])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_white(d=9.4, h=0.55);
    }
    // Crisp white numberboard background plates flanking center bell (behind black 1011 numerals!)
    for (sy = [-1, 1]) {
        translate([f40_half_l - 9.95, sy * 7.8, 49.4])
            rotate([0, -10, sy * -4])
                cube([0.9, 8.0, 2.6], center=true);
    }
}

module print_cr_era1_f40ph_accents_white() {
    for (i = [0:1]) translate([-10.0 + i * 14.0, 0, 0]) cr_mbta_roundel_white(d=9.4, h=0.9);
    for (i = [0:1]) {
        translate([20.0 + i * 12.0, 0, 0]) {
            cube([8.4, 3.0, 0.6], center=true);
            translate([0, 0, 0.3])
                linear_extrude(height=0.5)
                    text("1011", size=2.2, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
    }
}


// =============================================================================
// PART B: SINGLE-LEVEL FLUTED COACH (#354 BTC-1) — 228.0 x 35.0 x 47.3 mm
// Symmetric 2-Half Interlocking Split (Print Qty 2 of each half = 114.0 mm!)
// =============================================================================

// --- 2A. Single-Level Coach Chassis Half (Black PLA, X = 0..+114.0, Print Qty 2!) ---
module cr_era1_coach_chassis_half_black() {
    difference() {
        union() {
            // Main rigid floor plate (Z = 11.2..13.2)
            translate([0, 0, 11.2])
                linear_extrude(height=2.0)
                    cr_half_plan_2d(sc_half_l - 0.5, sc_w - 0.8, 1.4);
            // Underbody AC condenser & air reservoir equipment bay (between bogies!)
            translate([24.0, 0, 6.8])
                cube([38.0, 21.0, 4.6], center=true);
            for (sy = [-1, 1]) {
                translate([18.0, sy * 11.5, 8.2])
                    rotate([0, 90, 0]) cylinder(d=3.6, h=22.0, center=true, $fn=16);
            }
            // Bogie pivot bolster at X = +78.0
            cr_bogie_bolster(sc_bogie_x);
            // End coupler at X = +114.0
            cr_coach_coupler(sc_half_l - 0.4, dir=1, z_c=8.6);
            // Symmetric hermaphroditic center joiner key (+Y male, -Y socket!)
            translate([-3.6, 3.0, 11.4]) cube([4.0, 6.0, 1.6]);
        }
        // Matching hermaphroditic socket on -Y side (so Qty 2 identical halves interlock cleanly!)
        translate([-0.2, -9.3, 11.1]) cube([4.2, 6.6, 2.2]);
        // Embossed underframe era stamp
        cr_underframe_stamp(48.0, 11.2, "ERA 1: COACH #354", "MBTA SINGLE-LEVEL", depth=0.65);
        // Wheel flange pocket
        translate([sc_bogie_x, 0, 11.0])
            cube([36.0, 23.0, 1.6], center=true);
    }
}

module cr_era1_coach_diaphragm_black() {
    translate([sc_half_l - 0.2, 0, 27.0])
        difference() {
            cube([2.4, 15.6, 24.0], center=true);
            translate([0.5, 0, -1.0]) cube([2.4, 11.2, 20.0], center=true);
        }
}

// --- 2B. Single-Level Coach Lower Fluted Stainless Skirt Half (Silver PLA, Z = 12.6..21.2, Qty 2!) ---
module cr_era1_coach_lower_half_silver() {
    difference() {
        union() {
            translate([0, 0, sc_z_bot])
                linear_extrude(height=sc_z_band0 - sc_z_bot)
                    cr_half_plan_2d(sc_half_l, sc_w, 1.5);
            // Iconic horizontal corrugated stainless fluting ribs along lower skirt!
            for (sy = [-1, 1], rz = [sc_z_bot + 1.2 : 1.45 : sc_z_band0 - 1.0]) {
                translate([0.6, sy > 0 ? sc_w/2 - 0.05 : -sc_w/2 - 0.40, rz])
                    cube([sc_half_l - 14.0, 0.45, 0.65]);
            }
            // Top interlocking lip into purple window band
            translate([0.2, 0, sc_z_band0 - 0.1])
                linear_extrude(height=cr_lip_h + 0.1)
                    cr_half_plan_2d(sc_half_l - sc_wall - 0.3, sc_w - 2*sc_wall - 0.5, 1.0);
            // Hermaphroditic half-joint key (+Y male)
            translate([-3.2, sc_w/2 - 3.4, sc_z_bot + 1.5]) cube([3.8, 1.6, 5.2]);
        }
        // Hollow interior
        translate([-0.5, 0, sc_z_bot - 0.5])
            linear_extrude(height=(sc_z_band0 - sc_z_bot) + cr_lip_h + 1.5)
                cr_half_plan_2d(sc_half_l - sc_wall - 1.4, sc_w - 2*sc_wall - 2.0, 0.8);
        // Matching -Y key socket
        translate([-0.2, -sc_w/2 + 1.5, sc_z_bot + 1.2]) cube([4.0, 2.2, 5.8]);
        // Recessed end vestibule step well notches (X = 100..111)
        for (sy = [-1, 1]) {
            translate([105.5, sy * (sc_w/2 - 1.0), sc_z_bot + 2.2])
                cube([9.0, 2.8, 5.2], center=true);
        }
        // End diaphragm doorway opening
        translate([sc_half_l, 0, sc_z_bot + 4.5])
            cube([4.0, 11.0, 10.0], center=true);
    }
}

// --- 2C. Single-Level Coach Purple Window Band Half (Purple PLA, Z = 21.2..36.2, Qty 2!) ---
module cr_era1_coach_band_half_purple() {
    difference() {
        union() {
            translate([0, 0, sc_z_band0])
                linear_extrude(height=sc_z_band1 - sc_z_band0)
                    cr_half_plan_2d(sc_half_l, sc_w, 1.5);
            // Top interlocking lip into silver roof
            translate([0.2, 0, sc_z_band1 - 0.1])
                linear_extrude(height=cr_lip_h + 0.1)
                    cr_half_plan_2d(sc_half_l - sc_wall - 0.3, sc_w - 2*sc_wall - 0.5, 1.0);
            // Hermaphroditic center key (+Y)
            translate([-3.2, sc_w/2 - 3.4, sc_z_band0 + 4.0]) cube([3.8, 1.6, 6.8]);
        }
        // Hollow interior
        translate([-0.5, 0, sc_z_band0 - 0.5])
            linear_extrude(height=(sc_z_band1 - sc_z_band0) + cr_lip_h + 1.5)
                cr_half_plan_2d(sc_half_l - sc_wall - 1.4, sc_w - 2*sc_wall - 2.0, 0.8);
        // Bottom lip socket
        translate([-0.5, 0, sc_z_band0 - 0.2])
            linear_extrude(height=cr_lip_h + 0.4)
                cr_half_plan_2d(sc_half_l - sc_wall + 0.1, sc_w - 2*sc_wall + 0.2, 1.1);
        // Matching -Y center socket
        translate([-0.2, -sc_w/2 + 1.5, sc_z_band0 + 3.7]) cube([4.0, 2.2, 7.4]);
        // 6 crisp rounded-rectangular passenger windows per half (12 total along the car!)
        for (wx = [8.5, 24.0, 39.5, 55.0, 70.5, 86.0]) {
            translate([wx, 0, 29.0])
                rotate([90, 0, 0])
                    linear_extrude(height=sc_w + 2.0, center=true)
                        cr_rrect_2d(11.6, 8.2, 1.3);
        }
        // End vestibule sliding door cutout + narrow vertical door window (X = 105.5)
        translate([105.5, 0, 29.5])
            rotate([90, 0, 0])
                linear_extrude(height=sc_w + 2.0, center=true)
                    cr_rrect_2d(5.2, 9.2, 0.8);
        // End vestibule doorway
        translate([sc_half_l, 0, 29.0])
            cube([4.0, 11.0, 16.0], center=true);
    }
}

// --- 2D. Single-Level Coach Fluted Stainless Roof Half (Silver PLA, Z = 36.2..47.3, Qty 2!) ---
// Noticeably LOWER 47.3 mm total height vs 54.8 mm F40PH!
module cr_era1_coach_roof_half_silver() {
    difference() {
        union() {
            // Smooth upper silver cantrail band (Z = 36.2..40.4)
            translate([0, 0, sc_z_band1])
                linear_extrude(height=sc_z_cant - sc_z_band1)
                    cr_half_plan_2d(sc_half_l, sc_w, 1.5);
            // Smooth curved barrel-arch roof crown (Z = 40.4..47.3!)
            hull() {
                translate([0, 0, sc_z_cant - 0.2])
                    linear_extrude(height=0.5)
                        cr_half_plan_2d(sc_half_l, sc_w, 1.5);
                translate([0, 0, sc_z_cant + 2.8])
                    linear_extrude(height=0.5)
                        cr_half_plan_2d(sc_half_l - 0.6, sc_w - 4.2, 1.3);
                translate([0, 0, sc_z_cant + 5.2])
                    linear_extrude(height=0.5)
                        cr_half_plan_2d(sc_half_l - 1.2, sc_w - 11.5, 1.1);
                translate([0, 0, sc_z_roof - 0.5])
                    linear_extrude(height=0.5)
                        cr_half_plan_2d(sc_half_l - 1.8, sc_w - 20.5, 0.9);
            }
            // Iconic longitudinal corrugated stainless steel roof fluting ribs!
            for (ry = [-10.0 : 2.5 : 10.0]) {
                rz = sc_z_roof - 0.35 - (ry * ry) / 48.0;
                translate([0.2, ry - 0.35, rz])
                    cube([sc_half_l - 12.0, 0.70, 0.65]);
            }
            // Iconic twin roof lifting-lug hoops near end vestibule (seen right in photo!)
            for (sy = [-1, 1]) {
                translate([sc_half_l - 14.0, sy * 7.2, sc_z_roof - 1.2])
                    difference() {
                        cube([3.2, 2.2, 3.2], center=true);
                        translate([0, 0, 0.3]) rotate([90, 0, 0]) cylinder(d=1.2, h=3.0, center=true, $fn=12);
                    }
            }
        }
        // Hollow interior (stops 2.6 mm below roof crown -> ZERO supports!)
        translate([-0.5, 0, sc_z_band1 - 0.5])
            linear_extrude(height=(sc_z_roof - sc_z_band1) - 2.6)
                cr_half_plan_2d(sc_half_l - sc_wall - 1.4, sc_w - 2*sc_wall - 2.0, 0.8);
        // Bottom interlocking lip socket
        translate([-0.5, 0, sc_z_band1 - 0.2])
            linear_extrude(height=cr_lip_h + 0.4)
                cr_half_plan_2d(sc_half_l - sc_wall + 0.1, sc_w - 2*sc_wall + 0.2, 1.1);
    }
}

// --- 2E. Single-Level Coach Yellow Trim & White Accents ---
module cr_era1_coach_trim_yellow_assembled() {
    for (sy = [-1, 1], pz = [sc_z_band0, sc_z_band1]) {
        translate([0, sy * (sc_w/2 + 0.25), pz])
            cube([sc_l - 3.6, 0.7, 1.05], center=true);
    }
}

module print_cr_era1_coach_trim_yellow() {
    for (i = [0:3])
        translate([0, i * 4.2, 0.45]) cube([112.0, 1.1, 0.9], center=true);
}

module cr_era1_coach_accents_white_assembled() {
    // High-contrast white (T) roundels dropped cleanly into the silver lower skirt (exact photo match!)
    for (sy = [-1, 1]) {
        translate([0, sy * (sc_w/2 + 0.18), 18.0])
            rotate([sy > 0 ? -90 : 90, 0, 0])
                cr_mbta_roundel_white(d=6.8, h=0.5);
    }
}

module cr_era1_coach_numbers_black_assembled() {
    // Crisp high-contrast black "354" road numbers on brushed silver lower skirt (exact match to photo!)
    for (sy = [-1, 1], sx = [-1, 1]) {
        translate([sx * 92.0, sy * (sc_w/2 + 0.20), 17.5])
            rotate([90, 0, sy > 0 ? 180 : 0])
                linear_extrude(height=0.5)
                    text("354", size=4.0, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }
}

module print_cr_era1_coach_accents_white() {
    for (i = [0:1]) translate([-8.0 + i * 11.0, 0, 0]) cr_mbta_roundel_white(d=7.2, h=0.85);
    for (i = [0:1]) {
        translate([16.0 + i * 12.0, 0, 0]) {
            cube([9.0, 4.4, 0.6], center=true);
            translate([0, 0, 0.3])
                linear_extrude(height=0.5)
                    text("354", size=3.4, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
    }
}

// =============================================================================
// PART C: ERA 1 MUSEUM DISPLAY PLAQUE
// =============================================================================
module cr_era1_plaque(mode="combined") {
    cr_museum_plaque(
        "COMMUTER RAIL - ERA 1",
        "F40PH #1011 + SINGLE COACH",
        "1978-1990s",
        mode=mode, pw=112.0
    );
}

// =============================================================================
// PRINTABLE PRE-ORIENTED WRAPPERS (Flat on Z = 0, Zero Supports, <= 120 mm!)
// =============================================================================
module print_cr_era1_f40ph_chassis_front_black() { translate([0, 0, 13.6]) rotate([180, 0, 0]) cr_era1_f40ph_chassis_front_black(); }
module print_cr_era1_f40ph_chassis_rear_black()  { translate([0, 0, 13.6]) rotate([180, 0, 0]) cr_era1_f40ph_chassis_rear_black(); }
module print_cr_era1_f40ph_lower_front_silver()  { translate([0, 0, -f40_z_sill])  cr_era1_f40ph_lower_front_silver(); }
module print_cr_era1_f40ph_lower_rear_silver()   { translate([0, 0, -f40_z_sill])  cr_era1_f40ph_lower_rear_silver(); }
module print_cr_era1_f40ph_band_front_purple()   { translate([0, 0, -f40_z_band0]) cr_era1_f40ph_band_front_purple(); }
module print_cr_era1_f40ph_band_rear_purple()    { translate([0, 0, -f40_z_band0]) cr_era1_f40ph_band_rear_purple(); }
module print_cr_era1_f40ph_upper_front_silver()  { translate([0, 0, -f40_z_band1]) cr_era1_f40ph_upper_front_silver(); }
module print_cr_era1_f40ph_upper_rear_silver()   { translate([0, 0, -f40_z_band1]) cr_era1_f40ph_upper_rear_silver(); }

module print_cr_era1_coach_chassis_half_black() {
    translate([0, 0, 13.2]) rotate([180, 0, 0]) cr_era1_coach_chassis_half_black();
    // Flat-packed snap-in end vestibule diaphragm on Z=0 right beside chassis!
    translate([55.0, 28.0, 1.2])
        difference() {
            cube([24.0, 15.6, 2.4], center=true);
            translate([-1.0, 0, 0.5]) cube([20.0, 11.2, 2.4], center=true);
        }
}
module print_cr_era1_coach_lower_half_silver()   { translate([0, 0, -sc_z_bot])    cr_era1_coach_lower_half_silver(); }
module print_cr_era1_coach_band_half_purple()    { translate([0, 0, -sc_z_band0])  cr_era1_coach_band_half_purple(); }
module print_cr_era1_coach_roof_half_silver()    { translate([0, 0, -sc_z_band1])  cr_era1_coach_roof_half_silver(); }
module print_cr_era1_plaque_purple()             { cr_era1_plaque("combined"); }

// =============================================================================
// CLI EXPORT SELECTOR
// =============================================================================
part = "none";

if (part == "cr_era1_f40ph_chassis_front_black") print_cr_era1_f40ph_chassis_front_black();
if (part == "cr_era1_f40ph_chassis_rear_black")  print_cr_era1_f40ph_chassis_rear_black();
if (part == "cr_era1_f40ph_lower_front_silver")  print_cr_era1_f40ph_lower_front_silver();
if (part == "cr_era1_f40ph_lower_rear_silver")   print_cr_era1_f40ph_lower_rear_silver();
if (part == "cr_era1_f40ph_band_front_purple")   print_cr_era1_f40ph_band_front_purple();
if (part == "cr_era1_f40ph_band_rear_purple")    print_cr_era1_f40ph_band_rear_purple();
if (part == "cr_era1_f40ph_upper_front_silver")  print_cr_era1_f40ph_upper_front_silver();
if (part == "cr_era1_f40ph_upper_rear_silver")   print_cr_era1_f40ph_upper_rear_silver();
if (part == "cr_era1_f40ph_trim_yellow")         print_cr_era1_f40ph_trim_yellow();
if (part == "cr_era1_f40ph_details_black")       print_cr_era1_f40ph_details_black();
if (part == "cr_era1_f40ph_accents_white")       print_cr_era1_f40ph_accents_white();

if (part == "cr_era1_coach_chassis_half_black")  print_cr_era1_coach_chassis_half_black();
if (part == "cr_era1_coach_lower_half_silver")   print_cr_era1_coach_lower_half_silver();
if (part == "cr_era1_coach_band_half_purple")    print_cr_era1_coach_band_half_purple();
if (part == "cr_era1_coach_roof_half_silver")    print_cr_era1_coach_roof_half_silver();
if (part == "cr_era1_coach_trim_yellow")         print_cr_era1_coach_trim_yellow();
if (part == "cr_era1_coach_accents_white")       print_cr_era1_coach_accents_white();

if (part == "cr_era1_plaque_purple")             print_cr_era1_plaque_purple();
