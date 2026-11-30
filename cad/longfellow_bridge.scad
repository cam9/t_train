// =============================================================================
// Iconic Boston LONGFELLOW BRIDGE ("Salt-and-Pepper Bridge") — 1:87 HO (v6.2)
// FULL 4-PYLON EDITION + SMOOTH ARCHED APPROACH RAMPS DOWN TO Z = 0 TABLETOP TRACK!
//
// Features:
//   - ALL 4 Iconic Granite "Salt-and-Pepper Shaker" Pylons on 2 Pointed Cutwater Piers!
//   - Photo-Calibrated Exact Real Proportions (1 : 2.68 aspect ratio, 0.255 chamfered octagon!)
//   - Central Ribbed Steel Arch Span (162 mm) with Recessed 16.5 mm HO Track Slot
//   - 2-Piece Graded Arched Approach Ramps on BOTH Ends (340 mm/side, smooth 7.9% grade
//     with 45 mm vertical easements -> zero nose/belly scraping, effortless for GW1812-N20!)
//   - Connects straight to Z = 0 flat HO track (track_straight_135mm) or end bumpers!
//   - Total Assembled Length (Ramps + 2 Piers w/ 4 Pylons + Center Span): 986 mm (38.8"!)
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
lf_pier_l    = 72.0;  // Wide granite river cutwater pier (72mm X -> 2.0x shaft width, open terrace around base!)
lf_ramp_half = 170.0; // Each half-ramp length (2x 170mm = 340mm / 13.4" ramp per side!)
lf_ramp_tot  = 2 * lf_ramp_half; // 340.0 mm total run per side
lf_ease      = 45.0;  // Smooth parabolic vertical easement at top & bottom (45mm each!)
lf_flat_end  = 8.0;   // Short horizontal flat landing at Z=0 & Z=22.0 for crisp dovetail joints!

// Helper: 8-Sided Architectural Beveled Octagon (flat cardinal faces aligned to ±X / ±Y + 45° beveled corners!)
//   w       : flat-to-flat width across cardinal faces
//   chamfer : corner bevel inset (0.255*w -> cardinal face 1.36x wider than diagonal, matching aerial photo!)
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
            translate([0, -lf_w/2, lf_deck_z])
                cube([lf_span_l, lf_w, lf_deck_t]);

            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? lf_w/2 - 7.5 : -lf_w/2, lf_deck_z + lf_deck_t])
                    cube([lf_span_l, 7.5, 1.4]);
                translate([0, sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 2.4, lf_deck_z + lf_deck_t])
                    cube([lf_span_l, 2.4, 2.0]);
            }

            for (ry = [-lf_w/2 + 2.0, -lf_slot_w/2 - 2.0, lf_slot_w/2 - 2.0, lf_w/2 - 6.0]) {
                difference() {
                    translate([0, ry, 0])
                        cube([lf_span_l, 4.0, lf_deck_z + 0.6]);
                    translate([lf_span_l/2, ry - 1.0, arch_cz])
                        rotate([-90, 0, 0])
                            cylinder(r=arch_r, h=6.0, $fn=96);
                }
            }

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

            translate([0, 0, lf_track_z])
                lf_builtin_ho_track(lf_span_l, has_male_dt=true, has_female_dt=true);
        }

        translate([-0.5, -lf_slot_w/2, lf_track_z + tie_h])
            cube([lf_span_l + 1.0, lf_slot_w, 12.0]);
        for (sy = [-1, 1]) {
            translate([-0.5, sy > 0 ? tie_w/2 : -lf_slot_w/2, lf_track_z])
                cube([lf_span_l + 1.0, (lf_slot_w - tie_w)/2, 12.0]);
        }

        for (sy = [-1, 1]) {
            for (rx = [12.0, lf_span_l/2, lf_span_l - 12.0]) {
                translate([rx - 1.5, sy > 0 ? lf_w/2 - 3.0 : -lf_w/2 + 1.2, lf_deck_z + lf_deck_t - 1.0])
                    cube([3.0, 1.8, 3.2]);
            }
        }
    }
}

