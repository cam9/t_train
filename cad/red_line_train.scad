// =============================================================================
// MBTA Red Line #1900-Series Subway Car — 1:87 HO-Scale Click-Together CAD (v1.0)
// Compatible with the EXACT same 1:87 HO (16.5mm) plastic track, Longfellow Bridge
// track slots, and optional GW1812-N20 + QT Py + DRV8833 + #3898 LiPo drivetrain!
//
// Single-Extruder Multi-Color Split (2x 108mm interlocking halves -> 216mm / 8.5" car!):
//   - SILVER / LIGHT GRAY PLA : Corrugated stainless lower body (x2) & arched roof (x2)
//   - MBTA RED PLA (#DA291C)  : Iconic wrap-around Red Line horizontal stripe (x2)
//   - MATTE BLACK PLA         : Window band w/ 3 subway doors/side (x2), front/rear cab
//                               masks & anti-climber couplers (x2), chassis (A & B),
//                               powered/trailing bogies & wheels!
//   - MATTE WHITE PLA         : Translucent window diffusers (x4)
// All pieces <= 116 mm -> Zero supports on Prusa MINI+ (180 x 180 x 180 mm)!
// =============================================================================
include <params.scad>;
use <chassis_and_bogies.scad>;

// --- 1:87 HO Red Line Heavy-Rail Proportions ---
// Prototype #1900: 69.5ft long x 10.3ft wide x 12.1ft tall -> Compact HO: 216 x 34.0 x 39.2 mm
rl_half_l      = 108.0; // Each half = 108mm -> Full car = 216.0mm (8.50"!)
rl_w           = 34.0;  // 1.34" wide (wider heavy-rail subway body, clears Longfellow 46mm slot!)
rl_w_roof      = 32.6;
rl_wall        = 1.6;
rl_inner_w     = rl_w - 2 * rl_wall; // 30.8 mm spacious interior!
rl_nose_r      = 2.6;

rl_z_bot       = 7.5;   // Bottom of fluted stainless skirt
rl_z_deck      = 9.2;   // Top of chassis floor deck
rl_z_red_bot   = 14.5;  // Bottom of bold MBTA Red stripe (lower stainless skirt = 7.0mm)
rl_z_red_top   = 20.0;  // Top of bold MBTA Red stripe (5.5mm iconic red band!)
rl_z_win_top   = 32.8;  // Top of sleek black window band (12.8mm tall!)
rl_z_roof_top  = 39.2;  // Crown of arched silver stainless roof (6.4mm arch!)
rl_lip         = 1.2;

rl_bogie_x     = 66.0;  // Symmetric bogie pivots at X = +66mm (Powered) & -66mm (Trailing)

// Helper: 2D Half-Car Plan (X = 0 center joint -> X = rl_half_l rounded cab nose)
module rl_plan_2d(l=rl_half_l, w=rl_w, r=rl_nose_r) {
    hw = w / 2;
    hull() {
        translate([0, -hw]) square([l - r, w]);
        translate([l - r, -(hw - r)]) circle(r=r);
        translate([l - r,  (hw - r)]) circle(r=r);
    }
}

module rl_band_hollow(z0, z1, l0, l1, w0, w1, wall=rl_wall, open_back=true) {
    difference() {
        hull() {
            translate([0, 0, z0]) linear_extrude(0.05) rl_plan_2d(l0, w0, rl_nose_r);
            translate([0, 0, z1 - 0.05]) linear_extrude(0.05) rl_plan_2d(l1, w1, rl_nose_r);
        }
        translate([open_back ? -1.0 : wall, 0, 0])
            hull() {
                translate([0, 0, z0 - 0.5]) linear_extrude(0.05) rl_plan_2d(l0 - wall + (open_back ? 1.0 : -wall), w0 - 2*wall, max(1.0, rl_nose_r - wall));
                translate([0, 0, z1 + 0.5]) linear_extrude(0.05) rl_plan_2d(l1 - wall + (open_back ? 1.0 : -wall), w1 - 2*wall, max(1.0, rl_nose_r - wall));
            }
    }
}

