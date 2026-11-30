// =============================================================================
// Modular 1:87 HO-Gauge (16.5 mm) 100% Printable Plastic Track System (v4.0)
// Fits Prusa MINI+ (180 x 180 mm bed), snap-fit dovetails, zero supports
// Includes built-in underside neodymium magnet pockets for station auto-stops!
// =============================================================================
include <params.scad>;

// --- Helper: 2D Dovetail Profile (centered on Y=0, protrudes in +X from X=0) ---
module dovetail_2d(clearance=0) {
    n = dt_neck / 2 + clearance;
    h = dt_head / 2 + clearance;
    l = dt_len + clearance;
    polygon([
        [-0.5, -n],
        [dt_len * 0.35, -n],
        [l, -h],
        [l,  h],
        [dt_len * 0.35,  n],
        [-0.5,  n]
    ]);
}

// --- Helper: Crisp HO Rail Cross-Section (2D in Y-Z plane, extruded along track) ---
module rail_profile_2d() {
    foot_w = rail_w + 0.8;
    web_w  = rail_w - 0.35;
    head_w = rail_w;
    polygon([
        [-foot_w/2, 0],
        [ foot_w/2, 0],
        [ foot_w/2, 0.9],
        [ web_w/2,  1.5],
        [ web_w/2,  rail_h - 1.4],
        [ head_w/2, rail_h - 1.0],
        [ head_w/2, rail_h - 0.25],
        [ head_w/2 - 0.25, rail_h],
        [-head_w/2 + 0.25, rail_h],
        [-head_w/2, rail_h - 0.25],
        [-head_w/2, rail_h - 1.0],
        [-web_w/2,  rail_h - 1.4],
        [-web_w/2,  1.5],
        [-foot_w/2, 0.9]
    ]);
}

// --- Straight HO Track Segment (135 mm, X = 0..straight_len) ---
// Print Qty 7 for exact 37.2" (945 mm) credenza track (+ 2x bumpers = 38.2"!)
// Includes 3 underside Ø6.25 x 2.15mm magnet pockets (press-fit 5x2 or 6x2mm neodymium discs!)
module track_straight(len=straight_len) {
    num_ties = round(len / 9.6);
    tie_pitch = len / num_ties;
    tie_len = 4.6;

    difference() {
        union() {
            // Continuous low ballast spine under rails (keeps track dead-flat on credenza!)
            for (side = [-1, 1]) {
                translate([0, side * rail_center_half - 2.3, 0])
                    cube([len, 4.6, tie_h]);
            }
            // Center ballast spine (holds dovetails & underside station magnet pockets!)
            translate([0, -5.2, 0])
                cube([len, 10.4, tie_h]);

            // Cross ties (realistic HO-scale railroad sleepers)
            for (i = [0 : num_ties - 1]) {
                tx = (i + 0.5) * tie_pitch;
                translate([tx - tie_len/2, -tie_w/2, 0])
                    cube([tie_len, tie_w, tie_h]);
            }

            // End tie blocks (extra wide for rock-solid dovetail joints)
            translate([0, -tie_w/2, 0]) cube([8.5, tie_w, tie_h]);
            translate([len - 8.5, -tie_w/2, 0]) cube([8.5, tie_w, tie_h]);

            // Male dovetail at X = len
            translate([len, 0, 0])
                linear_extrude(height=tie_h)
                    dovetail_2d(clearance=0);

            // Two extruded HO T-rails (chamfered 0.12mm at ends for silent wheel transition)
            for (side = [-1, 1]) {
                translate([0.12, side * rail_center_half, tie_h - 0.05])
                    rotate([90, 0, 90])
                        linear_extrude(height=len - 0.24)
                            rail_profile_2d();
            }
        }

        // Female dovetail socket at X = 0
        translate([-0.01, 0, -0.1])
            linear_extrude(height=tie_h + 0.2)
                dovetail_2d(clearance=tol_snap);

        // 3 Underside Magnet Pockets (X = 24, 67.5, 111 mm) for hidden station auto-stop magnets!
        for (mx = [24.0, len/2, len - 24.0]) {
            translate([mx, 0, -0.05])
                cylinder(d=mag_pocket_d, h=mag_pocket_h + 0.05, $fn=28);
        }
    }
}

// --- Optional Curved HO Track Segment (R=175mm, 30 deg -> future 15"-wide oval!) ---
module track_curve_raw(R=curve_r_std, arc_deg=curve_ang_std) {
    arc_len = R * arc_deg * PI / 180.0;
    num_ties = round(arc_len / 9.6);
    tie_ang = arc_deg / num_ties;
    tie_len = 4.6;

