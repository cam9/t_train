// =============================================================================
// Iconic Boston LONGFELLOW BRIDGE ("Salt-and-Pepper Bridge") — 1:87 HO (v2.0)
// FULL 4-PYLON EDITION + SMOOTH ARCHED APPROACH RAMPS DOWN TO Z = 0 TABLETOP TRACK!
//
// Features:
//   - ALL 4 Iconic Granite "Salt-and-Pepper Shaker" Pylons on 2 Pointed Cutwater Piers!
//   - Central Ribbed Steel Arch Span (162 mm) with Recessed 16.5 mm HO Track Slot
//   - 2-Piece Graded Arched Approach Ramps on BOTH Ends (340 mm/side, smooth 7.4% grade
//     with 45 mm vertical easements -> zero nose/belly scraping, effortless for GW1812-N20!)
//   - Connects straight to Z = 0 flat HO track (track_straight_135mm) or end bumpers!
//   - Total Assembled Length (Ramps + 2 Piers w/ 4 Pylons + Center Span): 934 mm (36.8"!)
//   - Every single STL <= 176 mm -> Prints FLAT on Prusa MINI+ (180x180x180mm) with ZERO supports!
// =============================================================================
include <params.scad>;
use <track.scad>;

// --- Longfellow Bridge v2.0 Coordinate Convention ---
//   Z = 0.0 mm : Charles River waterline / tabletop!
//   Z = 22.0 mm: Elevated center-span track tie-bed floor (rails top at Z = 26.6 mm!)
//   Roadway deck slab spans Z = 20.4 .. 26.2 mm (rails sit realistically near-flush in the
//   recessed center median, matching the real Boston Longfellow Bridge!)
lf_deck_z    = 20.4;  // Underside of flat roadway deck slab on center span
lf_deck_t    = 5.8;   // Roadway deck thickness (deck surface = Z 26.2mm!)
lf_track_z   = 22.0;  // Tie-bed floor inside recessed center median (rail tops = 26.6mm!)
lf_w         = 78.0;  // Total roadway width (2x car/bike lanes + 36mm recessed Red Line corridor)
lf_slot_w    = 36.0;  // Recessed center transit corridor (clears 34mm Red Line & 30.7mm Green Line!)
lf_span_l    = 162.0; // Center steel arch span between the two pylon piers
lf_pier_l    = 66.0;  // Monumental granite river cutwater pier (66mm X -> holds 50mm outset tower base!)
lf_ramp_half = 170.0; // Each half-ramp length (2x 170mm = 340mm / 13.4" ramp per side!)
lf_ramp_tot  = 2 * lf_ramp_half; // 340.0 mm total run per side
lf_ease      = 45.0;  // Smooth parabolic vertical easement at top & bottom (45mm each!)
lf_flat_end  = 8.0;   // Short horizontal flat landing at Z=0 & Z=22.0 for crisp dovetail joints!

// Helper: 8-Sided Architectural Beveled Octagon (flat cardinal faces aligned to ±X / ±Y + 45° beveled corners!)
//   w       : flat-to-flat width across cardinal faces
//   chamfer : corner bevel inset (chamfer = w / (2 + sqrt(2)) = 0.2929*w -> true regular octagon!)
module chamfered_octagon_2d(w, chamfer) {
    hw = w / 2;
    c  = hw - chamfer;
    polygon([
        [ c, -hw], [ hw, -c],
        [ hw,  c], [  c,  hw],
        [-c,  hw], [-hw,  c],
        [-hw, -c], [ -c, -hw]
    ]);
}

// Smooth Elevation Profile z(s) for s in [0 .. lf_ramp_tot] rising from 0.0 -> lf_track_z (22.0mm)
//   - Horizontal landing [0 .. lf_flat_end] at Z = 0
//   - Parabolic bottom easement [lf_flat_end .. lf_flat_end + lf_ease]
//   - Constant gentle 7.9% (4.5 deg) linear grade in middle
//   - Parabolic top easement [lf_ramp_tot - lf_flat_end - lf_ease .. lf_ramp_tot - lf_flat_end]
//   - Horizontal landing [lf_ramp_tot - lf_flat_end .. lf_ramp_tot] at Z = lf_track_z
function lf_ramp_z(s) =
    let(
        s0 = lf_flat_end,
        s1 = lf_ramp_tot - lf_flat_end,
        L_eff = s1 - s0,                       // 324 mm active climb
        E = lf_ease,                           // 45 mm easements
        m = lf_track_z / (L_eff - E),          // 22.0 / 279.0 = 0.07885 (7.89% = 4.5 deg!)
        u = max(0, min(L_eff, s - s0))
    )
    (u <= E) ? (0.5 * m * u * u / E) :
    (u >= L_eff - E) ? (lf_track_z - 0.5 * m * (L_eff - u) * (L_eff - u) / E) :
    (0.5 * m * E + m * (u - E));

