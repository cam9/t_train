// =============================================================================
// MBTA Blue Line Historical Fleet — All 3 Eras in 1:87 HO Scale (v2.0)
//   - Era 1: 0500 Series (St. Louis #3 / Pullman #1-#2, 1924-1980, #0557)
//            169.9 x 30.1 x 40.4 mm — True parabolic barrel-arch roof crown,
//            wide 4.8mm slatted roof resistor grids, taller 10.4mm windows + cab
//            sash bar, diamond scissor pantograph, flat riveted steel nose,
//            black "REVERE" transom, cyclops headlamp, centered (T) & 0557 board!
//   - Era 2: 0600 Series (Hawker Siddeley #4, 1978-2009, #0610)
//            171.1 x 32.4 x 40.9 mm — 2.2mm brushed silver lower sill skirt +
//            slim 0.9mm tubular silver front headlight bumper cages, fluted bright
//            cerulean-blue lower panels, door-bottom guide rails, white upper band
//            w/ taller 10.2mm gasketed windows, cab sliding-sash bar, solid black
//            (T) roundels, rounded grey brow w/ black "BOWDOIN" sign & louvered roof!
//   - Era 3: 0700 Series (Siemens #5, 2008-Present, #0700)
//            168.2 x 32.4 x 42.2 mm — Bright brushed stainless-steel SILVER upper
//            side body & 2.3mm silver/white belt strip above continuous bright
//            royal-blue waist stripe (wrapping uniformly across center storm door!),
//            snap-in sculpted matte-black front cab mask, taller domed white/silver
//            forehead w/ pitch-black "WONDERLAND" LED box, stainless anti-climber
//            rails, chunky front coupler, HVAC pods & single-arm Z-pantograph!
//
// Compatibility & Printability:
//   - True 1:87 HO Gauge (16.5 mm track, rail_top_z = 7.4 mm, axle_z = 5.8 mm)
//   - Shared GW1812-N20 Powered Bogie + Trailing Bogie mounting interface
//   - Every single part <= 176 mm -> ONE seamless piece per color on Prusa MINI+!
//   - Zero-support print orientation (all parts pre-oriented flat on Z = 0)
//   - Snap-fit interlocking color lips: bl_tol_snap = 0.25 mm
//   - Unmistakably marked by era: 2-line recessed underframe stamp + snap-on
//     trackside museum display plaque per era (ready for M600 white/silver swap!)
// =============================================================================

include <params.scad>;
use <chassis_and_bogies.scad>;

$fn = 36;

// --- Shared Blue Line Fleet Constants ---
bl_tol_snap = 0.25;  // Interlocking color-band snap-fit tolerance (mm)
bl_lip_h    = 1.25;  // Interlocking registration ridge height
bl_wall     = 1.55;  // Crisp 3-4 perimeter PLA shell wall thickness
bl_deck_t   = 1.80;  // Rigid HO chassis deck thickness

// --- Era 1: 0500 Series (#0557) Master Dimensions ---
e1_l        = 169.9;
e1_w        = 30.1;
e1_w_roof   = 29.9;
e1_nose_r   = 1.3;   // Crisp riveted vintage steel box corner
e1_z_bot    = 7.4;
e1_z_deck   = 9.2;
e1_z_belt   = 19.6;  // Deep vintage blue lower -> Warm white upper window band
e1_z_cant   = 32.6;  // White window band -> Parabolic barrel-arch silver roof
e1_z_roof   = 40.4;  // True curved barrel-arch dome crown (+1.8mm fuller crown!)
e1_bogie_x  = 50.0;
e1_end_t    = 2.6;   // Front & rear dark-blue riveted bulkhead thickness

// --- Era 2: 0600 Series (#0610) Master Dimensions ---
e2_l        = 171.1;
e2_w        = 32.4;
e2_w_roof   = 31.6;
e2_nose_r   = 2.1;   // PATH-derived aluminum rounded corner
e2_z_bot    = 7.4;
e2_z_sill   = 9.6;   // Top of 2.2mm brushed silver aluminum lower sill skirt!
e2_z_deck   = 9.2;
e2_z_belt   = 20.4;  // Fluted cerulean-blue lower -> Crisp white upper band
e2_z_cant   = 33.4;  // White upper -> Rounded grey forehead brow & roof
e2_z_roof   = 40.9;  // Top of louvered roof resistor fairing
e2_bogie_x  = 51.0;

// --- Era 3: 0700 Series (#0700) Master Dimensions ---
e3_l        = 168.2;
e3_w        = 32.4;
e3_w_roof   = 31.0;
e3_nose_r   = 2.2;
e3_z_bot    = 7.4;
e3_z_deck   = 9.2;
e3_z_blue0  = 11.4;  // Top of 4.0mm brushed stainless lower skirt -> Royal-blue stripe
e3_z_blue1  = 16.9;  // Top of 5.5mm bold MBTA royal-blue waist stripe -> 2.3mm silver belt
e3_z_mask0  = 19.2;  // Top of 2.3mm silver/white belt strip -> Cab mask & panoramic windows
e3_z_cant   = 33.6;  // Top of brushed stainless upper body -> Tall domed white/silver brow
e3_z_brow   = 40.9;  // Smooth parabolic white/silver roof crown (+1.8mm taller domed brow!)
e3_z_roof   = 42.2;  // Top of sleek low-profile HVAC pods
e3_bogie_x  = 50.0;


// =============================================================================
// SHARED GEOMETRY HELPERS (100% Watertight, Zero Coplanar Overlaps)
// =============================================================================

// Centered 2D rounded rectangle plan (X = -l/2..+l/2, Y = -w/2..+w/2)
module bl_plan_2d(l, w, r=1.8) {
    rr = min(r, w/2 - 0.1, l/2 - 0.1);
    offset(r=rr) offset(delta=-rr)
        square([l, w], center=true);
}

// Hollow lofted body band from z0..z1 (optional smooth taper in length/width)
module bl_band_hollow(z0, z1, l0, l1, w0, w1, r0, r1, wall=bl_wall) {
    difference() {
        hull() {
            translate([0, 0, z0])
                linear_extrude(0.06) bl_plan_2d(l0, w0, r0);
            translate([0, 0, z1 - 0.06])
                linear_extrude(0.06) bl_plan_2d(l1, w1, r1);
        }
        hull() {
            translate([0, 0, z0 - 0.6])
                linear_extrude(0.06)
                    bl_plan_2d(l0 - 2*wall, w0 - 2*wall, max(0.6, r0 - wall*0.7));
            translate([0, 0, z1 + 0.6])
                linear_extrude(0.06)
                    bl_plan_2d(l1 - 2*wall, w1 - 2*wall, max(0.6, r1 - wall*0.7));
        }
    }
}

// Continuous perimeter snap-fit lip ring (cl = 0 for male ridge, cl = bl_tol_snap for female groove)
module bl_lip_ring(l, w, r, h=bl_lip_h, cl=0, wall=bl_wall) {
    mid_in = wall * 0.5;
    half_t = 0.34;
    ol = l - 2*(mid_in - half_t) + 2*cl;
    ow = w - 2*(mid_in - half_t) + 2*cl;
    il = l - 2*(mid_in + half_t) - 2*cl;
    iw = w - 2*(mid_in + half_t) - 2*cl;
    difference() {
        linear_extrude(h) bl_plan_2d(ol, ow, max(0.8, r - 0.4));
        translate([0, 0, -0.4])
            linear_extrude(h + 0.8) bl_plan_2d(il, iw, max(0.5, r - 1.1));
    }
}

// Raised embossed MBTA (T) Roundel Medallion (oriented along +Y outward face, crossbar at +Z TOP!)
module mbta_t_roundel(d=4.8, relief=0.50) {
    // rotate([-90,0,0]) maps local (x, y, z) -> world (x, +z, -y), so -Y is TOP (+Z)!
    rotate([-90, 0, 0]) {
        // Backing disc embedded 0.35mm into body wall
        translate([0, 0, -0.35]) cylinder(d=d, h=0.35 + relief * 0.55, $fn=28);
        // Outer raised ring border
        translate([0, 0, 0])
            difference() {
                cylinder(d=d, h=relief, $fn=28);
                translate([0, 0, -0.2]) cylinder(d=d - 0.85, h=relief + 0.5, $fn=24);
            }
        // Iconic right-side-up bold 'T' crossbar (at top, -Y -> +Z) & vertical stem (+Y -> -Z)
        translate([0, -d*0.16, relief * 0.5])
            cube([d * 0.56, d * 0.17, relief], center=true);
        translate([0,  d*0.09, relief * 0.5])
            cube([d * 0.18, d * 0.50, relief], center=true);
    }
}

// High-Contrast (T) Graphic Relief Layer (used in preview for crisp white-disc + black-T contrast!)
module mbta_t_roundel_white_disc(d=4.8, h=0.32) {
    rotate([-90, 0, 0])
        translate([0, 0, -0.1]) cylinder(d=d, h=h + 0.1, $fn=28);
}

module mbta_t_roundel_black_glyph(d=4.8, z_off=0.22, h=0.34) {
    rotate([-90, 0, 0]) {
        translate([0, 0, z_off])
            difference() {
                cylinder(d=d, h=h, $fn=28);
                translate([0, 0, -0.1]) cylinder(d=d - 0.85, h=h + 0.2, $fn=24);
            }
        translate([0, -d*0.16, z_off + h/2])
            cube([d * 0.56, d * 0.18, h], center=true);
        translate([0,  d*0.09, z_off + h/2])
            cube([d * 0.19, d * 0.50, h], center=true);
    }
}

// Snap-In Central Underbody Equipment Box (sits between trucks at Z = 3.9 .. 7.4 mm, clears rails!)
// Prints flat on Z = 0 beside the chassis -> 100% zero-support, snaps cleanly into chassis belly!
module bl_underbody_box(blen=35.0, bw=18.5, bh=3.5) {
    union() {
        // Main underbody inverter / resistor / air-brake equipment enclosure
        translate([-blen/2, -bw/2, 0]) cube([blen, bw, bh]);
        // Sculpted side access panel ribs & cooling louver fins along both visible faces
        for (sy = [-1, 1]) {
            for (rx = [-blen/2 + 3.0 : 5.0 : blen/2 - 3.0]) {
                translate([rx - 0.6, sy > 0 ? bw/2 - 0.1 : -bw/2 - 0.35, 0.5])
                    cube([1.2, 0.45, bh - 1.0]);
            }
        }
        // Dual snap-in mounting pins (snap into underside of chassis floor!)
        for (px = [-blen/3, blen/3]) {
            translate([px, 0, bh - 0.1]) cylinder(d=2.4, h=1.4, $fn=16);
        }
    }
}

// Heavy-Rail Snap-In Automatic Subway Coupler Head (mounts beneath nose sill at Z = 4.0..8.0 mm!)
module bl_heavy_coupler(cw=5.5, cl=3.8, ch=4.0) {
    union() {
        // Main chunky automatic coupler head block
        translate([0, -cw/2, 0]) cube([cl, cw, ch]);
        // Sculpted electric drum contacts underneath + centering rib
        translate([cl - 0.2, -cw/2 + 0.6, 0.4]) cube([0.9, cw - 1.2, ch - 0.8]);
        // Draft-gear mounting tang plugging into chassis end pocket
        translate([-3.0, -1.6, ch - 1.6]) cube([3.2, 3.2, 1.6]);
    }
}

// Shared Full-Length 1-Piece HO Chassis Core (GW1812-N20 Powered + Trailing Bogie Compatible!)
// Embosses crisp 2-line era identification cleanly into flat underframe belly!
module bl_ho_chassis_core(car_l, car_w, z_deck, bogie_x, wall, under_line1, under_line2, has_vintage_boxes=false) {
    inner_l = car_l - 2*wall - 2*bl_tol_snap - 1.6;
    inner_w = car_w - 2*wall - 2*bl_tol_snap;
    dt      = bl_deck_t;
    z_base  = z_deck - dt;

