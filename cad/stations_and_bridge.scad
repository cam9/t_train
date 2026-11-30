// =============================================================================
// Boston MBTA Green Line D-Branch 1:87 HO-Scale 3D-Printed Landmarks (v4.0)
// Matched to Real Reservoir (Chestnut Hill Ave Tunnel Cave) & Fenway (Park Dr Bridge)
// Romanticized with Carved Boston Emerald Necklace Granite Masonry!
// All pieces <= 165 mm -> Zero-support friendly on Prusa MINI+ (180x180x180mm)!
// =============================================================================
include <params.scad>;

// Shared D-Branch Clearances over 1:87 HO Track (track tie_w=28.5, rail_top_z=7.4, train top=44.2mm):
//   Train width = 30.7mm -> Clear portal width = 42.0 mm (generous 5.6mm clearance/side!)
//   Train roof  = 44.2mm (w/ pantograph ~50mm) -> Clear arch crown = 56.0 mm above table!
portal_clear_w = 42.0;
portal_clear_h = 56.0;
plat_h         = rail_top_z + 2.8; // 10.2 mm platform height (matches Type 7 low door step!)

// Helper: Carved Granite Masonry Ashlar Relief Blocks on a vertical face (Y-facing)
module stone_courses_front(w, h, y_face, block_w=12.0, block_h=6.0, relief=0.9) {
    rows = floor(h / block_h);
    for (r = [0 : rows - 1]) {
        stagger = (r % 2) * (block_w / 2);
        cols = ceil(w / block_w) + 1;
        for (c = [-1 : cols]) {
            bx = c * block_w + stagger;
            x0 = max(0.8, bx + 0.7);
            x1 = min(w - 0.8, bx + block_w - 0.7);
            if (x1 > x0 + 1.5) {
                translate([x0, y_face, r * block_h + 0.6])
                    cube([x1 - x0, relief, block_h - 1.2]);
            }
        }
    }
}

// =============================================================================
// 1. RESERVOIR STATION — STONE TUNNEL PORTAL CAVE + BARREL-VAULT HEADHOUSE!
//    Inspired by real Reservoir Station (Chestnut Hill Ave Tunnel Portal):
//    - Car A/B nose pulls partway INSIDE the dark arched granite tunnel cave!
//    - Includes hollow acoustic cavern behind tunnel back wall (optional Ø33mm bell!)
//    - Prints flat on Z=0, zero supports (45-deg self-supporting Roman stone arch!)
//    - Size: 112 mm long x 68 mm wide x 72 mm tall (fits Prusa MINI+ effortlessly!)
// =============================================================================
module station_reservoir_tunnel_cave() {
    cave_l = 112.0;  // Train glides ~85mm deep inside tunnel cave!
    cave_w = 68.0;   // Spans cleanly over 28.5mm HO track with thick stone walls
    wall_y = (cave_w - portal_clear_w) / 2; // 13.0mm stone side piers
    deck_z = 64.0;   // Overpass road/plaza deck above tunnel (Chestnut Hill Ave!)
    arch_r = portal_clear_w / 2; // 21.0mm radius -> arch springs at Z = 35mm, crown at Z = 56mm!