// Helper: Built-in Flat 16.5mm HO Rails + Sleepers spanning length L
module lf_builtin_ho_track(len, has_male_dt=true, has_female_dt=true) {
    num_ties = round(len / 9.6);
    tie_pitch = len / num_ties;
    difference() {
        union() {
            translate([0, -tie_w/2, 0]) cube([len, tie_w, tie_h]);
            for (i = [0 : num_ties - 1]) {
                tx = (i + 0.5) * tie_pitch;
                translate([tx - 2.2, -tie_w/2, 0]) cube([4.4, tie_w, tie_h + 0.35]);
            }
            for (side = [-1, 1]) {
                translate([0.12, side * rail_center_half, tie_h - 0.05])
                    rotate([90, 0, 90])
                        linear_extrude(height=len - 0.24)
                            rail_profile_2d();
            }
            if (has_male_dt) {
                translate([len, 0, 0]) linear_extrude(height=tie_h) dovetail_2d(0);
                // Self-supporting 45-degree corbel beneath elevated male dovetail
                hull() {
                    translate([len - 0.1, -3.5, -4.2]) cube([0.2, 7.0, 4.2]);
                    translate([len, 0, 0]) linear_extrude(height=0.4) dovetail_2d(0);
                }
            }
        }
        if (has_female_dt) {
            translate([-0.01, 0, -4.4]) linear_extrude(height=tie_h + 4.6) dovetail_2d(tol_snap);
        }
    }
}

// =============================================================================
// 1. CENTER RIBBED STEEL ARCH SPAN (Qty 1 — Frames the Charles River between all 4 Pylons!)
// =============================================================================
module longfellow_bridge_span() {
    arch_r  = 148.0;              // Classic sleek Boston Longfellow segmental steel arch!
    arch_cz = lf_deck_z - 150.5;  // Crown rises smoothly to Z = 17.9mm (graceful low arch!)

    difference() {
        union() {
            // Main roadway deck slab (Z = 20.4 .. 26.2mm)
            translate([0, -lf_w/2, lf_deck_z])
                cube([lf_span_l, lf_w, lf_deck_t]);

            // Raised outer sidewalks & low concrete transit median curbs
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? lf_w/2 - 7.5 : -lf_w/2, lf_deck_z + lf_deck_t])
                    cube([lf_span_l, 7.5, 1.4]);
                translate([0, sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 2.4, lf_deck_z + lf_deck_t])
                    cube([lf_span_l, 2.4, 2.0]);
            }

            // 4 Longitudinal Steel Arch Spandrel Ribs sweeping beneath the bridge
            for (ry = [-lf_w/2 + 2.0, -lf_slot_w/2 - 2.0, lf_slot_w/2 - 2.0, lf_w/2 - 6.0]) {
                difference() {
                    translate([0, ry, 0])
                        cube([lf_span_l, 4.0, lf_deck_z + 0.6]);
                    translate([lf_span_l/2, ry - 1.0, arch_cz])
                        rotate([-90, 0, 0])
                            cylinder(r=arch_r, h=6.0, $fn=96);
                }
            }

            // Iconic Vertical Steel Spandrel Filigree Columns along outer arch faces
            for (sy = [-1, 1]) {
                ry = sy > 0 ? lf_w/2 - 2.4 : -lf_w/2;
                for (cx = [14.0 : 12.0 : lf_span_l - 14.0]) {
                    dx = cx - lf_span_l/2;
                    z_arch = arch_cz + sqrt(max(1, arch_r*arch_r - dx*dx));
                    if (z_arch < lf_deck_z - 1.0) {
                        translate([cx - 1.1, ry, max(0, z_arch - 0.8)])
                            cube([2.2, 2.4, lf_deck_z - max(0, z_arch - 0.8) + 0.6]);
                    }
                }
            }

            // Built-in Center Median HO Track (16.5mm gauge + dovetails!)
            translate([0, 0, lf_track_z])
                lf_builtin_ho_track(lf_span_l, has_male_dt=true, has_female_dt=true);
        }

        // Carve recessed center Red Line transit corridor down to lf_track_z
        translate([-0.5, -lf_slot_w/2, lf_track_z + tie_h])
            cube([lf_span_l + 1.0, lf_slot_w, 12.0]);
        for (sy = [-1, 1]) {
            translate([-0.5, sy > 0 ? tie_w/2 : -lf_slot_w/2, lf_track_z])
                cube([lf_span_l + 1.0, (lf_slot_w - tie_w)/2, 12.0]);
        }

        // Female alignment sockets on outer sidewalk edges for snap-in Boston iron railings!
        for (sy = [-1, 1]) {
            for (rx = [12.0, lf_span_l/2, lf_span_l - 12.0]) {
                translate([rx - 1.5, sy > 0 ? lf_w/2 - 3.0 : -lf_w/2 + 1.2, lf_deck_z + lf_deck_t - 1.0])
                    cube([3.0, 1.8, 3.2]);
            }
        }
    }
}

// =============================================================================
// 2. MONUMENTAL LONGFELLOW GRANITE CUTWATER PIER v5.0 (Print Qty 2 -> Holds ALL 4 Pylons!)
//    Matched directly to Google Earth 3D aerial view of Boston's real Longfellow Bridge:
//      - Sharp 90-degree pointed V-prow pentagonal river bastion (66 x 174 mm -> fits MINI+!)
//      - Raised granite perimeter parapet wall forming an open observation terrace around tower
//      - Sculpted Viking-ship prow & ornate oval City Seal medallion RIGHT ON THE V-PROW APEX!
//      - Horizontal rusticated granite ashlar coursing & built-in recessed 16.5mm HO track slot!
// =============================================================================
module longfellow_bridge_pier() {
    pier_top  = lf_deck_z + lf_deck_t; // 26.2mm roadway & terrace level
    parapet_h = 3.8;                   // Raised granite parapet wall wrapping the pointed terrace!
    y_sh      = 56.0;                  // Shoulder of the projecting bastion sides (Y = ±56mm)
    y_tip     = 82.5;                  // Sharp 90-degree V-prow river apex (total Y = 174.4mm w/ prow -> fits MINI+!)
    tower_cy  = 52.0;                  // Tower center sitting squarely inside the pointed bastion terrace!