// =============================================================================
// 2. MONUMENTAL LONGFELLOW GRANITE CUTWATER PIER v6.1 (Print Qty 2 -> Holds ALL 4 Pylons!)
//    Quantitative 1:1 photo-calibrated geometry (Round 2):
//      - Simple 6-vertex solid hexagonal V-prow cutwater pier (72 x 176mm -> fits MINI+ 180mm!)
//      - Straight granite flank walls (Y = ±55mm) angling to a crisp pointed V-prow (Y = ±84.5mm)
//      - Raised granite perimeter parapet wall leaving a generous 5.2mm open terrace around doorway!
//      - Sculpted heraldic Boston/Cambridge City Seal tablet & sweeping Viking-ship prow on V-prow apex!
// =============================================================================
module longfellow_bridge_pier() {
    pier_top  = lf_deck_z + lf_deck_t; // 26.2mm roadway & terrace deck level
    parapet_h = 3.6;                   // Raised perimeter granite parapet wall
    y_sh      = 55.0;                  // Straight flanking cutwater shoulder (Y = ±55mm, matches aerial photo!)
    y_tip     = 84.5;                  // Pointed V-prow apex (max Y ~ 176mm w/ prow -> fits Prusa MINI+!)
    tower_cy  = 49.0;                  // Tower centered on terrace -> 5.2mm open walkway in front of doorway!

    // Helper: Clean 6-Vertex CCW Pointed Cutwater Pier Plan (offset outward by pad mm)
    module pier_plan_2d(pad=0) {
        polygon([
            [-pad,            -y_sh  - pad*0.4],
            [lf_pier_l/2,     -y_tip - pad*1.25],
            [lf_pier_l + pad, -y_sh  - pad*0.4],
            [lf_pier_l + pad,  y_sh  + pad*0.4],
            [lf_pier_l/2,      y_tip + pad*1.25],
            [-pad,             y_sh  + pad*0.4]
        ]);
    }