module rl_lip_ring(l, w, h=rl_lip, cl=0) {
    ow = w - 2*(rl_wall/2 - 0.35) + 2*cl;
    iw = w - 2*(rl_wall/2 + 0.35) - 2*cl;
    ol = l - (rl_wall/2 - 0.35) + cl;
    il = l - (rl_wall/2 + 0.35) - cl;
    difference() {
        linear_extrude(h) rl_plan_2d(ol, ow, max(1.2, rl_nose_r - 0.4));
        translate([-1.0, 0, -0.5]) linear_extrude(h + 1.0) rl_plan_2d(il + 1.0, iw, max(0.8, rl_nose_r - 1.2));
    }
}

// =============================================================================
// 1. SILVER / LIGHT GRAY PLA — FLUTED STAINLESS LOWER BODY HALF (Print Qty 2!)
// =============================================================================
module red_line_lower_silver() {
    difference() {
        union() {
            rl_band_hollow(rl_z_bot, rl_z_red_bot, rl_half_l, rl_half_l, rl_w, rl_w, rl_wall);
            // Iconic MBTA Red Line Horizontal Corrugated Stainless-Steel Fluting Ribs!
            for (rz = [rl_z_bot + 1.1, rl_z_bot + 2.7, rl_z_bot + 4.3, rl_z_bot + 5.8]) {
                for (sy = [-1, 1]) {
                    translate([1.0, sy > 0 ? rl_w/2 - 0.05 : -rl_w/2 - 0.35, rz])
                        cube([rl_half_l - 6.0, 0.4, 0.65]);
                }
            }
            // Top interlocking ridge into MBTA Red Stripe
            translate([0, 0, rl_z_red_bot - 0.05]) rl_lip_ring(rl_half_l, rl_w, rl_lip, 0);
            // Center alignment tongue at X = 0 (joins Car Half A & B seamlessly!)
            for (sy = [-1, 1]) {
                translate([-2.5, sy > 0 ? rl_w/2 - 2.6 : -rl_w/2 + 1.4, rl_z_bot + 0.8])
                    cube([5.0, 1.2, 5.2]);
            }
            // Internal M2.5 chassis retention bosses
            for (mx = [14.0, rl_half_l - 10.0])
                for (my = [-11.5, 11.5])
                    translate([mx, my, rl_z_bot]) cylinder(d=5.0, h=3.6, $fn=20);
        }
        // Subtle bogie skirt relief arch around X = rl_bogie_x (66mm)
        translate([rl_bogie_x - 20.0, -rl_w/2 - 2.0, rl_z_bot - 0.5])
            cube([40.0, rl_w + 4.0, 3.0]);
        // Recessed front nose slot for snap-in black subway coupler & anti-climber
        translate([rl_half_l - 2.4, -13.0, rl_z_bot - 0.5])
            cube([3.5, 26.0, 3.6]);
        // Door seam grooves (3 bi-parting doors per full side: 1 center door straddling X=0, 1 outer door at X=68!)
        for (sy = [-1, 1]) {
            for (dx = [0.0, 12.0, 56.0, 68.0, 80.0]) {
                translate([dx - 0.2, sy > 0 ? rl_w/2 - 0.3 : -rl_w/2 - 0.3, rl_z_bot])
                    cube([0.4, 0.6, rl_z_red_bot - rl_z_bot]);
            }
        }
        // M2.5 self-tapping pilot holes
        for (mx = [14.0, rl_half_l - 10.0])
            for (my = [-11.5, 11.5])
                translate([mx, my, rl_z_bot - 0.5]) cylinder(d=2.25, h=4.5, $fn=18);
    }
}

// =============================================================================
// 2. MBTA RED PLA (#DA291C) — SIGNATURE WRAP-AROUND RED STRIPE (Print Qty 2!)
// =============================================================================
module red_line_stripe_red() {
    difference() {
        union() {
            rl_band_hollow(rl_z_red_bot, rl_z_red_top, rl_half_l, rl_half_l, rl_w, rl_w, rl_wall);
            // Top interlocking ridge into Black Window Band
            translate([0, 0, rl_z_red_top - 0.05]) rl_lip_ring(rl_half_l, rl_w, rl_lip, 0);
            // Raised embossed side 'T' roundel medallions on red stripe!
            for (sy = [-1, 1]) {
                translate([92.0, sy * (rl_w/2), rl_z_red_bot + 2.75])
                    rotate([90, 0, 0]) cylinder(d=4.4, h=0.45, center=true, $fn=24);
            }
        }
        // Bottom groove clicking over silver lower body
        translate([0, 0, rl_z_red_bot - 0.1]) rl_lip_ring(rl_half_l, rl_w, rl_lip + 0.3, tol_snap);
        // Front twin headlight bores (3mm warm-white) & upper marker pockets
        for (sy = [-1, 1]) {
            translate([rl_half_l - 4.0, sy * 11.8, rl_z_red_bot + 2.6])
                rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=7.0, $fn=22);
        }
        // Subtle door panel vertical grooves
        for (sy = [-1, 1]) {
            for (dx = [12.0, 56.0, 68.0, 80.0]) {
                translate([dx - 0.2, sy > 0 ? rl_w/2 - 0.3 : -rl_w/2 - 0.3, rl_z_red_bot])
                    cube([0.4, 0.6, rl_z_red_top - rl_z_red_bot]);
            }
        }
    }
}

