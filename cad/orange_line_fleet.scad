// =============================================================================
// MBTA Orange Line Historical Fleet — All 3 Eras in 1:87 HO Scale (v2.0)
//   3RD-RAIL ONLY HEAVY RAIL (NO PANTOGRAPHS!)
//   Two-half interlocking bulkhead split -> EVERY piece <= 125 mm on Prusa MINI+!
//
//   - Era 1: 01100 Series (Pullman-Standard #11, 1957-1981, #01100)
//            192.7 x 32.7 x 41.4 mm (2 interlocking 96.35 mm halves)
//            Exact door spacing (X = 0, +-65 mm -> 3 center windows + standee
//            transom bars + narrow end bay + cab window), widened 7.2x6.5 mm
//            front cab windows, brow markers directly over cab windows, full
//            ribbed anti-climber + WABCO coupler, curved-top lattice safety
//            gates, roof drip rails, 5 centerline vent cowls, grey bottom sill!
//   - Era 2: 01200 Series (Hawker Siddeley #12, 1980-2022, #01200)
//            227.7 x 32.4 x 44.4 mm (2 interlocking 113.85 mm halves)
//            Exact 1-D-2-D-2-D-1 window/door rhythm (doors at X = 0, +-86 mm,
//            24.5x10.5 mm panoramic center windows w/ black gaskets), deepened
//            arched grey roof brow (+2.5 mm) w/ centered OAK GROVE sign,
//            O2.6 mm red brow markers & O1.2 mm horn port, tall 8.0x11.5 mm
//            cab windows, stainless bumper cages w/ flush silver lamp plates,
//            full ribbed anti-climber + WABCO coupler w/ twin contact drums!
//   - Era 3: 01400 Series (CRRC #14, 2019-Present, #1458)
//            227.7 x 32.4 x 42.0 mm (2 interlocking 113.85 mm halves)
//            Exact 1-D-2-D-2-D-1 window/door rhythm (doors at X = 0, +-86 mm,
//            unbroken sleek black window band w/ tiny amber door-status LEDs),
//            longitudinally corrugated stainless roof (0.35 mm ribs @ 1.2 mm)
//            w/ 2 flush metallic-framed dark louvered HVAC bays at X = +-52 mm,
//            stepped stainless bumper cages trimmed below lower triple-red LEDs,
//            orange U-arch lower corner tabs tucked 3.5 mm under projector LEDs,
//            full ribbed anti-climber, WABCO coupler & hanging U-stirrups!
//
// Compatibility & Printability:
//   - True 1:87 HO Gauge (16.5 mm track, rail_top_z = 7.4 mm, axle_z = 5.8 mm)
//   - Shared GW1812-N20 Powered Bogie + Trailing Bogie mounting interface
//   - Snap-fit interlocking color lips: ol_tol_snap = 0.25 mm
//   - Zero-support print orientation (all parts pre-oriented flat on Z = 0)
//   - Unmistakably marked by era: embossed chassis underframe + trackside plaque!
// =============================================================================

include <params.scad>;
use <chassis_and_bogies.scad>;

$fn = 36;

// --- Shared Orange Line Fleet Constants ---
ol_tol_snap = 0.25;  // Interlocking color-band snap-fit tolerance (mm)
ol_lip_h    = 1.25;  // Interlocking registration ridge height
ol_wall     = 1.55;  // Crisp 3-4 perimeter PLA shell wall thickness
ol_deck_t   = 1.80;  // Rigid HO chassis deck thickness

// --- Era 1: 01100 Series (Pullman-Standard #11, 1957-1981, #01100) ---
ol1_l        = 192.7;
ol1_half_l   = ol1_l / 2;   // 96.35 mm
ol1_w        = 32.7;
ol1_w_roof   = 32.3;
ol1_nose_r   = 1.2;
ol1_z_bot    = 7.4;
ol1_z_deck   = 9.2;
ol1_z_belt   = 19.8;        // Burnt-orange lower sides (w/ 1.5mm grey bottom sill) -> Grey upper
ol1_z_cant   = 32.6;        // Grey upper band -> Smooth semicircular arched silver roof
ol1_z_roof   = 41.4;        // Crown of semicircular arched roof (8.8 mm rise)
ol1_bogie_x  = 58.0;
ol1_front_t  = 2.6;

// --- Era 2: 01200 Series (Hawker Siddeley #12, 1980-2022, #01200) ---
// Proportions: ~22% deepened grey arched brow | ~40% tall white cab band | ~38% bright orange + fluted skirt
ol2_l        = 227.7;
ol2_half_l   = ol2_l / 2;   // 113.85 mm
ol2_w        = 32.4;
ol2_w_roof   = 31.8;
ol2_nose_r   = 1.8;
ol2_z_bot    = 7.4;
ol2_z_deck   = 9.2;
ol2_z_skirt  = 10.6;        // Horizontally fluted corrugated lower stainless skirt
ol2_z_belt   = 21.0;        // Bright orange wrap (~37% total body height 7.4..21.0 = 13.6 mm)
ol2_z_cant   = 35.8;        // Tall white upper window band (~40% = 14.8 mm -> 11.5mm tall cab windows!)
ol2_z_roof   = 44.4;        // Deepened smooth-arched grey roof & brow (+2.5mm -> 8.6mm arch = ~23%!)
ol2_bogie_x  = 72.0;

// --- Era 3: 01400 Series (CRRC #14, 2019-Present, #1458) ---
ol3_l         = 227.7;
ol3_half_l    = ol3_l / 2;  // 113.85 mm
ol3_w         = 32.4;
ol3_w_roof    = 31.4;
ol3_nose_r    = 2.2;
ol3_z_bot     = 7.4;
ol3_z_deck    = 9.2;
ol3_z_stripe0 = 13.2;       // Brushed stainless lower skirt -> Vibrant orange waist stripe
ol3_z_stripe1 = 19.2;       // Vibrant orange waist stripe -> Unbroken gloss-black window band
ol3_z_cant    = 34.4;       // Gloss-black window band -> Corrugated stainless roof
ol3_z_roof    = 42.0;       // Crown of longitudinally corrugated stainless roof
ol3_bogie_x   = 72.0;
ol3_front_t   = 3.4;


// =============================================================================
// SHARED GEOMETRY HELPERS (100% Watertight, Zero Coplanar Overlaps)
// =============================================================================

// 2D Half-Car Plan: X = 0 (flush center bulkhead seam) .. X = l (rounded nose), Y = -w/2 .. +w/2
module ol_half_plan_2d(l, w, r=1.8) {
    hw = w / 2;
    rr = min(r, hw - 0.15, l - 0.3);
    hull() {
        translate([0, -hw]) square([l - rr, w]);
        translate([l - rr, -(hw - rr)]) circle(r=rr);
        translate([l - rr,  (hw - rr)]) circle(r=rr);
    }
}

// Hollow lofted half-car shell band from z0..z1 (open at X=0 center joint)
module ol_half_band_hollow(z0, z1, l0, l1, w0, w1, r0, r1, wall=ol_wall) {
    difference() {
        hull() {
            translate([0, 0, z0])
                linear_extrude(0.06) ol_half_plan_2d(l0, w0, r0);
            translate([0, 0, z1 - 0.06])
                linear_extrude(0.06) ol_half_plan_2d(l1, w1, r1);
        }
        hull() {
            translate([-1.2, 0, z0 - 0.6])
                linear_extrude(0.06)
                    ol_half_plan_2d(l0 - wall + 1.2, w0 - 2*wall, max(0.6, r0 - wall*0.7));
            translate([-1.2, 0, z1 + 0.6])
                linear_extrude(0.06)
                    ol_half_plan_2d(l1 - wall + 1.2, w1 - 2*wall, max(0.6, r1 - wall*0.7));
        }
    }
}

// Hollow open-both-ends side-only channel (X = 0 .. l, open at X=0 AND X=l for flat front plate!)
module ol_half_sides_only(z0, z1, l, w0, w1, wall=ol_wall) {
    difference() {
        hull() {
            translate([0, -w0/2, z0]) cube([l, w0, 0.06]);
            translate([0, -w1/2, z1 - 0.06]) cube([l, w1, 0.06]);
        }
        hull() {
            translate([-1.0, -(w0/2 - wall), z0 - 0.6]) cube([l + 2.0, w0 - 2*wall, 0.06]);
            translate([-1.0, -(w1/2 - wall), z1 + 0.6]) cube([l + 2.0, w1 - 2*wall, 0.06]);
        }
    }
}

// Half-Car Perimeter Snap-Fit Lip Ring (cl = 0 male ridge, cl = ol_tol_snap female groove)
module ol_half_lip_ring(l, w, r, h=ol_lip_h, cl=0, wall=ol_wall, open_nose=false) {
    mid_in = wall * 0.5;
    half_t = 0.34;
    if (open_nose) {
        for (sy = [-1, 1]) {
            y_mid = sy * (w/2 - mid_in);
            translate([0.2, y_mid - (half_t + cl), 0])
                cube([l - 0.6, 2*(half_t + cl), h]);
        }
    } else {
        ol = l - (mid_in - half_t) + cl;
        il = l - (mid_in + half_t) - cl;
        ow = w - 2*(mid_in - half_t) + 2*cl;
        iw = w - 2*(mid_in + half_t) - 2*cl;
        difference() {
            linear_extrude(h) ol_half_plan_2d(ol, ow, max(0.7, r - 0.4));
            translate([-1.0, 0, -0.4])
                linear_extrude(h + 0.8) ol_half_plan_2d(il + 1.0, iw, max(0.5, r - 1.1));
        }
    }
}

// Asymmetric +Y Internal Center Alignment Tongue at X = 0
module ol_center_tongue(w, z0, h, wall=ol_wall) {
    y_inner = w/2 - wall;
    translate([-3.0, y_inner - 1.35, z0])
        cube([6.0, 1.20, h]);
    translate([0.0, y_inner - 1.35, z0])
        cube([3.2, 1.55, h]);
}

// Raised embossed MBTA (T) Roundel Medallion (oriented along +Y outward face, crossbar at +Z TOP!)
module ol_mbta_t_roundel_y(d=4.6, relief=0.50) {
    rotate([-90, 0, 0]) {
        translate([0, 0, -0.35]) cylinder(d=d, h=0.35 + relief * 0.45, $fn=28);
        difference() {
            cylinder(d=d, h=relief, $fn=28);
            translate([0, 0, -0.2]) cylinder(d=d - 0.85, h=relief + 0.5, $fn=24);
        }
        translate([0, -d*0.16, relief * 0.5])
            cube([d * 0.56, d * 0.17, relief], center=true);
        translate([0,  d*0.09, relief * 0.5])
            cube([d * 0.18, d * 0.50, relief], center=true);
    }
}

// Raised embossed MBTA (T) Roundel Medallion (oriented along +X outward front face, crossbar at +Z TOP!)
module ol_mbta_t_roundel_x(d=4.6, relief=0.55) {
    rotate([90, 0, 90]) {
        translate([0, 0, -0.35]) cylinder(d=d, h=0.35 + relief * 0.45, $fn=28);
        difference() {
            cylinder(d=d, h=relief, $fn=28);
            translate([0, 0, -0.2]) cylinder(d=d - 0.85, h=relief + 0.5, $fn=24);
        }
        translate([0,  d*0.16, relief * 0.5])
            cube([d * 0.56, d * 0.17, relief], center=true);
        translate([0, -d*0.09, relief * 0.5])
            cube([d * 0.18, d * 0.50, relief], center=true);
    }
}