    difference() {
        union() {
            // Main rigid HO floor plate
            translate([0, 0, z_base])
                linear_extrude(dt) bl_plan_2d(inner_l, inner_w, 1.4);

            // Side longitudinal stiffening walls (also guide body shell alignment!)
            for (sy = [-1, 1]) {
                translate([-inner_l/2 + 4.0, sy > 0 ? inner_w/2 - 1.5 : -inner_w/2, z_deck - 0.1])
                    cube([inner_l - 8.0, 1.5, 3.0]);
            }

            // Front Powered Bogie (+X) Overhead Pivot Crossbar (clears GW1812-N20 gearbox at Z=14.2!)
            for (sy = [-1, 1]) {
                translate([bogie_x - 3.6, sy > 0 ? inner_w/2 - 2.2 : -inner_w/2, z_deck - 0.1])
                    cube([7.2, 2.2, 7.6]);
            }
            translate([bogie_x - 3.6, -inner_w/2, 14.2])
                cube([7.2, inner_w, 2.5]);
            translate([bogie_x, 0, 14.0])
                cylinder(d=8.8, h=2.9, $fn=24);

            // Rear Trailing Bogie (-X) Pivot Boss
            translate([-bogie_x, 0, z_base])
                cylinder(d=10.2, h=dt + 2.0, $fn=24);

            // Central Electronics / Slim LiPo + QT Py Tray (X = -28 .. +22)
            for (sy = [-1, 1]) {
                translate([-28.0, sy > 0 ? 9.2 : -10.5, z_deck - 0.1])
                    cube([50.0, 1.3, 3.8]);
            }

            // Era 1 internal floor battery/resistor ballast ribs
            if (has_vintage_boxes) {
                for (sy = [-1, 1]) {
                    translate([-22.0, sy > 0 ? 5.6 : -9.0, z_deck - 0.1])
                        cube([40.0, 3.4, 2.0]);
                }
            }

            // Front & Rear Heavy-Rail Coupler Draft-Gear Anchors (bottom flush at z_base -> 0 supports!)
            for (sx = [-1, 1]) {
                translate([sx * (inner_l/2 - 1.2), 0, z_base]) {
                    translate([sx > 0 ? 0 : -4.2, -3.1, 0])
                        cube([4.2, 6.2, 2.4]);
                }
            }
        }

        // Front Powered Bogie GW1812-N20 Gearbox & Wheel Cutout (X = bogie_x-23..+20 -> 2mm solid wall before M2.5 boss!)
        translate([bogie_x - 23.0, -11.3, z_base - 1.0])
            cube([43.0, 22.6, 7.2]);
        translate([bogie_x, 0, 13.0])
            cylinder(d=3.3, h=5.0, $fn=20);

        // Rear Trailing Bogie Wheel Clearance Slots + M3 Kingpin Bore
        translate([-bogie_x, 0, z_base - 1.0])
            cylinder(d=3.3, h=6.0, $fn=20);
        for (sy = [-1, 1]) {
            translate([-bogie_x - 17.0, sy > 0 ? 7.1 : -11.4, z_base - 1.0])
                cube([34.0, 4.3, 3.8]);
        }

        // 4x M2.5 Body-Shell Retention Screw Clearance Holes (near ends & mid)
        for (mx = [-inner_l/2 + 9.0, inner_l/2 - 9.0]) {
            for (my = [-(inner_w/2 - 3.6), (inner_w/2 - 3.6)]) {
                translate([mx, my, z_base - 1.0])
                    cylinder(d=2.7, h=5.0, $fn=16);
            }
        }

        // Twin Snap-In Mounting Sockets for Central Underbody Equipment Box
        for (px = [-11.5, 11.5]) {
            translate([px, 0, z_base - 0.2])
                cylinder(d=2.4 + bl_tol_snap, h=1.5, $fn=16);
        }

        // Embossed (Recessed 0.55 mm) 2-Line Underframe Era Identification Stamp!
        translate([-3.0, 3.2, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line1, size=2.4, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
        translate([-3.0, -3.2, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line2, size=2.2, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
    }
}

// Shared Snap-On HO Trackside Museum Display Plaque (Zero-Support 32-deg Lectern!)
// Split cleanly into plinth base + raised text/border/T-logo relief so M600 white/silver preview pops!
module bl_era_plaque_base() {
    pw       = 72.0;
    pd       = 21.0;
    top_flat = 2.6;
    ph_front = 3.4;
    ph_back  = 14.8;

    union() {
        // Solid trapezoidal museum plinth body (flat bottom on Z = 0, zero overhang!)
        hull() {
            translate([-pw/2, 0, 0]) cube([pw, pd, ph_front]);
            translate([-pw/2, pd - top_flat, 0]) cube([pw, top_flat, ph_back]);
        }
        // Trackside snap-under foot lip (slips cleanly under HO track ties!)
        translate([-16.0, pd - 0.5, 0]) cube([32.0, 5.5, 1.4]);
        translate([-12.0, pd + 3.6, 1.2]) cube([24.0, 1.4, 1.1]);
    }
}

module bl_era_plaque_relief(line1, line2, line3) {
    pw       = 72.0;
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
            // Raised crisp 3-line era text (0.85 mm proud of sloped face — zero clipping!)
            translate([5.6, face_len * 0.76, -0.30])
                linear_extrude(1.15)
                    text(line1, size=3.1, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
            translate([5.6, face_len * 0.50, -0.30])
                linear_extrude(1.15)
                    text(line2, size=2.9, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
            translate([5.6, face_len * 0.24, -0.30])
                linear_extrude(1.15)
                    text(line3, size=2.15, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
        }
}

module bl_era_plaque(line1, line2, line3) {
    union() {
        bl_era_plaque_base();
        bl_era_plaque_relief(line1, line2, line3);
    }
}


// =============================================================================
// =============================================================================
// SECTION A — ERA 1: 0500 SERIES (ST. LOUIS #3 / PULLMAN #1-#2, 1924-1980, #0557)
// Dimensions: 169.9 x 30.1 x 40.4 mm (ONE seamless piece per color on MINI+!)
// =============================================================================
// =============================================================================

// Helper: Era 1 TRUE continuous circular/parabolic BARREL-ARCH roof profile!
// (R ≈ 27 mm smooth continuous dome arch rising cleanly across the 30.1 mm width!)
module e1_roof_profile_2d(w=e1_w_roof, h=(e1_z_roof - e1_z_cant), inset=0) {
    hw = w/2 - inset;
    hh = h - inset;
    // Continuous 24-segment parabolic/circular dome arch (smooth barrel crown, zero flat top!)
    eave_h = hh * 0.16;
    arch_h = hh - eave_h;
    n = 24;
    pts = concat(
        [[-hw, 0]],
        [for (i = [0 : n])
            let(u = -1 + 2 * i / n,
                y = u * hw,
                // Smooth circular-parabolic arch blending full shoulders into true curved dome crown!
                z = eave_h + arch_h * pow(max(0, 1 - u*u), 0.62))
            [y, z]
        ],
        [[hw, 0]]
    );
    polygon(points=pts);
}

// 1A. Era 1 Black Chassis + Central Underbody Box (34 x 18 x 3.5 mm)
module blue_era1_chassis_black() {
    bl_ho_chassis_core(
        car_l=e1_l, car_w=e1_w, z_deck=e1_z_deck, bogie_x=e1_bogie_x,
        wall=bl_wall, under_line1="ERA 1: 0500 SERIES", under_line2="(1924-1980) #0557",
        has_vintage_boxes=true
    );
}
module blue_era1_underbody_box() { bl_underbody_box(34.0, 18.0, 3.5); }

// 1B. Era 1 Lower Dark-Blue Body + Full-Height Dark-Blue Riveted Barrel-Arched Bulkhead Ends!
module blue_era1_lower_blue() {
    inner_span = e1_l - 2*e1_end_t; // 164.7 mm between front & rear bulkheads

    difference() {
        union() {
            // Lower riveted steel side skirt & waist belt (Z = 7.4 .. 19.6)
            bl_band_hollow(e1_z_bot, e1_z_belt, e1_l, e1_l, e1_w, e1_w, e1_nose_r, e1_nose_r, bl_wall);

            // Raised beltline sill molding bar & lower skirt rub rail + vertical rivet battens
            for (sy = [-1, 1]) {
                translate([-inner_span/2, sy > 0 ? e1_w/2 - 0.1 : -e1_w/2 - 0.35, e1_z_belt - 0.95])
                    cube([inner_span, 0.45, 0.95]);
                translate([-inner_span/2, sy > 0 ? e1_w/2 - 0.1 : -e1_w/2 - 0.30, e1_z_bot + 0.6])
                    cube([inner_span, 0.40, 0.85]);
                for (rx = [-78.5, -67.5, -47.0, -25.0, -7.8, 7.8, 25.0, 47.0, 67.5, 78.5]) {
                    translate([rx - 0.22, sy > 0 ? e1_w/2 - 0.08 : -e1_w/2 - 0.25, e1_z_bot + 1.3])
                        cube([0.44, 0.33, e1_z_belt - e1_z_bot - 2.1]);
                }
                // Centered embossed MBTA (T) Roundel Medallion (Ø5.0 mm) on lower waist!
                translate([0, sy * (e1_w/2), (e1_z_bot + e1_z_belt)/2 + 0.3])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        mbta_t_roundel(d=5.0, relief=0.52);
            }

            // Interlocking side beltline snap-fit ridges (accepting blue_era1_upper_white!)
            for (sy = [-1, 1]) {
                translate([-inner_span/2 + 0.6, sy > 0 ? e1_w/2 - bl_wall/2 - 0.34 : -e1_w/2 + bl_wall/2 - 0.34, e1_z_belt - 0.08])
                    cube([inner_span - 1.2, 0.68, bl_lip_h + 0.08]);
            }

            // Internal M2.5 chassis retention bosses (4 corners)
            for (mx = [-(e1_l/2 - bl_wall - bl_tol_snap - 9.8), (e1_l/2 - bl_wall - bl_tol_snap - 9.8)]) {
                for (my = [-(e1_w/2 - bl_wall - bl_tol_snap - 3.6), (e1_w/2 - bl_wall - bl_tol_snap - 3.6)]) {
                    translate([mx, my, e1_z_bot])
                        cylinder(d=4.6, h=3.6, $fn=18);
                }
            }

            // FULL-HEIGHT DARK-BLUE FLAT RIVETED STEEL FRONT & REAR BULKHEAD ENDS!
            for (sx = [-1, 1]) {
                x_face = sx * (e1_l/2);
                x_in   = sx * (e1_l/2 - e1_end_t);
                // Main vertical bulkhead wall (Z = 19.4 .. 32.8)
                translate([sx > 0 ? x_in : x_face, -e1_w/2, e1_z_belt - 0.2])
                    cube([e1_end_t, e1_w, e1_z_cant - e1_z_belt + 0.3]);
                // Barrel-arched upper forehead bulkhead (Z = 32.6 .. 40.4) matching dome roof!
                translate([sx > 0 ? x_in : x_face, 0, e1_z_cant - 0.1])
                    rotate([90, 0, 90])
                        linear_extrude(e1_end_t)
                            e1_roof_profile_2d(w=e1_w_roof, h=(e1_z_roof - e1_z_cant), inset=0);

                // Heavy riveted steel nose bumper sill beam
                translate([sx > 0 ? x_face - 0.1 : x_face - 1.0, -e1_w/2 + 0.6, e1_z_bot])
                    cube([1.1, e1_w - 1.2, 2.2]);

                // Iconic Vintage X-Lattice Safety Accordion End Gates (flanking storm door!)
                for (sy = [-1, 1]) {
                    gx = sx > 0 ? x_face - 0.05 : x_face - 0.65;
                    gy = sy * 9.6;
                    translate([gx, gy - 3.2, e1_z_bot + 2.0]) cube([0.7, 0.55, 10.6]);
                    translate([gx, gy + 2.65, e1_z_bot + 2.0]) cube([0.7, 0.55, 10.6]);
                    for (zb = [e1_z_bot + 4.8, e1_z_bot + 9.6]) {
                        for (sa = [-1, 1]) {
                            translate([gx + 0.35, gy, zb])
                                rotate([sa * 42, 0, 0])
                                    cube([0.55, 6.8, 0.45], center=true);
                        }
                    }
                    // Vintage lower marker/tail button housing
                    translate([sx > 0 ? x_face - 0.1 : x_face - 0.7, sy * 9.5, e1_z_bot + 5.6])
                        rotate([0, 90, 0]) cylinder(d=1.9, h=0.8, $fn=16);
                }

                // Protruding "REVERE" Destination Transom Box above Center Storm Door
                translate([sx > 0 ? x_face - 0.2 : x_face - 0.9, -6.2, e1_z_cant - 0.2])
                    cube([1.1, 12.4, 3.0]);
                translate([sx > 0 ? x_face + 0.75 : x_face - 0.75, 0, e1_z_cant + 1.3])
                    rotate([90, 0, sx > 0 ? 90 : -90])
                        linear_extrude(0.45)
                            text("REVERE", size=1.85, font="DejaVu Sans:style=Bold",
                                 halign="center", valign="center");

                // Iconic Large Circular Cyclops Roof Headlight Lamp centered in Barrel-Arch Forehead!
                translate([sx > 0 ? x_face - 0.2 : x_face - 1.0, 0, e1_z_cant + 5.2])
                    rotate([0, 90, 0])
                        cylinder(d=4.3, h=1.2, $fn=24);

                // Twin Small Upper Corner Marker Lamps flanking the "REVERE" arch
                for (sy = [-1, 1]) {
                    translate([sx > 0 ? x_face - 0.2 : x_face - 0.85, sy * 9.2, e1_z_cant + 2.8])
                        rotate([0, 90, 0])
                            cylinder(d=2.1, h=1.05, $fn=18);
                }

                // Vertical corner grab-iron ribs
                for (sy = [-1, 1]) {
                    translate([sx > 0 ? x_face - 0.15 : x_face - 0.45, sy * (e1_w/2 - 1.1), e1_z_bot + 2.5])
                        cube([0.6, 0.55, e1_z_cant - e1_z_bot - 3.5]);
                }
            }
        }

        // Bogie wheel-swing relief notches on lower skirt around X = ±50 mm
        for (bx = [-e1_bogie_x, e1_bogie_x]) {
            translate([bx - 16.5, -e1_w/2 - 1.5, e1_z_bot - 0.5])
                cube([33.0, e1_w + 3.0, 2.3]);
        }

        // 2 Double Sliding Door vertical parting seam grooves on lower blue body (X = ±36.5)
        for (sy = [-1, 1]) {
            for (dx = [-43.0, -36.5, -30.0, 30.0, 36.5, 43.0]) {
                translate([dx - 0.2, sy > 0 ? e1_w/2 - 0.35 : -e1_w/2 - 0.35, e1_z_bot + 1.2])
                    cube([0.4, 0.7, e1_z_belt - e1_z_bot - 1.5]);
            }
        }

        // Front & Rear Bulkhead Cutouts: Recessed Center Storm Door + Taller Twin Cab Windows!
        for (sx = [-1, 1]) {
            x_face = sx * (e1_l/2);
            // Deep recessed center storm door doorway recess
            translate([sx > 0 ? x_face - 1.1 : x_face - 0.5, -3.7, e1_z_bot + 2.2])
                cube([1.6, 7.4, e1_z_cant - e1_z_bot - 2.6]);
            // Storm door tall window cutout
            translate([sx > 0 ? x_face - 4.0 : x_face - 1.0, 0, (e1_z_belt + e1_z_cant)/2 + 0.1])
                rotate([0, 90, 0])
                    linear_extrude(5.0)
                        offset(r=0.8) square([9.6 - 1.6, 4.4 - 1.6], center=true);
            // Twin rounded-corner front cab windows
            for (sy = [-1, 1]) {
                translate([sx > 0 ? x_face - 4.0 : x_face - 1.0, sy * 9.5, (e1_z_belt + e1_z_cant)/2 + 0.1])
                    rotate([0, 90, 0])
                        linear_extrude(5.0)
                            offset(r=1.0) square([9.8 - 2.0, 6.4 - 2.0], center=true);
            }
            // Recessed cyclops headlight lens dish inside circular housing
            translate([sx > 0 ? x_face + 0.45 : x_face - 1.45, 0, e1_z_cant + 5.2])
                rotate([0, 90, 0])
                    cylinder(d=3.0, h=1.0, $fn=20);
        }

        // M2.5 self-tapping pilot holes
        for (mx = [-(e1_l/2 - bl_wall - bl_tol_snap - 9.8), (e1_l/2 - bl_wall - bl_tol_snap - 9.8)]) {
            for (my = [-(e1_w/2 - bl_wall - bl_tol_snap - 3.6), (e1_w/2 - bl_wall - bl_tol_snap - 3.6)]) {
                translate([mx, my, e1_z_bot - 0.5])
                    cylinder(d=2.25, h=4.5, $fn=16);
            }
        }
    }
}

// 1C. Era 1 Crisp White Side Window Band (Taller 10.4mm Windows + Cab Transom Sash Bar + 0557 Board!)
module blue_era1_upper_white() {
    span_l = e1_l - 2*e1_end_t - 2*bl_tol_snap; // 164.2 mm
    win_cz = (e1_z_belt + e1_z_cant)/2 - 0.3;   // Leaves ~0.8mm above blue belt & ~1.2mm below eave!

    difference() {
        union() {
            // Left & Right White Window Walls (Z = 19.6 .. 32.6)
            for (sy = [-1, 1]) {
                translate([-span_l/2, sy > 0 ? e1_w/2 - bl_wall : -e1_w/2, e1_z_belt])
                    cube([span_l, bl_wall, e1_z_cant - e1_z_belt]);
                // Top interlocking cantrail snap ridge for Barrel-Arched Silver Roof
                translate([-span_l/2 + 0.5, sy > 0 ? e1_w/2 - bl_wall/2 - 0.34 : -e1_w/2 + bl_wall/2 - 0.34, e1_z_cant - 0.08])
                    cube([span_l - 1.0, 0.68, bl_lip_h + 0.08]);
                // Interior glazing support ledge for 1:1 mm laser-cut clear acrylic strips!
                translate([-span_l/2 + 1.5, sy > 0 ? e1_w/2 - bl_wall - 1.3 : -e1_w/2 + bl_wall, e1_z_belt + 0.9])
                    cube([span_l - 3.0, 1.35, 0.9]);
                // Raised 6.8 x 1.7 mm Number Board Plaque above front wide passenger window ("0557")
                translate([59.5, sy > 0 ? e1_w/2 + 0.05 : -e1_w/2 - 0.05, e1_z_cant - 0.95])
                    cube([7.2, 0.55, 1.65], center=true);
                translate([59.5, sy > 0 ? e1_w/2 + 0.25 : -e1_w/2 - 0.25, e1_z_cant - 0.95])
                    rotate([90, 0, sy > 0 ? 180 : 0])
                        linear_extrude(0.35)
                            text("0557", size=1.35, font="DejaVu Sans:style=Bold",
                                 halign="center", valign="center");
            }

            // 4 Internal Bottom Transverse Tie Beams (rests flat on Z = 0 -> zero supports!)
            for (tx = [-78.0, -26.5, 26.5, 78.0]) {
                translate([tx - 1.6, -(e1_w/2 - bl_wall + 0.2), e1_z_belt])
                    cube([3.2, e1_w - 2*bl_wall + 0.4, 1.3]);
            }
        }

        // Bottom longitudinal snap grooves clicking over Era 1 Dark-Blue beltline ridge
        for (sy = [-1, 1]) {
            translate([-span_l/2 - 0.5, sy > 0 ? e1_w/2 - bl_wall/2 - 0.34 - bl_tol_snap : -e1_w/2 + bl_wall/2 - 0.34 - bl_tol_snap, e1_z_belt - 0.1])
                cube([span_l + 1.0, 0.68 + 2*bl_tol_snap, bl_lip_h + 0.35]);
        }

        // Authentic #0557 Taller 10.4 mm Rounded-Corner Windows & 2 Double Door Pairs/Side!
        // Leaves only ~1.0mm white above blue beltline and ~1.6mm letterboard below eave!
        e1_wins = [
            [-74.5,  7.4, 10.4, 1.0],
            [-59.5, 15.4, 10.2, 1.1],
            [-40.1,  4.5, 10.4, 0.85],
            [-32.9,  4.5, 10.4, 0.85],
            [-15.4, 11.8, 10.4, 1.1],
            [  0.0, 11.8, 10.4, 1.1],
            [ 15.4, 11.8, 10.4, 1.1],
            [ 32.9,  4.5, 10.4, 0.85],
            [ 40.1,  4.5, 10.4, 0.85],
            [ 59.5, 15.4, 10.2, 1.1],
            [ 74.5,  7.4, 10.4, 1.0]
        ];
        for (w = e1_wins) {
            translate([w[0], 0, win_cz])
                rotate([90, 0, 0])
                    linear_extrude(e1_w + 4.0, center=true)
                        offset(r=w[3]) square([w[1] - 2*w[3], w[2] - 2*w[3]], center=true);
        }

        // Crisp Double-Door Vertical Parting Seam Grooves in White Band
        for (sy = [-1, 1]) {
            for (dx = [-43.0, -36.5, -30.0, 30.0, 36.5, 43.0]) {
                translate([dx - 0.2, sy > 0 ? e1_w/2 - 0.35 : -e1_w/2 - 0.35, e1_z_belt - 0.1])
                    cube([0.4, 0.7, e1_z_cant - e1_z_belt + 0.2]);
            }
        }
    }

    // Authentic 0.55 mm Horizontal Transom/Sash Bar mid-height across Narrow Cab Side Windows (±74.5)!
    // (Bridges cleanly 7.4 mm across the cab window opening -> 100% zero supports!)
    for (sx = [-74.5, 74.5]) {
        for (sy = [-1, 1]) {
            translate([sx - 4.0, sy > 0 ? e1_w/2 - bl_wall + 0.2 : -e1_w/2 + 0.2, win_cz - 0.3])
                cube([8.0, bl_wall - 0.4, 0.60]);
        }
    }
}

// Helper: Era 1 Wide Bold Roof Shoulder Slatted Resistor Grid Geometry (4.8mm wide, 0.65mm deep louvers!)
module e1_roof_resistor_grids_only() {
    for (sy = [-1, 1]) {
        // Continuous wide proud grid carrier housing following barrel-arch shoulder tangent!
        translate([-38.0, sy * 7.9, e1_z_cant + 5.55])
            rotate([sy * -26, 0, 0]) {
                // Solid angled backing tray embedded cleanly into barrel roof
                translate([0, -2.4, -1.1]) cube([116.0, 4.8, 1.55]);
                // Outer longitudinal grid border rails (creates crisp 0.7mm recessed slatted trough!)
                translate([0, -2.4, 0.35]) cube([116.0, 0.60, 0.85]);
                translate([0,  1.80, 0.35]) cube([116.0, 0.60, 0.85]);
            }
        // 10 crisp rectangular bay dividers + dense transverse cooling louver slats!
        for (bx = [-38.0 : 11.5 : 76.5]) {
            translate([bx, sy * 7.9, e1_z_cant + 5.55])
                rotate([sy * -26, 0, 0]) {
                    translate([0, -2.4, 0.35]) cube([1.0, 4.8, 0.90]);
                }
        }
        for (bx = [-38.0 : 11.5 : 65.5]) {
            translate([bx, sy * 7.9, e1_z_cant + 5.55])
                rotate([sy * -26, 0, 0]) {
                    for (lx = [2.0, 3.9, 5.8, 7.7, 9.6]) {
                        translate([lx, -1.9, 0.45]) cube([0.75, 3.8, 0.72]);
                    }
                }
        }
    }
}

// 1D. Era 1 Barrel-Arched Roof with Full-Length Wide Slatted Resistor Grids! (Silver PLA)
module blue_era1_roof_silver() {
    span_l = e1_l - 2*e1_end_t - 2*bl_tol_snap; // 164.2 mm
    rh     = e1_z_roof - e1_z_cant;             // 7.8 mm full curved dome arch!

    difference() {
        union() {
            // Hollow smooth parabolic barrel-arch roof shell
            difference() {
                translate([-span_l/2, 0, e1_z_cant])
                    rotate([90, 0, 90])
                        linear_extrude(span_l)
                            e1_roof_profile_2d(w=e1_w_roof, h=rh, inset=0);
                translate([-span_l/2 + 1.4, 0, e1_z_cant - 0.4])
                    rotate([90, 0, 90])
                        linear_extrude(span_l - 2.8)
                            e1_roof_profile_2d(w=e1_w_roof, h=rh + 0.4, inset=1.7);
            }

            // Wide 4.8 mm full-length slatted resistor grids along both curved roof shoulders
            e1_roof_resistor_grids_only();

            // Center roof spine conduit + classic cylindrical mushroom ventilators
            translate([-38.0, -1.1, e1_z_roof - 0.7])
                cube([114.0, 2.2, 1.0]);
            for (vx = [-24.0, 4.0, 32.0, 60.0]) {
                translate([vx, 0, e1_z_roof - 0.4])
                    cylinder(d=3.6, h=1.0, $fn=20);
            }

            // Raised Rear Pantograph Mounting Pad (X = -58 mm)
            translate([-68.0, -7.2, e1_z_roof - 1.8])
                cube([20.0, 14.4, 2.3]);
        }

        // Bottom longitudinal snap-fit grooves clicking over Era 1 White Upper Band
        for (sy = [-1, 1]) {
            translate([-span_l/2 - 0.5, sy > 0 ? e1_w/2 - bl_wall/2 - 0.34 - bl_tol_snap : -e1_w/2 + bl_wall/2 - 0.34 - bl_tol_snap, e1_z_cant - 0.1])
                cube([span_l + 1.0, 0.68 + 2*bl_tol_snap, bl_lip_h + 0.35]);
        }

        // Twin Snap-In Mounting Sockets for Diamond Scissor Pantograph (X = -58 mm)
        for (sx = [-5.0, 5.0]) {
            for (sy = [-4.6, 4.6]) {
                translate([-58.0 + sx, sy, e1_z_roof - 2.0])
                    cylinder(d=1.8 + bl_tol_snap, h=3.2, $fn=16);
            }
        }
    }
}

// 1E. Era 1 Vintage Diamond Scissor Pantograph (Matte Black PLA — Zero-Support!)
module blue_era1_diamond_panto_black() {
    h_mid = 5.6;
    h_top = 10.6;
    y_arm = 4.6;

    union() {
        difference() {
            translate([-6.5, -5.8, 0]) cube([13.0, 11.6, 1.4]);
            translate([-4.5, -3.8, -0.3]) cube([9.0, 7.6, 2.0]);
        }
        for (sx = [-5.0, 5.0]) {
            for (sy = [-4.6, 4.6]) {
                translate([sx, sy, -1.6]) cylinder(d=1.65, h=1.8, $fn=14);
                translate([sx, sy, 0.6])  cylinder(d=2.4, h=1.5, $fn=16);
            }
        }
        for (sy = [-y_arm, y_arm]) {
            for (sx = [-1, 1]) {
                hull() {
                    translate([sx * 4.8, sy, 1.4]) sphere(d=1.25, $fn=14);
                    translate([sx * 9.8, sy, h_mid]) sphere(d=1.35, $fn=14);
                }
                hull() {
                    translate([sx * 9.8, sy, h_mid]) sphere(d=1.35, $fn=14);
                    translate([sx * 2.0, sy, h_top]) sphere(d=1.25, $fn=14);
                }
            }
            hull() {
                translate([-5.5, sy, 3.6]) sphere(d=0.95, $fn=12);
                translate([ 5.5, sy, 7.8]) sphere(d=0.95, $fn=12);
            }
            hull() {
                translate([ 5.5, sy, 3.6]) sphere(d=0.95, $fn=12);
                translate([-5.5, sy, 7.8]) sphere(d=0.95, $fn=12);
            }
        }
        for (sx = [-9.8, 9.8]) {
            translate([sx, 0, h_mid])
                rotate([90, 0, 0]) cylinder(d=1.1, h=2*y_arm, center=true, $fn=12);
        }
        for (sx = [-2.2, 2.2]) {
            translate([sx - 0.65, -9.2, h_top - 0.1])
                cube([1.3, 18.4, 1.2]);
        }
        for (cy = [-5.8, 0, 5.8]) {
            translate([-2.8, cy - 0.7, h_top - 0.1])
                cube([5.6, 1.4, 1.2]);
        }
        for (sy = [-1, 1]) {
            hull() {
                translate([-2.2, sy * 9.0, h_top + 0.5]) cube([5.4, 1.0, 1.2], center=true);
                translate([ 0.0, sy * 11.2, h_top - 0.2]) cube([3.0, 0.9, 1.0], center=true);
            }
        }
    }
}

// 1F. Era 1 Trackside Museum Plaque
module blue_era1_plaque() {
    bl_era_plaque("BLUE LINE - ERA 1", "0500 SERIES (#0557)", "1951-1980  ST. LOUIS");
}


// =============================================================================
// =============================================================================
// SECTION B — ERA 2: 0600 SERIES (HAWKER SIDDELEY #4, 1978-2009, #0610)
// Dimensions: 171.1 x 32.4 x 40.9 mm (ONE seamless piece per color on MINI+!)
// =============================================================================
// =============================================================================

// 2A. Era 2 Black Chassis + Central Underbody Box (36 x 19 x 3.5 mm) + Front Couplers (5.0 x 3.2 mm)
module blue_era2_chassis_black() {
    bl_ho_chassis_core(
        car_l=e2_l, car_w=e2_w, z_deck=e2_z_deck, bogie_x=e2_bogie_x,
        wall=bl_wall, under_line1="ERA 2: 0600 SERIES", under_line2="(1978-2009) #0610",
        has_vintage_boxes=false
    );
}
module blue_era2_underbody_box() { bl_underbody_box(36.0, 19.0, 3.5); }
module blue_era2_coupler_head()  { bl_heavy_coupler(5.0, 3.2, 3.2); }

// 2B-1. Era 2 Brushed Silver/Aluminum Lower Sill Skirt (2.2 mm tall) + Slim 0.9 mm Tubular Silver Front Bumper Cages!
//       (Zero-support single-piece silver PLA part -> makes the #0610 silver lower skirt AND silver
//        front headlight bumper cages 100% authentic multi-color PLA without any painting!)
module blue_era2_front_cages_silver() {
    difference() {
        union() {
            // Crisp 2.2 mm-tall Light-Grey / Brushed Aluminum Lower Sill Skirt (Z = 7.4 .. 9.6)
            bl_band_hollow(e2_z_bot, e2_z_sill, e2_l, e2_l, e2_w, e2_w, e2_nose_r, e2_nose_r, bl_wall);

            // Top interlocking lip ridge accepting Fluted Bright-Blue Lower Body
            translate([0, 0, e2_z_sill - 0.08])
                bl_lip_ring(e2_l, e2_w, e2_nose_r, bl_lip_h + 0.08, 0, bl_wall);

            // Raised "0610" car number relief near lower front right corner on silver sill skirt!
            for (sy = [-1, 1]) {
                translate([73.5, sy > 0 ? e2_w/2 + 0.02 : -e2_w/2 - 0.02, e2_z_bot + 1.15])
                    rotate([90, 0, sy > 0 ? 180 : 0])
                        linear_extrude(0.32)
                            text("0610", size=1.45, font="DejaVu Sans:style=Bold",
                                 halign="center", valign="center");
            }

            // ICONIC SLIM 0.9 mm TUBULAR SILVER/STAINLESS FRONT & REAR HEADLIGHT BUMPER CAGES!
            // Rising directly up from the silver lower sill skirt -> 100% zero supports!
            for (sx = [-1, 1]) {
                x_face = sx * (e2_l/2);
                // Under-nose silver sill bumper plate (flush on Z = e2_z_bot!)
                translate([sx > 0 ? x_face - 0.3 : x_face - 2.1, -e2_w/2 + 1.0, e2_z_bot])
                    cube([2.4, e2_w - 2.0, 1.8]);

                for (sy = [-1, 1]) {
                    cy = sy * 10.2;
                    // Slim 0.9 mm vertical tubular stainless corner posts (Z = 7.4 .. 19.2)
                    for (dy = [-3.4, 3.4]) {
                        translate([sx > 0 ? x_face + 1.1 : x_face - 2.0, cy + dy - 0.45, e2_z_bot])
                            cube([0.9, 0.9, 11.8]);
                        // Slim top & bottom tie-back struts connecting vertical posts back into nose wall
                        for (tz = [e2_z_bot + 1.0, e2_z_bot + 10.9]) {
                            translate([sx > 0 ? x_face - 0.2 : x_face - 1.5, cy + dy - 0.45, tz])
                                cube([1.6, 0.9, 0.9]);
                        }
                    }
                    // Slim 0.9 mm top & mid horizontal tubular guard bars bridging cleanly across posts!
                    translate([sx > 0 ? x_face + 1.1 : x_face - 2.0, cy - 3.85, e2_z_bot + 10.9])
                        cube([0.9, 7.7, 0.9]);
                    translate([sx > 0 ? x_face + 1.1 : x_face - 2.0, cy - 3.85, e2_z_bot + 5.8])
                        cube([0.9, 7.7, 0.85]);
                }
            }

            // Internal M2.5 chassis retention bosses
            for (mx = [-(e2_l/2 - bl_wall - bl_tol_snap - 9.8), (e2_l/2 - bl_wall - bl_tol_snap - 9.8)]) {
                for (my = [-(e2_w/2 - bl_wall - bl_tol_snap - 3.6), (e2_w/2 - bl_wall - bl_tol_snap - 3.6)]) {
                    translate([mx, my, e2_z_bot])
                        cylinder(d=4.6, h=2.2, $fn=18);
                }
            }
        }

        // Bogie wheel clearance relief along lower sill skirt (X = ±51 mm)
        for (bx = [-e2_bogie_x, e2_bogie_x]) {
            translate([bx - 16.5, -e2_w/2 - 1.5, e2_z_bot - 0.5])
                cube([33.0, e2_w + 3.0, 1.8]);
        }

        // M2.5 self-tapping pilot holes
        for (mx = [-(e2_l/2 - bl_wall - bl_tol_snap - 9.8), (e2_l/2 - bl_wall - bl_tol_snap - 9.8)]) {
            for (my = [-(e2_w/2 - bl_wall - bl_tol_snap - 3.6), (e2_w/2 - bl_wall - bl_tol_snap - 3.6)]) {
                translate([mx, my, e2_z_bot - 0.5])
                    cylinder(d=2.25, h=3.2, $fn=16);
            }
        }
    }
}

// 2B-2. Era 2 Bright Cerulean-Blue Horizontally Fluted Lower Body (snaps onto Silver Sill Skirt behind Cages!)
module blue_era2_lower_blue() {
    difference() {
        union() {
            // Bright MBTA cerulean-blue lower body shell (Z = 9.6 .. 20.4)
            bl_band_hollow(e2_z_sill, e2_z_belt, e2_l, e2_l, e2_w, e2_w, e2_nose_r, e2_nose_r, bl_wall);

            // Top interlocking lip ridge accepting White Upper Band
            translate([0, 0, e2_z_belt - 0.08])
                bl_lip_ring(e2_l, e2_w, e2_nose_r, bl_lip_h + 0.08, 0, bl_wall);

            // ICONIC HORIZONTALLY FLUTED LOWER SIDE PANELS (5 crisp raised fluting ribs!)
            for (rz = [e2_z_sill + 1.0, e2_z_sill + 2.8, e2_z_sill + 4.6, e2_z_sill + 6.4, e2_z_sill + 8.2]) {
                for (sy = [-1, 1]) {
                    translate([-(e2_l/2 - 3.6), sy > 0 ? e2_w/2 - 0.08 : -e2_w/2 - 0.38, rz])
                        cube([e2_l - 7.2, 0.46, 0.68]);
                }
            }

            // 0.6 mm-tall Horizontal Sliding Door-Bottom Guide Rails along each Double Door Leaf!
            for (sy = [-1, 1]) {
                for (dx = [-35.5, 35.5]) {
                    translate([dx - 7.4, sy > 0 ? e2_w/2 - 0.05 : -e2_w/2 - 0.50, e2_z_sill + 0.15])
                        cube([14.8, 0.55, 0.65]);
                }
            }

            // Recessed Twin-Lamp Housing Blocks seated cleanly behind each Slim Silver Bumper Cage!
            for (sx = [-1, 1]) {
                x_face = sx * (e2_l/2);
                for (sy = [-1, 1]) {
                    cy = sy * 10.2;
                    translate([sx > 0 ? x_face - 0.3 : x_face - 0.85, cy - 2.6, e2_z_sill + 0.2])
                        cube([1.15, 5.2, 8.2]);
                }
            }
        }

        // Bottom snap-fit groove clicking over Silver Lower Sill Skirt
        translate([0, 0, e2_z_sill - 0.1])
            bl_lip_ring(e2_l, e2_w, e2_nose_r, bl_lip_h + 0.35, bl_tol_snap, bl_wall);

        // 2 Double Sliding Door panel recess grooves (breaks fluting cleanly at doors!)
        for (sy = [-1, 1]) {
            for (dx = [-42.8, -35.5, -28.2, 28.2, 35.5, 42.8]) {
                translate([dx - 0.25, sy > 0 ? e2_w/2 - 0.35 : -e2_w/2 - 0.55, e2_z_sill + 0.8])
                    cube([0.5, 0.95, e2_z_belt - e2_z_sill - 0.5]);
            }
        }

        // Front & Rear Center End-Door Recess + Twin Stacked Headlight/Taillight Bores behind Silver Cages!
        for (sx = [-1, 1]) {
            x_face = sx * (e2_l/2);
            translate([sx > 0 ? x_face - 0.75 : x_face - 0.4, -3.7, e2_z_sill - 0.2])
                cube([1.15, 7.4, e2_z_belt - e2_z_sill + 0.4]);
            for (sy = [-1, 1]) {
                for (lz = [e2_z_bot + 4.3, e2_z_bot + 8.1]) {
                    translate([sx > 0 ? x_face - 2.5 : x_face - 1.5, sy * 10.2, lz])
                        rotate([0, 90, 0])
                            cylinder(d=2.3, h=4.0, $fn=18);
                }
            }
        }
    }
}

// 2C. Era 2 Clean White Upper Window Band (Taller 10.2mm Gasketed Windows + Cab Sash Bar + Black (T)!)
module blue_era2_upper_white() {
    win_cz = (e2_z_belt + e2_z_cant)/2 + 0.05;

    difference() {
        union() {
            // Crisp PATH-derived upper white aluminum shell
            bl_band_hollow(e2_z_belt, e2_z_cant, e2_l, e2_l - 0.6, e2_w, e2_w_roof, e2_nose_r, e2_nose_r, bl_wall);

            // Top interlocking cantrail lip accepting Rounded Grey Roof & Brow
            translate([0, 0, e2_z_cant - 0.08])
                bl_lip_ring(e2_l - 0.6, e2_w_roof, e2_nose_r, bl_lip_h + 0.08, 0, bl_wall);

            // Interior acrylic window glazing ledges
            for (sy = [-1, 1]) {
                translate([-(e2_l/2 - 5.0), sy > 0 ? e2_w/2 - bl_wall - 1.4 : -e2_w/2 + bl_wall, e2_z_belt + 1.0])
                    cube([e2_l - 10.0, 1.45, 0.9]);
            }

            // Iconic MBTA (T) Roundels (Ø5.2 mm) on WHITE upper panel right beside the doors!
            for (sy = [-1, 1]) {
                for (tx = [-48.2, 48.2]) {
                    translate([tx, sy * (e2_w/2 - 0.15), win_cz + 0.35])
                        rotate([0, 0, sy > 0 ? 0 : 180])
                            mbta_t_roundel(d=5.2, relief=0.45);
                }
            }

            // Raised Rubber-Gasket Window Bezel Surrounds around Front & Rear Tall Cab Windows!
            for (sx = [-1, 1]) {
                x_face = sx * (e2_l/2 - 0.15);
                for (sy = [-1, 1]) {
                    translate([sx > 0 ? x_face - 0.35 : x_face - 0.25, sy * 10.0, win_cz + 0.1])
                        rotate([0, 90, 0])
                            linear_extrude(0.55)
                                offset(r=1.5) square([10.5 - 3.0, 8.8 - 3.0], center=true);
                }
            }
        }

        // Bottom snap-fit groove clicking over Fluted Lower Blue Body
        translate([0, 0, e2_z_belt - 0.1])
            bl_lip_ring(e2_l, e2_w, e2_nose_r, bl_lip_h + 0.35, bl_tol_snap, bl_wall);

        // Authentic #0610 Taller 10.2 mm Side Windows & 2 Double Bi-Parting Door Pairs per Side!
        e2_wins = [
            [-72.0, 11.4, 10.2, 1.25],
            [-58.5, 10.8, 10.2, 1.25],
            [-39.2,  4.8, 10.4, 0.95],
            [-31.8,  4.8, 10.4, 0.95],
            [-15.4, 12.2, 10.2, 1.25],
            [  0.0, 12.2, 10.2, 1.25],
            [ 15.4, 12.2, 10.2, 1.25],
            [ 31.8,  4.8, 10.4, 0.95],
            [ 39.2,  4.8, 10.4, 0.95],
            [ 58.5, 10.8, 10.2, 1.25],
            [ 72.0, 11.4, 10.2, 1.25]
        ];
        for (w = e2_wins) {
            translate([w[0], 0, win_cz])
                rotate([90, 0, 0])
                    linear_extrude(e2_w + 4.0, center=true)
                        offset(r=w[3]) square([w[1] - 2*w[3], w[2] - 2*w[3]], center=true);
        }

        // Front & Rear Cab Face Cutouts: Recessed Center End Door + Taller 9.6mm Twin Curved Cab Windows!
        for (sx = [-1, 1]) {
            x_face = sx * (e2_l/2);
            translate([sx > 0 ? x_face - 0.85 : x_face - 0.35, -3.7, e2_z_belt - 0.2])
                cube([1.2, 7.4, e2_z_cant - e2_z_belt + 0.4]);
            translate([sx > 0 ? x_face - 4.0 : x_face - 1.0, 0, win_cz + 0.1])
                rotate([0, 90, 0])
                    linear_extrude(5.0)
                        offset(r=0.85) square([9.6 - 1.7, 4.4 - 1.7], center=true);
            for (sy = [-1, 1]) {
                translate([sx > 0 ? x_face - 4.0 : x_face - 1.0, sy * 10.0, win_cz + 0.1])
                    rotate([0, 90, 0])
                        linear_extrude(5.0)
                            offset(r=1.25) square([9.6 - 2.5, 7.8 - 2.5], center=true);
            }
        }

        // Double Door vertical seam grooves in white band
        for (sy = [-1, 1]) {
            for (dx = [-42.8, -35.5, -28.2, 28.2, 35.5, 42.8]) {
                translate([dx - 0.22, sy > 0 ? e2_w/2 - 0.4 : -e2_w/2 - 0.4, e2_z_belt - 0.1])
                    cube([0.44, 0.8, e2_z_cant - e2_z_belt + 0.2]);
            }
        }
    }

    // Authentic 0.48 mm Vertical Sliding-Sash Bar inside Cab Side Windows (±72.0 mm -> 0 supports!)
    for (sx = [-72.0, 72.0]) {
        for (sy = [-1, 1]) {
            translate([sx - 0.24, sy > 0 ? e2_w/2 - bl_wall + 0.2 : -e2_w/2 + 0.2, win_cz - 5.3])
                cube([0.48, bl_wall - 0.45, 10.6]);
        }
    }
}

// Helper: Era 2 smooth PATH-derived rounded grey roof + rounded front brow solid
module e2_roof_solid(inset=0) {
    l0 = e2_l - 0.6 - 2*inset;
    w0 = e2_w_roof - 2*inset;
    h_arch = 5.4 - inset;
    slices = [
        [0.00, 1.00, 0.00],
        [0.24, 0.98, 0.25],
        [0.50, 0.92, 0.75],
        [0.74, 0.80, 1.55],
        [0.91, 0.60, 2.50],
        [1.00, 0.36, 3.20]
    ];
    for (i = [0 : len(slices) - 2]) {
        hull() {
            for (k = [i, i + 1]) {
                translate([0, 0, e2_z_cant + slices[k][0] * h_arch])
                    linear_extrude(0.06)
                        bl_plan_2d(l0 - 2*slices[k][2], w0 * slices[k][1], max(1.0, e2_nose_r - inset*0.5));
            }
        }
    }
}

// 2D. Era 2 Rounded Industrial Grey Roof + "BOWDOIN" Brow + Long Louvered Roof Resistor Fairing!
module blue_era2_roof_grey() {
    z_crown = e2_z_cant + 5.4;

    difference() {
        union() {
            difference() {
                e2_roof_solid(0);
                translate([0, 0, -0.45]) e2_roof_solid(1.7);
            }
            // Long louvered roof resistor fairing (top at Z = 40.9 mm)
            translate([-34.0, -8.8, z_crown - 1.1])
                cube([102.0, 17.6, 3.2]);
            hull() {
                translate([67.8, -8.6, z_crown - 1.1]) cube([0.4, 17.2, 3.2]);
                translate([73.2, -7.8, z_crown - 1.1]) cube([0.4, 15.6, 1.4]);
            }
            // Rear Pantograph Mounting Base Pad (X = -56 mm)
            translate([-66.0, -7.6, z_crown - 1.3])
                cube([20.0, 15.2, 2.1]);

            // Front & Rear Rounded Brow Details: "BOWDOIN" Sign Bezel + Twin Circular Marker Lights!
            for (sx = [-1, 1]) {
                x_brow = sx * (e2_l/2 - 1.25);
                translate([sx > 0 ? x_brow - 1.0 : x_brow - 0.4, -6.8, e2_z_cant + 1.1])
                    cube([1.4, 13.6, 3.1]);
                translate([sx > 0 ? x_brow + 0.35 : x_brow - 0.35, 0, e2_z_cant + 2.65])
                    rotate([90, 0, sx > 0 ? 90 : -90])
                        linear_extrude(0.45)
                            text("BOWDOIN", size=1.75, font="DejaVu Sans:style=Bold",
                                 halign="center", valign="center");

                for (sy = [-1, 1]) {
                    translate([sx > 0 ? x_brow - 1.4 : x_brow - 0.5, sy * 10.6, e2_z_cant + 2.1])
                        rotate([0, 90, 0])
                            cylinder(d=2.8, h=1.9, $fn=20);
                }
            }
        }

        // Bottom snap-fit groove clicking over Era 2 White Upper Band
        translate([0, 0, e2_z_cant - 0.1])
            bl_lip_ring(e2_l - 0.6, e2_w_roof, e2_nose_r, bl_lip_h + 0.35, bl_tol_snap, bl_wall);

        // Louvered Transverse Radiator Slots along roof resistor fairing
        for (lx = [-30.0 : 4.2 : 63.0]) {
            translate([lx, -7.2, e2_z_roof - 0.75])
                cube([2.1, 14.4, 1.1]);
            for (sy = [-1, 1]) {
                translate([lx, sy > 0 ? 7.8 : -9.2, z_crown + 0.4])
                    cube([2.0, 1.4, 1.2]);
            }
        }

        // Rear Pantograph Mounting Sockets (X = -56 mm)
        for (sx = [-5.2, 5.2]) {
            for (sy = [-4.8, 4.8]) {
                translate([-56.0 + sx, sy, z_crown - 1.6])
                    cylinder(d=1.8 + bl_tol_snap, h=3.2, $fn=16);
            }
        }
    }
}

// 2E. Era 2 Hawker Siddeley Heavy-Rail Diamond/Lozenge Pantograph (Matte Black PLA — Zero-Support!)
module blue_era2_panto_black() {
    h_mid = 5.0;
    h_top = 9.8;
    y_arm = 4.8;

    union() {
        difference() {
            translate([-7.2, -6.2, 0]) cube([14.4, 12.4, 1.5]);
            translate([-5.0, -4.0, -0.3]) cube([10.0, 8.0, 2.1]);
        }
        for (sy = [-2.0, 2.0]) {
            translate([0, sy, 1.4])
                rotate([0, 90, 0]) cylinder(d=1.7, h=11.0, center=true, $fn=14);
        }
        for (sx = [-5.2, 5.2]) {
            for (sy = [-4.8, 4.8]) {
                translate([sx, sy, -1.6]) cylinder(d=1.65, h=1.8, $fn=14);
                translate([sx, sy, 0.7])  cylinder(d=2.4, h=1.4, $fn=16);
            }
        }
        for (sy = [-y_arm, y_arm]) {
            for (sx = [-1, 1]) {
                hull() {
                    translate([sx * 5.0, sy, 1.5]) sphere(d=1.35, $fn=14);
                    translate([sx * 9.5, sy, h_mid]) sphere(d=1.45, $fn=14);
                }
                hull() {
                    translate([sx * 9.5, sy, h_mid]) sphere(d=1.45, $fn=14);
                    translate([sx * 2.4, sy, h_top]) sphere(d=1.30, $fn=14);
                }
            }
        }
        for (sx = [-9.5, 9.5]) {
            translate([sx, 0, h_mid])
                rotate([90, 0, 0]) cylinder(d=1.2, h=2*y_arm, center=true, $fn=12);
        }
        for (sx = [-2.5, 2.5]) {
            translate([sx - 0.75, -9.4, h_top - 0.1])
                cube([1.5, 18.8, 1.2]);
        }
        for (cy = [-6.2, 0, 6.2]) {
            translate([-3.1, cy - 0.75, h_top - 0.1])
                cube([6.2, 1.5, 1.2]);
        }
        for (sy = [-1, 1]) {
            hull() {
                translate([0, sy * 9.2, h_top + 0.5]) cube([6.2, 1.0, 1.2], center=true);
                translate([0, sy * 11.4, h_top - 0.15]) cube([3.6, 0.9, 1.0], center=true);
            }
        }
    }
}

// 2F. Era 2 Trackside Museum Plaque
module blue_era2_plaque() {
    bl_era_plaque("BLUE LINE - ERA 2", "0600 SERIES (#0610)", "1978-2009  HAWKER SIDDELEY");
}


// =============================================================================
// =============================================================================
// SECTION C — ERA 3: 0700 SERIES (SIEMENS #5, 2008-PRESENT, #0700)
// Dimensions: 168.2 x 32.4 x 42.2 mm (ONE seamless piece per color on MINI+!)
// =============================================================================
// =============================================================================

// 3A. Era 3 Black Chassis + Central Underbody Box (35 x 19 x 3.5 mm) + Chunky Automatic Coupler (5.5 x 3.8 x 4.0 mm)
module blue_era3_chassis_black() {
    bl_ho_chassis_core(
        car_l=e3_l, car_w=e3_w, z_deck=e3_z_deck, bogie_x=e3_bogie_x,
        wall=bl_wall, under_line1="ERA 3: 0700 SERIES", under_line2="(2008-NOW) #0700",
        has_vintage_boxes=false
    );
}
module blue_era3_underbody_box() { bl_underbody_box(35.0, 19.0, 3.5); }
module blue_era3_coupler_head()  { bl_heavy_coupler(5.5, 3.8, 4.0); }

// 3B. Era 3 Lower Brushed Stainless Skirt (4.0 mm) + Stainless Anti-Climber & Corner Bumper Rails!
module blue_era3_lower_silver() {
    difference() {
        union() {
            // Smooth brushed stainless lower body band (Z = 7.4 .. 11.4 = 4.0 mm skirt!)
            bl_band_hollow(e3_z_bot, e3_z_blue0, e3_l, e3_l, e3_w, e3_w, e3_nose_r, e3_nose_r, bl_wall);

            // Top interlocking snap ridge accepting Continuous Bold Royal-Blue Waist Stripe
            translate([0, 0, e3_z_blue0 - 0.08])
                bl_lip_ring(e3_l, e3_w, e3_nose_r, bl_lip_h + 0.08, 0, bl_wall);

            // Sleek lower stainless body sill trim rail
            for (sy = [-1, 1]) {
                translate([-(e3_l/2 - 2.8), sy > 0 ? e3_w/2 - 0.08 : -e3_w/2 - 0.25, e3_z_bot + 0.45])
                    cube([e3_l - 5.6, 0.33, 0.9]);
            }

            // ICONIC SIEMENS #0700 STAINLESS ANTI-CLIMBER & VERTICAL CORNER BUMPER GUARD RAILS!
            for (sx = [-1, 1]) {
                x_face = sx * (e3_l/2);
                // Heavy ribbed stainless anti-climber horizontal nose beam (Z = 7.4 .. 10.2)
                translate([sx > 0 ? x_face - 0.2 : x_face - 1.5, -e3_w/2 + 0.8, e3_z_bot])
                    cube([1.7, e3_w - 1.6, 2.8]);
                for (rz = [e3_z_bot + 0.3, e3_z_bot + 1.2, e3_z_bot + 2.1]) {
                    translate([sx > 0 ? x_face + 1.2 : x_face - 2.0, -13.8, rz])
                        cube([0.8, 27.6, 0.50]);
                }
                // Slim Vertical Stainless Guard Rails rising cleanly in front of the bright blue nose band!
                // Stops at Z = 17.5 (cleanly below the crisp 2.3 mm silver/white belt strip above the blue stripe!)
                for (sy = [-1, 1]) {
                    // Outer corner vertical stainless guard bar
                    translate([sx > 0 ? x_face + 0.85 : x_face - 1.95, sy > 0 ? 12.9 : -14.1, e3_z_bot])
                        cube([1.1, 1.2, 10.2]);
                    // Inner vertical guard post beside center storm door
                    translate([sx > 0 ? x_face + 0.85 : x_face - 1.95, sy > 0 ? 4.4 : -5.5, e3_z_bot])
                        cube([1.1, 1.1, 9.9]);
                    // Mid-height stainless protective bumper bar across headlight cluster
                    translate([sx > 0 ? x_face + 1.05 : x_face - 1.95, sy > 0 ? 4.4 : -14.1, e3_z_bot + 6.9])
                        cube([0.9, 9.7, 0.80]);
                    // Top horizontal guard bar bridging cleanly across posts
                    translate([sx > 0 ? x_face + 0.85 : x_face - 1.95, sy > 0 ? 4.4 : -14.1, e3_z_bot + 9.4])
                        cube([1.1, 9.7, 0.85]);
                }
            }

            // Internal M2.5 chassis retention bosses
            for (mx = [-(e3_l/2 - bl_wall - bl_tol_snap - 9.8), (e3_l/2 - bl_wall - bl_tol_snap - 9.8)]) {
                for (my = [-(e3_w/2 - bl_wall - bl_tol_snap - 3.6), (e3_w/2 - bl_wall - bl_tol_snap - 3.6)]) {
                    translate([mx, my, e3_z_bot])
                        cylinder(d=4.6, h=3.6, $fn=18);
                }
            }
        }

        // Bogie wheel clearance arch cutouts (X = ±50 mm)
        for (bx = [-e3_bogie_x, e3_bogie_x]) {
            translate([bx - 16.5, -e3_w/2 - 1.5, e3_z_bot - 0.5])
                cube([33.0, e3_w + 3.0, 2.2]);
        }

        // 2 Wide Modern Sliding Door vertical seam grooves on stainless skirt
        for (sy = [-1, 1]) {
            for (dx = [-43.0, -35.0, -27.0, 27.0, 35.0, 43.0]) {
                translate([dx - 0.22, sy > 0 ? e3_w/2 - 0.35 : -e3_w/2 - 0.35, e3_z_bot + 1.1])
                    cube([0.44, 0.7, e3_z_blue0 - e3_z_bot - 0.9]);
            }
        }

        // M2.5 self-tapping pilot holes
        for (mx = [-(e3_l/2 - bl_wall - bl_tol_snap - 9.8), (e3_l/2 - bl_wall - bl_tol_snap - 9.8)]) {
            for (my = [-(e3_w/2 - bl_wall - bl_tol_snap - 3.6), (e3_w/2 - bl_wall - bl_tol_snap - 3.6)]) {
                translate([mx, my, e3_z_bot - 0.5])
                    cylinder(d=2.25, h=4.5, $fn=16);
            }
        }
    }
}

// 3C. Era 3 Bold Continuous MBTA Royal-Blue Waist Stripe (5.5 mm tall — wraps uniformly across Center Storm Door!)
module blue_era3_stripe_blue() {
    z_mid = (e3_z_blue0 + e3_z_blue1)/2; // 14.15 mm

    difference() {
        union() {
            // Bold 5.5 mm MBTA Royal-Blue wrap-around waist band (Z = 11.4 .. 16.9)
            // Runs 100% continuously & uniformly across BOTH sides AND the entire front nose & center storm door!
            bl_band_hollow(e3_z_blue0, e3_z_blue1, e3_l, e3_l, e3_w, e3_w, e3_nose_r, e3_nose_r, bl_wall);

            // Top interlocking snap ridge accepting Bright Brushed-Stainless Silver Upper Body & 2.3 mm Belt Strip!
            translate([0, 0, e3_z_blue1 - 0.08])
                bl_lip_ring(e3_l, e3_w, e3_nose_r, bl_lip_h + 0.08, 0, bl_wall);

            // Raised Embossed MBTA (T) Roundel Medallion centered on both sides of blue stripe!
            for (sy = [-1, 1]) {
                translate([0, sy * (e3_w/2), z_mid])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        mbta_t_roundel(d=4.8, relief=0.48);
            }

            // Twin Circular Headlight/Taillight Bezel Pods behind the Stainless Anti-Climber Rails!
            for (sx = [-1, 1]) {
                x_face = sx * (e3_l/2);
                for (sy = [-1, 1]) {
                    for (ly = [7.6, 10.8]) {
                        translate([sx > 0 ? x_face - 0.25 : x_face - 0.45, sy * ly, z_mid])
                            rotate([0, 90, 0])
                                cylinder(d=2.55, h=0.70, $fn=20);
                    }
                }
            }
        }

        // Bottom snap-fit groove clicking over Stainless Lower Skirt
        translate([0, 0, e3_z_blue0 - 0.1])
            bl_lip_ring(e3_l, e3_w, e3_nose_r, bl_lip_h + 0.35, bl_tol_snap, bl_wall);

        // Recessed twin circular headlight/taillight optical dishes (4 per nose!)
        for (sx = [-1, 1]) {
            x_face = sx * (e3_l/2);
            for (sy = [-1, 1]) {
                for (ly = [7.6, 10.8]) {
                    translate([sx > 0 ? x_face - 2.0 : x_face - 1.5, sy * ly, z_mid])
                        rotate([0, 90, 0])
                            cylinder(d=1.85, h=3.6, $fn=18);
                }
            }
            // Crisp flush center storm door vertical seam grooves across the continuous bright blue nose!
            for (dy = [-3.9, 3.9]) {
                translate([sx > 0 ? x_face - 0.30 : x_face - 0.30, dy - 0.18, e3_z_blue0 - 0.1])
                    cube([0.6, 0.36, e3_z_blue1 - e3_z_blue0 + 0.2]);
            }
        }

        // 2 Wide Sliding Door vertical parting seam grooves
        for (sy = [-1, 1]) {
            for (dx = [-43.0, -35.0, -27.0, 27.0, 35.0, 43.0]) {
                translate([dx - 0.22, sy > 0 ? e3_w/2 - 0.35 : -e3_w/2 - 0.35, e3_z_blue0 - 0.1])
                    cube([0.44, 0.7, e3_z_blue1 - e3_z_blue0 + 0.2]);
            }
        }
    }
}

// 3D-1. Era 3 BRIGHT BRUSHED STAINLESS-STEEL SILVER UPPER SIDE BODY + 2.3 mm SILVER/WHITE BELT STRIP!
//       (CRITICAL photo-exact Siemens #0700 body: gleaming stainless steel across ALL side pillars,
//        upper letterboard, flush sliding door panels, AND the crisp 2.3 mm silver/white belt strip
//        directly beneath the side windows & front black cab windshield mask!)
module blue_era3_upper_silver() {
    win_cz = (e3_z_mask0 + e3_z_cant)/2 + 0.05; // 26.45 mm

    difference() {
        union() {
            // Sleek subtly-tapered Brushed Stainless-Steel Upper Shell (Z = 16.9 .. 33.6!)
            // Includes the crisp 2.3 mm silver/white belt strip (Z = 16.9 .. 19.2) wrapping all the way
            // around both sides AND right across the front nose below the black cab mask!
            bl_band_hollow(e3_z_blue1, e3_z_cant, e3_l, e3_l - 1.6, e3_w, e3_w_roof, e3_nose_r, e3_nose_r, bl_wall);

            // Top interlocking cantrail lip accepting Tall Domed White/Silver Roof & Forehead
            translate([0, 0, e3_z_cant - 0.08])
                bl_lip_ring(e3_l - 1.6, e3_w_roof, e3_nose_r, bl_lip_h + 0.08, 0, bl_wall);

            // Interior laser-cut acrylic glazing ledges
            for (sy = [-1, 1]) {
                translate([-(e3_l/2 - 5.5), sy > 0 ? e3_w/2 - bl_wall - 1.5 : -e3_w/2 + bl_wall, e3_z_mask0 + 0.8])
                    cube([e3_l - 11.0, 1.5, 1.0]);
                // Embossed "#0700" car number on stainless silver belt near cab corner!
                translate([73.0, sy > 0 ? e3_w/2 - 0.08 : -e3_w/2 + 0.08, e3_z_blue1 + 1.15])
                    rotate([90, 0, sy > 0 ? 180 : 0])
                        linear_extrude(0.35)
                            text("0700", size=1.40, font="DejaVu Sans:style=Bold",
                                 halign="center", valign="center");
            }
        }

        // Bottom snap-fit groove clicking over Royal-Blue Waist Stripe
        translate([0, 0, e3_z_blue1 - 0.1])
            bl_lip_ring(e3_l, e3_w, e3_nose_r, bl_lip_h + 0.35, bl_tol_snap, bl_wall);

        // Authentic Siemens #0700 Panoramic Side Windows + 2 Wide Bi-Parting Sliding Door Pairs/Side!
        // Dark windows pop brilliantly against the bright brushed stainless steel side pillars & doors!
        e3_wins = [
            [-70.5, 11.8, 10.2, 1.2],
            [-55.8, 12.6, 10.2, 1.2],
            [-39.2,  5.6, 10.4, 0.9],
            [-30.8,  5.6, 10.4, 0.9],
            [-14.8, 12.6, 10.2, 1.2],
            [  0.0, 12.6, 10.2, 1.2],
            [ 14.8, 12.6, 10.2, 1.2],
            [ 30.8,  5.6, 10.4, 0.9],
            [ 39.2,  5.6, 10.4, 0.9],
            [ 55.8, 12.6, 10.2, 1.2],
            [ 70.5, 11.8, 10.2, 1.2]
        ];
        for (w = e3_wins) {
            translate([w[0], 0, win_cz])
                rotate([90, 0, 0])
                    linear_extrude(e3_w + 4.5, center=true)
                        offset(r=w[3]) square([w[1] - 2*w[3], w[2] - 2*w[3]], center=true);
        }

        // Front & Rear Nose Openings accepting Snap-In Sculpted Matte-Black Front Cab Mask!
        // Notice opening starts at Z = e3_z_mask0 (19.2 mm), preserving the continuous 2.3 mm
        // bright silver/white horizontal belt strip cleanly across the nose & center storm door!
        for (sx = [-1, 1]) {
            x_face = sx * (e3_l/2 - 0.6);
            // Wide cab mask opening in upper nose (Z = 19.2 .. 33.0, Y = -13.6 .. +13.6)
            translate([sx > 0 ? x_face - 3.0 : x_face - 2.0, -13.6, e3_z_mask0 + 0.1])
                cube([5.0, 27.2, e3_z_cant - e3_z_mask0 - 0.7]);
            // Flush center storm door vertical seam grooves across the 2.3 mm silver belt strip!
            for (dy = [-3.9, 3.9]) {
                translate([sx > 0 ? e3_l/2 - 0.35 : -e3_l/2 - 0.35, dy - 0.18, e3_z_blue1 - 0.1])
                    cube([0.7, 0.36, e3_z_mask0 - e3_z_blue1 + 0.3]);
            }
        }

        // 2 Wide Sliding Door vertical seam grooves in brushed stainless side body
        for (sy = [-1, 1]) {
            for (dx = [-43.0, -35.0, -27.0, 27.0, 35.0, 43.0]) {
                translate([dx - 0.24, sy > 0 ? e3_w/2 - 0.45 : -e3_w/2 - 0.45, e3_z_blue1 - 0.1])
                    cube([0.48, 0.9, e3_z_cant - e3_z_blue1 + 0.2]);
            }
        }
    }
}

// 3D-2. Era 3 Snap-In Sculpted Matte-Black Front Cab Windshield Mask (Qty 2: Front & Rear!)
//       Snaps right into the nose of blue_era3_upper_silver.stl above the 2.3mm silver belt strip!
//       Prints 100% FLAT on its back on Z = 0 -> zero supports, razor-sharp black cab bezel!
module blue_era3_single_cab_mask() {
    mask_h = e3_z_cant - e3_z_mask0 - 0.6; // 13.8 mm
    mask_w = 27.4;

    difference() {
        union() {
            // Outer sculpted matte-black cab mask frame (tapers smoothly to match raked nose!)
            hull() {
                translate([0, -mask_w/2, 0]) cube([1.8, mask_w, 0.6]);
                translate([-0.7, -(mask_w - 1.2)/2, mask_h - 0.6]) cube([1.8, mask_w - 1.2, 0.6]);
            }
            // Rear snap-in registration flange plugging snugly into blue_era3_upper_silver nose!
            translate([-1.2, -(27.2 - 2*bl_tol_snap)/2, 0.3])
                cube([1.6, 27.2 - 2*bl_tol_snap, mask_h - 0.6]);
            // Flush vertical grab handles flanking center storm door
            for (sy = [-1, 1]) {
                translate([1.4, sy * 4.3 - 0.25, 1.4])
                    cube([0.55, 0.50, 9.6]);
            }
        }
        // Center flush storm door tall window cutout
        translate([-2.0, 0, mask_h/2 + 0.2])
            rotate([0, 90, 0])
                linear_extrude(5.0)
                    offset(r=0.9) square([10.4 - 1.8, 5.2 - 1.8], center=true);
        // Twin sleek tall Siemens cab windshields flanking center storm door!
        for (sy = [-1, 1]) {
            translate([-2.0, sy * 9.5, mask_h/2 + 0.2])
                rotate([0, 90, 0])
                    linear_extrude(5.0)
                        offset(r=1.15) square([10.4 - 2.3, 6.8 - 2.3], center=true);
        }
    }
}

module blue_era3_upper_black_mask() {
    // Positioned at BOTH Front (+X) and Rear (-X) noses of Era 3!
    for (sx = [-1, 1]) {
        translate([sx * (e3_l/2 - 1.7), 0, e3_z_mask0 + 0.1])
            rotate([0, 0, sx > 0 ? 0 : 180])
                blue_era3_single_cab_mask();
    }
}

// Helper: Era 3 TALLER SMOOTH PARABOLIC DOMED White/Silver Forehead & Aerodynamic Roof Solid!
// (+1.8 mm taller domed forehead matching real #0700 fiberglass front dome!)
module e3_roof_solid(inset=0) {
    l0 = e3_l - 1.6 - 2*inset;
    w0 = e3_w_roof - 2*inset;
    h_arch = (e3_z_brow - e3_z_cant) - inset; // 7.3 mm smooth tall parabolic dome!
    slices = [
        [0.00, 1.00, 0.00],
        [0.20, 0.97, 0.55],
        [0.42, 0.91, 1.30],
        [0.64, 0.81, 2.25],
        [0.82, 0.66, 3.25],
        [0.94, 0.47, 4.05],
        [1.00, 0.28, 4.55]
    ];
    for (i = [0 : len(slices) - 2]) {
        hull() {
            for (k = [i, i + 1]) {
                translate([0, 0, e3_z_cant + slices[k][0] * h_arch])
                    linear_extrude(0.06)
                        bl_plan_2d(l0 - 2*slices[k][2], w0 * slices[k][1], max(1.0, e3_nose_r - inset*0.5));
            }
        }
    }
}

// 3E. Era 3 Tall Domed White/Silver Stainless Roof + Pitch-Black "WONDERLAND" LED Box + Low-Profile HVAC Pods!
module blue_era3_roof_silver() {
    z_crown = e3_z_brow; // 40.9 mm smooth dome crown!

    difference() {
        union() {
            // Smooth tall parabolic domed roof & white/silver fiberglass forehead brow
            difference() {
                e3_roof_solid(0);
                translate([0, 0, -0.45]) e3_roof_solid(1.7);
            }

            // TWO SLEEK LOW-PROFILE ROOFTOP HVAC PODS (top at Z = 42.2 mm!)
            for (hx = [-48.0, -4.0]) {
                hull() {
                    translate([hx, 0, z_crown - 1.6])
                        cube([34.0, 18.6, 1.4], center=true);
                    translate([hx, 0, e3_z_roof - 0.3])
                        cube([28.5, 15.2, 0.6], center=true);
                }
            }

            // Front Single-Arm Z-Pantograph Mounting Pad (X = +36 mm)
            translate([24.0, -7.2, z_crown - 1.8])
                cube([24.0, 14.4, 2.1]);

            // ANGLED TALL DOMED FOREHEAD BROW: Wide Recessed "WONDERLAND" LED Sign Box + Corner Markers!
            for (sx = [-1, 1]) {
                translate([sx * (e3_l/2 - 2.65), 0, e3_z_cant + 3.55])
                    rotate([0, sx * -25, 0]) {
                        // Outer LED sign bezel frame
                        cube([1.6, 16.6, 3.4], center=true);
                        // Crisp embossed "WONDERLAND" LED destination text!
                        translate([sx * 0.72, 0, 0])
                            rotate([90, 0, sx > 0 ? 90 : -90])
                                linear_extrude(0.42)
                                    text("WONDERLAND", size=1.42, font="DejaVu Sans:style=Bold",
                                         halign="center", valign="center");
                    }
                // Twin small circular Siemens corner marker lights just below brow sign corners!
                for (sy = [-1, 1]) {
                    translate([sx * (e3_l/2 - 1.75), sy * 11.4, e3_z_cant + 1.15])
                        rotate([0, 90, 0])
                            cylinder(d=1.8, h=1.4, center=true, $fn=16);
                }
            }
        }

        // Bottom snap-fit groove clicking over Brushed Stainless Silver Upper Body
        translate([0, 0, e3_z_cant - 0.1])
            bl_lip_ring(e3_l - 1.6, e3_w_roof, e3_nose_r, bl_lip_h + 0.35, bl_tol_snap, bl_wall);

        // Recessed HVAC top intake condenser fan grilles on both low-profile pods
        for (hx = [-48.0, -4.0]) {
            for (gx = [-9.5, 0.0, 9.5]) {
                translate([hx + gx, 0, e3_z_roof + 0.1])
                    cube([6.0, 11.2, 1.4], center=true);
            }
        }

        // Single-Arm Z-Pantograph 3-Point Triangular Insulator Mounting Sockets (X = +36 mm)
        for (pt = [[-6.5, -4.4], [-6.5, 4.4], [6.0, 0.0]]) {
            translate([36.0 + pt[0], pt[1], z_crown - 2.0])
                cylinder(d=1.8 + bl_tol_snap, h=3.2, $fn=16);
        }
    }
}

// 3F. Era 3 Modern Single-Arm Z-Pantograph (Matte Black PLA — Zero-Support!)
module blue_era3_single_panto_black() {
    h_elbow = 5.4;
    h_top   = 10.2;

    union() {
        hull() {
            translate([-6.5, -4.4, 0]) cylinder(d=3.4, h=1.4, $fn=16);
            translate([-6.5,  4.4, 0]) cylinder(d=3.4, h=1.4, $fn=16);
            translate([ 6.0,  0.0, 0]) cylinder(d=3.6, h=1.4, $fn=16);
        }
        for (pt = [[-6.5, -4.4], [-6.5, 4.4], [6.0, 0.0]]) {
            translate([pt[0], pt[1], -1.6]) cylinder(d=1.65, h=1.8, $fn=14);
            translate([pt[0], pt[1],  0.7]) cylinder(d=2.4,  h=1.4, $fn=16);
        }
        for (sy = [-1.8, 1.8]) {
            hull() {
                translate([ 3.5, sy, 1.5]) sphere(d=1.45, $fn=14);
                translate([-6.8, sy, h_elbow]) sphere(d=1.55, $fn=14);
            }
        }
        hull() {
            translate([-2.0, 0, 1.5]) sphere(d=1.0, $fn=12);
            translate([-9.2, 0, h_elbow + 0.5]) sphere(d=1.0, $fn=12);
        }
        translate([-6.8, 0, h_elbow])
            rotate([90, 0, 0]) cylinder(d=2.0, h=6.4, center=true, $fn=16);

        for (sy = [-2.6, 2.6]) {
            hull() {
                translate([-6.8, sy, h_elbow]) sphere(d=1.35, $fn=14);
                translate([ 2.6, sy * 1.45, h_top]) sphere(d=1.25, $fn=14);
            }
        }
        hull() {
            translate([-9.2, 0, h_elbow + 0.5]) sphere(d=1.0, $fn=12);
            translate([ 0.2, 0, h_top]) sphere(d=1.0, $fn=12);
        }
        for (sx = [0.6, 4.6]) {
            translate([sx - 0.65, -9.6, h_top - 0.1])
                cube([1.3, 19.2, 1.2]);
        }
        for (cy = [-5.8, 0, 5.8]) {
            translate([0.0, cy - 0.7, h_top - 0.1])
                cube([5.2, 1.4, 1.2]);
        }
        for (sy = [-1, 1]) {
            hull() {
                translate([2.6, sy * 9.5, h_top + 0.5]) cube([5.2, 1.0, 1.2], center=true);
                translate([2.6, sy * 11.8, h_top - 0.2]) cube([2.6, 0.9, 1.0], center=true);
            }
        }
    }
}

// 3G. Era 3 Trackside Museum Plaque
module blue_era3_plaque() {
    bl_era_plaque("BLUE LINE - ERA 3", "0700 SERIES (#0700)", "2008-PRESENT  SIEMENS");
}


// =============================================================================
// PRINTABLE PRE-ORIENTED WRAPPERS (Flat on Z = 0, Zero Supports on Prusa MINI+!)
// =============================================================================

// Era 1 Printable Parts (Chassis plate includes flat-packed snap-in 34x18x3.5mm underbody box!)
module print_blue_era1_chassis_black() {
    translate([0, 0, -(e1_z_deck - bl_deck_t)]) blue_era1_chassis_black();
    translate([0, 26.0, 0]) blue_era1_underbody_box();
}
module print_blue_era1_lower_blue()          { translate([0, 0, -e1_z_bot])  blue_era1_lower_blue(); }
module print_blue_era1_upper_white()         { translate([0, 0, -e1_z_belt]) blue_era1_upper_white(); }
module print_blue_era1_roof_silver()         { translate([0, 0, -e1_z_cant]) blue_era1_roof_silver(); }
module print_blue_era1_diamond_panto_black() { translate([0, 0, 11.7]) rotate([180, 0, 0]) blue_era1_diamond_panto_black(); }
module print_blue_era1_plaque()              { blue_era1_plaque(); }

// Era 2 Printable Parts (Chassis plate includes flat-packed 36x19x3.5mm underbody box + 2x couplers!)
module print_blue_era2_chassis_black() {
    translate([0, 0, -(e2_z_deck - bl_deck_t)]) blue_era2_chassis_black();
    translate([0, 28.0, 0]) blue_era2_underbody_box();
    translate([28.0, 28.0, 0]) blue_era2_coupler_head();
    translate([38.0, 28.0, 0]) blue_era2_coupler_head();
}
module print_blue_era2_front_cages_silver()  { translate([0, 0, -e2_z_bot])  blue_era2_front_cages_silver(); }
module print_blue_era2_lower_blue()          { translate([0, 0, -e2_z_sill]) blue_era2_lower_blue(); }
module print_blue_era2_upper_white()         { translate([0, 0, -e2_z_belt]) blue_era2_upper_white(); }
module print_blue_era2_roof_grey()           { translate([0, 0, -e2_z_cant]) blue_era2_roof_grey(); }
module print_blue_era2_panto_black()         { translate([0, 0, 10.9]) rotate([180, 0, 0]) blue_era2_panto_black(); }
module print_blue_era2_plaque()              { blue_era2_plaque(); }

// Era 3 Printable Parts (Chassis plate includes flat-packed 35x19x3.5mm underbody box + 2x chunky couplers!)
module print_blue_era3_chassis_black() {
    translate([0, 0, -(e3_z_deck - bl_deck_t)]) blue_era3_chassis_black();
    translate([0, 28.0, 0]) blue_era3_underbody_box();
    translate([28.0, 28.0, 0]) blue_era3_coupler_head();
    translate([40.0, 28.0, 0]) blue_era3_coupler_head();
}
module print_blue_era3_lower_silver()        { translate([0, 0, -e3_z_bot])   blue_era3_lower_silver(); }
module print_blue_era3_stripe_blue()         { translate([0, 0, -e3_z_blue0]) blue_era3_stripe_blue(); }
module print_blue_era3_upper_silver()        { translate([0, 0, -e3_z_blue1]) blue_era3_upper_silver(); }
// Both Front & Rear Snap-In Sculpted Black Cab Masks lie flat on their backs on Z = 0 -> 0 supports!
module print_blue_era3_upper_black_mask() {
    translate([-10.0, 0, 1.2]) rotate([0, 90, 0]) blue_era3_single_cab_mask();
    translate([ 10.0, 0, 1.2]) rotate([0, 90, 0]) blue_era3_single_cab_mask();
}
module print_blue_era3_roof_silver()         { translate([0, 0, -e3_z_cant])  blue_era3_roof_silver(); }
module print_blue_era3_single_panto_black()  { translate([0, 0, 11.3]) rotate([180, 0, 0]) blue_era3_single_panto_black(); }
module print_blue_era3_plaque()              { blue_era3_plaque(); }


// =============================================================================
// CLI EXPORT SELECTOR (All 21 Blue Line v2 STLs)
// =============================================================================
part = "none";

// Era 1: 0500 Series (#0557)
if (part == "blue_era1_chassis_black")       print_blue_era1_chassis_black();
if (part == "blue_era1_lower_blue")          print_blue_era1_lower_blue();
if (part == "blue_era1_upper_white")         print_blue_era1_upper_white();
if (part == "blue_era1_roof_silver")         print_blue_era1_roof_silver();
if (part == "blue_era1_diamond_panto_black") print_blue_era1_diamond_panto_black();
if (part == "blue_era1_plaque")              print_blue_era1_plaque();

// Era 2: 0600 Series (#0610)
if (part == "blue_era2_chassis_black")       print_blue_era2_chassis_black();
if (part == "blue_era2_front_cages_silver")  print_blue_era2_front_cages_silver();
if (part == "blue_era2_lower_blue")          print_blue_era2_lower_blue();
if (part == "blue_era2_upper_white")         print_blue_era2_upper_white();
if (part == "blue_era2_roof_grey")           print_blue_era2_roof_grey();
if (part == "blue_era2_panto_black")         print_blue_era2_panto_black();
if (part == "blue_era2_plaque")              print_blue_era2_plaque();

// Era 3: 0700 Series (#0700)
if (part == "blue_era3_chassis_black")       print_blue_era3_chassis_black();
if (part == "blue_era3_lower_silver")        print_blue_era3_lower_silver();
if (part == "blue_era3_stripe_blue")         print_blue_era3_stripe_blue();
if (part == "blue_era3_upper_silver")        print_blue_era3_upper_silver();
if (part == "blue_era3_upper_black_mask")    print_blue_era3_upper_black_mask();
if (part == "blue_era3_roof_silver")         print_blue_era3_roof_silver();
if (part == "blue_era3_single_panto_black")  print_blue_era3_single_panto_black();
if (part == "blue_era3_plaque")              print_blue_era3_plaque();