// =============================================================================
// 3. MATTE BLACK PLA — SLEEK WINDOW BAND & 3-DOOR SUBWAY PANELS (Print Qty 2!)
// =============================================================================
module red_line_upper_black() {
    win_cz = (rl_z_red_top + rl_z_win_top) / 2;
    win_h  = 8.4;

    difference() {
        union() {
            rl_band_hollow(rl_z_red_top, rl_z_win_top, rl_half_l, rl_half_l - 1.2, rl_w, rl_w_roof, rl_wall);
            // Top registration lip for Arched Silver Roof
            translate([0, 0, rl_z_win_top - 0.05]) rl_lip_ring(rl_half_l - 1.2, rl_w_roof, rl_lip, 0);
            // Interior window diffuser/glazing ledges
            for (sy = [-1, 1]) {
                translate([2.0, sy > 0 ? rl_inner_w/2 - 1.6 : -rl_inner_w/2, rl_z_red_top + 1.2])
                    cube([rl_half_l - 8.0, 1.6, 1.1]);
            }
        }
        // Bottom groove clicking over MBTA Red stripe
        translate([0, 0, rl_z_red_top - 0.1]) rl_lip_ring(rl_half_l, rl_w, rl_lip + 0.3, tol_snap);

        // Authentic Red Line #1900 Side Windows + Bi-Parting Subway Door Windows!
        // Half-center door window (X = 2.5..10.5), Large passenger window (X = 16..51),
        // Outer double door windows (X = 58.5..66.0 & 70.0..77.5), Cab side window (X = 84..101)
        win_specs = [
            [6.5,  7.5],
            [25.0, 14.5],
            [42.5, 14.5],
            [62.2, 6.8],
            [73.8, 6.8],
            [92.5, 14.0]
        ];
        for (ws = win_specs) {
            translate([ws[0], 0, win_cz])
                rotate([90, 0, 0])
                    linear_extrude(height=rl_w + 6, center=true)
                        offset(r=1.1) square([ws[1] - 2.2, win_h - 2.2], center=true);
        }

        // Front Subway Cab Split Windshield + Center Emergency End-Door Window!
        for (sy = [-1, 1]) {
            translate([rl_half_l - 4.0, sy * 9.5, win_cz + 0.2])
                rotate([0, 90, 0])
                    linear_extrude(height=9.0)
                        offset(r=1.0) square([win_h - 2.2, 7.6], center=true);
        }
        // Center emergency end-door window
        translate([rl_half_l - 4.0, 0, win_cz + 0.2])
            rotate([0, 90, 0])
                linear_extrude(height=9.0)
                    offset(r=0.9) square([win_h - 2.4, 5.4], center=true);
    }
}

// =============================================================================
// 4. SILVER / LIGHT GRAY PLA — SLEEK ARCHED SUBWAY ROOF (Print Qty 2!)
// =============================================================================
module rl_roof_solid(inset=0) {
    l0 = rl_half_l - 1.2 - inset;
    w0 = rl_w_roof - 2*inset;
    h_a = rl_z_roof_top - rl_z_win_top;
    // 6-slice smooth heavy-rail arched subway roof crown!
    slices = [
        [0.00, 1.00, 0.0],
        [0.25, 0.96, 0.3],
        [0.52, 0.87, 0.7],
        [0.76, 0.72, 1.2],
        [0.92, 0.50, 1.8],
        [1.00, 0.28, 2.3]
    ];
    for (i = [0 : len(slices) - 2]) {
        hull() {
            for (k = [i, i + 1]) {
                translate([0, 0, rl_z_win_top + slices[k][0] * h_a])
                    linear_extrude(0.06)
                        rl_plan_2d(l0 - slices[k][2], w0 * slices[k][1], max(1.0, rl_nose_r - inset));
            }
        }
    }
}

