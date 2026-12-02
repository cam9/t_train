// =============================================================================
// MBTA Commuter Rail Historical Fleet (All 3 Eras, 1:87 HO Scale)
// Shared Heavy-Rail Constants, Interlocking Couplers, Snowplows, Horns,
// High-Contrast (T) Roundels, Embossed Underframe Stamps & Museum Plaques
//
// Compatibility:
//   - True 1:87 HO Gauge (16.5 mm track, rail_top_z = 7.4 mm, axle_z = 5.8 mm)
//   - Works directly with shared track.scad & chassis_and_bogies.scad!
//   - Every printable part <= 135 mm -> Zero-support Prusa MINI+ (<= 180 mm)
//   - 100% manifold / watertight (WT? YES)
// =============================================================================

include <params.scad>;

$fn = 36;

// --- Shared Heavy-Rail Commuter Fleet Constants ---
cr_tol_snap  = 0.25;  // Interlocking color-band & half-joint snap tolerance
cr_wall      = 1.60;  // Rigid 4-perimeter PLA shell wall
cr_deck_t    = 2.00;  // Rigid HO chassis floor thickness
cr_lip_h     = 1.25;  // Vertical registration lip height
cr_z_sill    = 12.6;  // Heavy-rail AAR sill / chassis floor bottom (clears Ø13.8mm flanges cleanly!)
cr_z_deck    = 14.6;  // Top of heavy-rail chassis floor deck

// --- Helper: Rounded Rectangle 2D (centered at origin) ---
module cr_rrect_2d(l, w, r=1.5) {
    rr = min(r, min(l, w)/2 - 0.1);
    hull() {
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (l/2 - rr), sy * (w/2 - rr)])
                circle(r=rr);
    }
}

// --- Helper: Half-Vehicle 2D Plan (X = 0 center bulkhead -> X = +half_l end) ---
module cr_half_plan_2d(half_l, w, r=1.8) {
    rr = min(r, w/2 - 0.2);
    hull() {
        translate([0, -w/2]) square([max(1.0, half_l - rr), w]);
        for (sy = [-1, 1])
            translate([half_l - rr, sy * (w/2 - rr)]) circle(r=rr);
    }
}

// --- Helper: Subtle Angled V-Nose Half Plan (e.g., F40PH / HSP46) ---
// X = 0 center joint -> X = half_l - nose_v at sides -> X = half_l at Y = 0 peak
module cr_vnose_half_plan_2d(half_l, w, nose_v=2.2, corner_r=1.6) {
    hw = w / 2;
    cr = min(corner_r, hw - 0.5);
    hull() {
        translate([0, -hw]) square([max(1.0, half_l - nose_v - cr), w]);
        for (sy = [-1, 1])
            translate([half_l - nose_v - cr, sy * (hw - cr)]) circle(r=cr);
        translate([half_l - 0.8, 0]) circle(r=0.8);
    }
}

// --- Helper: Embossed Underframe Era Stamp (Recessed 0.7mm into bottom of chassis) ---
// Placed on bottom face (Z = z_bot) facing downward (-Z) so it reads cleanly when flipped!
module cr_underframe_stamp(cx, z_bot, line1, line2, depth=0.75) {
    translate([cx, 0, z_bot - 0.05])
        mirror([0, 1, 0])
            linear_extrude(height=depth + 0.05) {
                translate([0,  3.1])
                    text(line1, size=3.4, font="DejaVu Sans:style=Bold", halign="center", valign="center");
                translate([0, -3.1])
                    text(line2, size=3.2, font="DejaVu Sans:style=Bold", halign="center", valign="center");
            }
}

// --- Helper: Heavy-Rail Bogie Pivot Bolster Drop-Down (connects cr_z_sill to bogie at Z=9.2) ---
module cr_bogie_bolster(bx) {
    difference() {
        union() {
            // Solid bolster boss dropping from chassis floor (Z=12.6) to bogie kingpin seat (Z=9.2)
            translate([bx, 0, 9.2]) cylinder(d=12.0, h=cr_z_sill - 9.0, $fn=28);
            // Side bolster pad ribs for print strength (no overhangs >45deg when flipped/printed)
            translate([bx - 5.5, -9.0, 10.6]) cube([11.0, 18.0, cr_z_sill - 10.4]);
        }
        // M3 Kingpin clearance hole
        translate([bx, 0, 8.8]) cylinder(d=3.4, h=cr_z_deck - 8.2, $fn=20);
    }
}