    difference() {
        union() {
            rotate_extrude(angle=arc_deg, $fn=96) {
                translate([R - rail_center_half - 2.3, 0]) square([4.6, tie_h]);
                translate([R + rail_center_half - 2.3, 0]) square([4.6, tie_h]);
                translate([R - 5.2, 0]) square([10.4, tie_h]);
            }
            for (i = [0 : num_ties - 1]) {
                a = (i + 0.5) * tie_ang;
                rotate([0, 0, a])
                    translate([R - tie_w/2, -tie_len/2, 0])
                        cube([tie_w, tie_len, tie_h]);
            }
            rotate_extrude(angle=8.5 * 180 / (PI * R), $fn=24)
                translate([R - tie_w/2, 0]) square([tie_w, tie_h]);
            rotate([0, 0, arc_deg - 8.5 * 180 / (PI * R)])
                rotate_extrude(angle=8.5 * 180 / (PI * R), $fn=24)
                    translate([R - tie_w/2, 0]) square([tie_w, tie_h]);

            rotate([0, 0, arc_deg])
                translate([R, 0, 0])
                    rotate([0, 0, 90])
                        linear_extrude(height=tie_h)
                            dovetail_2d(clearance=0);

            inset = 0.08;
            rotate([0, 0, inset])
                rotate_extrude(angle=arc_deg - 2*inset, $fn=96) {
                    translate([R - rail_center_half, tie_h - 0.05]) rail_profile_2d();
                    translate([R + rail_center_half, tie_h - 0.05]) rail_profile_2d();
                }
        }
        translate([R, -0.01, -0.1])
            rotate([0, 0, 90])
                linear_extrude(height=tie_h + 0.2)
                    dovetail_2d(clearance=tol_snap);
    }
}

module track_curve_printable(R=curve_r_std, arc_deg=curve_ang_std) {
    rotate([0, 0, -arc_deg/2 + 90])
        translate([-R, 0, 0])
            track_curve_raw(R=R, arc_deg=arc_deg);
}

// --- End-of-Line Bumper Stop (snaps onto either end of straight track!) ---
// Print Qty 1 with female socket (Fenway +X end) and Qty 1 with male tab (Reservoir -X end)
module track_bumper_female() {
    difference() {
        union() {
            translate([0, -tie_w/2, 0]) cube([16.0, tie_w, tie_h]);
            // Short stub rails leading into classic MBTA steel buffer beam
            for (side = [-1, 1]) {
                translate([0.1, side * rail_center_half, tie_h - 0.05])
                    rotate([90, 0, 90])
                        linear_extrude(height=12.0)
                            rail_profile_2d();
                // Angled steel buffer A-frame legs
                hull() {
                    translate([4.5, side * rail_center_half - 1.1, tie_h]) cube([2.6, 2.2, 1.0]);
                    translate([11.0, side * rail_center_half - 1.1, rail_top_z + 7.5]) cube([2.8, 2.2, 3.0]);
                }
                hull() {
                    translate([13.2, side * rail_center_half - 1.1, tie_h]) cube([2.4, 2.2, 1.0]);
                    translate([11.0, side * rail_center_half - 1.1, rail_top_z + 7.5]) cube([2.8, 2.2, 3.0]);
                }
            }
            // Horizontal red/charcoal coupler-height impact beam
            translate([9.6, -12.5, rail_top_z + 6.5])
                cube([3.2, 25.0, 4.4]);
        }
        // Female dovetail socket at X=0
        translate([-0.01, 0, -0.1])
            linear_extrude(height=tie_h + 0.2)
                dovetail_2d(clearance=tol_snap);
    }
}

module track_bumper_male() {
    union() {
        translate([-16.0, -tie_w/2, 0]) cube([16.0, tie_w, tie_h]);
        // Male dovetail at X=0 pointing +X into first straight track
        linear_extrude(height=tie_h)
            dovetail_2d(clearance=0);
        for (side = [-1, 1]) {
            translate([-12.1, side * rail_center_half, tie_h - 0.05])
                rotate([90, 0, 90])
                    linear_extrude(height=12.0)
                        rail_profile_2d();
            hull() {
                translate([-7.1, side * rail_center_half - 1.1, tie_h]) cube([2.6, 2.2, 1.0]);
                translate([-13.8, side * rail_center_half - 1.1, rail_top_z + 7.5]) cube([2.8, 2.2, 3.0]);
            }
            hull() {
                translate([-15.6, side * rail_center_half - 1.1, tie_h]) cube([2.4, 2.2, 1.0]);
                translate([-13.8, side * rail_center_half - 1.1, rail_top_z + 7.5]) cube([2.8, 2.2, 3.0]);
            }
        }
        translate([-12.8, -12.5, rail_top_z + 6.5])
            cube([3.2, 25.0, 4.4]);
    }
}

// --- CLI Export Selector ---
part = "none";
if (part == "straight_135mm")   track_straight(straight_len);
if (part == "curve_R175_30deg") track_curve_printable(curve_r_std, curve_ang_std);
if (part == "bumper_fenway")    track_bumper_female();
if (part == "bumper_reservoir") translate([16.0, 0, 0]) track_bumper_male();