    difference() {
        union() {
            // 1. Stepped Waterline Granite Footing Plinth (Z = 0 .. 4.2mm)
            linear_extrude(height=4.2) pier_plan_2d(pad=1.4);
            translate([0, 0, 4.2])
                hull() {
                    linear_extrude(height=0.4) pier_plan_2d(pad=1.4);
                    translate([0, 0, 1.4]) linear_extrude(height=0.4) pier_plan_2d(pad=0);
                }

            // 2. Main Solid Sharp-Nosed Cutwater Pier Body (Z = 0 .. pier_top)
            linear_extrude(height=pier_top) pier_plan_2d(pad=0);

            // 3. Projecting Classical Granite Cornice Beltline Wrapping Pier Top (Z = 22.2 .. 26.2mm)
            translate([0, 0, pier_top - 4.0])
                hull() {
                    linear_extrude(height=0.5) pier_plan_2d(pad=0);
                    translate([0, 0, 1.6]) linear_extrude(height=2.4) pier_plan_2d(pad=1.2);
                }

            // 4. Stepped Stone Sidewalk Corner Newel Posts transitioning from cast-iron railings (flush X=[0, lf_pier_l]!)
            for (sy = [-1, 1]) {
                for (sx = [0, 1]) {
                    x_pil = sx == 0 ? 0.0 : lf_pier_l - 5.2;
                    y_pil = sy > 0 ? lf_w/2 - 1.4 : -lf_w/2 - 4.6;
                    translate([x_pil, y_pil, pier_top - 0.2]) {
                        cube([5.2, 6.0, parapet_h + 0.8]);
                        // Beveled classical granite cap on top of each corner newel post
                        hull() {
                            translate([-0.3, -0.3, parapet_h + 0.5]) cube([5.8, 6.6, 0.5]);
                            translate([ 0.3,  0.3, parapet_h + 1.3]) cube([4.6, 5.4, 0.2]);
                        }
                    }
                }
            }

            // 5. Raised Granite Perimeter Parapet Wall with Crisp Stone Coping Cap Wrapping BOTH V-Prow Terraces!
            translate([0, 0, pier_top - 0.2])
                difference() {
                    union() {
                        linear_extrude(height=parapet_h + 0.2) pier_plan_2d(pad=0.6);
                        // Subtle projecting stone parapet coping rail on top edge
                        translate([0, 0, parapet_h - 0.7])
                            linear_extrude(height=0.9) pier_plan_2d(pad=1.0);
                    }
                    // Carve generous open interior terrace deck + open roadway/sidewalk corridor
                    translate([0, 0, -0.5])
                        linear_extrude(height=parapet_h + 2.0) pier_plan_2d(pad=-2.3);
                    translate([-3.0, -lf_w/2 + 0.5, -0.5])
                        cube([lf_pier_l + 6.0, lf_w - 1.0, parapet_h + 2.0]);
                }

            // 6. Sculpted Boston/Cambridge City Seal Escutcheon & Sweeping Viking-Ship Prow (Integrated V-Prow Relief!)
            for (sy = [-1, 1]) {
                y_apex = sy * y_tip;
                // Broad, flush-integrated V-angled granite escutcheon tablet hugging both prow cheeks seamlessly
                hull() {
                    translate([lf_pier_l/2, y_apex - sy * 1.4, 15.6])
                        scale([1.15, 0.55, 1.0]) cylinder(d=11.0, h=9.6, center=true, $fn=24);
                    translate([lf_pier_l/2, y_apex - sy * 5.6, 15.6])
                        cube([16.4, 2.0, 10.6], center=true);
                }
                // Stepped heraldic wreath bezel + raised inner Boston/Cambridge City Seal crest on prow face
                translate([lf_pier_l/2, y_apex + sy * 1.3, 16.0])
                    rotate([90, 0, 0])
                        scale([1.05, 1.18, 1.0]) {
                            // Beveled outer carved laurel wreath ring
                            cylinder(d1=9.2, d2=8.2, h=1.8, center=true, $fn=28);
                            // Raised central heraldic shield boss
                            translate([0, 0, -sy * 0.7])
                                cylinder(d1=5.4, d2=4.4, h=1.4, center=true, $fn=24);
                        }
                // Flanking carved classical scroll garlands hugging the 39° V-prow cheeks
                for (sx = [-1, 1]) {
                    translate([lf_pier_l/2 + sx * 6.4, y_apex - sy * 4.6, 15.8])
                        rotate([0, 0, sx * sy * 39])
                            hull() {
                                cube([3.6, 1.4, 8.2], center=true);
                                translate([0, sy * 0.7, 0]) cube([2.0, 1.0, 6.2], center=true);
                            }
                }
                // Sweeping Granite Viking-Ship Cutwater Prow emerging gracefully from waterline plinth below the seal
                translate([lf_pier_l/2, y_apex - sy * 3.2, 4.4])
                    hull() {
                        translate([-4.6, -1.6, 0.0]) cube([9.2, 3.2, 3.6]);
                        translate([-2.2, sy * 3.6 - 1.2, 3.2]) cube([4.4, 2.4, 3.0]);
                        translate([-1.0, sy * 5.0 - 0.8, 6.0]) cube([2.0, 1.6, 1.8]);
                    }
            }

            // 7. Raised transit median curbs matching center arch span
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 2.4, pier_top])
                    cube([lf_pier_l, 2.4, 2.0]);
            }

            // 8. Built-in 16.5mm HO Track Slot across the pier
            translate([0, 0, lf_track_z])
                lf_builtin_ho_track(lf_pier_l, has_male_dt=true, has_female_dt=true);
        }

        // Subtle Horizontal Ashlar Granite Coursing Grooves on Pier Walls (STOP cleanly before apex seal!)
        for (zg = [8.2, 11.8, 15.4, 19.0]) {
            difference() {
                translate([0, 0, zg]) linear_extrude(height=0.36) pier_plan_2d(pad=2.5);
                translate([0, 0, zg - 0.1]) linear_extrude(height=0.60) pier_plan_2d(pad=-0.45);
                // Keep carved City Seal & Viking prow zone cleanly un-grooved!
                for (sy = [-1, 1]) {
                    translate([lf_pier_l/2 - 11.0, sy * y_tip - 10.0, zg - 0.2])
                        cube([22.0, 20.0, 0.8]);
                }
            }
        }

        // Recessed center Red Line track corridor matching spans
        translate([-0.5, -lf_slot_w/2, lf_track_z + tie_h])
            cube([lf_pier_l + 1.0, lf_slot_w, 12.0]);
        for (sy = [-1, 1]) {
            translate([-0.5, sy > 0 ? tie_w/2 : -lf_slot_w/2, lf_track_z])
                cube([lf_pier_l + 1.0, (lf_slot_w - tie_w)/2, 12.0]);
        }

        // Twin Chamfered-Octagonal Tower Alignment Sockets inside the open bastion terraces!
        for (sy = [-1, 1]) {
            translate([lf_pier_l/2, sy * tower_cy, pier_top - 3.2])
                linear_extrude(height=4.0)
                    chamfered_octagon_2d(24.6, 24.6 * 0.255);
        }
    }
}