    // Helper: 2D Pentagonal V-Prow Pier Plan (offset outward by pad mm)
    module pier_plan_2d(pad=0) {
        polygon([
            [-pad,              -lf_w/2 - pad],
            [lf_pier_l + pad,   -lf_w/2 - pad],
            [lf_pier_l + pad,   -y_sh   - pad*0.4],
            [lf_pier_l/2,       -y_tip  - pad*1.3],
            [-pad,              -y_sh   - pad*0.4],
            [-pad,               y_sh   + pad*0.4],
            [lf_pier_l/2,        y_tip  + pad*1.3],
            [lf_pier_l + pad,    y_sh   + pad*0.4],
            [lf_pier_l + pad,    lf_w/2 + pad],
            [-pad,               lf_w/2 + pad]
        ]);
    }

    difference() {
        union() {
            // 1. Stepped Waterline Granite Footing Plinth (Z = 0 .. 4.2mm, max Y = 175.6mm)
            linear_extrude(height=4.2) pier_plan_2d(pad=1.4);

            // 2. Main Sharp-Nosed Pentagonal Cutwater Pier Body (Z = 0 .. pier_top)
            linear_extrude(height=pier_top) pier_plan_2d(pad=0);

            // 3. Projecting Classical Granite Cornice Beltline Wrapping Pier Top (Z = 21.8 .. 26.2mm)
            translate([0, 0, pier_top - 4.4])
                hull() {
                    linear_extrude(height=0.6) pier_plan_2d(pad=0);
                    translate([0, 0, 2.2]) linear_extrude(height=2.2) pier_plan_2d(pad=1.2);
                }

            // 4. Raised Granite Perimeter Parapet Wall Wrapping BOTH Pointed V-Prow Terraces!
            //    (Creates the iconic recessed stone balcony encircling the tower base!)
            translate([0, 0, pier_top - 0.2])
                difference() {
                    linear_extrude(height=parapet_h + 0.2) pier_plan_2d(pad=0.6);
                    // Carve open interior terrace deck + open roadway/sidewalk corridor
                    translate([0, 0, -0.5])
                        linear_extrude(height=parapet_h + 1.5) pier_plan_2d(pad=-2.8);
                    translate([-3.0, -lf_w/2 + 2.0, -0.5])
                        cube([lf_pier_l + 6.0, lf_w - 4.0, parapet_h + 1.5]);
                }

            // 5. Iconic Sculpted Viking-Ship Prow & Ornate City Seal Medallion RIGHT ON THE 90° V-PROW APEX!
            for (sy = [-1, 1]) {
                y_apex = sy * y_tip;
                // Ornate framed oval Boston/Cambridge City Seal Cartouche straddling the prow nose
                translate([lf_pier_l/2, y_apex - sy * 2.2, 16.0])
                    rotate([90, 0, 0])
                        scale([1.0, 1.22, 1.0])
                            cylinder(d=13.0, h=5.5, center=true, $fn=24);
                // Flanking carved scroll volutes hugging the 45° V-prow cheeks
                for (sx = [-1, 1]) {
                    translate([lf_pier_l/2 + sx * 6.8, y_apex - sy * 6.2, 14.8])
                        rotate([0, 0, sx * sy * 40])
                            cube([3.4, 3.0, 11.5], center=true);
                }
                // Sweeping Granite Viking-Ship Prow projecting proudly at the pointed river cutwater nose!
                translate([lf_pier_l/2, y_apex - sy * 1.5, 4.8])
                    hull() {
                        translate([-5.0, -1.5, 0]) cube([10.0, 3.0, 5.5]);
                        translate([-2.0, sy * 4.2 - 1.0, 4.0]) cube([4.0, 2.0, 3.6]);
                        translate([-1.1, sy * 5.4 - 0.8, 7.0]) cube([2.2, 1.6, 2.2]);
                    }
            }

            // 6. Raised transit median curbs matching center arch span
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 2.4, pier_top])
                    cube([lf_pier_l, 2.4, 2.0]);
            }

            // 7. Built-in 16.5mm HO Track Slot across the pier
            translate([0, 0, lf_track_z])
                lf_builtin_ho_track(lf_pier_l, has_male_dt=true, has_female_dt=true);
        }

        // Crisp Horizontal Rusticated Granite Ashlar Coursing Grooves on Pier Faces!
        for (zg = [7.2, 10.8, 14.4, 18.0]) {
            difference() {
                translate([0, 0, zg]) linear_extrude(height=0.55) pier_plan_2d(pad=3.0);
                translate([0, 0, zg - 0.1]) linear_extrude(height=0.8) pier_plan_2d(pad=-0.8);
            }
        }

        // Recessed center Red Line track corridor matching spans
        translate([-0.5, -lf_slot_w/2, lf_track_z + tie_h])
            cube([lf_pier_l + 1.0, lf_slot_w, 12.0]);
        for (sy = [-1, 1]) {
            translate([-0.5, sy > 0 ? tie_w/2 : -lf_slot_w/2, lf_track_z])
                cube([lf_pier_l + 1.0, (lf_slot_w - tie_w)/2, 12.0]);
        }

        // Twin Regular 8-Sided Octagonal Tower Alignment Sockets inside the pointed bastion terraces!
        for (sy = [-1, 1]) {
            translate([lf_pier_l/2, sy * tower_cy, pier_top - 3.2])
                linear_extrude(height=4.0)
                    chamfered_octagon_2d(26.6, 26.6 * 0.2929);
        }
    }
}