// Detailed Heavy-Rail WABCO Electric Subway Coupler Assembly (bottom flush at z_base -> 0 supports!)
// Includes optional twin electrical contact drum boxes (+-3.2 mm) & full-width ribbed anti-climber bar!
module ol_wabco_coupler_end(x_end, car_w, z_base, dir=1, has_contact_drums=true, has_anticlimber=true) {
    // Anchor stem overlapping chassis deck cleanly
    translate([dir > 0 ? x_end - 2.0 : x_end - 4.5, -2.8, z_base])
        cube([6.5, 5.6, 2.2]);
    // Main WABCO coupler knuckle head block (protrudes ~4.5 mm proud of car end!)
    translate([dir > 0 ? x_end + 1.8 : x_end - 6.6, -2.4, z_base])
        cube([4.8, 4.8, 2.5]);
    // Coupler face centering horn boss
    translate([dir > 0 ? x_end + 6.2 : x_end - 7.4, -1.2, z_base + 0.3])
        cube([1.2, 2.4, 1.8]);
    // Twin Electrical Contact Drum Boxes flanking WABCO head (+-3.2 mm)
    if (has_contact_drums) {
        for (sy = [-1, 1]) {
            translate([dir > 0 ? x_end + 2.4 : x_end - 5.6, sy * 3.2 - 1.05, z_base])
                cube([3.2, 2.1, 2.2]);
        }
    }
    // Full-Width Dark-Grey Ribbed Anti-Climber Bumper Sill Bar (car_w x 1.8 x 1.5 mm!)
    if (has_anticlimber) {
        translate([dir > 0 ? x_end - 0.2 : x_end - 1.6, -car_w/2, z_base])
            cube([1.8, car_w, 1.5]);
        for (rz = [z_base + 0.25, z_base + 0.90]) {
            translate([dir > 0 ? x_end + 1.45 : x_end - 1.95, -car_w/2 + 0.6, rz])
                cube([0.50, car_w - 1.2, 0.38]);
        }
    }
}

// =============================================================================
// SHARED 2-PIECE INTERLOCKING HO CHASSIS (Chassis A Front + Chassis B Rear)
//   - Both halves <= 125 mm -> 100% Prusa MINI+ printable, ZERO supports!
//   - Shared GW1812-N20 Powered Bogie (+X) + Trailing Bogie (-X) interface
//   - Crisp 2-line embossed era identification recessed 0.55 mm into flat belly!
// =============================================================================
module ol_ho_chassis_a(half_l, car_w, z_deck, bogie_x, wall, under_line1, under_line2, has_contact_drums=true) {
    inner_l = half_l - wall - ol_tol_snap - 1.2;
    inner_w = car_w - 2*wall - 2*ol_tol_snap;
    dt      = ol_deck_t;
    z_base  = z_deck - dt;