module red_line_roof_silver() {
    difference() {
        union() {
            // Hollow arched roof shell
            difference() {
                rl_roof_solid(0);
                translate([-1.0, 0, -0.4]) rl_roof_solid(1.7);
            }
            // Low-profile sculpted rooftop HVAC shroud (iconic #1900 stainless fairing!)
            translate([16.0, -10.5, rl_z_roof_top - 1.4])
                cube([56.0, 21.0, 2.2]);
            // Front backlit destination sign brow pod ("ALEWIFE" / "ASHMONT")
            translate([rl_half_l - 6.5, -10.0, rl_z_win_top + 1.0])
                cube([5.8, 20.0, 3.6]);
        }
        // Bottom groove clicking over Black Window Band
        translate([0, 0, rl_z_win_top - 0.1]) rl_lip_ring(rl_half_l - 1.2, rl_w_roof, rl_lip + 0.3, tol_snap);
        // Backlit destination sign window opening on front brow
        translate([rl_half_l - 3.0, -8.2, rl_z_win_top + 1.7])
            cube([4.0, 16.4, 2.2]);
        // Subtle rooftop HVAC vent slats
        for (vx = [22.0 : 5.0 : 66.0]) {
            translate([vx, -8.5, rl_z_roof_top + 0.3]) cube([2.4, 17.0, 0.8]);
        }
    }
}

// =============================================================================
// 5. MATTE BLACK PLA — FRONT ANTI-CLIMBER & SUBWAY COUPLER (Print Qty 2!)
// =============================================================================
module red_line_bumper_black() {
    union() {
        // Mounting tongue + ribbed heavy-rail anti-climber bar
        translate([0, -12.6, 0]) cube([2.8, 25.2, 3.2]);
        for (rz = [0.2, 1.3, 2.4]) {
            translate([2.6, -13.0, rz]) cube([1.1, 26.0, 0.65]);
        }
        // Heavy-rail electric knuckle/WABCO subway coupler block
        translate([2.4, -3.4, -1.6]) cube([3.6, 6.8, 2.8]);
    }
}

// =============================================================================
// 6. MATTE BLACK PLA — 2-PIECE INTERLOCKING RED LINE CHASSIS (Motorized OR Display!)
//    Uses the EXACT same GW1812-N20 Powered Bogie, Trailing Bogie, #3898 LiPo,
//    QT Py #4600 + Charger BFF #5397, and DRV8833 #3297 as Green Line #3656!
// =============================================================================
module red_line_chassis_a() {
    dw = rl_inner_w - 2 * tol_snap; // 30.36 mm
    dt = 1.8;
    difference() {
        union() {
            // Main half-car floor plate (X = 0..rl_half_l)
            translate([0, 0, rl_z_deck - dt])
                linear_extrude(dt) rl_plan_2d(rl_half_l - 2.0, dw, 2.0);
            // Side stiffening rails
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? dw/2 - 1.6 : -dw/2, rl_z_deck])
                    cube([rl_half_l - 5.0, 1.6, 3.0]);
            }
            // Male interlocking dovetail tab at X = 0 (locks Chassis A + B into rigid 216mm subway frame!)
            translate([-5.5, -6.5, rl_z_deck - dt]) cube([6.0, 13.0, dt + 2.2]);
            // Low overhead pivot crossbar over Powered Bogie (X = +66mm, Z = 14.2..16.8mm -> below window line!)
            for (sy = [-1, 1]) {
                translate([rl_bogie_x - 3.5, sy > 0 ? dw/2 - 2.0 : -dw/2, rl_z_deck])
                    cube([7.0, 2.0, 7.6]);
            }
            translate([rl_bogie_x - 3.5, -dw/2, 14.2]) cube([7.0, dw, 2.6]);
            translate([rl_bogie_x, 0, 14.0]) cylinder(d=8.8, h=3.0);
            // Slim #3898 LiPo cradle (X = 6..44mm)
            for (sy = [-1, 1]) {
                translate([6.0, sy > 0 ? lipo_w/2 : -lipo_w/2 - 1.2, rl_z_deck])
                    cube([37.0, 1.2, 4.2]);
            }
        }
        // Cutout for GW1812-N20 Powered Bogie (X = 43..89mm)
        translate([43.0, -12.0, rl_z_deck - dt - 1.0]) cube([46.0, 24.0, 7.0]);
        translate([rl_bogie_x, 0, 13.0]) cylinder(d=3.3, h=5.0);
        // M2.5 screw holes matching lower silver body
        for (mx = [14.0, rl_half_l - 10.0])
            for (my = [-11.5, 11.5])
                translate([mx, my, rl_z_deck - 3.5]) cylinder(d=2.7, h=6.0);
        // M3 bolt hole through center joint tongue
        translate([-2.5, 0, rl_z_deck - 3.0]) cylinder(d=3.2, h=8.0);
    }
}