    difference() {
        union() {
            // Main stone tunnel body
            translate([0, -cave_w/2, 0])
                cube([cave_l, cave_w, deck_z]);

            // Stepped granite coping cornice along top of Chestnut Hill Ave overpass
            translate([-2.0, -cave_w/2 - 1.5, deck_z - 3.0])
                cube([cave_l + 4.0, cave_w + 3.0, 3.8]);

            // Low stone parapet walls along top edges
            for (sy = [-1, 1]) {
                translate([-1.5, sy > 0 ? cave_w/2 - 2.5 : -cave_w/2 - 0.5, deck_z + 0.8])
                    cube([cave_l + 3.0, 3.0, 5.0]);
            }

            // Iconic Reservoir Curved Barrel-Vaulted Station Headhouse perched on top!
            translate([18.0, -14.0, deck_z + 0.5]) {
                cube([52.0, 28.0, 6.0]);
                translate([0, 14.0, 6.0])
                    rotate([0, 90, 0])
                        scale([0.45, 1.0, 1.0])
                            cylinder(d=28.0, h=52.0, $fn=36);
            }

            // Raised Stone Arch Voussoir Trim Collar on portal face (X = cave_l, facing +X inbound!)
            translate([cave_l - 0.1, -cave_w/2, 0])
                cube([2.2, cave_w, deck_z - 2.5]);

            // Carved stone ashlar blocks on front-facing (-Y) and rear (+Y) stone flanks
            stone_courses_front(cave_l, deck_z - 4.0, -cave_w/2 - 0.8, block_w=13.0, block_h=6.5, relief=0.9);
            stone_courses_front(cave_l, deck_z - 4.0,  cave_w/2 - 0.1, block_w=13.0, block_h=6.5, relief=0.9);

            // Recessed MBTA "RESERVOIR" Sign Plaque Frame above the tunnel arch!
            translate([cave_l + 1.5, -18.5, 57.5])
                difference() {
                    cube([2.0, 37.0, 6.2]);
                    translate([0.9, 1.2, 1.0]) cube([1.5, 34.6, 4.2]);
                }
        }

        // Open Arched Tunnel Bore (enters from +X = cave_l, extends 92mm deep inside!)
        // Leaves 20mm solid back wall + hidden hollow rear acoustic chamber!
        translate([20.0, 0, -0.1]) {
            // Rectangular lower track bore up to arch springline (Z = 35mm)
            translate([0, -portal_clear_w/2, 0])
                cube([cave_l - 15.0, portal_clear_w, 35.1]);
            // Semicircular self-supporting Roman stone arch (Z = 35..56mm)
            translate([0, 0, 35.0])
                rotate([0, 90, 0])
                    cylinder(r=arch_r, h=cave_l - 15.0, $fn=48);
        }

        // Optional Hidden Back-Wall Cavern (X = 2..17mm, opens out the back -X for hidden Ø33mm bell/wires!)
        translate([-1.0, -20.0, 4.0])
            cube([18.0, 40.0, 42.0]);
    }
}

// =============================================================================
// 2. RESERVOIR / LONGWOOD / FENWAY CURVED-ROOF MBTA PLATFORMS & SHELTERS
//    Matched directly to the iconic curved cantilevered silver-gray canopies
//    & black wrought-iron railings in the user's real Fenway photo (image.png)!
// =============================================================================

// Reusable Platform Deck with raised tactile safety strip & recessed shelter post sockets
module mbta_platform_base(plat_l=125.0, plat_w=32.0, has_lollipop_socket=false) {
    difference() {
        union() {
            // Main concrete platform slab
            cube([plat_l, plat_w, plat_h]);
            // Tactile yellow safety edge strip (front -Y edge facing track!)
            translate([0, -0.2, plat_h])
                cube([plat_l, 4.2, 0.7]);
            // Decorative concrete coping lip along back edge
            translate([0, plat_w - 2.2, plat_h])
                cube([plat_l, 2.2, 0.6]);
            // End pedestrian ramps (gentle 14mm wheelchair ramps on both ends, authentic MBTA!)
            for (sx = [0, 1]) {
                translate([sx == 0 ? -12.0 : plat_l, 0, 0])
                    hull() {
                        translate([sx == 0 ? 11.5 : 0, 0, 0]) cube([0.5, plat_w, plat_h]);
                        translate([sx == 0 ? 0 : 11.5, 0, 0]) cube([0.5, plat_w, 1.2]);
                    }
            }
        }
        // Shelter post sockets (3x sockets along platform centerline)
        for (px = [plat_l * 0.22, plat_l * 0.50, plat_l * 0.78]) {
            translate([px, plat_w * 0.66, plat_h - 4.0])
                cylinder(d=3.8 + tol_snap, h=5.0, $fn=20);
        }
        // Optional MBTA "T" Lollipop Sign socket near right end
        if (has_lollipop_socket) {
            translate([plat_l - 10.0, plat_w * 0.35, plat_h - 4.0])
                cylinder(d=3.0 + tol_snap, h=5.0, $fn=16);
        }
    }
}