    difference() {
        union() {
            // Main rigid HO front floor plate (X = 0 .. inner_l)
            translate([0, 0, z_base])
                linear_extrude(dt) ol_half_plan_2d(inner_l, inner_w, 1.4);

            // Side longitudinal stiffening walls
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? inner_w/2 - 1.5 : -inner_w/2, z_deck - 0.1])
                    cube([inner_l - 4.0, 1.5, 3.0]);
            }

            // Male interlocking dovetail tab at X = 0 (locks Chassis A + B into rigid HO frame!)
            translate([-5.5, -6.4, z_base])
                cube([6.0, 12.8, dt + 2.0]);

            // Front Powered Bogie (+X) Overhead Pivot Crossbar (clears GW1812-N20 gearbox at Z=14.2!)
            for (sy = [-1, 1]) {
                translate([bogie_x - 3.6, sy > 0 ? inner_w/2 - 2.2 : -inner_w/2, z_deck - 0.1])
                    cube([7.2, 2.2, 7.6]);
            }
            translate([bogie_x - 3.6, -inner_w/2, 14.2])
                cube([7.2, inner_w, 2.5]);
            translate([bogie_x, 0, 14.0])
                cylinder(d=8.8, h=2.9, $fn=24);

            // Slim LiPo Battery Tray (X = 4 .. bogie_x - 24)
            tray_l = max(18.0, bogie_x - 28.0);
            for (sy = [-1, 1]) {
                translate([4.0, sy > 0 ? 8.8 : -10.1, z_deck - 0.1])
                    cube([tray_l, 1.3, 3.6]);
            }

            // Front WABCO Electric Subway Coupler + Full-Width Ribbed Anti-Climber Bumper Sill!
            translate([inner_l - 1.5, -5.0, z_base])
                cube([half_l - inner_l + 1.5, 10.0, dt]);
            ol_wabco_coupler_end(half_l - 0.2, car_w, z_base, dir=1, has_contact_drums=has_contact_drums, has_anticlimber=true);
        }

        // Front Powered Bogie GW1812-N20 Gearbox & Wheel Cutout
        translate([bogie_x - 23.0, -11.3, z_base - 1.0])
            cube([43.0, 22.6, 7.2]);
        translate([bogie_x, 0, 13.0])
            cylinder(d=3.3, h=5.0, $fn=20);

        // M3 bolt hole locking center joint tongue to Chassis B
        translate([-2.6, 0, z_base - 1.0])
            cylinder(d=3.2, h=8.0, $fn=18);

        // M2.5 Body-Shell Retention Screw Clearance Holes (near front & center)
        for (mx = [12.0, inner_l - 7.5]) {
            for (my = [-(inner_w/2 - 3.6), (inner_w/2 - 3.6)]) {
                translate([mx, my, z_base - 1.0])
                    cylinder(d=2.7, h=5.5, $fn=16);
            }
        }

        // Secondary Embossed Underframe Stamp on Chassis A flat belly
        stamp_x = (4.0 + bogie_x - 24.0) / 2;
        translate([stamp_x, 2.2, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line1, size=2.2, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
        translate([stamp_x, -2.2, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line2, size=2.0, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
    }
}

module ol_ho_chassis_b(half_l, car_w, z_deck, bogie_x, wall, under_line1, under_line2, has_contact_drums=true) {
    inner_l = half_l - wall - ol_tol_snap - 1.2;
    inner_w = car_w - 2*wall - 2*ol_tol_snap;
    dt      = ol_deck_t;
    z_base  = z_deck - dt;

    difference() {
        union() {
            // Main rigid HO rear floor plate (X = -inner_l .. 0)
            translate([0, 0, z_base])
                rotate([0, 0, 180])
                    linear_extrude(dt) ol_half_plan_2d(inner_l, inner_w, 1.4);

            // Side longitudinal stiffening walls
            for (sy = [-1, 1]) {
                translate([-(inner_l - 4.0), sy > 0 ? inner_w/2 - 1.5 : -inner_w/2, z_deck - 0.1])
                    cube([inner_l - 4.0, 1.5, 3.0]);
            }

            // Rear Trailing Bogie (-X) Pivot Boss
            translate([-bogie_x, 0, z_base])
                cylinder(d=10.2, h=dt + 2.0, $fn=24);

            // QT Py + DRV8833 Electronics Tray Rails
            elec_l = max(24.0, bogie_x - 27.0);
            for (sy = [-1, 1]) {
                translate([-8.0 - elec_l, sy > 0 ? 9.0 : -10.3, z_deck - 0.1])
                    cube([elec_l, 1.3, 3.6]);
            }

            // Rear WABCO Electric Subway Coupler + Full-Width Ribbed Anti-Climber Bumper Sill!
            translate([-half_l, -5.0, z_base])
                cube([half_l - inner_l + 1.5, 10.0, dt]);
            ol_wabco_coupler_end(-(half_l - 0.2), car_w, z_base, dir=-1, has_contact_drums=has_contact_drums, has_anticlimber=true);
        }

        // Female pocket at X = 0 accepting Chassis A male dovetail tab!
        translate([-5.8, -6.7, z_base - 0.2])
            cube([6.2, 13.4, dt + 2.6]);
        translate([-2.6, 0, z_base - 1.0])
            cylinder(d=3.2, h=8.0, $fn=18);

        // Rear Trailing Bogie Wheel Clearance Slots + M3 Kingpin Bore
        translate([-bogie_x, 0, z_base - 1.0])
            cylinder(d=3.3, h=6.5, $fn=20);
        for (sy = [-1, 1]) {
            translate([-bogie_x - 17.0, sy > 0 ? 7.1 : -11.4, z_base - 1.0])
                cube([34.0, 4.3, 3.8]);
        }

        // M2.5 Body-Shell Retention Screw Clearance Holes
        for (mx = [-12.0, -(inner_l - 7.5)]) {
            for (my = [-(inner_w/2 - 3.6), (inner_w/2 - 3.6)]) {
                translate([mx, my, z_base - 1.0])
                    cylinder(d=2.7, h=5.5, $fn=16);
            }
        }

        // Primary Embossed (Recessed 0.55 mm) 2-Line Underframe Era Identification Stamp!
        stamp_x = (-8.0 + (-bogie_x + 17.0)) / 2;
        translate([stamp_x, 2.4, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line1, size=2.4, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
        translate([stamp_x, -2.4, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line2, size=2.2, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
    }
}

// Shared Snap-On HO Trackside Museum Display Plaque (Zero-Support 32-deg Lectern!)
module ol_era_plaque_text(line1, line2, line3) {
    pw       = 74.0;
    pd       = 21.0;
    top_flat = 2.6;
    ph_front = 3.4;
    ph_back  = 14.8;
    run_y    = pd - top_flat;
    rise_z   = ph_back - ph_front;
    ang      = atan2(rise_z, run_y);
    face_len = sqrt(run_y*run_y + rise_z*rise_z);

    translate([0, 0, ph_front])
        rotate([ang, 0, 0]) {
            // Raised rectangular museum frame border
            difference() {
                translate([-pw/2 + 1.4, 1.2, -0.35])
                    cube([pw - 2.8, face_len - 2.4, 1.15]);
                translate([-pw/2 + 2.6, 2.4, -0.45])
                    cube([pw - 5.2, face_len - 4.8, 1.6]);
            }
            // Mini raised MBTA (T) roundel on left side of plaque (crossbar at top +Y!)
            translate([-pw/2 + 8.8, face_len * 0.50, -0.35]) {
                difference() {
                    cylinder(d=9.6, h=1.15, $fn=28);
                    translate([0, 0, 0.25]) cylinder(d=7.7, h=1.1, $fn=24);
                }
                translate([0,  1.5, 0.58]) cube([5.4, 1.5, 1.15], center=true);
                translate([0, -0.9, 0.58]) cube([1.6, 4.6, 1.15], center=true);
            }
            // Raised crisp 3-line era text (0.85 mm proud of sloped face!)
            translate([5.8, face_len * 0.76, -0.30])
                linear_extrude(1.15)
                    text(line1, size=2.95, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
            translate([5.8, face_len * 0.50, -0.30])
                linear_extrude(1.15)
                    text(line2, size=2.75, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
            translate([5.8, face_len * 0.24, -0.30])
                linear_extrude(1.15)
                    text(line3, size=2.05, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
        }
}

module ol_era_plaque(line1, line2, line3) {
    pw       = 74.0;
    pd       = 21.0;
    top_flat = 2.6;
    ph_front = 3.4;
    ph_back  = 14.8;

    union() {
        hull() {
            translate([-pw/2, 0, 0]) cube([pw, pd, ph_front]);
            translate([-pw/2, pd - top_flat, 0]) cube([pw, top_flat, ph_back]);
        }
        translate([-16.0, pd - 0.5, 0]) cube([32.0, 5.5, 1.4]);
        translate([-12.0, pd + 3.6, 1.2]) cube([24.0, 1.4, 1.1]);
        ol_era_plaque_text(line1, line2, line3);
    }
}


// =============================================================================
// =============================================================================
// SECTION A — ERA 1: 01100 SERIES (PULLMAN-STANDARD #11, 1957-1981, #01100)
// Dimensions: 192.7 x 32.7 x 41.4 mm (2 interlocking 96.35 mm halves!)
// =============================================================================
// =============================================================================

// Helper: Era 1 Smooth Semicircular Arched Roof 2D Profile (pure smooth barrel arch, zero duplicate vertices!)
module ol1_roof_profile_2d(w=ol1_w_roof, h=(ol1_z_roof - ol1_z_cant), inset=0) {
    hw = w/2 - inset;
    hh = h - inset;
    pts = [for (i = [0 : 24])
        let(a = 180 - i * (180 / 24))
        [hw * cos(a), hh * sin(a)]
    ];
    polygon(points=pts);
}

// 1A. Era 1 Black Interlocking Chassis Halves (A = Powered Front, B = Trailing Rear)
module orange_era1_chassis_a_black() {
    ol_ho_chassis_a(
        half_l=ol1_half_l, car_w=ol1_w, z_deck=ol1_z_deck, bogie_x=ol1_bogie_x,
        wall=ol_wall, under_line1="ORANGE ERA 1", under_line2="01100 PULLMAN",
        has_contact_drums=false
    );
}

module orange_era1_chassis_b_black() {
    ol_ho_chassis_b(
        half_l=ol1_half_l, car_w=ol1_w, z_deck=ol1_z_deck, bogie_x=ol1_bogie_x,
        wall=ol_wall, under_line1="ORANGE ERA 1", under_line2="01100 1957-81",
        has_contact_drums=false
    );
}

// 1B. Era 1 Burnt-Orange Lower Side Shell Half (Print Qty 2 -> 192.7 mm car!)
module orange_era1_lower_orange_half() {
    body_l = ol1_half_l - ol1_front_t; // 93.75 mm
    difference() {
        union() {
            // Hollow burnt-orange lower side panels (Z = 7.4 .. 19.8)
            ol_half_sides_only(ol1_z_bot, ol1_z_belt, body_l, ol1_w, ol1_w, ol_wall);

            // Upper beltline rail + 1.5mm bottom skirt/sill trim step + vertical steel panel seams!
            for (sy = [-1, 1]) {
                // Upper beltline rail
                translate([0, sy > 0 ? ol1_w/2 - 0.1 : -ol1_w/2 - 0.35, ol1_z_belt - 0.90])
                    cube([body_l, 0.45, 0.90]);
                // 1.5 mm tall bottom skirt/sill strip proud trim bead (painted/rendered industrial grey!)
                translate([0, sy > 0 ? ol1_w/2 - 0.1 : -ol1_w/2 - 0.32, ol1_z_bot])
                    cube([body_l, 0.42, 1.50]);
                // Classic 1957 Pullman vertical steel sheet seam ribs (aligned to X = +-65mm door rhythm!)
                for (rx = [24.2, 40.8, 83.2]) {
                    translate([rx - 0.2, sy > 0 ? ol1_w/2 - 0.08 : -ol1_w/2 - 0.22, ol1_z_bot + 1.50])
                        cube([0.40, 0.30, ol1_z_belt - ol1_z_bot - 2.35]);
                }
                // Raised MBTA (T) roundel medallion centered in mid-bay (X = 32.5)
                translate([32.5, sy * (ol1_w/2), (ol1_z_bot + ol1_z_belt)/2 + 0.4])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        ol_mbta_t_roundel_y(d=5.2, relief=0.52);
            }

            // Interlocking top snap-fit ridges (accepting orange_era1_upper_grey_half!)
            translate([0, 0, ol1_z_belt - 0.08])
                ol_half_lip_ring(body_l, ol1_w, ol1_nose_r, ol_lip_h + 0.08, 0, ol_wall, open_nose=true);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol1_w, ol1_z_bot, ol1_z_belt - ol1_z_bot - 0.4, ol_wall);

            // Internal M2.5 chassis retention bosses (connected to inner side walls)
            for (mx = [12.0, body_l - 6.0]) {
                for (my = [-(ol1_w/2 - ol_wall - ol_tol_snap - 3.6), (ol1_w/2 - ol_wall - ol_tol_snap - 3.6)]) {
                    translate([mx, my, ol1_z_bot])
                        cylinder(d=4.8, h=3.6, $fn=18);
                    translate([mx - 2.0, my > 0 ? my : my - 4.2, ol1_z_bot])
                        cube([4.0, 4.2, 3.6]);
                }
            }
        }

        // Bogie wheel-swing relief notch around X = 58.0 mm
        translate([ol1_bogie_x - 16.5, -ol1_w/2 - 1.5, ol1_z_bot - 0.5])
            cube([33.0, ol1_w + 3.0, 2.3]);

        // 3 Door Pairs/Side vertical parting grooves (center door X=0..6.8, outer door at X=65 -> 58.2..71.8!)
        for (sy = [-1, 1]) {
            for (dx = [0.2, 6.8, 58.2, 65.0, 71.8]) {
                translate([dx - 0.2, sy > 0 ? ol1_w/2 - 0.35 : -ol1_w/2 - 0.35, ol1_z_bot + 1.4])
                    cube([0.4, 0.7, ol1_z_belt - ol1_z_bot - 1.5]);
            }
        }

        // M2.5 self-tapping pilot holes
        for (mx = [12.0, body_l - 6.0]) {
            for (my = [-(ol1_w/2 - ol_wall - ol_tol_snap - 3.6), (ol1_w/2 - ol_wall - ol_tol_snap - 3.6)]) {
                translate([mx, my, ol1_z_bot - 0.5])
                    cylinder(d=2.25, h=4.5, $fn=16);
            }
        }
    }
}

// 1C. Era 1 Industrial-Grey Upper Window Band Half (Print Qty 2!)
//     v2: Outer doors at X = +-65 mm, 3 center passenger windows (~13.4 mm W, R=1.0) w/ 0.6 mm standee transom bars,
//         + 1 narrow end bay + 1 cab side window!
module orange_era1_upper_grey_half() {
    body_l = ol1_half_l - ol1_front_t; // 93.75 mm
    z_win  = (ol1_z_belt + ol1_z_cant) / 2 + 0.1; // 26.3 mm
    // Window total H = 8.4 mm (z = 22.1 .. 30.5). Standee transom bar 0.6 mm tall, 2.4 mm below top (z = 27.5 .. 28.1)!
    z_upper_mid = 29.3; // Upper standee transom glass: 28.1 .. 30.5 (H = 2.4 mm)
    z_lower_mid = 24.8; // Lower main sash glass:       22.1 .. 27.5 (H = 5.4 mm)

    difference() {
        union() {
            // Hollow grey upper window walls (Z = 19.8 .. 32.6)
            ol_half_sides_only(ol1_z_belt, ol1_z_cant, body_l, ol1_w, ol1_w_roof, ol_wall);

            // Top snap-fit ridge into semicircular silver roof
            translate([0, 0, ol1_z_cant - 0.08])
                ol_half_lip_ring(body_l, ol1_w_roof, ol1_nose_r, ol_lip_h + 0.08, 0, ol_wall, open_nose=true);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol1_w, ol1_z_belt, ol1_z_cant - ol1_z_belt - 0.4, ol_wall);

            // Crisp longitudinal eaves bead along both sides
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? ol1_w_roof/2 - 0.1 : -ol1_w_roof/2 - 0.30, ol1_z_cant - 0.75])
                    cube([body_l, 0.40, 0.75]);
            }
        }

        // Bottom female snap groove clicking over burnt-orange lower shell
        translate([0, 0, ol1_z_belt - 0.15])
            ol_half_lip_ring(body_l + 0.5, ol1_w, ol1_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall, open_nose=true);

        // 3 Side Sliding Door Pairs/Car (Center door X = 0..6.8; Outer door centered at X = 65 -> 58.2..71.8!)
        for (sy = [-1, 1]) {
            for (dx = [0.2, 6.8, 58.2, 65.0, 71.8]) {
                translate([dx - 0.22, sy > 0 ? ol1_w/2 - 0.40 : -ol1_w/2 - 0.40, ol1_z_belt + 0.4])
                    cube([0.44, 0.80, ol1_z_cant - ol1_z_belt - 1.2]);
            }
            // Tall narrow sliding door windows (center leaf X=3.4; outer leaves X=61.6 & 68.4)
            for (dwx = [3.4, 61.6, 68.4]) {
                translate([dwx, sy * (ol1_w/2), z_win + 0.2])
                    rotate([90, 0, 0])
                        linear_extrude(6.0, center=true)
                            offset(r=0.75) square([4.2 - 1.5, 8.8 - 1.5], center=true);
            }

            // 3 Center Passenger Windows (~13.4 mm W, R=1.0) + 1 Narrow End Bay (8.2 mm W) + 1 Cab Window (7.4 mm W)
            // Each cut as lower main sash + upper standee transom opening, leaving a solid 0.6 mm standee transom bar!
            for (wspec = [
                [16.0, 13.4], [32.5, 13.4], [49.0, 13.4],  // 3 wide center passenger windows
                [77.8,  7.8], [87.8,  7.4]                 // narrow end bay + cab side window
            ]) {
                // Lower main passenger sash cutout (Z = 22.1 .. 27.5)
                translate([wspec[0], sy * (ol1_w/2), z_lower_mid])
                    rotate([90, 0, 0])
                        linear_extrude(6.0, center=true)
                            offset(r=0.95) square([wspec[1] - 1.9, 5.4 - 1.9], center=true);
                // Upper standee transom glass cutout (Z = 28.1 .. 30.5 -> solid 0.6mm transom bar between!)
                translate([wspec[0], sy * (ol1_w/2), z_upper_mid])
                    rotate([90, 0, 0])
                        linear_extrude(6.0, center=true)
                            offset(r=0.65) square([wspec[1] - 1.3, 2.4 - 1.3], center=true);
            }
        }
    }
}

// 1D. Era 1 Smooth Semicircular Arched Metallic Roof Half (NO Pantograph! Print Qty 2!)
//     v2: 0.5 mm proud longitudinal rain drip rails, softened roof seams (<=0.18 mm), 5 centerline O4.5x1.0mm vent cowls!
module orange_era1_roof_silver_half() {
    body_l = ol1_half_l - ol1_front_t; // 93.75 mm
    roof_h = ol1_z_roof - ol1_z_cant;  // 8.8 mm

    difference() {
        union() {
            // Smooth semicircular arched hollow barrel roof (Z = 32.6 .. 41.4)
            difference() {
                translate([0, 0, ol1_z_cant])
                    rotate([90, 0, 90])
                        linear_extrude(body_l)
                            ol1_roof_profile_2d(ol1_w_roof, roof_h, inset=0);
                translate([-1.0, 0, ol1_z_cant - 0.3])
                    rotate([90, 0, 90])
                        linear_extrude(body_l + 2.0)
                            ol1_roof_profile_2d(ol1_w_roof, roof_h, inset=1.75);
            }

            // Crisp 0.5 mm proud longitudinal rain-gutter drip rails along BOTH roof eaves!
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? ol1_w_roof/2 - 0.15 : -ol1_w_roof/2 - 0.50, ol1_z_cant])
                    cube([body_l, 0.65, 0.85]);
            }

            // Ultra-subtle transverse steel sheet seams (<= 0.18 mm relief, clean smooth arch!)
            for (rx = [32.0, 65.0]) {
                translate([rx - 0.25, 0, ol1_z_cant])
                    rotate([90, 0, 90])
                        linear_extrude(0.5)
                            ol1_roof_profile_2d(ol1_w_roof + 0.18, roof_h + 0.16, inset=0);
            }

            // 5 Enlarged Centerline Pullman Roof Vent Cowls across full car (O4.5 x 1.0 mm each!)
            // Full cowls at X = 36.0 & 72.0 mm + clean half-cowl at X = 0 (mates w/ second half -> 5 total!)
            for (vx = [36.0, 72.0]) {
                translate([vx, 0, ol1_z_roof - 0.35])
                    cylinder(d1=4.8, d2=4.4, h=1.35, $fn=24);
            }
            intersection() {
                translate([0, 0, ol1_z_roof - 0.35])
                    cylinder(d1=4.8, d2=4.4, h=1.35, $fn=24);
                translate([0, -5.0, ol1_z_roof - 1.0])
                    cube([5.0, 10.0, 4.0]);
            }

            // Internal center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol1_w_roof, ol1_z_cant, 3.2, ol_wall);
        }

        // Bottom female snap groove clicking over grey upper band
        translate([0, 0, ol1_z_cant - 0.15])
            ol_half_lip_ring(body_l + 0.5, ol1_w_roof, ol1_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall, open_nose=true);
    }
}

// 1E. Era 1 Full-Height Flat Industrial-Grey Front Bulkhead Face (Print Qty 2! Prints FLAT on Z=0!)
//     v2: Widened 7.2 x 6.5 mm cab windows (slimming outer posts to ~2.4 mm), brow marker lights
//         repositioned -2.5 mm downward & 2.0 mm inward directly over cab windows w/ crisp 0.5mm bezels!
module orange_era1_front_grey() {
    x_in   = ol1_half_l - ol1_front_t; // 93.75 mm
    x_face = ol1_half_l;               // 96.35 mm
    roof_h = ol1_z_roof - ol1_z_cant;  // 8.8 mm
    z_win  = (ol1_z_belt + ol1_z_cant) / 2 + 0.2; // 26.4 mm

    difference() {
        union() {
            // Main flat vertical bulkhead plate (Z = 7.4 .. 32.85 for clean overlap into roof arch)
            translate([x_in, -ol1_w/2, ol1_z_bot])
                cube([ol1_front_t, ol1_w, ol1_z_cant - ol1_z_bot + 0.25]);

            // Smooth semicircular arched upper forehead bulkhead (Z = 32.6 .. 41.4)
            translate([x_in, 0, ol1_z_cant])
                rotate([90, 0, 90])
                    linear_extrude(ol1_front_t)
                        ol1_roof_profile_2d(ol1_w_roof, roof_h, inset=0);

            // Raised Storm Door Frame Trim + Vertical Corner Grab Irons
            for (sy = [-1, 1]) {
                translate([x_face - 0.30, sy * 4.1 - 0.28, ol1_z_bot + 1.6])
                    cube([0.85, 0.56, ol1_z_cant - ol1_z_bot - 2.8]);
                translate([x_face - 0.30, sy * (ol1_w/2 - 0.9) - 0.28, ol1_z_bot + 2.0])
                    cube([0.80, 0.56, ol1_z_cant - ol1_z_bot - 3.2]);
            }

            // Iconic 1957 Pullman Curved-Top Tubular Anti-Climber Safety Lattice Gates (Left & Right!)
            for (sy = [-1, 1]) {
                gy = sy * 10.2;
                // Left & right vertical tubular frame posts (overlapping +0.35 mm into U-arch!)
                for (dy = [-3.6, 3.6]) {
                    translate([x_face - 0.30, gy + dy - 0.34, ol1_z_bot + 1.5])
                        cube([1.35, 0.68, 10.1]);
                }
                // Curved-top U-arch rail over each safety gate
                translate([x_face - 0.30, gy, ol1_z_bot + 11.3])
                    rotate([0, 90, 0])
                        difference() {
                            cylinder(r=3.94, h=1.35, $fn=24);
                            translate([0, 0, -0.3]) cylinder(r=3.16, h=2.0, $fn=24);
                            translate([0.20, -5.0, -0.3]) cube([5.0, 10.0, 2.0]);
                        }
                // Horizontal cross-bars & diagonal lattice rails inside each safety gate
                for (gz = [ol1_z_bot + 2.4, ol1_z_bot + 8.6]) {
                    translate([x_face - 0.30, gy - 3.6, gz])
                        cube([1.10, 7.2, 0.55]);
                }
                for (sa = [-1, 1]) {
                    translate([x_face + 0.25, gy, ol1_z_bot + 5.6])
                        rotate([sa * 36, 0, 0])
                            cube([0.95, 7.2, 0.48], center=true);
                }
                // Twin Lower Circular Marker Lamp Housings centered inside each gate!
                translate([x_face - 0.30, gy, ol1_z_bot + 5.4])
                    rotate([0, 90, 0])
                        cylinder(d1=2.45, d2=2.0, h=1.45, $fn=20);
            }

            // Widened Front Cab Window Raised Rubber Gasket Frames (7.2 W x 6.5 H, R=0.8 corners!)
            for (sy = [-1, 1]) {
                translate([x_face - 0.30, sy * 10.2, z_win])
                    rotate([0, 90, 0])
                        linear_extrude(0.75)
                            offset(r=0.95) square([7.2 - 1.9, 7.9 - 1.9], center=true);
            }

            // REPOSITIONED TWIN UPPER ROOF-BROW MARKER LAMPS (-2.5mm lower, 2.0mm inward -> directly above cab windows!)
            // Crisp flush 0.5 mm raised bezel rings matching refs/orange_era1_01100.jpg!
            for (sy = [-1, 1]) {
                translate([x_face - 0.30, sy * 9.0, ol1_z_cant + 1.4])
                    rotate([0, 90, 0])
                        cylinder(d1=3.0, d2=2.7, h=1.05, $fn=24);
            }
        }

        // Deep Recessed Center Storm Door Panel + Tall Rectangular Storm Door Window Cutout
        translate([x_face - 0.85, -3.6, ol1_z_bot + 1.8])
            cube([1.4, 7.2, ol1_z_cant - ol1_z_bot - 2.4]);
        translate([x_in - 1.0, 0, z_win + 0.4])
            rotate([0, 90, 0])
                linear_extrude(ol1_front_t + 3.0)
                    offset(r=0.65) square([8.8 - 1.3, 4.8 - 1.3], center=true);

        // Widened Front Cab Window Cutouts (7.2 mm W x 6.5 mm H, R = 0.8 mm corners -> ~2.45 mm outer post!)
        // Note: rotate([0,90,0]) maps local X -> -Z (height), local Y -> +Y (width)!
        for (sy = [-1, 1]) {
            translate([x_in - 1.0, sy * 10.2, z_win])
                rotate([0, 90, 0])
                    linear_extrude(ol1_front_t + 3.0)
                        offset(r=0.80) square([6.5 - 1.6, 7.2 - 1.6], center=true);
        }

        // Crisp recessed lens cups inside brow marker lamps (leaving crisp 0.5 mm bezel rim!)
        for (sy = [-1, 1]) {
            translate([x_face + 0.30, sy * 9.0, ol1_z_cant + 1.4])
                rotate([0, 90, 0])
                    cylinder(d=1.8, h=0.8, $fn=20);
        }
    }
}

// 1F. Era 1 Trackside Museum Plaque
module orange_era1_plaque() {
    ol_era_plaque("ORANGE LINE - ERA 1", "01100 SERIES", "1957-1981 PULLMAN");
}


// =============================================================================
// =============================================================================
// SECTION B — ERA 2: 01200 SERIES (HAWKER SIDDELEY #12, 1980-2022, #01200)
// Dimensions: 227.7 x 32.4 x 44.4 mm (2 interlocking 113.85 mm halves!)
//   - EXACT 1-D-2-D-2-D-1 side window/door rhythm (doors at X = 0, +-86 mm!)
//   - Deepened curved grey roof & brow (+2.5 mm) w/ centered OAK GROVE sign,
//     O2.6 mm red markers & O1.2 mm horn port!
//   - Tall 8.0 x 11.5 mm cab windows w/ bold 0.6 mm black rubber gaskets!
//   - Stainless rectangular bumper cages w/ flush silver lamp plates!
// =============================================================================
// =============================================================================

// Helper: Era 2 Deepened Smooth High-Segment Arched Hawker Siddeley Roof Cap 2D Profile
module ol2_roof_profile_2d(w=ol2_w_roof, h=(ol2_z_roof - ol2_z_cant), inset=0) {
    hw = w/2 - inset;
    hh = h - inset;
    // Smooth 24-segment domed Hawker Siddeley arch (~23% of total body height, matching #01200!)
    pts = [for (i = [0 : 24])
        let(a = 180 - i * (180 / 24))
        [hw * cos(a), hh * pow(sin(a), 0.78)]
    ];
    polygon(points=pts);
}

// 2A. Era 2 Black Interlocking Chassis Halves (w/ full ribbed anti-climber + WABCO coupler & twin contact drums!)
module orange_era2_chassis_a_black() {
    ol_ho_chassis_a(
        half_l=ol2_half_l, car_w=ol2_w, z_deck=ol2_z_deck, bogie_x=ol2_bogie_x,
        wall=ol_wall, under_line1="ORANGE ERA 2", under_line2="01200 HAWKER",
        has_contact_drums=true
    );
}

module orange_era2_chassis_b_black() {
    ol_ho_chassis_b(
        half_l=ol2_half_l, car_w=ol2_w, z_deck=ol2_z_deck, bogie_x=ol2_bogie_x,
        wall=ol_wall, under_line1="ORANGE ERA 2", under_line2="01200 1980-22",
        has_contact_drums=true
    );
}

// 2B. Era 2 Corrugated Lower Stainless Skirt + Twin Stainless Rectangular Bumper/Headlight Cages (Qty 2!)
//     v2: Flush silver vertical lamp plate (4.5 x 7.5 mm) inside each bumper cage holding headlight over taillight!
module orange_era2_skirt_silver_half() {
    x_nose = ol2_half_l;
    difference() {
        union() {
            // Lower stainless corrugated skirt band (Z = 7.4 .. 10.6)
            ol_half_band_hollow(ol2_z_bot, ol2_z_skirt, ol2_half_l, ol2_half_l, ol2_w, ol2_w, ol2_nose_r, ol2_nose_r, ol_wall);

            // Horizontally fluted corrugated lower stainless steel ribs along sides!
            for (sy = [-1, 1]) {
                for (rz = [ol2_z_bot + 0.45, ol2_z_bot + 1.35, ol2_z_bot + 2.25]) {
                    translate([0.2, sy > 0 ? ol2_w/2 - 0.08 : -ol2_w/2 - 0.40, rz])
                        cube([ol2_half_l - 2.8, 0.48, 0.50]);
                }
            }

            // SIGNATURE HAWKER SIDDELEY #01200 TWIN STAINLESS RECTANGULAR BUMPER/HEADLIGHT CAGES!
            for (sy = [-1, 1]) {
                cy = sy * 10.2;
                // Outer vertical heavy stainless post (extends from sill Z=7.4 up to white beltline Z=21.0!)
                translate([x_nose - 0.6, cy + sy * 3.4 - 0.6, ol2_z_bot])
                    cube([2.4, 1.2, 13.6]);
                // Inner vertical stainless frame bar
                translate([x_nose - 0.6, cy - sy * 3.4 - 0.55, ol2_z_bot + 1.6])
                    cube([2.2, 1.1, 10.6]);
                // Horizontal rectangular cage rails (bottom, mid, top — short 5.6 mm bridges, zero supports!)
                for (bz = [ol2_z_bot + 1.6, ol2_z_bot + 4.4, ol2_z_bot + 11.0]) {
                    translate([x_nose - 0.6, cy - 3.6, bz])
                        cube([2.3, 7.2, 1.15]);
                }
                // Flush silver vertical lamp mounting plate (4.5 mm W x 7.5 mm H) centered inside each cage!
                translate([x_nose - 0.5, cy - 2.25, 11.4])
                    cube([1.15, 4.5, 7.5]);
                // Twin circular lamp bezels molded cleanly onto the silver plate (headlight O2.8, taillight O2.2)
                translate([x_nose + 0.15, cy, 16.4])
                    rotate([0, 90, 0]) cylinder(d=2.9, h=0.75, $fn=22);
                translate([x_nose + 0.15, cy, 13.4])
                    rotate([0, 90, 0]) cylinder(d=2.2, h=0.75, $fn=20);
            }

            // Top interlocking snap-fit ridge into Bright Orange wrap
            translate([0, 0, ol2_z_skirt - 0.08])
                ol_half_lip_ring(ol2_half_l, ol2_w, ol2_nose_r, ol_lip_h + 0.08, 0, ol_wall);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol2_w, ol2_z_bot, ol2_z_skirt - ol2_z_bot - 0.2, ol_wall);

            // Internal M2.5 chassis retention bosses
            for (mx = [12.0, ol2_half_l - 10.5]) {
                for (my = [-(ol2_w/2 - ol_wall - ol_tol_snap - 3.6), (ol2_w/2 - ol_wall - ol_tol_snap - 3.6)]) {
                    translate([mx, my, ol2_z_bot])
                        cylinder(d=4.8, h=3.2, $fn=18);
                    translate([mx - 2.0, my > 0 ? my : my - 4.2, ol2_z_bot])
                        cube([4.0, 4.2, 3.2]);
                }
            }
        }

        // Recessed lens cups inside silver plate lamp bezels (O2.2 headlight, O1.6 red taillight!)
        for (sy = [-1, 1]) {
            translate([x_nose + 0.55, sy * 10.2, 16.4])
                rotate([0, 90, 0]) cylinder(d=2.2, h=0.6, $fn=20);
            translate([x_nose + 0.55, sy * 10.2, 13.4])
                rotate([0, 90, 0]) cylinder(d=1.6, h=0.6, $fn=18);
        }

        // Bogie wheel-swing relief notch around X = 72.0 mm
        translate([ol2_bogie_x - 16.5, -ol2_w/2 - 1.5, ol2_z_bot - 0.5])
            cube([33.0, ol2_w + 3.0, 2.2]);

        // 3 Pocket Door Pairs/Side vertical parting grooves (center X=0..7.0, outer X=86 -> 79.0..93.0!)
        for (sy = [-1, 1]) {
            for (dx = [0.2, 7.0, 79.0, 86.0, 93.0]) {
                translate([dx - 0.2, sy > 0 ? ol2_w/2 - 0.35 : -ol2_w/2 - 0.35, ol2_z_bot + 0.4])
                    cube([0.4, 0.8, ol2_z_skirt - ol2_z_bot]);
            }
        }

        // M2.5 self-tapping pilot holes
        for (mx = [12.0, ol2_half_l - 10.5]) {
            for (my = [-(ol2_w/2 - ol_wall - ol_tol_snap - 3.6), (ol2_w/2 - ol_wall - ol_tol_snap - 3.6)]) {
                translate([mx, my, ol2_z_bot - 0.5])
                    cylinder(d=2.25, h=4.5, $fn=16);
            }
        }
    }
}