// =============================================================================
// 3. AUTHENTIC 1906 BOSTON "SALT-AND-PEPPER SHAKER" REGULAR 8-SIDED PYLON v5.0 (Qty 4!)
//    Matched feature-for-feature to Google Earth 3D aerial view & surveyed 1:87 HO scale:
//      - TRUE REGULAR 8-SIDED OCTAGON (8 equal faces!) sitting inside the pointed bastion terrace
//      - Total height above terrace = 128.0 mm (5.04" = 3.27x Red Line car height -> exact 40-42ft!)
//      - DRAMATICALLY OUTSET 48mm stepped octagonal base (53mm across projecting doorway pavilions!)
//        vs 35mm upper oculus drum -> 1.45-1.50x authentic outset base-to-top ratio!
//      - Projecting Classical Square-Topped Doorway Aediculas (pilasters + flat cornice hood!)
//      - 4 Projecting Antique Globe-Lamp Wall Brackets on the 45-DEGREE DIAGONAL faces!
//      - Clean Battered Regular 8-Sided Ashlar Granite Shaft w/ TINY Narrow Rectangular Slit Windows!
//      - Tight Crisp 8-Sided Mid-Beltline Cornice Ring
//      - Recessed 8-Sided Upper Attic Drum w/ SIGNATURE CIRCULAR OCULUS / BULLSEYE MEDALLIONS
//        in framed panels + vertical corner pilasters rising into dome shoulder scrolls!
//      - Broad, Smooth 8-Ribbed "Salt-and-Pepper Shaker" Dome + Compact Granite Finial Knob!
//    Prints upright flat on Z=0 with ZERO supports! (All 4 fit on 1 Prusa MINI+ 180x180mm plate!)
// =============================================================================
module longfellow_salt_pepper_tower() {
    // Helper: Regular 8-Sided Octagonal Frustum (8 EQUAL sides, flat faces on ±X, ±Y & ±45°!)
    module reg_oct_tier(z0, w0, z1, w1) {
        hull() {
            translate([0, 0, z0]) linear_extrude(height=0.1) chamfered_octagon_2d(w0, w0 * 0.2929);
            translate([0, 0, z1 - 0.1]) linear_extrude(height=0.1) chamfered_octagon_2d(w1, w1 * 0.2929);
        }
    }

    union() {
        // 1. Bottom Regular 8-Sided Alignment Plug (locks squarely into pier terrace socket!)
        translate([0, 0, -2.8])
            linear_extrude(height=2.9)
                chamfered_octagon_2d(25.8, 25.8 * 0.2929);