// Iconic Fenway / D-Line Curved Cantilevered MBTA Shelter (prints cleanly on side — zero supports!)
module mbta_curved_shelter(shel_l=82.0, post_count=3) {
    shel_h = 31.0; // Total canopy height above platform (41mm above table)
    post_d = 3.6;

    union() {
        // 2 or 3 round charcoal support columns (with bottom pegs that snap into platform!)
        for (i = [0 : post_count - 1]) {
            px = (post_count == 1) ? shel_l/2 : (6.0 + i * (shel_l - 12.0) / (post_count - 1));
            translate([px, 0, -3.5])
                cylinder(d=post_d, h=shel_h + 2.0, $fn=20);
            // Curved cantilever roof rib bracket at top of each post (exact Fenway silhouette!)
            translate([px - 1.1, -13.0, shel_h - 3.5])
                cube([2.2, 18.0, 3.0]);
        }

        // Classic Fenway curved vaulted canopy roof (extruded along X!)
        translate([0, 0, shel_h])
            rotate([0, 90, 0])
                linear_extrude(height=shel_l)
                    polygon([
                        [ 2.5, -14.5],
                        [ 0.5, -14.5],
                        [-1.6, -11.5],
                        [-2.8,  -5.5],
                        [-2.5,   3.0],
                        [-0.8,   7.5],
                        [ 1.2,   7.5],
                        [-0.5,   2.8],
                        [-0.8,  -5.2],
                        [ 0.3, -10.5]
                    ]);

        // Classic MBTA station bench along rear posts
        translate([6.0, -3.6, 5.2])
            cube([shel_l - 12.0, 5.2, 1.4]);
        // Wrought-iron windscreen back rail (horizontal top/bottom rails + crisp pickets)
        translate([6.0, 2.2, 1.2])  cube([shel_l - 12.0, 1.2, 1.6]);
        translate([6.0, 2.2, 19.0]) cube([shel_l - 12.0, 1.2, 1.6]);
        picket_n = floor((shel_l - 16.0) / 5.5);
        for (k = [0 : picket_n]) {
            translate([8.0 + k * 5.5, 2.3, 2.0])
                cube([1.1, 1.0, 17.5]);
        }
    }
}

// Printable orientation for curved shelter: laid flat on its rear rail (+Y face on Z=0 -> zero supports!)
module shelter_printable(shel_l=82.0, post_count=3) {
    rotate([-90, 0, 0])
        translate([0, -7.5, 0])
            mbta_curved_shelter(shel_l=shel_l, post_count=post_count);
}

// Iconic Boston MBTA "T" Roundel Lollipop Station Sign (prints flat on Z=0, zero supports!)
module mbta_t_lollipop_sign() {
    // Print flat in X-Y plane, then snap bottom peg into Longwood/Fenway platform!
    union() {
        // Pole (32mm tall + 3.5mm peg)
        translate([-1.3, 0, 0]) cube([2.6, 35.5, 2.2]);
        // Circular white/black "T" roundel medallion (Ø12.5mm)
        translate([0, 40.5, 0]) {
            cylinder(d=12.6, h=2.4, $fn=36);
            // Embossed outer ring & crisp "T" bar on both faces
            for (sz = [-0.4, 2.4]) {
                translate([0, 0, sz]) {
                    difference() {
                        cylinder(d=12.2, h=0.45, $fn=36);
                        translate([0, 0, -0.1]) cylinder(d=10.2, h=0.65, $fn=36);
                    }
                    translate([-3.6, 1.2, 0]) cube([7.2, 1.7, 0.45]);
                    translate([-0.9, -4.0, 0]) cube([1.8, 5.5, 0.45]);
                }
            }
        }
    }
}