// 2C. Era 2 Bright MBTA Orange Lower Waist & Front Nose Wrap Half (Print Qty 2!)
module orange_era2_lower_orange_half() {
    x_nose = ol2_half_l;
    difference() {
        union() {
            // Bright MBTA orange wrap band (Z = 10.6 .. 21.0)
            ol_half_band_hollow(ol2_z_skirt, ol2_z_belt, ol2_half_l, ol2_half_l, ol2_w, ol2_w, ol2_nose_r, ol2_nose_r, ol_wall);

            // Horizontally fluted side corrugation ribs + beltline bead + bold (T) medallion centered on mid-pillar (X=43.0)!
            for (sy = [-1, 1]) {
                for (rz = [ol2_z_skirt + 0.9, ol2_z_skirt + 2.1, ol2_z_skirt + 3.3]) {
                    translate([0.2, sy > 0 ? ol2_w/2 - 0.08 : -ol2_w/2 - 0.28, rz])
                        cube([ol2_half_l - 3.0, 0.36, 0.48]);
                }
                translate([0, sy > 0 ? ol2_w/2 - 0.08 : -ol2_w/2 - 0.28, ol2_z_belt - 0.70])
                    cube([ol2_half_l - 2.2, 0.36, 0.70]);
                // Embossed MBTA (T) roundel medallion centered on the 11.5mm mid-pillar between the 2 panoramic windows!
                translate([43.0, sy * (ol2_w/2), ol2_z_skirt + 6.4])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        ol_mbta_t_roundel_y(d=5.0, relief=0.52);
            }

            // Top interlocking snap-fit ridge into Crisp White upper window band
            translate([0, 0, ol2_z_belt - 0.08])
                ol_half_lip_ring(ol2_half_l, ol2_w, ol2_nose_r, ol_lip_h + 0.08, 0, ol_wall);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol2_w, ol2_z_skirt, ol2_z_belt - ol2_z_skirt - 0.4, ol_wall);
        }