// --- Helper: Heavy-Rail Cylindrical Diesel Fuel Tank (hangs between bogies) ---
// Sits cleanly centered between X = x0..x1, Z = 3.2..cr_z_sill+0.2
module cr_fuel_tank(x0, x1, w=23.0, z_bot=3.4) {
    len = x1 - x0;
    cx  = (x0 + x1) / 2;
    r_side = (cr_z_sill - z_bot) * 0.48;
    hull() {
        translate([cx, 0, cr_z_sill - 0.4])
            cube([len, w, 1.2], center=true);
        for (sy = [-1, 1])
            translate([cx, sy * (w/2 - r_side), z_bot + r_side])
                rotate([0, 90, 0])
                    cylinder(r=r_side, h=len - 1.0, center=true, $fn=24);
        translate([cx, 0, z_bot + 0.5])
            cube([len - 1.0, w - 2*r_side, 1.0], center=true);
    }
    // Side fuel sight-gauge & filler cap details
    for (sy = [-1, 1]) {
        translate([cx - len*0.22, sy * (w/2 + 0.2), z_bot + 4.8])
            rotate([90, 0, 0]) cylinder(d=2.4, h=0.8, center=true, $fn=16);
        translate([cx + len*0.20, sy * (w/2 + 0.1), z_bot + 3.8])
            cube([5.5, 0.8, 2.2], center=true);
    }
}

// --- Helper: Classic Heavy-Rail Angled V-Snowplow (attached to front pilot at X = front_x) ---
module cr_snowplow(front_x, w=32.0, z_top=12.8, z_bot=2.6, rake=5.2) {
    // Swept angled V-plow blade with clean flat top joining the pilot beam
    hull() {
        // Upper pilot mounting bar
        translate([front_x - 2.6, -w/2, z_top - 1.8])
            cube([2.6, w, 1.8]);
        // V-plow upper edge
        translate([front_x - 0.6, -w/2 + 0.5, z_top - 2.2])
            cube([1.0, w - 1.0, 1.4]);
        // Swept V-tip at front bottom
        translate([front_x + rake - 0.8, -1.6, z_bot])
            cube([1.2, 3.2, 1.4]);
        // Swept lower wing corners
        for (sy = [-1, 1])
            translate([front_x - 1.4, sy * (w/2 - 1.6) - 0.8, z_bot])
                cube([2.0, 1.6, 1.4]);
    }
    // Central knuckle coupler pocket & realistic HO coupler head protruding from pilot
    translate([front_x - 1.5, -3.4, z_top - 5.4])
        cube([4.4, 6.8, 3.6]);
    translate([front_x + 2.6, -1.6, z_top - 4.4])
        cube([3.2, 3.2, 2.0]);
    translate([front_x + 5.2, -2.2, z_top - 4.8])
        cube([2.0, 3.8, 2.6]);
}

// --- Helper: Heavy-Rail Passenger / Coach Coupler + End Diaphragm ---
module cr_coach_coupler(end_x, dir=1, z_c=8.8) {
    translate([end_x, 0, z_c]) {
        // Coupler shank & head
        translate([dir * 2.2, 0, 0])
            cube([5.2, 2.6, 2.0], center=true);
        translate([dir * 5.2, -0.3, 0])
            cube([2.2, 3.4, 2.4], center=true);
    }
}

// --- Helper: Multi-Chime Air Horn (3-chime or 5-chime, printable flat on Z=0) ---
module cr_air_horn(chimes=3) {
    // Mounting base pad
    translate([0, 0, 0])
        cube([4.4, chimes == 5 ? 9.4 : 6.4, 1.4], center=true);
    if (chimes == 3) {
        // Classic Nathan K3LA / Leslie 3-chime (2 forward, 1 center-longer)
        for (iy = [-2.0, 0.0, 2.0]) {
            hlen = (iy == 0) ? 5.2 : 3.8;
            translate([0.6, iy, 1.5])
                rotate([0, 90, 0])
                    cylinder(d1=1.3, d2=2.1, h=hlen, center=true, $fn=16);
        }
    } else {
        // GP40MC 5-chime Nathan K5LA (wide dramatic fan!)
        lens = [3.6, 4.4, 5.4, 4.2, 3.4];
        ys   = [-3.6, -1.8, 0.0, 1.8, 3.6];
        for (i = [0:4]) {
            translate([0.6, ys[i], 1.5])
                rotate([0, 90, 0])
                    cylinder(d1=1.2, d2=2.0, h=lens[i], center=true, $fn=16);
        }
    }
}