// =============================================================================
// 3. AUTHENTIC 1906 BOSTON "SALT-AND-PEPPER SHAKER" PYLON v6.2 (Print Qty 4!)
//    Round 3 Museum-Grade Visual-Comparison Calibration (image.png aerial & image.jpeg elevation):
//      - EXACT Real Aspect Ratio: 36.0 mm shaft x 96.5 mm tall = 1 : 2.68 (ZERO vertical stretch!)
//      - EXACT Architectural Chamfered Octagon (c_ratio = 0.255 -> cardinal = 1.36x diagonal!)
//      - Ultra-smooth 40-step ovoid bell-shaker dome with 8 mathematically locked 26.105° ribs!
//      - Deeply shadowed classical doorway pavilion with transom bar + crisp beveled oculus bezel!
//      - Single clean manifold solid (Volumes: 2), prints upright flat on Z=0 with ZERO supports!
// =============================================================================
module longfellow_salt_pepper_tower() {
    c_oct = 0.255; // Cardinal face = 1.36x diagonal face (measured on Google Earth aerial!)

    // Helper: Architectural Chamfered-Octagon Frustum
    module arch_oct_tier(z0, w0, z1, w1, c_ratio=c_oct) {
        hull() {
            translate([0, 0, z0]) linear_extrude(height=0.04) chamfered_octagon_2d(w0, w0 * c_ratio);
            translate([0, 0, z1 - 0.04]) linear_extrude(height=0.04) chamfered_octagon_2d(w1, w1 * c_ratio);
        }
    }

    union() {
        // 1. Bottom Alignment Plug (locks squarely into pier terrace socket!)
        translate([0, 0, -2.8])
            linear_extrude(height=3.0)
                chamfered_octagon_2d(23.8, 23.8 * c_oct);

        // 2. TIER 1 — DRAMATICALLY OUTSET STEPPED BASE & INTEGRATED DOORWAY PAVILIONS (Z = 0 .. 18.4mm, 19.1% H)
        //    Base = 43.2mm flat-to-flat vs 32.4mm upper drum -> 1.33x outset!
        difference() {
            union() {
                // Broad outset lower granite plinth skirt (43.2mm flat-to-flat!)
                arch_oct_tier(0.0,  43.2,  5.2, 43.2);
                // Classical 45° beveled granite water-table step inward (43.2 -> 40.0mm)
                arch_oct_tier(5.2,  43.2,  8.0, 40.0);
                // Upper base pedestal drum (40.0 -> 39.2mm)
                arch_oct_tier(8.0,  40.0, 15.8, 39.2);
                // Crisp classical pedestal cap molding stepping cleanly inward to the 36.0mm main shaft!
                arch_oct_tier(15.8, 39.2, 16.9, 40.2);
                arch_oct_tier(16.9, 40.2, 18.6, 36.0);

                // INTEGRATED CLASSICAL DOORWAY PAVILIONS on ±Y cardinal faces (sleek, flush to base like image.png!)
                for (ang = [0, 180]) {
                    rotate([0, 0, ang]) {
                        // Main doorway frame block projecting subtly (1.6mm proud of 40.0mm pedestal!)
                        translate([-5.8, -21.8, 0.0]) cube([11.6, 4.6, 13.4]);
                        // Flanking vertical classical pilasters beside the door
                        for (px = [-4.4, 4.4]) {
                            translate([px - 0.85, -22.2, 0.0]) cube([1.7, 1.8, 13.0]);
                        }
                        // Stepped flat classical cornice hood crowning the doorway (reaches Y = -22.8mm!)
                        hull() {
                            translate([-6.0, -22.0, 12.6]) cube([12.0, 4.4, 0.6]);
                            translate([-6.6, -22.8, 13.8]) cube([13.2, 5.2, 1.2]);
                        }
                        // Sloped granite weather-cap blending doorway hood cleanly into main wall
                        hull() {
                            translate([-6.4, -22.6, 15.0]) cube([12.8, 5.0, 0.4]);
                            translate([-5.6, -19.2, 17.6]) cube([11.2, 2.2, 0.4]);
                        }
                    }
                }

                // 4 ANTIQUE GLOBE-LANTERN WALL BRACKETS on the 45° DIAGONAL FACES (Z = 18.6mm = 19.3% H!)
                // Deeply embedded (Y = -16.0 -> -21.0) so 100% single manifold solid!
                for (ang = [45, 135, 225, 315]) {
                    rotate([0, 0, ang])
                        translate([0, 0, 18.6]) {
                            hull() {
                                translate([-1.2, -19.2, -2.2]) cube([2.4, 3.2, 2.8]);
                                translate([-0.8, -21.4,  0.0]) cube([1.6, 2.4, 1.4]);
                            }
                            translate([0, -20.6, 1.8]) sphere(d=2.6, $fn=16);
                        }
                }
            }

            // Deeply shadowed classical doorway recesses with transom detail on both ±Y pavilions
            for (ang = [0, 180]) {
                rotate([0, 0, ang]) {
                    translate([-2.8, -23.5, 0.0]) cube([5.6, 5.0, 10.4]);
                }
            }

            // Subtle granite course groove ONLY on the 40.0mm upper base drum (masked clear of doorway pilasters!)
            difference() {
                translate([0, 0, 11.4]) cylinder(d=48.0, h=0.32, $fn=32);
                translate([0, 0, 11.3]) linear_extrude(height=0.55) chamfered_octagon_2d(39.0, 39.0 * c_oct);
                // Keep ±Y doorway zone un-grooved!
                translate([-7.2, -25.0, 11.2]) cube([14.4, 50.0, 0.7]);
            }
        }

