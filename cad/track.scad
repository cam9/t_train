// =============================================================================
// Modular 1:64 S-Gauge (22.4mm) Printable Track System
// Fits Prusa MINI+ (180 x 180 mm bed), snap-fit dovetails, zero supports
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

// --- Helper: Rail Cross-Section (2D in Y-Z plane, extruded along track) ---
// Profile has slight wide foot for print adhesion + crisp top railhead
module rail_profile_2d() {
    foot_w = rail_w + 1.0;
    web_w  = rail_w - 0.5;
    head_w = rail_w;
    polygon([
        [-foot_w/2, 0],
        [ foot_w/2, 0],
        [ foot_w/2, 1.2],
        [ web_w/2,  2.0],
        [ web_w/2,  rail_h - 1.8],
        [ head_w/2, rail_h - 1.4],
        [ head_w/2, rail_h - 0.3],
        [ head_w/2 - 0.3, rail_h],
        [-head_w/2 + 0.3, rail_h],
        [-head_w/2, rail_h - 0.3],
        [-head_w/2, rail_h - 1.4],
        [-web_w/2,  rail_h - 1.8],
        [-web_w/2,  2.0],
        [-foot_w/2, 1.2]
    ]);
}

// --- Straight Track Segment (140 mm, X = 0..straight_len) ---
module track_straight(len=straight_len) {
    num_ties = round(len / 14.0);
    tie_pitch = len / num_ties;
    tie_len = 7.0;

    union() {
        // Continuous low ballast spine under rails (keeps ties rigid & flat on carpet!)
        for (side = [-1, 1]) {
            translate([0, side * rail_center_half - 3.0, 0])
                cube([len, 6.0, tie_h]);
        }
        // Center ballast strip (ties together ends + holds dovetails)
        translate([0, -7.5, 0])
            cube([len, 15.0, tie_h]);

        // Cross ties (realistic railroad sleeper spacing)
        for (i = [0 : num_ties - 1]) {
            tx = (i + 0.5) * tie_pitch;
            translate([tx - tie_len/2, -tie_w/2, 0])
                cube([tie_len, tie_w, tie_h]);
        }

        // End tie blocks (extra wide for clean dovetail joints)
        difference() {
            union() {
                translate([0, -tie_w/2, 0]) cube([11.0, tie_w, tie_h]);
                translate([len - 11.0, -tie_w/2, 0]) cube([11.0, tie_w, tie_h]);
                // Male dovetail at X = len
                translate([len, 0, 0])
                    linear_extrude(height=tie_h)
                        dovetail_2d(clearance=0);
            }
            // Female dovetail socket at X = 0
            translate([-0.01, 0, -0.1])
                linear_extrude(height=tie_h + 0.2)
                    dovetail_2d(clearance=tol_snap);
        }

        // Two extruded T-rails with slight chamfered ends for snag-free wheel joints
        for (side = [-1, 1]) {
            translate([0.15, side * rail_center_half, tie_h - 0.05])
                rotate([90, 0, 90])
                    linear_extrude(height=len - 0.3)
                        rail_profile_2d();
        }
    }
}

// --- Curved Track Segment (R = radius, angle = arc degrees) ---
// Centered on origin (0,0), spanning angle 0..arc_deg, then shifted for clean bed placement
module track_curve_raw(R=curve_r_std, arc_deg=curve_ang_std) {
    arc_len = R * arc_deg * PI / 180.0;
    num_ties = round(arc_len / 14.0);
    tie_ang = arc_deg / num_ties;
    tie_len = 7.0;

    difference() {
        union() {
            // Continuous ballast ribbons under rails & center spine
            rotate_extrude(angle=arc_deg, $fn=96) {
                translate([R - rail_center_half - 3.0, 0]) square([6.0, tie_h]);
                translate([R + rail_center_half - 3.0, 0]) square([6.0, tie_h]);
                translate([R - 7.5, 0]) square([15.0, tie_h]);
            }

            // Radial cross ties
            for (i = [0 : num_ties - 1]) {
                a = (i + 0.5) * tie_ang;
                rotate([0, 0, a])
                    translate([R - tie_w/2, -tie_len/2, 0])
                        cube([tie_w, tie_len, tie_h]);
            }

            // End tie blocks at angle=0 and angle=arc_deg
            rotate_extrude(angle=11.0 * 180 / (PI * R), $fn=24)
                translate([R - tie_w/2, 0]) square([tie_w, tie_h]);
            rotate([0, 0, arc_deg - 11.0 * 180 / (PI * R)])
                rotate_extrude(angle=11.0 * 180 / (PI * R), $fn=24)
                    translate([R - tie_w/2, 0]) square([tie_w, tie_h]);

            // Male dovetail at angle = arc_deg (pointing tangentially in +angle direction)
            rotate([0, 0, arc_deg])
                translate([R, 0, 0])
                    rotate([0, 0, 90])
                        linear_extrude(height=tie_h)
                            dovetail_2d(clearance=0);

            // Two curved T-rails (inset 0.08 deg each end for flush non-binding joints)
            inset = 0.08;
            rotate([0, 0, inset])
                rotate_extrude(angle=arc_deg - 2*inset, $fn=96) {
                    translate([R - rail_center_half, tie_h - 0.05]) rail_profile_2d();
                    translate([R + rail_center_half, tie_h - 0.05]) rail_profile_2d();
                }
        }

        // Female dovetail socket at angle = 0 (entering from -Y into +Y)
        translate([R, -0.01, -0.1])
            rotate([0, 0, 90])
                linear_extrude(height=tie_h + 0.2)
                    dovetail_2d(clearance=tol_snap);
    }
}

// Centered nicely on X-Y bed for slicing (bounding box ~145 x 55 mm for R250 30deg)
module track_curve_printable(R=curve_r_std, arc_deg=curve_ang_std) {
    rotate([0, 0, -arc_deg/2 + 90])
        translate([-R, 0, 0])
            track_curve_raw(R=R, arc_deg=arc_deg);
}

// --- Optional End Bumper / Station Stop (for tabletop shelf display!) ---
module track_bumper() {
    union() {
        track_straight(len=45.0);
        // Bumper block at X = 38mm
        translate([34.0, -rail_center_half - 3.5, tie_h])
            cube([6.0, 2 * (rail_center_half + 3.5), rail_h + 10.0]);
        // Yellow/red buffer beam facing incoming train
        translate([31.0, -15.0, tie_h + rail_h + 4.0])
            cube([3.5, 30.0, 5.0]);
    }
}

// --- CLI Export Selector ---
part = "none";
if (part == "straight_140mm")     track_straight(straight_len);
if (part == "curve_R250_30deg")   track_curve_printable(curve_r_std, curve_ang_std);
if (part == "curve_R360_225deg")  track_curve_printable(curve_r_large, curve_ang_large);
if (part == "bumper_stop")        track_bumper();