// --- Helper: Crisp High-Contrast MBTA (T) Roundel (flat in XY, extruded along +Z) ---
// `part_type`: "white_disc" (white circular disc), "black_T" (bold black ring + T)
module cr_mbta_roundel_white(d=9.0, h=0.8) {
    cylinder(d=d, h=h, $fn=32);
}

module cr_mbta_roundel_black_T(d=9.0, h=0.55) {
    ring_w = d * 0.11;
    // Outer black border ring
    difference() {
        cylinder(d=d + 0.4, h=h, $fn=32);
        translate([0, 0, -0.2]) cylinder(d=d - 2*ring_w, h=h + 0.4, $fn=32);
    }
    // Bold MBTA "T" crossbar & stem
    bar_w  = d * 0.58;
    bar_t  = d * 0.17;
    stem_w = d * 0.19;
    stem_h = d * 0.48;
    translate([0, d * 0.16, h/2])
        cube([bar_w, bar_t, h], center=true);
    translate([0, -d * 0.12, h/2])
        cube([stem_w, stem_h, h], center=true);
}

// --- Helper: Interlocking Center Bulkhead Tongue/Slot Pair (joins Front & Rear Halves) ---
// Placed at X = 0. Front half (+X) gets male keys extending -X; Rear half (-X) gets matching sockets!
module cr_bulkhead_keys_male(w, z0, z1, tol=0) {
    kh = min(6.5, (z1 - z0) * 0.55);
    cz = (z0 + z1) / 2;
    for (sy = [-1, 1]) {
        translate([-3.4, sy * (w/2 - 3.6) - (1.8 + tol)/2, cz - (kh + 2*tol)/2])
            cube([4.4 + tol, 1.8 + 2*tol, kh + 2*tol]);
    }
}

// --- Helper: Angled Trackside Museum Display Plaque (Ready for M600 White Letter Swap!) ---
// Base lies flat on Z = 0 -> ZERO supports on Prusa MINI+!
// `mode`: "combined" (for single-STL print w/ M600 swap), "base" (purple wedge), "letters" (white raised text)
module cr_museum_plaque(line1, line2, line3, mode="combined", pw=106.0, pd=24.0, ph=15.5) {
    ang = 32; // Crisp museum reading angle
    if (mode == "combined" || mode == "base") {
        // Solid angled trapezoidal museum stand with subtle border trim
        hull() {
            translate([-pw/2, -pd/2, 0]) cube([pw, pd, 2.4]);
            translate([-pw/2, -pd/2 + 12.0, ph - 1.6]) cube([pw, pd - 12.0, 1.6]);
        }
    }
    if (mode == "combined" || mode == "letters") {
        // Sloped front face normal projection for razor-sharp high-contrast raised lettering
        // Front slope goes from (y = -pd/2, z = 2.4) to (y = -pd/2 + 12.0, z = ph)
        // Slope length = sqrt(12^2 + 13.1^2) = 17.77 mm, angle = atan2(13.1, 12.0) = 47.5 deg
        dy = 12.0;
        dz = ph - 2.4;
        slope_ang = atan2(dz, dy);
        translate([0, -pd/2 + dy/2, 2.4 + dz/2])
            rotate([slope_ang, 0, 0]) {
                // Thin border frame on plaque face
                translate([0, 0, -0.35])
                    linear_extrude(height=1.15)
                        difference() {
                            cr_rrect_2d(pw - 3.2, 15.2, 1.5);
                            cr_rrect_2d(pw - 5.2, 13.2, 1.0);
                        }
                // 3 crisp lines of museum display text
                translate([0, 4.1, -0.35])
                    linear_extrude(height=1.20)
                        text(line1, size=3.3, font="DejaVu Sans:style=Bold", halign="center", valign="center");
                translate([0, 0.0, -0.35])
                    linear_extrude(height=1.20)
                        text(line2, size=3.4, font="DejaVu Sans:style=Bold", halign="center", valign="center");
                translate([0, -4.1, -0.35])
                    linear_extrude(height=1.15)
                        text(line3, size=3.0, font="DejaVu Sans:style=Bold", halign="center", valign="center");
            }
    }
}