        // Recessed bronze transom lintel bar inside both shadowed doorways (matches real bronze doors!)
        for (ang = [0, 180]) {
            rotate([0, 0, ang]) {
                translate([-3.0, -20.2, 7.6]) cube([6.0, 1.8, 0.9]);
            }
        }

        // 3. TIER 2 — CLEAN MONOLITHIC BATTERED 8-SIDED GRANITE MAIN SHAFT (Z = 18.4 .. 56.2mm, 39.2% H!)
        difference() {
            arch_oct_tier(18.4, 36.0, 56.2, 34.4);

            // Subtle Dressed Granite Ashlar Course Lines (7 authentic courses — crisp yet monolithic!)
            for (zg = [23.6, 28.8, 34.0, 39.2, 44.4, 49.6, 54.0]) {
                w_g = 36.0 - (zg - 18.4) * (1.6 / 37.8);
                difference() {
                    translate([0, 0, zg]) cylinder(d=w_g + 6.0, h=0.30, $fn=32);
                    translate([0, 0, zg - 0.1])
                        linear_extrude(height=0.55)
                            chamfered_octagon_2d(w_g - 0.60, (w_g - 0.60) * c_oct);
                }
            }

            // AUTHENTIC STAGGERED SPIRAL-STAIR SLIT WINDOWS!
            // River faces (±Y): mid-shaft narrow slit at Z = 30.0 .. 37.6mm (exact match to aerial image.png!)
            for (ang = [0, 180]) {
                rotate([0, 0, ang])
                    translate([-1.15, -20.0, 30.0]) cube([2.3, 4.4, 7.6]);
            }
            // Bridge-axis faces (±X): higher staggered slit at Z = 40.2 .. 47.8mm (exact match to river photo!)
            for (ang = [90, 270]) {
                rotate([0, 0, ang])
                    translate([-1.15, -20.0, 40.2]) cube([2.3, 4.4, 7.6]);
            }
        }

        // 4. TIER 3 — REFINED CLASSICAL 8-SIDED MID-BELTLINE CORNICE (Z = 56.0 .. 61.1mm, 5.1% H!)
        //    Exact real projection (34.4 -> 37.2mm = 1.4mm overhang per side, stepped cyma molding!)
        arch_oct_tier(56.0, 34.4, 57.1, 35.6);
        arch_oct_tier(57.1, 35.6, 58.3, 37.2);
        arch_oct_tier(58.3, 37.2, 59.7, 37.2);
        arch_oct_tier(59.7, 37.2, 61.3, 33.4);