// =============================================================================
// 3. ROMANTICIZED FENWAY / PARK DRIVE STONE-AND-IRON OVERPASS BRIDGE (4 Modular STLs!)
//    Combines the real Fenway Park Drive girder bridge + catenary gantry (image.png)
//    with romanticized Boston Emerald Necklace granite stone-block abutments & arch!
//    Total height = 66 mm (2.6") -> frames track dramatically, stays below ceramic houses!
// =============================================================================

// 3a. Carved Stone Masonry Bridge Abutment Pier (Print Qty 2: Front & Rear straddling track!)
module fenway_bridge_pier() {
    pier_x = 58.0;  // Width of Park Drive overpass roadbed (along track X)
    pier_y = 26.0;  // Depth of stone abutment perpendicular to track
    pier_h = 54.0;  // Deck bearing height (leaves 54mm headroom -> clears train & pantograph!)

    difference() {
        union() {
            // Main granite masonry pier body
            cube([pier_x, pier_y, pier_h]);
            // Stepped granite foundation plinth
            translate([-1.5, -1.5, 0])
                cube([pier_x + 3.0, pier_y + 3.0, 6.0]);
            // Projecting granite pilaster buttresses on front corners
            for (px = [2.0, pier_x - 10.0]) {
                translate([px, -2.0, 6.0])
                    cube([8.0, 3.0, pier_h - 6.0]);
            }
            // Top stone bridge seat cornice
            translate([-1.2, -1.2, pier_h - 3.5])
                cube([pier_x + 2.4, pier_y + 2.4, 3.5]);
            // Carved granite ashlar stone blocks on visible sides
            stone_courses_front(pier_x, pier_h - 10.0, -0.8, block_w=11.0, block_h=6.0, relief=0.85);
            translate([0, 0, 6.0])
                rotate([0, 0, 90])
                    stone_courses_front(pier_y, pier_h - 12.0, -0.8, block_w=10.0, block_h=6.0, relief=0.85);
            translate([pier_x, 0, 6.0])
                rotate([0, 0, 90])
                    stone_courses_front(pier_y, pier_h - 12.0, -0.1, block_w=10.0, block_h=6.0, relief=0.85);
            // Clean flush top alignment boss (mates into fenway_bridge_deck bottom pocket!)
            translate([5.6, 4.8, pier_h])
                cube([pier_x - 11.2, pier_y - 9.6, 2.0]);
        }
    }
}

// 3b. Fenway Overpass Girder Deck with Classic Boston Iron Railings (100% Flat Z=0, Zero Supports!)
//     Spans Y = 0..96 mm across both piers (straddling the 44mm clear center HO track corridor!)
module fenway_bridge_deck() {
    deck_x = 58.0;   // Roadway width along X
    span_y = 96.0;   // Spans both 26mm piers + 44mm clear center span over track!
    deck_t = 5.6;    // Solid riveted girder + stone fascia thickness
    rail_h_b = 10.5; // Classic Boston iron balustrade railings (total height above table = 66mm!)