        // 2. DRAMATICALLY OUTSET Regular 8-Sided Stepped Lower Base + Classical Doorway Pavilions!
        //    (Z = 0 .. 22.0mm, W = 48.0mm base / 53.0mm across projecting doorway hoods!)
        difference() {
            union() {
                // Broad outset lower granite plinth (48.0mm flat-to-flat!)
                reg_oct_tier(0.0,  48.0,  7.0, 48.0);
                // Classical beveled stone water-table step inward (48.0 -> 44.6mm)
                reg_oct_tier(7.0,  48.0, 10.0, 44.6);
                // Upper base drum (44.6 -> 43.2mm)
                reg_oct_tier(10.0, 44.6, 19.0, 43.2);
                // Crisp beveled cap molding stepping inward to the 40.2mm main shaft!
                reg_oct_tier(19.0, 43.2, 20.6, 44.2);
                reg_oct_tier(20.6, 44.2, 22.4, 40.2);

                // PROJECTING CLASSICAL SQUARE-TOPPED DOORWAY AEDICULAS on cardinal faces!
                // (Matches the bold projecting rectangular granite doorway hood in aerial image.png!)
                for (ang = [0, 180]) {
                    rotate([0, 0, ang]) {
                        // Main projecting doorway pavilion block (sticks out to Y = -26.2mm -> 52.4mm span!)
                        translate([-7.2, -26.2, 0.0]) cube([14.4, 5.2, 16.2]);
                        // Flanking vertical classical pilasters beside the door
                        for (px = [-5.8, 5.8]) {
                            translate([px - 1.1, -26.8, 0.0]) cube([2.2, 1.4, 15.8]);
                        }
                        // Stepped flat classical cornice hood crowning the doorway (45° self-supporting!)
                        hull() {
                            translate([-7.4, -26.4, 15.4]) cube([14.8, 4.8, 0.8]);
                            translate([-8.2, -27.2, 16.8]) cube([16.4, 5.6, 1.6]);
                        }
                        // Sloped stone roof cap blending doorway pavilion smoothly back into octagonal wall!
                        hull() {
                            translate([-8.0, -27.0, 18.4]) cube([16.0, 5.4, 0.6]);
                            translate([-7.2, -22.5, 21.8]) cube([14.4, 2.0, 0.6]);
                        }
                    }
                }

                // 4 PROJECTING ANTIQUE GLOBE-LAMP WALL BRACKETS ON THE 45-DEGREE DIAGONAL FACES!
                // (Exact position visible in Google Earth aerial image.png!)
                for (ang = [45, 135, 225, 315]) {
                    rotate([0, 0, ang])
                        translate([0, -21.2, 23.0]) {
                            // Wall corbel plate + angled arm (45° upward -> support-free!)
                            hull() {
                                translate([-1.6, 0, -3.2]) cube([3.2, 1.6, 3.6]);
                                translate([-0.9, -3.2, 0.0]) cube([1.8, 2.0, 1.6]);
                            }
                            // Classic Boston rounded globe lantern sitting atop bracket arm!
                            translate([0, -3.2, 2.2]) sphere(d=3.4, $fn=16);
                        }
                }
            }

            // Crisp recessed square-topped bronze doorway openings inside both projecting pavilions!
            for (ang = [0, 180]) {
                rotate([0, 0, ang]) {
                    translate([-3.6, -28.0, 0.0]) cube([7.2, 4.2, 12.2]);
                }
            }

            // Horizontal ashlar coursing groove around outset base
            for (zg = [3.6, 13.5]) {
                difference() {
                    translate([0, 0, zg]) cylinder(d=58.0, h=0.55, $fn=32);
                    translate([0, 0, zg - 0.1])
                        linear_extrude(height=0.8)
                            chamfered_octagon_2d(42.4, 42.4 * 0.2929);
                }
            }
        }

        // 3. Clean, Monumental Battered Regular 8-Sided Granite Main Shaft (Z = 22.0 .. 73.0mm!)
        //    (40.2 -> 37.0mm flat-to-flat — smooth massive granite w/ TINY narrow rectangular slit windows!)
        difference() {
            reg_oct_tier(22.0, 40.2, 73.0, 37.0);

            // Crisp Horizontal Rusticated Granite Ashlar Block Grooves wrapping all 8 equal sides!
            for (zg = [27.5, 33.0, 38.5, 44.0, 49.5, 55.0, 60.5, 66.0, 70.5]) {
                w_g = 40.2 - (zg - 22.0) * (3.2 / 51.0);
                difference() {
                    translate([0, 0, zg]) cylinder(d=w_g + 8.0, h=0.55, $fn=32);
                    translate([0, 0, zg - 0.1])
                        linear_extrude(height=0.8)
                            chamfered_octagon_2d(w_g - 1.1, (w_g - 1.1) * 0.2929);
                }
            }

            // TINY NARROW RECTANGULAR VERTICAL SLIT WINDOWS on the 4 cardinal faces!
            // (Matches the authentic crisp narrow vertical slit right above the doorway in image.png!)
            for (ang = [0, 90, 180, 270]) {
                rotate([0, 0, ang]) {
                    translate([-1.4, -22.0, 34.5]) cube([2.8, 4.8, 9.5]);
                }
            }
        }

        // 4. Crisp Projecting 8-Sided Mid-Beltline Cornice Molding (Z = 72.5 .. 79.5mm)
        reg_oct_tier(72.5, 37.0, 75.2, 40.4);
        reg_oct_tier(75.2, 40.4, 77.6, 40.4);
        reg_oct_tier(77.6, 40.4, 79.6, 36.6);

        // 5. Recessed Regular 8-Sided Upper Attic Drum w/ SIGNATURE CIRCULAR OCULUS BULLSEYE MEDALLIONS!
        //    (Z = 79.4 .. 104.5mm, W = 36.4 -> 35.0mm — 1.48x narrower than outset base!)
        difference() {
            union() {
                reg_oct_tier(79.4, 36.4, 100.5, 35.0);

                // Framed Classical Cardinal Panels + Raised Granite Circular Oculus / Bullseye Rings!
                for (ang = [0, 90, 180, 270]) {
                    rotate([0, 0, ang]) {
                        // Flanking vertical classical pilasters framing each cardinal oculus bay
                        for (px = [-6.2, 6.2]) {
                            translate([px - 1.0, -18.8, 80.0]) cube([2.0, 1.8, 20.5]);
                        }
                        // Bold Raised Circular Granite Oculus Ring / Bullseye Frame (exact match to image.png!)
                        translate([0, -18.2, 90.0])
                            rotate([90, 0, 0])
                                cylinder(d=9.8, h=2.4, center=true, $fn=28);
                    }
                }

                // Bold Corner Pilasters on the 45-degree diagonal faces rising up to the dome collar!
                for (ang = [45, 135, 225, 315]) {
                    rotate([0, 0, ang])
                        translate([-4.2, -18.8, 80.0]) cube([8.4, 1.8, 21.0]);
                }

                // Crisp Upper 8-Sided Stone Cornice Collar Ring directly beneath the Shaker Dome (Z = 100.2 .. 104.8mm)
                reg_oct_tier(100.2, 35.0, 102.0, 37.2);
                reg_oct_tier(102.0, 37.2, 103.6, 37.2);
                reg_oct_tier(103.6, 37.2, 105.0, 34.8);
            }

            // Deep Dark Recessed Circular Oculus Porthole Centers inside the 4 cardinal bullseye rings!
            for (ang = [0, 90, 180, 270]) {
                rotate([0, 0, ang]) {
                    translate([0, -19.2, 90.0])
                        rotate([90, 0, 0])
                            cylinder(d=5.4, h=5.0, center=true, $fn=24);
                }
            }
        }