        // Bottom female snap groove clicking over corrugated stainless skirt
        translate([0, 0, ol2_z_skirt - 0.15])
            ol_half_lip_ring(ol2_half_l, ol2_w, ol2_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall);

        // Recessed center storm-door lower seam lines on orange front nose
        for (sy = [-1, 1]) {
            translate([x_nose - 0.45, sy * 3.7 - 0.2, ol2_z_skirt])
                cube([0.8, 0.4, ol2_z_belt - ol2_z_skirt]);
        }

        // 3 Pocket Door Pairs/Side vertical parting grooves (center X=0..7.0, outer X=86 -> 79.0..93.0!)
        for (sy = [-1, 1]) {
            for (dx = [0.2, 7.0, 79.0, 86.0, 93.0]) {
                translate([dx - 0.2, sy > 0 ? ol2_w/2 - 0.35 : -ol2_w/2 - 0.35, ol2_z_skirt])
                    cube([0.4, 0.7, ol2_z_belt - ol2_z_skirt]);
            }
        }
    }
}

// 2D. Era 2 Crisp Glossy White Upper Window Band Half (Print Qty 2!)
//     v2: Exact 1-D-2-D-2-D-1 rhythm (doors at X=0, +-86mm; 2x 24.5x10.5mm panoramic center windows + 1x 11.5x10.5mm end window),
//         + tall 8.0 x 11.5 mm rounded front cab windows & tall center door window w/ raised 0.6 mm black rubber gaskets!
module orange_era2_upper_white_half() {
    x_nose = ol2_half_l;
    z_win  = (ol2_z_belt + ol2_z_cant) / 2; // 28.4 mm (band height 14.8 mm: 21.0 .. 35.8)

    difference() {
        union() {
            // Crisp white upper window shell (Z = 21.0 .. 35.8)
            ol_half_band_hollow(ol2_z_belt, ol2_z_cant, ol2_half_l, ol2_half_l - 0.4, ol2_w, ol2_w_roof, ol2_nose_r, ol2_nose_r, ol_wall);

            // Bold 0.6 mm raised black-rubber gasket frames around front cab windows (8.0x11.5) & center storm door (5.0x11.2)!
            for (sy = [-1, 1]) {
                translate([x_nose - 0.35, sy * 9.8, z_win])
                    rotate([0, 90, 0])
                        linear_extrude(0.60)
                            offset(r=1.35) square([12.7 - 2.7, 9.2 - 2.7], center=true);
            }
            translate([x_nose - 0.35, 0, z_win])
                rotate([0, 90, 0])
                    linear_extrude(0.60)
                        offset(r=1.05) square([12.4 - 2.1, 6.2 - 2.1], center=true);

            // Raised 0.4 mm black-rubber gasket frames around the 1-D-2-D-2-D-1 panoramic side windows!
            for (sy = [-1, 1]) {
                for (wspec = [
                    [25.0, 24.5], [61.0, 24.5], [103.0, 11.5]
                ]) {
                    translate([wspec[0], sy * (ol2_w/2 - 0.10), z_win])
                        rotate([90, 0, 0])
                            linear_extrude(0.90, center=true)
                                offset(r=1.65) square([wspec[1] + 0.8 - 3.3, 11.3 - 3.3], center=true);
                }
            }

            // Top interlocking snap-fit ridge into Deepened Grey Roof Cap
            translate([0, 0, ol2_z_cant - 0.08])
                ol_half_lip_ring(ol2_half_l - 0.4, ol2_w_roof, ol2_nose_r, ol_lip_h + 0.08, 0, ol_wall);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol2_w, ol2_z_belt, ol2_z_cant - ol2_z_belt - 0.4, ol_wall);
        }

        // Bottom female snap groove clicking over Bright Orange wrap
        translate([0, 0, ol2_z_belt - 0.15])
            ol_half_lip_ring(ol2_half_l, ol2_w, ol2_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall);

        // Tall Rounded-Corner Front Cab Windshields (8.0 mm W x 11.5 mm H, R = 1.2 mm) + Center Storm Door (5.0 x 11.2 mm)!
        // Note: rotate([0,90,0]) maps local X -> -Z (height), local Y -> +Y (width)!
        for (sy = [-1, 1]) {
            translate([x_nose - 3.5, sy * 9.8, z_win])
                rotate([0, 90, 0])
                    linear_extrude(5.5)
                        offset(r=1.20) square([11.5 - 2.4, 8.0 - 2.4], center=true);
        }
        translate([x_nose - 3.5, 0, z_win])
            rotate([0, 90, 0])
                linear_extrude(5.5)
                    offset(r=0.90) square([11.2 - 1.8, 5.0 - 1.8], center=true);

        // Front recessed center storm door parting grooves
        for (sy = [-1, 1]) {
            translate([x_nose - 0.55, sy * 3.8 - 0.2, ol2_z_belt])
                cube([0.9, 0.4, ol2_z_cant - ol2_z_belt]);
        }

        // Side EXACT 1-D-2-D-2-D-1 Pocket Door Pairs & Wide Panoramic Windows!
        for (sy = [-1, 1]) {
            // 3 Pocket Door Pairs/Car: center door (X=0..7.0) + outer door at X=86 (X=79.0..93.0)
            for (dx = [0.2, 7.0, 79.0, 86.0, 93.0]) {
                translate([dx - 0.22, sy > 0 ? ol2_w/2 - 0.40 : -ol2_w/2 - 0.40, ol2_z_belt + 0.3])
                    cube([0.44, 0.80, ol2_z_cant - ol2_z_belt - 0.8]);
            }
            // Tall narrow pocket door windows (center leaf X=3.5; outer leaves X=82.5, 89.5)
            for (dwx = [3.5, 82.5, 89.5]) {
                translate([dwx, sy * (ol2_w/2), z_win + 0.1])
                    rotate([90, 0, 0])
                        linear_extrude(6.0, center=true)
                            offset(r=0.80) square([4.4 - 1.6, 10.6 - 1.6], center=true);
            }
            // 2 Wide Panoramic Center Windows (24.5 x 10.5 mm, R=1.5) + 1 End/Cab Window (11.5 x 10.5 mm, R=1.4)!
            for (wspec = [
                [25.0, 24.5, 1.5], [61.0, 24.5, 1.5], [103.0, 11.5, 1.4]
            ]) {
                translate([wspec[0], sy * (ol2_w/2), z_win])
                    rotate([90, 0, 0])
                        linear_extrude(6.0, center=true)
                            offset(r=wspec[2]) square([wspec[1] - 2*wspec[2], 10.5 - 2*wspec[2]], center=true);
            }
        }
    }
}

// 2E. Era 2 Deepened Smooth-Arched Grey Roof Cap & "OAK GROVE" Brow Half (NO Pantograph! Qty 2!)
//     v2: +2.5 mm deeper arched grey roof cap (8.6 mm crown = ~23% body height), centered rounded OAK GROVE sign,
//         enlarged O2.6 mm circular red brow corner markers + O1.2 mm circular air-horn port!
module orange_era2_roof_grey_half() {
    roof_h = ol2_z_roof - ol2_z_cant; // 8.6 mm deepened arch!
    l_base = ol2_half_l - 0.4;        // 113.45 mm