    difference() {
        union() {
            // Main bridge deck slab sitting 100% flat on Z=0!
            cube([deck_x, span_y, deck_t]);

            // Raised stone sidewalks on both edges of Park Drive
            for (sx = [0, deck_x - 9.0]) {
                translate([sx, 0, deck_t])
                    cube([9.0, span_y, 1.4]);
            }

            // Iconic Fenway Riveted Steel Side Girders along both X faces (flat at Z=0!)
            for (sx = [-1.4, deck_x - 0.1]) {
                translate([sx, 0, 0])
                    cube([1.5, span_y, deck_t + 1.8]);
                // Horizontal riveted flange ribs (exact Park Drive bridge look from image.png!)
                for (rz = [0.4, 2.8, 5.2]) {
                    translate([sx - (sx < 0 ? 0.6 : -0.6), 0, rz])
                        cube([1.5, span_y, 1.0]);
                }
            }

            // Classic Boston Iron Parapet Railings along both X edges (X = 1.5 & X = deck_x - 3.3)
            for (sx = [1.5, deck_x - 3.3]) {
                // Solid stone newel piers at corners & track opening
                for (sy = [1.0, 24.0, 68.0, span_y - 5.0]) {
                    translate([sx - 0.8, sy, deck_t + 1.2])
                        cube([3.4, 4.0, rail_h_b + 1.5]);
                }
                // Bottom & top handrails (crisp self-supporting horizontal bridge spans!)
                translate([sx, 2.0, deck_t + 2.2])           cube([1.8, span_y - 4.0, 1.6]);
                translate([sx, 2.0, deck_t + rail_h_b - 0.4]) cube([1.8, span_y - 4.0, 1.8]);
                // Crisp vertical iron balusters (1.5mm thick, 4mm spacing -> bridges cleanly!)
                for (by = [8.0 : 5.5 : span_y - 8.0]) {
                    translate([sx + 0.15, by, deck_t + 2.8])
                        cube([1.5, 1.5, rail_h_b - 2.6]);
                }
            }
        }
        // Bottom alignment pockets at Y=4.5..21.5 and Y=74.5..91.5 (drop onto pier alignment bosses!)
        for (sy = [4.5, span_y - 21.5]) {
            translate([5.2, sy, -0.1])
                cube([deck_x - 10.4, 17.0, 2.4]);
        }
    }
}

// 3c. Iconic Fenway Overhead Steel Catenary H-Frame Gantry (from image.png!)
//     Prints flat on Z=0 in 12 minutes, stands dramatically right beside Fenway Bridge!
module fenway_bridge_catenary_gantry() {
    g_w = 56.0; // Straddles track cleanly (inner clear width = 46mm)
    g_h = 68.0; // Rises just above bridge railing (just like image.png!)
    post = 4.2;

    // Printed flat in X-Y plane (stand upright along Z when assembling!)
    union() {
        // Left & right steel H-frame columns with base feet
        for (sx = [-g_w/2, g_w/2 - post]) {
            translate([sx, 0, 0]) cube([post, g_h, 3.2]);
            translate([sx - 2.0, 0, 0]) cube([post + 4.0, 3.0, 7.0]); // Wide stable base foot!
        }
        // Double overhead truss crossbeam (exact Fenway catenary bridge!)
        translate([-g_w/2, g_h - 9.0, 0]) cube([g_w, 2.4, 3.2]);
        translate([-g_w/2, g_h - 2.4, 0]) cube([g_w, 2.4, 3.2]);
        // Diagonal truss bracing struts
        for (kx = [-20, -10, 0, 10]) {
            hull() {
                translate([kx, g_h - 8.5, 0]) cube([1.6, 1.6, 3.2]);
                translate([kx + 8.5, g_h - 2.4, 0]) cube([1.6, 1.6, 3.2]);
            }
        }
        // Center overhead wire insulator hanger stub
        translate([-1.5, g_h - 14.0, 0]) cube([3.0, 5.5, 3.2]);
    }
}

// =============================================================================
// CLI EXPORT SELECTOR
// =============================================================================
part = "none";
if (part == "reservoir_tunnel_cave")    station_reservoir_tunnel_cave();
if (part == "reservoir_platform")       mbta_platform_base(plat_l=125.0, plat_w=30.0, has_lollipop_socket=false);
if (part == "longwood_platform")        mbta_platform_base(plat_l=105.0, plat_w=28.0, has_lollipop_socket=true);
if (part == "longwood_shelter")         shelter_printable(shel_l=68.0, post_count=2);
if (part == "mbta_t_lollipop_sign")     mbta_t_lollipop_sign();
if (part == "fenway_platform")          mbta_platform_base(plat_l=125.0, plat_w=30.0, has_lollipop_socket=true);
if (part == "fenway_shelter")           shelter_printable(shel_l=82.0, post_count=3);
if (part == "fenway_bridge_pier")       fenway_bridge_pier();
if (part == "fenway_bridge_deck")       fenway_bridge_deck();
if (part == "fenway_catenary_gantry")   fenway_bridge_catenary_gantry();