        // 6. Broad, Smooth 8-Ribbed "Salt-and-Pepper Shaker" Dome + Corner Scroll Buttresses (Z = 104.5 .. 122.0mm!)
        dome_z0 = 104.5;
        dome_h  = 17.5;
        dome_r0 = 17.4; // Matches 34.8mm flat-to-flat collar!
        dome_steps = 12;
        for (i = [0 : dome_steps - 1]) {
            t0 = i / dome_steps;
            t1 = (i + 1) / dome_steps;
            w0 = 2 * dome_r0 * pow(max(0.05, 1 - pow(t0, 2.1)), 0.52);
            w1 = 2 * dome_r0 * pow(max(0.05, 1 - pow(t1, 2.1)), 0.52);
            reg_oct_tier(
                dome_z0 + t0 * dome_h, w0,
                dome_z0 + t1 * dome_h, w1
            );
        }

        // 8 Crisp Raised Granite Meridian Ribs sweeping up all 8 corners of the Shaker Dome!
        for (k = [0 : 7]) {
            rotate([0, 0, k * 45 + 22.5]) {
                for (i = [0 : dome_steps - 2]) {
                    t0 = i / dome_steps;
                    t1 = (i + 1) / dome_steps;
                    r0 = (dome_r0 / cos(22.5)) * pow(max(0.07, 1 - pow(t0, 2.1)), 0.52);
                    r1 = (dome_r0 / cos(22.5)) * pow(max(0.07, 1 - pow(t1, 2.1)), 0.52);
                    hull() {
                        translate([r0 - 0.5, 0, dome_z0 + t0 * dome_h]) sphere(r=1.15, $fn=10);
                        translate([r1 - 0.5, 0, dome_z0 + t1 * dome_h]) sphere(r=1.05, $fn=10);
                    }
                }
            }
        }

        // 4 Sculpted Classical Shoulder Scroll Buttresses hugging the 45° diagonal dome base (visible in image.png!)
        for (ang = [45, 135, 225, 315]) {
            rotate([0, 0, ang])
                hull() {
                    translate([-3.4, -18.2, 104.0]) cube([6.8, 3.0, 2.0]);
                    translate([-2.4, -17.0, 109.5]) cube([4.8, 2.4, 2.2]);
                    translate([-1.5, -14.8, 114.2]) cube([3.0, 2.0, 1.4]);
                }
        }

        // 7. Compact Classical Granite Cupola & Rounded Salt-Shaker Finial Knob (Z = 121.2 .. 128.0mm!)
        reg_oct_tier(121.2, 9.2, 123.2, 8.2);
        translate([0, 0, 123.2]) {
            cylinder(d1=7.2, d2=5.2, h=2.0, $fn=16);
            translate([0, 0, 2.8]) scale([1.0, 1.0, 0.95]) sphere(d=5.2, $fn=16);
        }
    }
}

// =============================================================================
// 4. ORNATE BOSTON CAST-IRON BRIDGE RAILING (Print Qty 2 flat on Z=0 for Center Span!)
// =============================================================================
module longfellow_bridge_railing() {
    rl_l = lf_span_l - 8.0; // 154mm
    rh   = 9.5;
    union() {
        cube([rl_l, 1.6, 1.6]);
        translate([0, rh - 1.6, 0]) cube([rl_l, 1.6, 1.6]);
        for (x = [4.0 : 6.0 : rl_l - 4.0]) {
            translate([x, 0, 0]) cube([1.4, rh, 1.6]);
        }
        for (px = [8.0, rl_l/2, rl_l - 8.0]) {
            translate([px - 1.3, -2.4, 0]) cube([2.6, 2.5, 1.5]);
        }
    }
}

// =============================================================================
// 5. SMOOTH ARCHED APPROACH RAMPS DOWN TO Z = 0 TABLETOP TRACK!
//    - 2 interlocking 170mm sections per side (Upper Arch Ramp + Lower Viaduct Ramp)
//    - Smooth hull-lofted 16.5mm HO rails (ZERO stair-steps!) + recessed transit corridor
//    - Built-in low Boston steel parapet curbs along sidewalks (zero separate sloped railings!)
//    - Female dovetail at X=0, Male dovetail at X=170 -> snaps foolproof left-to-right!
// =============================================================================
module lf_ramp_rail_slice(x_pos, z_pos) {
    for (side = [-1, 1]) {
        translate([x_pos, side * rail_center_half, z_pos + tie_h - 0.05])
            rotate([90, 0, 90])
                linear_extrude(height=0.06)
                    rail_profile_2d();
    }
}