        // 5. TIER 4 — SET-IN 8-SIDED UPPER OCULUS / BELFRY DRUM (Z = 61.1 .. 76.8mm, 16.3% H!)
        difference() {
            union() {
                arch_oct_tier(61.1, 33.2, 74.0, 32.4);

                // Framed Classical Pilasters + Subtle Sculpted Flush Oculus Medallion on River Faces (±Y)!
                for (ang = [0, 180]) {
                    rotate([0, 0, ang]) {
                        // Subtle framing pilasters flanking the oculus bay
                        for (px = [-5.8, 5.8]) {
                            translate([px - 0.85, -16.8, 61.4]) cube([1.7, 1.4, 12.6]);
                        }
                        // Authentic Flush-Sculpted Chamfered Granite Oculus Bezel (0.75mm proud, crisp shadow!)
                        translate([0, -16.45, 67.8])
                            rotate([90, 0, 0])
                                cylinder(d1=8.8, d2=7.7, h=1.4, center=true, $fn=32);
                    }
                }

                // Flanking Classical Pilasters on Bridge-Axis Faces (±X) framing upper vertical windows!
                for (ang = [90, 270]) {
                    rotate([0, 0, ang]) {
                        for (px = [-5.8, 5.8]) {
                            translate([px - 0.85, -16.8, 61.4]) cube([1.7, 1.4, 12.6]);
                        }
                    }
                }

                // Diagonal 45° Corner Buttress Pilasters rising straight into the dome corner scrolls!
                for (ang = [45, 135, 225, 315]) {
                    rotate([0, 0, ang])
                        translate([-3.1, -17.3, 61.4]) cube([6.2, 1.8, 12.8]);
                }

                // Crisp Upper Double-Stepped Classical Cornice Collar directly under Dome (Z = 73.8 .. 77.0mm)
                arch_oct_tier(73.8, 32.4, 75.0, 34.2);
                arch_oct_tier(75.0, 34.2, 76.0, 34.2);
                arch_oct_tier(76.0, 34.2, 77.0, 32.0);
            }

            // Concentric Stepped Deep Dark Oculus Porthole Bore on River Faces (±Y)
            for (ang = [0, 180]) {
                rotate([0, 0, ang]) {
                    translate([0, -16.85, 67.8])
                        rotate([90, 0, 0])
                            cylinder(d=6.2, h=1.3, center=true, $fn=28);
                    translate([0, -15.4, 67.8])
                        rotate([90, 0, 0])
                            cylinder(d=4.8, h=5.6, center=true, $fn=28);
                }
            }

            // Authentic Narrow Vertical Upper Windows on Bridge-Axis Faces (±X, visible in river photo!)
            for (ang = [90, 270]) {
                rotate([0, 0, ang])
                    translate([-1.75, -18.5, 64.2]) cube([3.5, 4.6, 7.6]);
            }
        }

        // 6. TIER 5 — ULTRA-SMOOTH 40-STEP OVOID BELL-SHAKER DOME (Z = 76.6 .. 91.4mm, 15.3% H!)
        //    Exact graceful ovoid dome profile matching tower_level_4x.png & image.png (H/W = 0.462!)
        dome_z0    = 76.6;
        dome_h     = 14.8;
        dome_r0    = 16.0;
        dome_steps = 40;
        dome_exp   = 2.10; // Graceful classical ovoid curve (slightly softer upper shoulders than 2.25!)
        for (i = [0 : dome_steps - 1]) {
            t0 = i / dome_steps;
            t1 = (i + 1) / dome_steps;
            w0 = 2 * dome_r0 * sqrt(max(0.018, 1 - pow(t0, dome_exp)));
            w1 = 2 * dome_r0 * sqrt(max(0.018, 1 - pow(t1, dome_exp)));
            arch_oct_tier(
                dome_z0 + t0 * dome_h, w0,
                dome_z0 + t1 * dome_h, w1,
                c_ratio = c_oct
            );
        }