module red_line_chassis_b() {
    dw = rl_inner_w - 2 * tol_snap;
    dt = 1.8;
    difference() {
        union() {
            translate([0, 0, rl_z_deck - dt])
                rotate([0, 0, 180])
                    linear_extrude(dt) rl_plan_2d(rl_half_l - 2.0, dw, 2.0);
            for (sy = [-1, 1]) {
                translate([-(rl_half_l - 5.0), sy > 0 ? dw/2 - 1.6 : -dw/2, rl_z_deck])
                    cube([rl_half_l - 5.0, 1.6, 3.0]);
            }
            // Rear Trailing Bogie Pivot Boss at X = -66mm
            translate([-rl_bogie_x, 0, rl_z_deck - dt]) cylinder(d=10.5, h=3.4);
            // QT Py #4600 + Charger BFF #5397 & DRV8833 #3297 trays (X = -10..-60)
            for (sy = [-1, 1]) {
                translate([-62.0, sy > 0 ? qtpy_w/2 : -qtpy_w/2 - 1.3, rl_z_deck])
                    cube([52.0, 1.3, 4.0]);
            }
        }
        // Female pocket at X = 0 accepting Chassis A interlocking tab!
        translate([-6.0, -6.8, rl_z_deck - dt - 0.1]) cube([6.2, 13.6, dt + 2.5]);
        translate([-2.5, 0, rl_z_deck - 3.0]) cylinder(d=3.2, h=8.0);
        // Rear bogie kingpin + wheel slots
        translate([-rl_bogie_x, 0, rl_z_deck - 3.0]) cylinder(d=3.3, h=8.0);
        for (sy = [-1, 1]) {
            translate([-rl_bogie_x - 18.0, sy > 0 ? 7.2 : -12.2, rl_z_deck - dt - 1.0])
                cube([36.0, 5.0, 3.5]);
        }
        // Belly USB-C & ON/OFF hatch under QT Py
        translate([-30.0, -6.0, rl_z_deck - dt - 1.0]) cube([18.0, 12.0, 4.0]);
        for (mx = [-14.0, -(rl_half_l - 10.0)])
            for (my = [-11.5, 11.5])
                translate([mx, my, rl_z_deck - 3.5]) cylinder(d=2.7, h=6.0);
    }
}

module red_line_diffuser_white() { cube([96.0, 9.2, 0.5]); }

// --- Printable Pre-Oriented Wrappers (Flat on Z=0, Zero Supports!) ---
module red_line_lower_printable()   { translate([0, 0, -rl_z_bot]) red_line_lower_silver(); }
module red_line_stripe_printable()  { translate([0, 0, -rl_z_red_bot]) red_line_stripe_red(); }
module red_line_upper_printable()   { translate([0, 0, -rl_z_red_top]) red_line_upper_black(); }
module red_line_roof_printable()    { translate([0, 0, -rl_z_win_top]) red_line_roof_silver(); }
module red_line_bumper_printable()  { translate([0, 0, 1.6]) red_line_bumper_black(); }
module red_line_chassis_a_print()   { translate([5.5, 0, -(rl_z_deck - 1.8)]) red_line_chassis_a(); }
module red_line_chassis_b_print()   { translate([rl_half_l, 0, -(rl_z_deck - 1.8)]) red_line_chassis_b(); }

// --- CLI Export Selector ---
part = "none";
if (part == "red_line_lower_silver")  red_line_lower_printable();
if (part == "red_line_stripe_red")    red_line_stripe_printable();
if (part == "red_line_upper_black")   red_line_upper_printable();
if (part == "red_line_roof_silver")   red_line_roof_printable();
if (part == "red_line_bumper_black")  red_line_bumper_printable();
if (part == "red_line_chassis_a")     red_line_chassis_a_print();
if (part == "red_line_chassis_b")     red_line_chassis_b_print();
if (part == "red_line_diffuser_white") red_line_diffuser_white();