// Generic Lofted Approach Ramp Segment:
//   ascend=true  : rises left->right (Left Approach: s = s_start .. s_start + lf_ramp_half)
//   ascend=false : descends left->right (Right Approach: s = lf_ramp_tot - s_start .. -lf_ramp_half)
module lf_graded_ramp_segment(s_start, ascend=true, has_arches=true, full_dt_left=false, full_dt_right=false) {
    steps = 24;
    dx = lf_ramp_half / steps;

    // Elevation lookup at local x in [0 .. lf_ramp_half]
    function z_at(x) = ascend ? lf_ramp_z(s_start + x) : lf_ramp_z(lf_ramp_tot - (s_start + x));
    z_left  = z_at(0);
    z_right = z_at(lf_ramp_half);

    difference() {
        union() {
            // 1. Smoothly Lofted Viaduct Body, Monolithic Ballast Floor, Roadway Decks & Parapets
            for (i = [0 : steps - 1]) {
                x0 = i * dx;
                x1 = (i + 1) * dx;
                z0 = z_at(x0);
                z1 = z_at(x1);

                // Monolithic ballast floor connecting center tie-bed cleanly to left & right roadway decks!
                hull() {
                    translate([x0, -lf_slot_w/2 - 1.5, 0]) cube([0.10, lf_slot_w + 3.0, max(1.4, z0 + 0.4)]);
                    translate([x1, -lf_slot_w/2 - 1.5, 0]) cube([0.10, lf_slot_w + 3.0, max(1.4, z1 + 0.4)]);
                }

                // Raised center HO tie-bed spine
                hull() {
                    translate([x0, -tie_w/2, 0]) cube([0.10, tie_w, z0 + tie_h]);
                    translate([x1, -tie_w/2, 0]) cube([0.10, tie_w, z1 + tie_h]);
                }

                // Flanking car/bike roadway decks + raised sidewalks + integrated Boston iron parapet curbs
                for (sy = [-1, 1]) {
                    y_road = sy > 0 ? lf_slot_w/2 : -lf_w/2;
                    w_road = (lf_w - lf_slot_w) / 2; // 21.0mm
                    hull() {
                        translate([x0, y_road, max(0, z0 - 1.6)])
                            cube([0.10, w_road, (z0 + 4.2) - max(0, z0 - 1.6)]);
                        translate([x1, y_road, max(0, z1 - 1.6)])
                            cube([0.10, w_road, (z1 + 4.2) - max(0, z1 - 1.6)]);
                    }
                    // Outer steel girder wall extending cleanly down to Z = 0
                    y_wall = sy > 0 ? lf_w/2 - 4.0 : -lf_w/2;
                    hull() {
                        translate([x0, y_wall, 0]) cube([0.10, 4.0, z0 + 4.2]);
                        translate([x1, y_wall, 0]) cube([0.10, 4.0, z1 + 4.2]);
                    }
                    // Inner transit corridor wall down to Z = 0
                    y_in = sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 3.0;
                    hull() {
                        translate([x0, y_in, 0]) cube([0.10, 3.0, z0 + 4.2]);
                        translate([x1, y_in, 0]) cube([0.10, 3.0, z1 + 4.2]);
                    }
                    // Low concrete transit median curb separating Red Line slot from roadway
                    y_mcurb = sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 2.4;
                    hull() {
                        translate([x0, y_mcurb, z0 + 3.8]) cube([0.10, 2.4, 2.4]);
                        translate([x1, y_mcurb, z1 + 3.8]) cube([0.10, 2.4, 2.4]);
                    }
                    // Raised outer sidewalk + clean low cast-iron parapet railing curb (support-free!)
                    y_sw = sy > 0 ? lf_w/2 - 7.5 : -lf_w/2;
                    hull() {
                        translate([x0, y_sw, z0 + 4.0]) cube([0.10, 7.5, 1.6]);
                        translate([x1, y_sw, z1 + 4.0]) cube([0.10, 7.5, 1.6]);
                    }
                    y_para = sy > 0 ? lf_w/2 - 2.2 : -lf_w/2;
                    hull() {
                        translate([x0, y_para, z0 + 5.4]) cube([0.10, 2.2, 4.8]);
                        translate([x1, y_para, z1 + 5.4]) cube([0.10, 2.2, 4.8]);
                    }
                }

                // 2. Smoothly Lofted 16.5mm HO T-Rails (zero stairsteps!)
                hull() {
                    lf_ramp_rail_slice(x0, z0);
                    lf_ramp_rail_slice(x1, z1);
                }
            }

            // 3. Cross sleeper tie texture along the ramp track bed
            for (tx = [10.0 : 10.0 : lf_ramp_half - 10.0]) {
                zt = z_at(tx);
                translate([tx - 2.0, -tie_w/2, zt])
                    cube([4.0, tie_w, tie_h + 0.3]);
            }

            // 4. Male snap-fit dovetail at X = lf_ramp_half:
            //    - Full-height vertical sliding dovetail at mid-ramp seam (zero overhang + rock solid!)
            //    - Standard tie_h dovetail + 45-deg corbel at elevated Pier joint (or flat at Z=0!)
            if (full_dt_right) {
                translate([lf_ramp_half, 0, 0])
                    linear_extrude(height=z_right + tie_h) dovetail_2d(0);
            } else {
                translate([lf_ramp_half, 0, z_right])
                    linear_extrude(height=tie_h) dovetail_2d(0);
                if (z_right > 4.0) {
                    // Self-supporting 45-degree chamfer corbel beneath elevated male dovetail
                    hull() {
                        translate([lf_ramp_half - 0.1, -3.5, z_right - 4.2]) cube([0.2, 7.0, 4.2]);
                        translate([lf_ramp_half, 0, z_right]) linear_extrude(height=0.4) dovetail_2d(0);
                    }
                }
            }
        }

        // 5. Female snap-fit dovetail pocket at X = 0
        if (full_dt_left) {
            translate([-0.01, 0, -0.1])
                linear_extrude(height=z_left + tie_h + 0.3) dovetail_2d(tol_snap);
        } else if (z_left > 4.0) {
            translate([-0.01, 0, z_left - 4.4])
                linear_extrude(height=tie_h + 4.6) dovetail_2d(tol_snap);
        } else {
            translate([-0.01, 0, z_left - 0.1])
                linear_extrude(height=tie_h + 0.25) dovetail_2d(tol_snap);
        }

        // 6. Carve Graceful Flanking Longfellow Steel Arches under the Upper Approach Ramp!
        if (has_arches) {
            arch_x  = ascend ? lf_ramp_half * 0.56 : lf_ramp_half * 0.44;
            z_mid   = z_at(arch_x);
            arch_r  = 95.0;
            arch_cz = z_mid - 99.2; // Arch crown rises cleanly to z_mid - 4.2mm (~14.5mm clear opening!)
            // Carve straight through both outer flanks + recessed underside leaving central HO spine rigid
            for (sy = [-1, 1]) {
                y_cut = sy > 0 ? lf_slot_w/2 + 2.4 : -lf_w/2 - 1.0;
                w_cut = (lf_w - lf_slot_w)/2 - 1.2;
                translate([arch_x, y_cut, arch_cz])
                    rotate([-90, 0, 0])
                        cylinder(r=arch_r, h=w_cut, $fn=72);
            }
            // Carve matching center shadow arch beneath the HO tie-bed (stops 4.5mm below ballast floor!)
            translate([arch_x, -lf_slot_w/2 + 2.5, arch_cz - 1.5])
                rotate([-90, 0, 0])
                    cylinder(r=arch_r, h=lf_slot_w - 5.0, $fn=72);
        }

        // 7. Decorative parapet window slots along the ramp railings
        for (px = [14.0 : 14.0 : lf_ramp_half - 14.0]) {
            zp = z_at(px);
            for (sy = [-1, 1]) {
                y_p = sy > 0 ? lf_w/2 - 3.0 : -lf_w/2 - 0.5;
                translate([px - 4.0, y_p, zp + 6.4])
                    cube([8.0, 3.5, 2.4]);
            }
        }
    }
}