        // 8 Sleek Continuous Raised Granite Meridian Ribs LOCKED DEAD-ON the 26.105° Chamfered-Octagon Corners!
        rib_ang0  = atan2(0.5 - c_oct, 0.5); // 26.10485° exact!
        rib_rfac  = sqrt(0.5*0.5 + (0.5 - c_oct)*(0.5 - c_oct)) * 2; // 1.11359 * dome_r0!
        for (k = [0 : 7]) {
            ang_corner = floor(k / 2) * 90 + (k % 2 == 0 ? rib_ang0 : (90 - rib_ang0));
            rotate([0, 0, ang_corner]) {
                for (i = [0 : 25]) {
                    t0 = i / 26;
                    t1 = (i + 1) / 26;
                    s0 = sqrt(max(0.02, 1 - pow(t0, dome_exp)));
                    s1 = sqrt(max(0.02, 1 - pow(t1, dome_exp)));
                    r0 = dome_r0 * rib_rfac * s0;
                    r1 = dome_r0 * rib_rfac * s1;
                    rad0 = 0.54 - 0.20 * t0;
                    rad1 = 0.54 - 0.20 * t1;
                    hull() {
                        translate([r0 - 0.14, 0, dome_z0 + t0 * dome_h]) sphere(r=rad0, $fn=10);
                        translate([r1 - 0.14, 0, dome_z0 + t1 * dome_h]) sphere(r=rad1, $fn=10);
                    }
                }
            }
        }

        // 4 Sculpted Curved Classical Diagonal Shoulder Scroll Buttresses (45°, 135°, 225°, 315°)!
        diag_r0 = dome_r0 * (1.0 + (1.0 - 2*c_oct)) / sqrt(2); // 16.857mm exact!
        for (ang = [45, 135, 225, 315]) {
            rotate([0, 0, ang]) {
                for (j = [0 : 11]) {
                    t0 = j / 12;
                    t1 = (j + 1) / 12;
                    td0 = t0 * 0.52;
                    td1 = t1 * 0.52;
                    s0 = sqrt(max(0.05, 1 - pow(td0, dome_exp)));
                    s1 = sqrt(max(0.05, 1 - pow(td1, dome_exp)));
                    r_out0 = diag_r0 * s0 + 1.65 * pow(1 - t0, 1.30);
                    r_out1 = diag_r0 * s1 + 1.65 * pow(1 - t1, 1.30);
                    w_a = 5.4 * (1 - 0.62 * t0);
                    w_b = 5.4 * (1 - 0.62 * t1);
                    hull() {
                        translate([-w_a/2, -r_out0, dome_z0 + td0 * dome_h - 0.2]) cube([w_a, 3.0, 0.5]);
                        translate([-w_b/2, -r_out1, dome_z0 + td1 * dome_h - 0.2]) cube([w_b, 3.0, 0.5]);
                    }
                }
                // Classic carved volute curl boss at the foot of each diagonal scroll
                translate([0, -diag_r0 - 0.9, dome_z0 + 1.3])
                    rotate([0, 90, 0])
                        cylinder(d=2.7, h=5.0, center=true, $fn=16);
            }
        }

        // 7. TIER 6 — COMPACT SCULPTED GRANITE ACORN/BALL FINIAL (Z = 91.0 .. 96.5mm, 5.7% H!)
        arch_oct_tier(91.0, 7.6, 92.3, 6.2, c_ratio=c_oct);
        translate([0, 0, 92.1]) {
            cylinder(d1=5.4, d2=4.2, h=1.7, $fn=20);
            translate([0, 0, 2.3]) scale([1.0, 1.0, 0.94]) sphere(d=4.5, $fn=20);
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

            // 3b. Matching Vertical Boston Cast-Iron Spandrel Ribs on Upper Arched Ramp Flanks!
            if (has_arches) {
                for (rx = [14.0 : 14.0 : lf_ramp_half - 14.0]) {
                    zr = z_at(rx);
                    for (sy = [-1, 1]) {
                        y_rib = sy > 0 ? lf_w/2 - 1.2 : -lf_w/2 - 0.8;
                        translate([rx - 1.1, y_rib, 0])
                            cube([2.2, 2.0, zr + 4.4]);
                    }
                }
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
                y_cut = sy > 0 ? lf_slot_w/2 + 2.4 : -lf_w/2 - 1.6;
                w_cut = (lf_w - lf_slot_w)/2 - 0.6;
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