    difference() {
        union() {
            // Hollow smoothly arched grey roof shell w/ tall rounded Hawker Siddeley forehead brow
            difference() {
                hull() {
                    translate([0, 0, ol2_z_cant])
                        rotate([90, 0, 90])
                            linear_extrude(l_base - 3.2)
                                ol2_roof_profile_2d(ol2_w_roof, roof_h, inset=0);
                    translate([l_base - 1.0, 0, ol2_z_cant])
                        rotate([90, 0, 90])
                            linear_extrude(1.0)
                                ol2_roof_profile_2d(ol2_w_roof - 0.5, roof_h - 0.7, inset=0);
                }
                translate([-1.0, 0, ol2_z_cant - 0.3])
                    rotate([90, 0, 90])
                        linear_extrude(l_base - 2.0)
                            ol2_roof_profile_2d(ol2_w_roof, roof_h, inset=1.8);
            }

            // Subtle longitudinal Hawker Siddeley roof ribs (NO pantograph!)
            for (ry = [-10.0, -6.8, -3.6, 3.6, 6.8, 10.0]) {
                translate([0.2, ry - 0.30, ol2_z_roof - 1.5 - (ry*ry)*0.016])
                    cube([l_base - 6.0, 0.60, 0.65]);
            }

            // Low-profile flush rooftop AC/ventilation louvre fairing along centerline
            translate([16.0, -6.0, ol2_z_roof - 1.0])
                cube([72.0, 12.0, 1.05]);

            // Centered Rounded-Corner "OAK GROVE" Destination Sign Housing inside Tall Grey Brow!
            translate([l_base - 1.8, 0, ol2_z_cant + 4.3])
                rotate([0, 90, 0])
                    linear_extrude(2.2)
                        offset(r=0.8) square([3.4 - 1.6, 15.2 - 1.6], center=true);
            // Crisp Embossed "OAK GROVE" text inside sign recess!
            translate([l_base + 0.15, 0, ol2_z_cant + 4.3])
                rotate([90, 0, 90])
                    linear_extrude(0.45)
                        text("OAK GROVE", size=1.68, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");

            // Twin Enlarged Circular Red Corner Marker Lamp Bezels (O2.6 mm lens inside O3.4 mm bezel!)
            for (sy = [-1, 1]) {
                translate([l_base - 1.4, sy * 10.4, ol2_z_cant + 3.2])
                    rotate([0, 90, 0])
                        cylinder(d=3.4, h=2.0, $fn=24);
            }
            // Circular Air-Horn Port (O1.2 mm bore inside O2.0 mm flange) cleanly right of the sign!
            translate([l_base - 1.3, 7.6, ol2_z_cant + 4.1])
                rotate([0, 90, 0])
                    cylinder(d=2.0, h=1.8, $fn=18);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol2_w_roof, ol2_z_cant, 3.2, ol_wall);
        }

        // Bottom female snap groove clicking over Tall White Upper Band
        translate([0, 0, ol2_z_cant - 0.15])
            ol_half_lip_ring(l_base, ol2_w_roof, ol2_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall);

        // Recessed rounded-corner "OAK GROVE" sign bezel frame groove
        difference() {
            translate([l_base - 0.15, 0, ol2_z_cant + 4.3])
                rotate([0, 90, 0])
                    linear_extrude(1.2)
                        offset(r=0.65) square([2.6 - 1.3, 14.0 - 1.3], center=true);
            translate([l_base - 0.35, -6.5, ol2_z_cant + 3.3])
                cube([0.55, 13.0, 2.0]);
        }

        // Recessed O2.6 mm red marker lamp sockets + O1.2 mm air-horn bore!
        for (sy = [-1, 1]) {
            translate([l_base + 0.15, sy * 10.4, ol2_z_cant + 3.2])
                rotate([0, 90, 0])
                    cylinder(d=2.6, h=0.8, $fn=22);
        }
        translate([l_base + 0.10, 7.6, ol2_z_cant + 4.1])
            rotate([0, 90, 0])
                cylinder(d=1.2, h=0.9, $fn=16);

        // Subtle recessed rooftop HVAC vent louver slats
        for (vx = [20.0 : 4.2 : 84.0]) {
            translate([vx, -4.6, ol2_z_roof - 0.25])
                cube([2.0, 9.2, 0.55]);
        }
    }
}

// 2F. Era 2 Trackside Museum Plaque
module orange_era2_plaque() {
    ol_era_plaque("ORANGE LINE - ERA 2", "01200 SERIES", "1980-2022 HAWKER SIDDELEY");
}


// =============================================================================
// =============================================================================
// SECTION C — ERA 3: 01400 SERIES (CRRC #14, 2019-PRESENT, #1458)
// Dimensions: 227.7 x 32.4 x 42.0 mm (2 interlocking 113.85 mm halves!)
//   - EXACT 1-D-2-D-2-D-1 side window/door rhythm (doors at X = 0, +-86 mm!)
//   - Unbroken sleek black side window band (NO orange door headers; tiny
//     1.2 x 0.5 mm amber door-status LED above each door!)
//   - Longitudinally corrugated stainless roof (0.35 mm ribs @ 1.2 mm spacing)
//     w/ 2 FLUSH metallic-framed dark slatted HVAC bays at X = +-52 mm!
//   - Stepped stainless bumper cages trimmed -2.0 mm below lower triple-red LEDs
//   - Orange U-arch bottom corner tabs tucked 3.5 mm under round headlights!
//   - Full dark ribbed anti-climber, WABCO coupler & twin hanging U-stirrups!
// =============================================================================
// =============================================================================

// Helper: Era 3 Sleek Aerodynamic CRRC Stainless Roof 2D Profile
module ol3_roof_profile_2d(w=ol3_w_roof, h=(ol3_z_roof - ol3_z_cant), inset=0) {
    hw = w/2 - inset;
    hh = h - inset;
    pts = [for (i = [0 : 24])
        let(a = 180 - i * (180 / 24))
        [hw * cos(a), hh * pow(sin(a), 0.85)]
    ];
    polygon(points=pts);
}

// Exact Z height of Era 3 roof arch at transverse offset y
function ol3_roof_z(y) =
    let(hw = ol3_w_roof / 2, u = min(0.99, abs(y) / hw))
    ol3_z_cant + (ol3_z_roof - ol3_z_cant) * pow(sqrt(max(0, 1 - u*u)), 0.85);

// 3A. Era 3 Black Interlocking Chassis Halves (w/ full ribbed anti-climber + WABCO coupler & contact drums!)
module orange_era3_chassis_a_black() {
    ol_ho_chassis_a(
        half_l=ol3_half_l, car_w=ol3_w, z_deck=ol3_z_deck, bogie_x=ol3_bogie_x,
        wall=ol_wall, under_line1="ORANGE ERA 3", under_line2="01400 #1458",
        has_contact_drums=true
    );
}

module orange_era3_chassis_b_black() {
    ol_ho_chassis_b(
        half_l=ol3_half_l, car_w=ol3_w, z_deck=ol3_z_deck, bogie_x=ol3_bogie_x,
        wall=ol_wall, under_line1="ORANGE ERA 3", under_line2="01400 CRRC",
        has_contact_drums=true
    );
}

// 3B. Era 3 Brushed Stainless Lower Skirt + Trimmed Stepped Stainless Anti-Climber Bumper Cages (Qty 2!)
//     v2: Trimmed top of bumper cages down by -2.0 mm so lower triple-red LEDs (|||) sit cleanly ABOVE cage!
module orange_era3_lower_silver_half() {
    body_l = ol3_half_l - ol3_front_t; // 110.45 mm
    x_nose = ol3_half_l;               // 113.85 mm

    difference() {
        union() {
            // Smooth modern stainless lower side skirts (Z = 7.4 .. 13.2)
            ol_half_sides_only(ol3_z_bot, ol3_z_stripe0, body_l, ol3_w, ol3_w, ol_wall);

            // Front lower stainless backing threshold connecting both sides under front mask
            translate([body_l - 0.4, -ol3_w/2, ol3_z_bot])
                cube([ol3_front_t + 0.4, ol3_w, 1.8]);

            // SIGNATURE CRRC #1458 STEPPED STAINLESS ANTI-CLIMBER CORNER BUMPER CAGES (Left & Right!)
            // Trimmed top down to Z = 16.6 mm (-2.0 mm) -> crisp black separation below lower triple-red LEDs (Z=18.2..20.2)!
            // Leaves round projector LED headlights (Z=10.9, Y=+-8.5) 100% unobstructed underneath!
            for (sy = [-1, 1]) {
                // Vertical outer corner stanchion rising cleanly from sill (Z = 9.0 .. 16.6)
                translate([x_nose - 1.0, sy > 0 ? ol3_w/2 - 2.3 : -ol3_w/2 + 1.1, ol3_z_bot + 1.6])
                    cube([2.5, 1.2, 7.6]);
                // Twin stepped horizontal stainless crash-guard bumper bars (Z = 12.6 & 14.5)
                for (bz = [ol3_z_bot + 5.2, ol3_z_bot + 7.1]) {
                    translate([x_nose - 0.2, sy > 0 ? 7.6 : -14.8, bz])
                        cube([1.9, 7.2, 0.95]);
                }
                // Inner vertical tie-bar connecting the two horizontal guard bars
                translate([x_nose - 0.2, sy > 0 ? 7.6 : -8.7, ol3_z_bot + 5.2])
                    cube([1.85, 1.05, 2.85]);
                // Low-profile angled top diagonal brace (ends at Z = 16.6, cleanly below triple-red LEDs!)
                hull() {
                    translate([x_nose - 0.1, sy > 0 ? 13.6 : -14.8, ol3_z_bot + 8.6])
                        cube([1.5, 1.1, 0.85]);
                    translate([x_nose - 0.1, sy > 0 ? 10.6 : -11.7, ol3_z_bot + 7.2])
                        cube([1.5, 1.1, 0.85]);
                }
            }

            // Subtle lower stainless rub crease along sides
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? ol3_w/2 - 0.1 : -ol3_w/2 - 0.25, ol3_z_bot + 1.1])
                    cube([body_l, 0.35, 0.55]);
            }

            // Top interlocking snap-fit ridges into Vibrant Orange Waist Stripe
            translate([0, 0, ol3_z_stripe0 - 0.08])
                ol_half_lip_ring(body_l, ol3_w, ol3_nose_r, ol_lip_h + 0.08, 0, ol_wall, open_nose=true);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol3_w, ol3_z_bot, ol3_z_stripe0 - ol3_z_bot - 0.3, ol_wall);

            // Internal M2.5 chassis retention bosses
            for (mx = [12.0, body_l - 7.5]) {
                for (my = [-(ol3_w/2 - ol_wall - ol_tol_snap - 3.6), (ol3_w/2 - ol_wall - ol_tol_snap - 3.6)]) {
                    translate([mx, my, ol3_z_bot])
                        cylinder(d=4.8, h=3.6, $fn=18);
                    translate([mx - 2.0, my > 0 ? my : my - 4.2, ol3_z_bot])
                        cube([4.0, 4.2, 3.6]);
                }
            }
        }

        // Bogie wheel-swing relief arch around X = 72.0 mm
        translate([ol3_bogie_x - 16.5, -ol3_w/2 - 1.5, ol3_z_bot - 0.5])
            cube([33.0, ol3_w + 3.0, 2.3]);

        // 3 Modern Bi-Parting Door Pairs/Side vertical parting grooves (center X=0..7.0, outer X=86 -> 79.0..93.0!)
        for (sy = [-1, 1]) {
            for (dx = [0.2, 7.0, 79.0, 86.0, 93.0]) {
                translate([dx - 0.2, sy > 0 ? ol3_w/2 - 0.35 : -ol3_w/2 - 0.35, ol3_z_bot + 0.5])
                    cube([0.4, 0.7, ol3_z_stripe0 - ol3_z_bot]);
            }
        }

        // M2.5 self-tapping pilot holes
        for (mx = [12.0, body_l - 7.5]) {
            for (my = [-(ol3_w/2 - ol_wall - ol_tol_snap - 3.6), (ol3_w/2 - ol_wall - ol_tol_snap - 3.6)]) {
                translate([mx, my, ol3_z_bot - 0.5])
                    cylinder(d=2.25, h=4.5, $fn=16);
            }
        }
    }
}

// 3C. Era 3 Vibrant MBTA Orange Side Waist Stripe Half (Print Qty 2!)
module orange_era3_stripe_orange_half() {
    body_l = ol3_half_l - ol3_front_t;
    difference() {
        union() {
            // Bold continuous vibrant-orange waist stripe along both sides (Z = 13.2 .. 19.2)
            ol_half_sides_only(ol3_z_stripe0, ol3_z_stripe1, body_l, ol3_w, ol3_w, ol_wall);

            // Top interlocking snap-fit ridges into Gloss-Black Window Band
            translate([0, 0, ol3_z_stripe1 - 0.08])
                ol_half_lip_ring(body_l, ol3_w, ol3_nose_r, ol_lip_h + 0.08, 0, ol_wall, open_nose=true);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol3_w, ol3_z_stripe0, ol3_z_stripe1 - ol3_z_stripe0 - 0.3, ol_wall);

            // Embossed side MBTA (T) medallion centered on mid-pillar (X = 43.0)
            for (sy = [-1, 1]) {
                translate([43.0, sy * (ol3_w/2), (ol3_z_stripe0 + ol3_z_stripe1)/2])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        ol_mbta_t_roundel_y(d=4.4, relief=0.45);
            }
        }