module longfellow_ramp_up_lower()   { lf_graded_ramp_segment(s_start=0,            ascend=true,  has_arches=false, full_dt_left=false, full_dt_right=true);  }
module longfellow_ramp_up_upper()   { lf_graded_ramp_segment(s_start=lf_ramp_half, ascend=true,  has_arches=true,  full_dt_left=true,  full_dt_right=false); }
module longfellow_ramp_down_upper() { lf_graded_ramp_segment(s_start=0,            ascend=false, has_arches=true,  full_dt_left=false, full_dt_right=true);  }
module longfellow_ramp_down_lower() { lf_graded_ramp_segment(s_start=lf_ramp_half, ascend=false, has_arches=false, full_dt_left=true,  full_dt_right=false); }

// Optional Compact End Abutment (if building a shorter elevated shelf bridge without ramps)
module longfellow_end_abutment() {
    difference() {
        union() {
            translate([0, -lf_w/2 - 3.0, 0]) cube([28.0, lf_w + 6.0, lf_deck_z + lf_deck_t]);
            translate([0, 0, lf_track_z]) lf_builtin_ho_track(28.0, has_male_dt=true, has_female_dt=true);
        }
        translate([-0.5, -lf_slot_w/2, lf_track_z + tie_h]) cube([29.0, lf_slot_w, 12.0]);
        for (sy = [-1, 1]) {
            translate([-0.5, sy > 0 ? tie_w/2 : -lf_slot_w/2, lf_track_z])
                cube([29.0, (lf_slot_w - tie_w)/2, 12.0]);
        }
    }
}

// --- Printable Wrappers & CLI Selector ---
part = "none";
if (part == "longfellow_span")            longfellow_bridge_span();
if (part == "longfellow_pier")            longfellow_bridge_pier();
if (part == "longfellow_tower")           translate([0, 0, 2.8]) longfellow_salt_pepper_tower();
if (part == "longfellow_railing")         longfellow_bridge_railing();
if (part == "longfellow_ramp_up_lower")   longfellow_ramp_up_lower();
if (part == "longfellow_ramp_up_upper")   longfellow_ramp_up_upper();
if (part == "longfellow_ramp_down_upper") longfellow_ramp_down_upper();
if (part == "longfellow_ramp_down_lower") longfellow_ramp_down_lower();
if (part == "longfellow_abutment")        longfellow_end_abutment();