        // Bottom female snap groove clicking over stainless lower skirt
        translate([0, 0, ol3_z_stripe0 - 0.15])
            ol_half_lip_ring(body_l + 0.5, ol3_w, ol3_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall, open_nose=true);

        // 3 Door Pairs/Side vertical parting grooves (center X=0..7.0, outer X=86 -> 79.0..93.0!)
        for (sy = [-1, 1]) {
            for (dx = [0.2, 7.0, 79.0, 86.0, 93.0]) {
                translate([dx - 0.2, sy > 0 ? ol3_w/2 - 0.35 : -ol3_w/2 - 0.35, ol3_z_stripe0])
                    cube([0.4, 0.7, ol3_z_stripe1 - ol3_z_stripe0]);
            }
        }
    }
}

// 3D. Era 3 Unbroken Gloss-Black Panoramic Side Window Band Half (Print Qty 2!)
//     v2: Exact 1-D-2-D-2-D-1 rhythm (doors at X=0, +-86mm; 2x 25.2mm wide flush windows per center bay + 1x 11.5mm end window),
//         ORANGE DOOR HEADER STRIPES DELETED -> unbroken sleek black band w/ tiny 1.2x0.5mm amber door-status LED!
module orange_era3_upper_black_half() {
    body_l = ol3_half_l - ol3_front_t; // 110.45 mm
    z_win  = (ol3_z_stripe1 + ol3_z_cant) / 2 - 0.1; // 26.7 mm

    difference() {
        union() {
            // Unbroken sleek flush gloss-black side window band (Z = 19.2 .. 34.4)
            ol_half_sides_only(ol3_z_stripe1, ol3_z_cant, body_l, ol3_w, ol3_w_roof, ol_wall);

            // Top interlocking snap-fit ridges into Corrugated Stainless Roof
            translate([0, 0, ol3_z_cant - 0.08])
                ol_half_lip_ring(body_l, ol3_w_roof, ol3_nose_r, ol_lip_h + 0.08, 0, ol_wall, open_nose=true);

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol3_w, ol3_z_stripe1, ol3_z_cant - ol3_z_stripe1 - 0.4, ol_wall);

            // Tiny 1.2 x 0.5 mm door-status LED indicator lens housings above outer door (X=86) & center door (X=0.6)
            for (sy = [-1, 1]) {
                for (lx = [0.6, 86.0]) {
                    translate([lx - 0.6, sy > 0 ? ol3_w_roof/2 - 0.05 : -ol3_w_roof/2 - 0.25, ol3_z_cant - 1.15])
                        cube([1.2, 0.30, 0.50]);
                }
            }
        }

        // Bottom female snap groove clicking over Vibrant Orange Waist Stripe
        translate([0, 0, ol3_z_stripe1 - 0.15])
            ol_half_lip_ring(body_l + 0.5, ol3_w, ol3_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall, open_nose=true);

        // EXACT 1-D-2-D-2-D-1 Modern Bi-Parting Plug Doors & Wide Flush Panoramic CRRC Windows!
        for (sy = [-1, 1]) {
            // 3 Door Pairs/Car vertical seams (center X=0..7.0, outer X=86 -> 79.0..93.0)
            for (dx = [0.2, 7.0, 79.0, 86.0, 93.0]) {
                translate([dx - 0.22, sy > 0 ? ol3_w/2 - 0.40 : -ol3_w/2 - 0.40, ol3_z_stripe1 + 0.3])
                    cube([0.44, 0.80, ol3_z_cant - ol3_z_stripe1 - 0.8]);
            }
            // Tall panoramic CRRC door windows (center leaf X=3.5; outer leaves X=82.5, 89.5)
            for (dwx = [3.5, 82.5, 89.5]) {
                translate([dwx, sy * (ol3_w/2), z_win + 0.1])
                    rotate([90, 0, 0])
                        linear_extrude(6.0, center=true)
                            offset(r=0.85) square([4.5 - 1.7, 10.8 - 1.7], center=true);
            }
            // 2 Large Wide Flush Tinted Center Windows (25.2 x 10.6 mm) + 1 End/Cab Window (11.5 x 10.6 mm)!
            for (wspec = [
                [25.0, 25.2], [61.0, 25.2], [102.2, 11.5]
            ]) {
                translate([wspec[0], sy * (ol3_w/2), z_win])
                    rotate([90, 0, 0])
                        linear_extrude(6.0, center=true)
                            offset(r=1.15) square([wspec[1] - 2.3, 10.6 - 2.3], center=true);
            }
        }
    }
}

// Helper: 2D Outer Silhouette of CRRC #1458 Front Face (Y = horizontal, Z = vertical from 9.2 .. 42.0)
module ol3_front_outer_2d(inset=0) {
    hw_bot = ol3_w/2 - inset;
    hw_top = ol3_w_roof/2 - inset;
    h_roof = ol3_z_roof - ol3_z_cant - inset;
    z0     = ol3_z_bot + 1.8 + inset; // 9.2 mm
    arch_pts = [for (i = [0 : 24])
        let(a = 180 - i * (180 / 24))
        [hw_top * cos(a), ol3_z_cant + h_roof * pow(sin(a), 0.85)]
    ];
    pts = concat(
        [[-hw_bot, z0], [-hw_bot, ol3_z_stripe1]],
        arch_pts,
        [[hw_bot, ol3_z_stripe1], [hw_bot, z0]]
    );
    polygon(points=pts);
}

// 3E. Era 3 Gloss-Black Curved CRRC Front Mask (Print Qty 2! Prints 100% FLAT on its back on Z=0!)
//     v2: Lower triple-red LED bars raised cleanly above trimmed bumper cages (Z=18.2..20.2),
//         twin hanging U-shaped lower corner guard stirrups (3.0x2.5mm) printed flat on Z=0!
module orange_era3_front_mask_black() {
    x_in   = ol3_half_l - ol3_front_t; // 110.45 mm
    x_face = ol3_half_l;               // 113.85 mm
    mask_t = ol3_front_t;              // 3.4 mm

    difference() {
        union() {
            // Core gloss-black front cab mask plate (inset 2.05 mm inside vibrant orange U-arch!)
            translate([x_in, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(mask_t)
                        ol3_front_outer_2d(inset=2.05);

            // Lower black center nose apron extending down cleanly between orange corner tabs (Y = -8.0..+8.0)
            translate([x_in, -8.2, ol3_z_bot + 1.8])
                cube([mask_t, 16.4, 4.2]);
            // Black headlight surround backing between Z = 10.6..13.6 extending to Y = +-13.8
            translate([x_in, -13.9, ol3_z_bot + 3.2])
                cube([mask_t, 27.8, 3.0]);

            // Twin Hanging Lower Corner Guard U-Stirrups (3.0 x 2.5 mm) below front corners!
            // Because front mask lies flat on its back face on Z=0, these print 100% FLAT with ZERO supports!
            for (sy = [-1, 1]) {
                sy_c = sy * 11.4;
                // Left & right vertical legs connecting solidly into lower apron
                for (dy = [-1.5, 1.5]) {
                    translate([x_in, sy_c + dy - 0.35, ol3_z_bot - 1.5])
                        cube([2.2, 0.70, 3.5]);
                }
                // Horizontal bottom bar of U-stirrup
                translate([x_in, sy_c - 1.85, ol3_z_bot - 1.5])
                    cube([2.2, 3.70, 0.70]);
            }

            // SIGNATURE CRRC VERTICAL TRIPLE-BAR RED LED MARKER LIGHTS (Upper & Lower Corners!)
            // Lower triple-red bars at Z = 18.2..20.2 sit cleanly ABOVE trimmed bumper cage (top Z=16.6)!
            for (sy = [-1, 1]) {
                for (bi = [-1, 0, 1]) {
                    translate([x_face - 0.15, sy * 10.6 + bi * 0.95 - 0.24, 34.6])
                        cube([0.70, 0.48, 2.0]);
                    translate([x_face - 0.15, sy * 10.4 + bi * 0.95 - 0.24, 18.2])
                        cube([0.70, 0.48, 2.0]);
                }
            }

            // Tiny top center amber clearance marker bar above "FOREST HILLS"
            translate([x_face - 0.15, -1.6, 38.2])
                cube([0.65, 3.2, 0.65]);

            // Crisp Raised "FOREST HILLS" Embossed LED Sign Letters inside Recessed Brow!
            translate([x_face - 0.35, 0, 35.8])
                rotate([90, 0, 90])
                    linear_extrude(0.55)
                        text("FOREST HILLS", size=1.42, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");

            // Center Emergency/Storm Door Raised (T) Badge & Embossed "1458" Car Number!
            translate([x_face - 0.10, 0, 16.4])
                ol_mbta_t_roundel_x(d=4.6, relief=0.62);
            translate([x_face - 0.10, 0, 12.2])
                rotate([90, 0, 90])
                    linear_extrude(0.55)
                        text("1458", size=1.85, font="DejaVu Sans:style=Bold",
                             halign="center", valign="center");

            // Dual Round Projector LED Headlight Bezel Rings (Z = 11.4, cleanly between orange lower tab & bumper rail!)
            for (sy = [-1, 1]) {
                translate([x_face - 0.25, sy * 8.6, 11.4])
                    rotate([0, 90, 0])
                        cylinder(d=2.8, h=0.80, $fn=22);
            }
        }

        // Recessed "FOREST HILLS" LED Destination Sign Bezel Pocket
        difference() {
            translate([x_face - 0.65, -7.8, 34.5])
                cube([1.2, 15.6, 2.6]);
            translate([x_face - 0.75, -7.4, 34.7])
                cube([0.7, 14.8, 2.2]);
        }

        // Twin Tall Sleek CRRC Cab Windshield Cutouts
        for (sy = [-1, 1]) {
            translate([x_in - 1.0, sy * 9.0, 27.2])
                rotate([0, 90, 0])
                    linear_extrude(mask_t + 3.0)
                        offset(r=1.05) square([11.0 - 2.1, 7.2 - 2.1], center=true);
        }

        // Center Emergency/Storm Door Window Cutout + Door Seam Grooves
        translate([x_in - 1.0, 0, 27.2])
            rotate([0, 90, 0])
                linear_extrude(mask_t + 3.0)
                    offset(r=0.75) square([10.6 - 1.5, 4.8 - 1.5], center=true);
        for (sy = [-1, 1]) {
            translate([x_face - 0.45, sy * 3.8 - 0.2, 10.6])
                cube([0.8, 0.4, 22.8]);
        }

        // Recessed Projector LED Headlight Lens Sockets
        for (sy = [-1, 1]) {
            translate([x_face + 0.10, sy * 8.6, 11.4])
                rotate([0, 90, 0])
                    cylinder(d=2.0, h=0.70, $fn=20);
        }
    }
}

// 3F. Era 3 Continuous Vibrant-Orange U-Shaped Front Arch & Tucked Lower Corner Tabs (Qty 2! Prints FLAT on Z=0!)
//     v2: Bottom ends of orange U-arch tuck inward by 3.5 mm underneath circular headlights (Y = +-7.9, Z = 9.2..10.5)
//         forming the exact signature CRRC #1458 lower orange corner tabs!
module orange_era3_front_arch_orange() {
    x_in     = ol3_half_l - ol3_front_t; // 110.45 mm
    collar_t = ol3_front_t + 0.25;       // 3.65 mm crisp wrap collar!

    union() {
        difference() {
            // Outer U-shaped silhouette flush with body & roof arch (Z = 9.2 .. 42.0)
            translate([x_in, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(collar_t)
                        ol3_front_outer_2d(inset=0);

            // Cut out interior opening matching black mask perimeter (+ tol clearance!)
            translate([x_in - 0.5, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(collar_t + 1.0)
                        ol3_front_outer_2d(inset=2.05 + ol_tol_snap);

            // Open bottom center between the tucked lower vibrant-orange corner tabs (Y = -7.9 .. +7.9)!
            translate([x_in - 0.6, -7.9, ol3_z_bot + 1.0])
                cube([collar_t + 1.2, 15.8, 5.2]);
            // Open upper headlight bay above the tucked lower corner tabs (Z = 10.6 .. 14.0, Y = -13.9 .. +13.9)
            translate([x_in - 0.6, -13.9, ol3_z_bot + 3.2])
                cube([collar_t + 1.2, 27.8, 3.8]);
        }
    }
}

// 3G. Era 3 Longitudinally Corrugated Stainless Steel Roof Half w/ 1 Flush HVAC Bay Pocket per Half (Qty 2!)
//     v2: DELETE 4 protruding black bricks & black roof spine!
//         Add continuous longitudinal stainless corrugations (0.35 mm relief ribs @ 1.2 mm spacing)
//         + 1 flush metallic-framed recessed HVAC pocket centered at X = 52.0 mm (48 x 15 mm -> 2 bays total on car!)
module orange_era3_roof_silver_half() {
    body_l = ol3_half_l - ol3_front_t; // 110.45 mm
    roof_h = ol3_z_roof - ol3_z_cant;  // 7.6 mm

    difference() {
        union() {
            // Hollow sleek CRRC arched stainless roof shell
            difference() {
                translate([0, 0, ol3_z_cant])
                    rotate([90, 0, 90])
                        linear_extrude(body_l)
                            ol3_roof_profile_2d(ol3_w_roof, roof_h, inset=0);
                translate([-1.0, 0, ol3_z_cant - 0.3])
                    rotate([90, 0, 90])
                        linear_extrude(body_l + 2.0)
                            ol3_roof_profile_2d(ol3_w_roof, roof_h, inset=2.10);
            }

            // SIGNATURE CRRC LONGITUDINAL STAINLESS ROOF CORRUGATIONS (0.35 mm relief ribs spaced 1.2 mm apart!)
            // Runs cleanly end-to-end across the curved silver-grey roof crown (matches orange_era3_01400.jpg!)
            for (ry = [-13.2 : 1.2 : 13.2]) {
                rz = ol3_roof_z(ry);
                translate([0.2, ry - 0.28, rz - 0.35])
                    cube([body_l - 0.4, 0.56, 0.70]);
            }

            // Flush low-profile metallic HVAC bay perimeter frame bezel (centered at X = 52.0 mm, 48 x 15 mm, <=0.4mm proud!)
            translate([28.0, -7.5, ol3_z_roof - 0.85])
                cube([48.0, 15.0, 1.20]);

            // Subtle transverse stainless roof panel seam lines
            for (rx = [22.0, 82.0]) {
                translate([rx - 0.2, 0, ol3_z_cant])
                    rotate([90, 0, 90])
                        linear_extrude(0.4)
                            ol3_roof_profile_2d(ol3_w_roof + 0.16, roof_h + 0.16, inset=0);
            }

            // Center alignment tongue at X = 0 (+Y inner wall)
            ol_center_tongue(ol3_w_roof, ol3_z_cant, 3.0, ol_wall);
        }

        // Bottom female snap groove clicking over Unbroken Gloss-Black Window Band
        translate([0, 0, ol3_z_cant - 0.15])
            ol_half_lip_ring(body_l + 0.5, ol3_w_roof, ol3_nose_r, ol_lip_h + 0.35, ol_tol_snap, ol_wall, open_nose=true);

        // Flush Recessed Pocket inside the Metallic HVAC Frame Bezel (X = 29.0..75.0, Y = -6.6..+6.6)!
        // Leaves a crisp 1.0 mm silver metallic perimeter rim around the flush dark slatted fan grille!
        translate([29.0, -6.6, ol3_z_roof - 0.75])
            cube([46.0, 13.2, 2.0]);
    }
}

// 3H. Era 3 Flush Low-Profile Dark Slatted HVAC Louver Grille Insert Half (Qty 2! Prints FLAT on Z=0!)
//     v2: Drops flush inside metallic frame at X = +-52 mm (protruding <= 0.35 mm above roof curve — NO bricks, NO spine!)
module orange_era3_roof_hvac_black_half() {
    z_base = ol3_z_roof - 0.72;
    difference() {
        // Flush low-profile dark HVAC fan/louver cassette (45.4 x 12.6 x 1.05 mm)
        translate([29.3, -6.3, z_base])
            cube([45.4, 12.6, 1.05]);

        // Fine slatted intake/exhaust louver grilles along both outer sections
        for (vx = [31.2 : 2.2 : 44.5]) {
            translate([vx, -5.2, z_base + 0.45])
                cube([1.1, 10.4, 0.85]);
        }
        for (vx = [58.5 : 2.2 : 72.0]) {
            translate([vx, -5.2, z_base + 0.45])
                cube([1.1, 10.4, 0.85]);
        }
        // Center dual circular HVAC condenser fan shroud grille recesses (authentic CRRC #1458 detail!)
        for (fx = [48.2, 55.0]) {
            translate([fx, 0, z_base + 0.48])
                difference() {
                    cylinder(d=5.8, h=0.80, $fn=24);
                    translate([0, 0, -0.2]) cylinder(d=4.4, h=1.2, $fn=20);
                }
            translate([fx, 0, z_base + 0.55])
                cylinder(d=2.0, h=0.75, $fn=16);
        }
    }
}

// 3I. Era 3 Trackside Museum Plaque
module orange_era3_plaque() {
    ol_era_plaque("ORANGE LINE - ERA 3", "01400 SERIES (#1458)", "2019-PRESENT CRRC");
}


// =============================================================================
// PRINTABLE PRE-ORIENTED WRAPPERS (100% Flat on Z = 0, Zero Supports on MINI+!)
// Every single part <= 125 mm!
// =============================================================================

// Era 1: 01100 Series (#01100) Printable Parts
module print_orange_era1_chassis_a_black()       { translate([5.5, 0, -(ol1_z_deck - ol_deck_t)]) orange_era1_chassis_a_black(); }
module print_orange_era1_chassis_b_black()       { translate([ol1_half_l + 7.4, 0, -(ol1_z_deck - ol_deck_t)]) orange_era1_chassis_b_black(); }
module print_orange_era1_lower_orange_half()     { translate([3.0, 0, -ol1_z_bot])  orange_era1_lower_orange_half(); }
module print_orange_era1_upper_grey_half()       { translate([3.0, 0, -ol1_z_belt]) orange_era1_upper_grey_half(); }
module print_orange_era1_roof_silver_half()      { translate([3.0, 0, -ol1_z_cant]) orange_era1_roof_silver_half(); }
module print_orange_era1_front_grey()            { rotate([0, -90, 0]) translate([-(ol1_half_l - ol1_front_t), 0, -ol1_z_bot]) orange_era1_front_grey(); }
module print_orange_era1_plaque()                { orange_era1_plaque(); }

// Era 2: 01200 Series (#01200) Printable Parts
module print_orange_era2_chassis_a_black()       { translate([5.5, 0, -(ol2_z_deck - ol_deck_t)]) orange_era2_chassis_a_black(); }
module print_orange_era2_chassis_b_black()       { translate([ol2_half_l + 7.4, 0, -(ol2_z_deck - ol_deck_t)]) orange_era2_chassis_b_black(); }
module print_orange_era2_skirt_silver_half()     { translate([3.0, 0, -ol2_z_bot])   orange_era2_skirt_silver_half(); }
module print_orange_era2_lower_orange_half()     { translate([3.0, 0, -ol2_z_skirt]) orange_era2_lower_orange_half(); }
module print_orange_era2_upper_white_half()      { translate([3.0, 0, -ol2_z_belt])  orange_era2_upper_white_half(); }
module print_orange_era2_roof_grey_half()        { translate([3.0, 0, -ol2_z_cant])  orange_era2_roof_grey_half(); }
module print_orange_era2_plaque()                { orange_era2_plaque(); }

// Era 3: 01400 Series (#1458) Printable Parts
module print_orange_era3_chassis_a_black()       { translate([5.5, 0, -(ol3_z_deck - ol_deck_t)]) orange_era3_chassis_a_black(); }
module print_orange_era3_chassis_b_black()       { translate([ol3_half_l + 7.4, 0, -(ol3_z_deck - ol_deck_t)]) orange_era3_chassis_b_black(); }
module print_orange_era3_lower_silver_half()     { translate([3.0, 0, -ol3_z_bot])     orange_era3_lower_silver_half(); }
module print_orange_era3_stripe_orange_half()    { translate([3.0, 0, -ol3_z_stripe0]) orange_era3_stripe_orange_half(); }
module print_orange_era3_upper_black_half()      { translate([3.0, 0, -ol3_z_stripe1]) orange_era3_upper_black_half(); }
module print_orange_era3_front_mask_black()      { rotate([0, -90, 0]) translate([-(ol3_half_l - ol3_front_t), 0, -ol3_z_bot]) orange_era3_front_mask_black(); }
module print_orange_era3_front_arch_orange()     { rotate([0, -90, 0]) translate([-(ol3_half_l - ol3_front_t), 0, -ol3_z_bot]) orange_era3_front_arch_orange(); }
module print_orange_era3_roof_silver_half()      { translate([3.0, 0, -ol3_z_cant]) orange_era3_roof_silver_half(); }
module print_orange_era3_roof_hvac_black_half()  { translate([-29.3, 0, -(ol3_z_roof - 0.72)]) orange_era3_roof_hvac_black_half(); }
module print_orange_era3_plaque()                { orange_era3_plaque(); }


// =============================================================================
// CLI EXPORT SELECTOR (All 24 Orange Line STLs)
// =============================================================================
part = "none";

// Era 1: 01100 Series (#01100)
if (part == "orange_era1_chassis_a_black")       print_orange_era1_chassis_a_black();
if (part == "orange_era1_chassis_b_black")       print_orange_era1_chassis_b_black();
if (part == "orange_era1_lower_orange_half_x2")  print_orange_era1_lower_orange_half();
if (part == "orange_era1_upper_grey_half_x2")    print_orange_era1_upper_grey_half();
if (part == "orange_era1_roof_silver_half_x2")   print_orange_era1_roof_silver_half();
if (part == "orange_era1_front_grey_x2")         print_orange_era1_front_grey();
if (part == "orange_era1_plaque")                print_orange_era1_plaque();

// Era 2: 01200 Series (#01200)
if (part == "orange_era2_chassis_a_black")       print_orange_era2_chassis_a_black();
if (part == "orange_era2_chassis_b_black")       print_orange_era2_chassis_b_black();
if (part == "orange_era2_skirt_silver_half_x2")  print_orange_era2_skirt_silver_half();
if (part == "orange_era2_lower_orange_half_x2")  print_orange_era2_lower_orange_half();
if (part == "orange_era2_upper_white_half_x2")   print_orange_era2_upper_white_half();
if (part == "orange_era2_roof_grey_half_x2")     print_orange_era2_roof_grey_half();
if (part == "orange_era2_plaque")                print_orange_era2_plaque();

// Era 3: 01400 Series (#1458)
if (part == "orange_era3_chassis_a_black")       print_orange_era3_chassis_a_black();
if (part == "orange_era3_chassis_b_black")       print_orange_era3_chassis_b_black();
if (part == "orange_era3_lower_silver_half_x2")  print_orange_era3_lower_silver_half();
if (part == "orange_era3_stripe_orange_half_x2") print_orange_era3_stripe_orange_half();
if (part == "orange_era3_upper_black_half_x2")   print_orange_era3_upper_black_half();
if (part == "orange_era3_front_mask_black_x2")   print_orange_era3_front_mask_black();
if (part == "orange_era3_front_arch_orange_x2")  print_orange_era3_front_arch_orange();
if (part == "orange_era3_roof_silver_half_x2")   print_orange_era3_roof_silver_half();
if (part == "orange_era3_roof_hvac_black_x2")    print_orange_era3_roof_hvac_black_half();
if (part == "orange_era3_plaque")                print_orange_era3_plaque();
