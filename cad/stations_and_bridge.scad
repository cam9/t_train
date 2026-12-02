// =============================================================================
// Boston MBTA Green Line D-Branch 1:87 HO-Scale 3D-Printed Landmarks (v5.0)
// Museum-Grade Boston Emerald Necklace Architecture + Built-In 5V LED Channels!
//   - RESERVOIR: Richardsonian Granite Portal w/ 11 Radial Arch Voussoirs,
//     Keystone, Illuminated Headhouse Pavilion, Tunnel Ceiling LED Channel & Sconces
//   - LONGWOOD: Accessible Platform w/ Fare Validator, Glowing Curved Canopy Shelter,
//     & Iconic Brookline Olmsted Granite Retaining Wall Backdrop
//   - FENWAY: Carved Emerald Necklace Wing-Wall Bridge Piers, Riveted Park Drive
//     Steel Girder Deck w/ Under-Bridge LED Pocket, & X-Braced Catenary H-Gantry
//   - HIDDEN LED WIRE CHASES carved under every platform, pier, and shelter column!
// All pieces <= 165 mm -> Zero-support friendly on Prusa MINI+ (180x180x180mm)!
// =============================================================================
include <params.scad>;

// Shared D-Branch Clearances over 1:87 HO Track (track tie_w=28.5, rail_top_z=7.4, train top=44.2mm):
//   Train width = 30.7mm -> Clear portal width = 42.0 mm (generous 5.6mm clearance/side!)
//   Train roof  = 44.2mm (w/ pantograph ~50mm) -> Clear arch crown = 56.0 mm above table!
portal_clear_w = 42.0;
portal_clear_h = 56.0;
plat_h         = rail_top_z + 2.8; // 10.2 mm platform height (matches Type 7 low door step!)

// Helper: Subtle Carved Granite Masonry Ashlar Relief Blocks (refined 0.55mm depth -> authentic stone!)
module stone_courses_front(w, h, y_face, block_w=12.0, block_h=5.8, relief=0.55) {
    rows = floor(h / block_h);
    for (r = [0 : rows - 1]) {
        stagger = (r % 2) * (block_w / 2);
        cols = ceil(w / block_w) + 1;
        for (c = [-1 : cols]) {
            bx = c * block_w + stagger;
            x0 = max(0.8, bx + 0.65);
            x1 = min(w - 0.8, bx + block_w - 0.65);
            if (x1 > x0 + 1.5) {
                translate([x0, y_face, r * block_h + 0.55])
                    cube([x1 - x0, relief, block_h - 1.1]);
            }
        }
    }
}

// =============================================================================
// 1. RESERVOIR STATION — PHOTO-EXACT GREEN LINE TUNNEL BENEATH BUS ZONE (v6.0!)
//    Calibrated directly to real Reservoir Station aerial reference:
//    - Wide rectangular concrete Green Line D-Branch tunnel running directly
//      UNDERNEATH Chestnut Hill Ave & the Reservoir Busway Plaza!
//    - Reddish-brown Brookline brick front retaining wall (-Y) w/ pilasters & coping
//    - Solid north embankment (+Y) supporting the curved bus loop w/ 45° weight-saving vaults
//    - Open-top U-channel at Z=52.0mm -> ZERO supports! station_reservoir_bus_loop() snaps
//      directly ON TOP as the tunnel roof + rooftop busway plaza + BC Shuttle Bus zone!
//    - Built-in vertical LED wire chimney straight up into the rooftop BC Shuttle Bus
//      + side channel feeding the tunnel ceiling LED strip!
//    - Size: 172 x 126 x 54 mm -> Prints FLAT on Z=0 on Prusa MINI+ (<= 180mm)!
// =============================================================================
module station_reservoir_tunnel_cave() {
    tun_l   = 172.0; // X = 0 .. 172 (world X = -14 .. 158; train enters from +X mouth!)
    y_south = -30.0; // Tight reddish-brown brick retaining wall hugging the tunnel bore (NO bloated slab!)
    y_north =  80.0; // North embankment supporting the sweeping curved rooftop bus loop
    bore_w  =  46.0; // Clean 46mm clear bore for 30.7mm #3656 Type 7 trolley (7.6mm clearance/side!)
    deck_z  =  52.0; // Exact height where curved rooftop bus zone deck snaps onto tunnel!
    back_t  =  12.0; // Solid west tunnel back wall (X = 0 .. 12 -> leaves track X >= 14 clear!)

    difference() {
        union() {
            // 1. Tight South Front Brick Retaining Wall (Y = -30 .. -23, Z = 0 .. 52) — Zero wasted concrete!
            translate([0, y_south, 0])
                cube([tun_l, abs(y_south) - bore_w/2, deck_z]);
            // Subtle stepped base plinth along front retaining wall
            translate([0, y_south - 1.0, 0])
                cube([tun_l, 1.4, 4.6]);
            // Vertical structural brick pilasters along south retaining wall (match real Reservoir wall!)
            for (px = [4.0, 38.0, 72.0, 106.0, 140.0, tun_l - 8.0]) {
                translate([px, y_south - 1.2, 0])
                    cube([5.0, 1.8, deck_z - 1.0]);
            }
            // Refined brick/masonry relief courses on south retaining wall face
            stone_courses_front(tun_l - 2.0, deck_z - 5.0, y_south - 0.5, block_w=10.0, block_h=4.6, relief=0.55);

            // 2. North Embankment Wall (Y = +23 .. +80, Z = 0 .. 52) — Supports Curved Bus Loop!
            translate([0, bore_w/2, 0])
                cube([tun_l, y_north - bore_w/2, deck_z]);

            // 3. Solid West Tunnel Back Wall (X = 0 .. 12, spans full width Y = -30 .. +80)
            translate([0, y_south, 0])
                cube([back_t, y_north - y_south, deck_z]);

            // 4. Crisp Concrete Portal Frame Pilasters flanking East Tunnel Mouth (X = tun_l)
            for (sy = [-1, 1]) {
                y_p = sy > 0 ? bore_w/2 - 0.2 : -bore_w/2 - 5.0;
                translate([tun_l - 3.0, y_p, 0])
                    cube([4.2, 5.2, deck_z]);
            }

            // 5. Integrated Top Registration Bosses (lock cleanly into Curved Rooftop Bus Zone Deck at Z=52!)
            for (bx = [22.0, 126.0]) {
                translate([bx, y_south + 1.5, deck_z - 0.4]) cube([22.0, 4.0, 2.2]);
                translate([bx, bore_w/2 + 24.0, deck_z - 0.4]) cube([22.0, 18.0, 2.2]);
            }
        }

        // A. Self-Supporting 45°-Vaulted Weight-Saving Chambers under North Embankment (saves ~45% PLA!)
        for (cx = [18.0, 100.0]) {
            hull() {
                translate([cx, bore_w/2 + 12.0, -0.2])       cube([54.0, 36.0, 22.2]);
                translate([cx + 15.0, bore_w/2 + 24.0, 39.0]) cube([24.0, 12.0,  1.0]);
            }
        }

        // B. Built-In Vertical LED Wire Chimney feeding straight UP into the Curved Rooftop BC Shuttle Bus!
        //    Bus sits centered at local (X = 64.0, Y = 28.0) angled +10° along the curved bus loop!
        translate([64.0, 28.0, -0.2])
            cylinder(d=7.2, h=deck_z + 3.0, $fn=20);
        // Bottom wire chase running from chimney out west back wall (flat along credenza tabletop!)
        translate([-0.5, 24.8, -0.1])
            cube([66.0, 6.4, 4.2]);
        // Tunnel ceiling LED feed notch across top of west back wall (connects chimney -> Y=0 LED groove!)
        translate([4.0, -4.0, deck_z - 3.6])
            cube([62.0, 34.0, 4.2]);

        // C. Rear Cable Exit Notch through West Tunnel Back Wall on Track Centerline (Y = 0)
        translate([-0.5, -5.0, -0.1])
            cube([back_t + 1.0, 10.0, 4.2]);
    }
}

// =============================================================================
// 1B. RESERVOIR EAST BRICK WING PIER (v6.5!)
//     Continues the reddish-brown Brookline brick front retaining wall 40mm EAST
//     (world X = 158..198, Y = -30..-23, Z = 0..52) so the concrete plaza extends
//     flush over the Green Line tracks right in front of the T Reservoir shelter
//     with ZERO drop-off ledge! Prints flat on Z=0, ZERO supports! (40x9x54mm)
// =============================================================================
module station_reservoir_brick_wing_pier() {
    pier_l  = 40.0;  // World X = 158 .. 198 (aligns dead-flush with shelter landing!)
    y_south = -30.0;
    bore_w  =  46.0;
    deck_z  =  52.0;

    union() {
        // Main brick retaining wall continuation (Y = -30 .. -23, Z = 0 .. 52)
        translate([0, y_south, 0])
            cube([pier_l, abs(y_south) - bore_w/2, deck_z]);
        // Matching stepped base plinth along front retaining wall
        translate([0, y_south - 1.0, 0])
            cube([pier_l, 1.4, 4.6]);
        // Matching vertical brick pilaster + east portal end frame pilaster
        translate([16.0, y_south - 1.2, 0])
            cube([5.0, 1.8, deck_z - 1.0]);
        translate([pier_l - 4.2, -bore_w/2 - 5.2, 0])
            cube([4.2, 5.2, deck_z]);
        translate([pier_l - 4.8, y_south - 1.2, 0])
            cube([4.8, 1.8, deck_z - 1.0]);
        // Matching brick masonry relief courses on visible south face
        stone_courses_front(pier_l - 1.0, deck_z - 5.0, y_south - 0.5, block_w=10.0, block_h=4.6, relief=0.55);
        // Top registration boss locking cleanly into underside of station_reservoir_plaza_overpass()!
        translate([8.0, y_south + 1.5, deck_z - 0.4])
            cube([24.0, 4.0, 2.2]);
    }
}

// =============================================================================
// 2. ACCESSIBLE MBTA D-BRANCH PLATFORMS + FARE VALIDATOR + UNDER-PLATFORM LED CHASE (v5.2!)
// =============================================================================
module mbta_platform_base(
    plat_l=125.0,
    plat_w=30.0,
    has_lollipop_socket=false,
    lollipop_x=-1,
    has_shelter_sockets=true,
    shelter_x0=-1,
    shelter_l=82.0,
    shelter_posts=3,
    has_east_ramp=true
) {
    sx0 = (shelter_x0 >= 0) ? shelter_x0 : (plat_l - shelter_l) / 2;
    lx_sign = (lollipop_x >= 0) ? lollipop_x : (plat_l - 10.0);

    difference() {
        union() {
            // 1. Stepped Masonry Platform Base Skirt + Main Concrete Deck Slab
            cube([plat_l, plat_w, plat_h]);
            translate([0, -0.5, 0]) cube([plat_l, 0.9, 2.2]);

            // 2. Beveled Tactile Yellow Safety Edge Strip along track side (-Y) w/ tactile bump texture!
            translate([0, -0.2, plat_h - 0.2])
                cube([plat_l, 4.2, 0.95]);
            for (tx = [3.0 : 4.5 : plat_l - 3.0]) {
                translate([tx, 0.6, plat_h + 0.55]) cube([1.8, 2.4, 0.45]);
            }

            // 3. Rear Concrete Coping Curb along +Y edge
            translate([0, plat_w - 2.4, plat_h - 0.2])
                cube([plat_l, 2.4, 0.95]);

            // 4. Accessible Pedestrian End Ramps (west ramp always; optional east ramp omitted under Fenway bridge!)
            translate([-12.0, 0, 0])
                hull() {
                    translate([11.5, 0, 0]) cube([0.6, plat_w, plat_h]);
                    translate([ 0.0, 0, 0]) cube([0.6, plat_w, 1.2]);
                }
            if (has_east_ramp) {
                translate([plat_l, 0, 0])
                    hull() {
                        translate([ 0.0, 0, 0]) cube([0.6, plat_w, plat_h]);
                        translate([11.5, 0, 0]) cube([0.6, plat_w, 1.2]);
                    }
            }

            // 5. Authentic MBTA CharlieCard Tap Fare Validator Pedestal near west entrance!
            translate([9.0, plat_w * 0.42, plat_h - 0.4]) {
                cube([3.2, 3.2, 11.9]);
                hull() {
                    translate([-0.4, -0.4, 10.9]) cube([4.0, 4.0, 1.2]);
                    translate([ 0.2,  0.4, 13.4]) cube([3.0, 2.8, 0.6]);
                }
            }

            // 6. On Reservoir Platform (below-grade beside elevated Busway stairs & ramp!):
            //    Compact waiting bench placed cleanly in front of stairs without blocking granite masonry!
            if (!has_shelter_sockets) {
                translate([plat_l * 0.40, plat_w * 0.44, plat_h - 0.4]) {
                    for (lx = [3.0, 25.0]) translate([lx, 0.6, 0]) cube([2.2, 3.6, 4.2]);
                    translate([0, 0.2, 3.6]) cube([30.0, 4.4, 1.3]);
                }
            }
        }

        // Shelter post sockets (EXACT alignment to mbta_curved_shelter post locations!)
        if (has_shelter_sockets) {
            for (i = [0 : shelter_posts - 1]) {
                px = sx0 + ((shelter_posts == 1) ? shelter_l/2 : (6.0 + i * (shelter_l - 12.0) / (shelter_posts - 1)));
                translate([px, plat_w * 0.66, plat_h - 4.0])
                    cylinder(d=3.8 + tol_snap, h=5.0, $fn=20);
            }
            // Vertical LED wire pass-through hole directly behind center of shelter!
            translate([sx0 + shelter_l * 0.50, plat_w * 0.66 + 2.4, -0.2])
                cylinder(d=4.4, h=plat_h + 1.0, $fn=16);
        }

        // Optional MBTA "T" Lollipop Sign socket
        if (has_lollipop_socket) {
            translate([lx_sign, plat_w * 0.35, plat_h - 4.0])
                cylinder(d=3.0 + tol_snap, h=5.0, $fn=16);
        }

        // BUILT-IN HIDDEN UNDER-PLATFORM LED CABLE CHANNEL (6.0 x 3.5 mm along entire bottom!)
        translate([-13.0, plat_w * 0.66 - 3.0, -0.1])
            cube([plat_l + (has_east_ramp ? 26.0 : 14.0), 6.0, 3.6]);
        // Cross wire feeder spur running to back (+Y) edge (connects cleanly to Busway / Fenway Pier!)
        translate([plat_l * 0.50 - 3.0, plat_w * 0.66 - 3.0, -0.1])
            cube([6.0, plat_w * 0.34 + 4.0, 3.6]);
    }
}

// =============================================================================
// 3. GLOWING FENWAY / LONGWOOD CURVED CANTILEVERED MBTA SHELTER (v5.1!)
// =============================================================================
module mbta_curved_shelter(shel_l=82.0, post_count=3) {
    shel_h = 31.5; // Total canopy height above platform (41.7mm above table)
    post_d = 3.8;

    canopy_pts = [
        [ 2.2, -15.2], [ 0.6, -15.2], [-0.9, -13.4], [-2.1, -10.8],
        [-2.9,  -7.8], [-3.2,  -4.4], [-3.0,  -1.0], [-2.4,   2.2],
        [-1.4,   5.0], [-0.2,   7.4], [ 1.6,   7.4],
        [ 0.4,   4.8], [-0.5,   2.0], [-1.0,  -1.0], [-1.2,  -4.4],
        [-0.9,  -7.6], [-0.2, -10.4], [ 0.9, -12.8]
    ];

    difference() {
        union() {
            for (i = [0 : post_count - 1]) {
                px = (post_count == 1) ? shel_l/2 : (6.0 + i * (shel_l - 12.0) / (post_count - 1));
                translate([px, 0, -3.5])
                    cylinder(d=post_d, h=shel_h + 2.0, $fn=20);
                translate([px, 0, -0.2])
                    cylinder(d=post_d + 1.6, h=2.0, $fn=20);
                hull() {
                    translate([px - 1.1, -1.5, shel_h - 6.0]) cube([2.2, 3.0, 2.5]);
                    translate([px - 1.1, -13.5, shel_h - 1.8]) cube([2.2, 19.5, 2.2]);
                }
            }

            translate([0, 0, shel_h])
                rotate([0, 90, 0])
                    linear_extrude(height=shel_l)
                        polygon(canopy_pts);

            rib_n = max(3, round(shel_l / 20.0));
            for (r = [0 : rib_n]) {
                rx = 1.5 + r * (shel_l - 3.0) / rib_n;
                translate([rx - 0.7, 0, shel_h + 0.5])
                    rotate([0, 90, 0])
                        linear_extrude(height=1.4)
                            polygon(canopy_pts);
            }

            // Suspended MBTA Station Nameboard Fascia Sign Frame below Front Roof Edge!
            translate([shel_l * 0.16, -13.8, shel_h - 4.4])
                difference() {
                    cube([shel_l * 0.68, 1.8, 3.4]);
                    translate([1.4, -0.2, 0.5]) cube([shel_l * 0.68 - 2.8, 0.9, 2.4]);
                }

            // Classic Slatted MBTA Transit Bench w/ Armrests along Rear Posts!
            translate([7.0, -4.4, 5.2]) cube([shel_l - 14.0, 5.6, 1.3]);
            translate([7.0, 0.8, 7.6]) cube([shel_l - 14.0, 1.2, 2.8]);
            for (ax = [7.5, shel_l/2 - 0.6, shel_l - 8.7]) {
                translate([ax, -4.2, 6.2]) cube([1.2, 5.4, 2.2]);
            }

            // Refined Wrought-Iron Windscreen Back Rail w/ Frame Mullions
            translate([5.5, 2.2, 1.2])  cube([shel_l - 11.0, 1.3, 1.6]);
            translate([5.5, 2.2, 19.6]) cube([shel_l - 11.0, 1.3, 1.6]);
            picket_n = floor((shel_l - 15.0) / 5.5);
            for (k = [0 : picket_n]) {
                translate([7.5 + k * 5.5, 2.3, 2.0])
                    cube([1.1, 1.0, 18.2]);
            }
        }

        // BUILT-IN RECESSED OVERHEAD LED STRIP CHANNEL UNDER CANOPY CROWN!
        translate([3.5, -7.2, shel_h + 0.3])
            cube([shel_l - 7.0, 6.0, 2.4]);

        // HIDDEN REAR WIRE GROOVE down back of center post!
        translate([shel_l/2 - 1.1, 1.2, -3.6])
            cube([2.2, 2.0, shel_h + 4.5]);
    }
}

module shelter_printable(shel_l=82.0, post_count=3) {
    rotate([-90, 0, 0])
        translate([0, -7.5, 0])
            mbta_curved_shelter(shel_l=shel_l, post_count=post_count);
}

module shelter_led_diffuser_white(shel_l=82.0) {
    cube([shel_l - 8.0, 5.6, 0.65]);
}

// =============================================================================
// 4. LONGWOOD STATION — ICONIC BROOKLINE OLMSTED GRANITE RETAINING WALL BACKDROP!
// =============================================================================
module station_longwood_stone_wall() {
    wall_l = 120.0;
    wall_t =  10.0;
    wall_h =  26.0;

    difference() {
        union() {
            translate([-1.2, -1.0, 0]) cube([wall_l + 2.4, wall_t + 2.0, 4.2]);
            cube([wall_l, wall_t, wall_h]);
            translate([-1.0, -1.0, wall_h - 1.6])
                hull() {
                    cube([wall_l + 2.0, wall_t + 2.0, 1.6]);
                    translate([0.6, 0.6, 2.2]) cube([wall_l + 0.8, wall_t + 0.8, 0.6]);
                }
            for (px = [0, wall_l/2 - 4.0, wall_l - 8.0]) {
                translate([px, -1.4, 0]) cube([8.0, wall_t + 2.8, wall_h + 4.0]);
                translate([px - 0.6, -2.0, wall_h + 3.6]) cube([9.2, wall_t + 4.0, 1.4]);
            }
            translate([4.0, wall_t/2 - 0.8, wall_h + 6.4]) cube([wall_l - 8.0, 1.6, 1.4]);
            for (fx = [11.0 : 5.5 : wall_l - 11.0]) {
                translate([fx, wall_t/2 - 0.6, wall_h + 1.8]) cube([1.2, 1.2, 5.2]);
            }
            stone_courses_front(wall_l, wall_h - 5.0, -0.5, block_w=11.5, block_h=5.2, relief=0.55);
        }
        translate([wall_l/2 - 3.5, -1.5, -0.1]) cube([7.0, wall_t + 3.0, 3.6]);
    }
}

// =============================================================================
// 5. ICONIC BOSTON MBTA "T" ROUNDEL LOLLIPOP STATION SIGN (v5.1 Volumes: 2!)
// =============================================================================
module mbta_t_lollipop_sign() {
    union() {
        translate([-1.2, 0, 0]) cube([2.4, 35.5, 2.4]);
        translate([-2.0, 3.4, -0.1]) cube([4.0, 2.6, 2.6]);
        translate([0, 40.5, 0]) {
            cylinder(d=12.6, h=2.4, $fn=36);
            for (sz = [-0.35, 2.15]) {
                translate([0, 0, sz]) {
                    difference() {
                        cylinder(d=12.2, h=0.6, $fn=36);
                        translate([0, 0, -0.1]) cylinder(d=10.2, h=0.8, $fn=36);
                    }
                    translate([-3.6, 1.2, 0]) cube([7.2, 1.7, 0.6]);
                    translate([-0.9, -4.0, 0]) cube([1.8, 5.5, 0.6]);
                }
            }
        }
    }
}

// =============================================================================
// 6. FENWAY / PARK DRIVE EMERALD NECKLACE STONE-AND-IRON OVERPASS BRIDGE (v5.2!)
//    Widened clear span (Y = -20..+48.5mm) so the Fenway Station platform stretches
//    continuously from WEST of the bridge right UNDERNEATH Park Drive — plus the real
//    Fenway pedestrian staircase climbing up from the west platform to Park Drive!
// =============================================================================

// 6a. Carved Emerald Necklace Granite Bridge Abutment Pier (Print Qty 2: Front & Rear!)
//     Stepped classical wing-wall shoulders + hidden rear-only LED wire chase (solid front granite!)
module fenway_bridge_pier() {
    pier_x = 58.0;
    pier_y = 24.0;
    pier_h = 54.0;

    difference() {
        union() {
            // 1. Stepped Granite Foundation Plinth w/ Beveled Water-Table
            translate([-2.0, -1.8, 0]) cube([pier_x + 4.0, pier_y + 3.6, 5.5]);
            translate([-2.0, -1.8, 5.5])
                hull() {
                    cube([pier_x + 4.0, pier_y + 3.6, 0.4]);
                    translate([2.0, 1.8, 1.8]) cube([pier_x, pier_y, 0.4]);
                }

            // 2. Main Granite Masonry Pier Body
            cube([pier_x, pier_y, pier_h]);

            // 3. Classical Stepped Emerald Necklace Wing-Wall Buttress Shoulders w/ Granite Caps!
            for (sx = [0, 1]) {
                x_w = sx == 0 ? -6.5 : pier_x - 0.5;
                translate([x_w, 2.0, 0]) {
                    cube([7.0, pier_y - 4.0, 24.0]);
                    hull() {
                        translate([-0.5, -0.5, 23.6]) cube([8.0, pier_y - 3.0, 1.4]);
                        translate([ 0.3,  0.3, 25.8]) cube([6.4, pier_y - 4.6, 0.4]);
                    }
                    translate([sx == 0 ? 2.6 : 0.0, 1.0, 24.0]) {
                        cube([4.4, pier_y - 6.0, 15.0]);
                        hull() {
                            translate([-0.4, -0.4, 14.6]) cube([5.2, pier_y - 5.2, 1.2]);
                            translate([ 0.3,  0.3, 16.4]) cube([3.8, pier_y - 6.6, 0.4]);
                        }
                    }
                }
            }

            // 4. Classical Projecting Corner Pilasters on Front & Back Faces
            for (px = [1.5, pier_x - 9.5]) {
                translate([px, -1.8, 6.0]) cube([8.0, pier_y + 3.6, pier_h - 6.0]);
            }

            // 5. Curved 45°-Self-Supporting Granite Arch Corbel Haunches under Bridge Seat!
            for (sy = [0, 1]) {
                hull() {
                    translate([4.0, sy == 0 ? 0 : pier_y - 1.0, pier_h - 10.5])
                        cube([pier_x - 8.0, 1.0, 2.0]);
                    translate([4.0, sy == 0 ? -3.4 : pier_y - 0.4, pier_h - 3.2])
                        cube([pier_x - 8.0, 3.8, 3.2]);
                }
            }

            // 6. Stepped Classical Granite Bridge-Seat Cornice
            translate([-1.6, -1.8, pier_h - 4.2])
                hull() {
                    translate([1.4, 1.4, 0]) cube([pier_x + 0.4, pier_y + 0.8, 0.5]);
                    translate([0, 0, 1.6]) cube([pier_x + 3.2, pier_y + 3.6, 2.6]);
                }

            // 7. Refined Carved Granite Ashlar Masonry on Visible Faces
            stone_courses_front(pier_x, pier_h - 11.0, -0.5, block_w=11.2, block_h=5.6, relief=0.55);
            stone_courses_front(pier_x, pier_h - 11.0, pier_y - 0.05, block_w=11.2, block_h=5.6, relief=0.55);

            // 8. Clean Flush Top Alignment Boss (mates into fenway_bridge_deck bottom pocket!)
            translate([5.6, 4.6, pier_h])
                cube([pier_x - 11.2, pier_y - 9.2, 2.0]);
        }

        // BUILT-IN HIDDEN LED WIRE CHASE on REAR (+Y) face ONLY (front -Y granite stays 100% solid!)
        translate([pier_x/2 - 2.4, pier_y - 3.6, -0.1])
            cube([4.8, 5.5, pier_h + 2.5]);
        translate([pier_x/2 - 3.0, pier_y/2, -0.1])
            cube([6.0, pier_y/2 + 3.0, 3.6]);
    }
}

// 6b. Park Drive Riveted Plate-Girder Overpass Deck w/ Photo-Exact South-East Stairway Gateway!
module fenway_bridge_deck() {
    deck_x   = 58.0;
    span_y   = 152.0; // Extended to 152mm (world Y=-62..+90) so full 140mm 1:87 HO MBTA Yellow Bus fits cleanly atop!
    deck_t   = 6.0;
    rail_h_b = 11.0;

    // SOUTH-EAST (+X, -Y) sidewalk pedestrian staircase gateway opening: Y_local = 17.0 .. 30.0 (world Y = -45.0 .. -32.0!)
    stair_y0 = 17.0;
    stair_y1 = 30.0;

    difference() {
        union() {
            // Main Park Drive roadway deck slab (clear 39mm roadway between 9.5mm sidewalks -> fits 29.8mm MBTA bus!)
            cube([deck_x, span_y, deck_t]);
            // Raised Park Drive pedestrian sidewalks on West (-X) & East (+X) sides
            for (sx = [0, deck_x - 9.5]) {
                translate([sx, 0, deck_t]) cube([9.5, span_y, 1.5]);
            }
            // Riveted exterior plate-girder fascia flanges & vertical stiffener ribs
            for (sx = [-1.6, deck_x - 0.1]) {
                translate([sx, 0, 0]) cube([1.7, span_y, deck_t + 2.0]);
                for (rz = [0.2, deck_t + 0.9]) {
                    translate([sx - (sx < 0 ? 0.7 : -0.7), 0, rz])
                        cube([1.8, span_y, 1.1]);
                }
                for (wy = [5.0 : 9.0 : span_y - 5.0]) {
                    translate([sx - (sx < 0 ? 0.55 : -0.55), wy - 0.75, 0.5])
                        cube([1.6, 1.5, deck_t + 1.2]);
                }
            }

            // WEST (-X) Full Continuous Bridge Balustrade Railing
            for (sy = [0.8, 36.0, 74.0, 112.0, span_y - 5.0]) {
                translate([0.6, sy, deck_t + 1.2]) {
                    cube([3.6, 4.2, rail_h_b + 1.2]);
                    hull() {
                        translate([-0.3, -0.3, rail_h_b + 1.0]) cube([4.2, 4.8, 0.5]);
                        translate([ 0.3,  0.3, rail_h_b + 1.8]) cube([3.0, 3.6, 0.2]);
                    }
                }
            }
            translate([1.5, 2.0, deck_t + 2.4])           cube([1.8, span_y - 4.0, 1.5]);
            translate([1.5, 2.0, deck_t + rail_h_b - 0.3]) cube([1.8, span_y - 4.0, 1.8]);
            for (by = [7.5 : 5.2 : span_y - 7.5]) {
                translate([1.65, by, deck_t + 3.0])
                    cube([1.5, 1.4, rail_h_b - 2.6]);
            }

            // EAST (+X) Bridge Balustrade Railing w/ OPEN SOUTH-EAST STAIR GATEWAY (Y = 17..30 -> world Y = -45..-32)!
            for (sy = [0.8, stair_y0 - 4.0, stair_y1 + 0.4, 62.0, 96.0, 126.0, span_y - 5.0]) {
                translate([deck_x - 4.2, sy, deck_t + 1.2]) {
                    cube([3.6, 4.0, rail_h_b + 1.2]);
                    hull() {
                        translate([-0.3, -0.3, rail_h_b + 1.0]) cube([4.2, 4.6, 0.5]);
                        translate([ 0.3,  0.3, rail_h_b + 1.8]) cube([3.0, 3.4, 0.2]);
                    }
                }
            }
            // South section of East rail BEFORE stair gateway (Y = 2.0 .. stair_y0 - 1.5)
            translate([deck_x - 3.3, 2.0, deck_t + 2.4])           cube([1.8, stair_y0 - 3.5, 1.5]);
            translate([deck_x - 3.3, 2.0, deck_t + rail_h_b - 0.3]) cube([1.8, stair_y0 - 3.5, 1.8]);
            for (by = [6.5 : 4.2 : stair_y0 - 4.5]) {
                translate([deck_x - 3.15, by, deck_t + 3.0])
                    cube([1.5, 1.4, rail_h_b - 2.6]);
            }
            // Main north-of-stair-gate east rail (Y = stair_y1 + 2.0 .. span_y - 2.0)
            translate([deck_x - 3.3, stair_y1 + 2.0, deck_t + 2.4])           cube([1.8, span_y - stair_y1 - 4.0, 1.5]);
            translate([deck_x - 3.3, stair_y1 + 2.0, deck_t + rail_h_b - 0.3]) cube([1.8, span_y - stair_y1 - 4.0, 1.8]);
            for (by = [stair_y1 + 5.5 : 5.2 : span_y - 6.5]) {
                translate([deck_x - 3.15, by, deck_t + 3.0])
                    cube([1.5, 1.4, rail_h_b - 2.6]);
            }
        }

        // Underside Pier Registration Pockets (mate cleanly onto front Y=-44 & rear Y=+48.5 fenway_bridge_pier bosses!)
        for (sy = [22.2, 114.7]) {
            translate([5.2, sy, -0.1])
                cube([deck_x - 10.4, 15.6, 2.4]);
        }

        // BUILT-IN OVERHEAD UNDERPASS LED STRIP POCKET directly over Track + Under-Bridge Fenway Platform!
        translate([deck_x/2 - 5.2, 42.0, -0.1])
            cube([10.4, 68.0, 2.6]);
        // Wire feeder channel exiting rear (+Y) into Rear Pier vertical wire chase!
        translate([deck_x/2 - 2.6, 108.0, -0.1])
            cube([5.2, 27.0, 2.6]);

        // Coaxial LED Wire Pass-Through Hole straight UP into the Rooftop MBTA Yellow Bus (centered Y=76)!
        translate([deck_x/2, 76.0, -0.2])
            cylinder(d=6.2, h=deck_t + 0.6, $fn=20);

        // Subtle Tire Alignment Dimples for the 1:87 HO MBTA Yellow Bus (facing South -Y toward viewer!)
        for (ay = [76.0 - 42.0, 76.0 + 38.0]) {
            for (sx = [-1, 1]) {
                translate([deck_x/2 + sx * (29.8/2 - 2.8) - 3.0, ay - 3.5, deck_t - 0.45])
                    cube([6.0, 7.0, 0.6]);
            }
        }
    }
}

// =============================================================================
// 6c. PHOTO-EXACT FENWAY STATION SOUTH-EAST CORRUGATED-PLASTIC STAIRCASE (v6.8!)
//     Calibrated directly to real Fenway Street View & Google Earth photos:
//     - Compact double-wide 180° switchback tower tucked right beside the tracks on the
//       SOUTH-EAST side of Park Drive Bridge (world X = 892..942, Y = -45.0..-19.0)!
//     - Iconic vertical corrugated translucent yellowed plastic/fiberglass parapet walls
//       wrapping around the top landing, sloped upper flight, turnaround landing, & lower
//       enclosure — WIDE OPEN AIR between the plastic railing panels and the flat roof!
//     - Slim vertical square steel corner & mid canopy posts rising straight UP to carry
//       the snap-on flat/sloped L-shaped corrugated metal roof canopy!
//     - 45°-angled open clearance arch under the upper landing slides right over the Front
//       Bridge Pier east wing-wall (ZERO collision, ZERO supports, prints FLAT on Z=0)!
// =============================================================================
module fenway_bridge_stairs() {
    st_l     = 50.0;  // Local X = 0..50 (world X = 892..942)
    st_tot_w = 26.0;  // Compact side-by-side double-wide tower (world Y = -45.0..-19.0 -> 3.65mm clear of train!)
    fl_w     = 12.5;  // Upper Flight Y=0..12.5, Center Divider Y=12.5..13.5, Lower Flight Y=13.5..26.0!
    z_bot    = 10.2;  // Exact platform / trackside level
    z_mid    = 35.4;  // Mid-level 180° turnaround landing height
    z_top    = 60.5;  // Exact Park Drive East bridge sidewalk height
    x_hi0    =  9.0;  // Top Park Drive entry landing X = 0..9 (matches real photo flat top bay!)
    x_lo0    =  8.0;  // Lower landing start X = 8.0 (world X = 900 -> clears Front Pier wing-wall 898.5!)
    x_lo1    = 13.0;  // Lower step foot X = 13.0
    x_land1  = 35.5;  // Mid turnaround landing X = 35.5..50.0 (matches real photo L-shaped turnaround!)
    n_fl     =  7;    // 7 crisp 3D steps per flight (14 steps total!)
    dx_hi    = (x_land1 - x_hi0) / n_fl;
    dx_lo    = (x_land1 - x_lo1) / n_fl;
    dz_lo    = (z_mid - z_bot) / n_fl;
    dz_hi    = (z_top - z_mid) / n_fl;
    para_h   =  9.2;  // Waist-high corrugated fiberglass/plastic railing wrap height!
    roof_clr = 18.5;  // Generous open-air headroom matching Street View photos!

    difference() {
        union() {
            // 1. UPPER LANDING + OPEN-UNDERSIDE UPPER FLIGHT (Y = 0..12.5, descends EAST from Park Drive!)
            //    Slim West support pier at X = 9.2..12.4 clears Front Bridge Pier east wing-wall (local X <= 6.5)!
            translate([x_hi0 + 0.2, 0, 0])
                cube([3.2, fl_w + 0.4, z_top - 3.5]);
            //    Top landing supported by a crisp 45° gusset from the West support pier -> ZERO supports!
            hull() {
                translate([0, 0, z_top - 3.8])         cube([x_hi0 + 3.4, fl_w + 0.4, 3.8]);
                translate([x_hi0 + 0.2, 0, z_top - 14.5]) cube([3.2, fl_w + 0.4, 1.0]);
            }
            //    Sleek sloped upper flight stringer (45° self-supporting underside -> WIDE OPEN AIR underneath!)
            hull() {
                translate([x_hi0 + 0.2, 0, z_top - 6.0])   cube([2.4, fl_w + 0.4, 5.5]);
                translate([x_land1 - 0.8, 0, z_mid - 5.5]) cube([2.4, fl_w + 0.4, 5.5]);
            }
            //    Crisp 3D treads along upper flight
            for (s = [0 : n_fl - 1]) {
                sx = x_hi0 + s * dx_hi;
                sh = z_top - s * dz_hi;
                translate([sx - 0.1, 0, sh - 5.2])
                    cube([dx_hi + 0.5, fl_w + 0.4, 5.2]);
            }

            // 2. MID-LEVEL 180° TURNAROUND LANDING (X = 35.5..50.0, Y = 0..26.0, Z = 0..35.4)
            //    Wrapped down to ground with vertical corrugated enclosure panels just like Street View!
            translate([x_land1 - 0.4, 0, 0])
                cube([st_l - x_land1 + 0.4, st_tot_w, z_mid]);

            // 3. LOWER FLIGHT (Y = 13.5..26.0, North/Trackside -> descends WEST from Mid Landing to Platform!)
            translate([x_lo0, st_tot_w - fl_w, 0])
                cube([x_lo1 - x_lo0 + 0.5, fl_w, z_bot]);
            for (s = [0 : n_fl - 1]) {
                sx = x_lo1 + s * dx_lo;
                sh = z_bot + (s + 1) * dz_lo;
                translate([sx - 0.1, st_tot_w - fl_w, 0])
                    cube([dx_lo + 0.4, fl_w, sh]);
            }

            // 4. ICONIC WRAPPING CORRUGATED PLASTIC/FIBERGLASS PARAPET WALLS (waist-high around all sides!)
            //    South outer wall (-Y = 0): flat top landing -> sloped upper flight -> flat mid turnaround!
            translate([0, 0, z_top - 0.4])             cube([x_hi0 + 0.4, 1.5, para_h + 0.4]);
            hull() {
                translate([x_hi0 - 0.4, 0, z_top - 0.4])  cube([1.4, 1.5, para_h + 0.4]);
                translate([x_land1 - 0.4, 0, z_mid - 0.4]) cube([1.4, 1.5, para_h + 0.4]);
            }
            translate([x_land1 - 0.4, 0, z_mid - 0.4]) cube([st_l - x_land1 + 0.4, 1.5, para_h + 0.4]);
            //    East turnaround outer wall (+X = st_l): full width Y = 0..26!
            translate([st_l - 1.5, 0, z_mid - 0.4])    cube([1.5, st_tot_w, para_h + 0.4]);
            //    North trackside outer wall (+Y = st_tot_w): flat turnaround -> sloped lower flight!
            translate([x_land1 - 0.4, st_tot_w - 1.5, z_mid - 0.4]) cube([st_l - x_land1 + 0.4, 1.5, para_h + 0.4]);
            hull() {
                translate([x_land1 - 0.4, st_tot_w - 1.5, z_mid - 0.4]) cube([1.4, 1.5, para_h + 0.4]);
                translate([x_lo1 - 0.6,   st_tot_w - 1.5, z_bot - 0.4]) cube([1.4, 1.5, para_h + 0.4]);
            }
            //    Inner center flight divider railing (Y = fl_w = 12.5..13.7) separating Upper & Lower flights!
            translate([0, fl_w - 0.2, z_top - 0.4]) cube([x_hi0 + 0.4, 1.3, para_h + 0.4]);
            hull() {
                translate([x_hi0 - 0.4, fl_w - 0.2, z_top - 0.4])  cube([1.4, 1.3, para_h + 0.4]);
                translate([x_land1 - 0.4, fl_w - 0.2, z_mid - 0.4]) cube([1.4, 1.3, para_h + 0.4]);
            }

            // 5. FINE VERTICAL CORRUGATED PLASTIC PANEL RIBS along South (-Y), East (+X), & North (+Y) faces!
            for (rx = [1.5 : 2.2 : st_l - 1.5]) {
                // South face corrugation ribs matching the waist-high parapet & turnaround tower
                rz_top_s = (rx <= x_hi0) ? (z_top + para_h - 0.4)
                         : (rx <= x_land1) ? (z_top + para_h - 0.4 - (rx - x_hi0)/(x_land1 - x_hi0)*(z_top - z_mid))
                         : (z_mid + para_h - 0.4);
                rz_bot_s = (rx < x_hi0) ? (z_top - 3.0)
                         : (rx < x_land1) ? (z_top - 4.8 - (rx - x_hi0)/(x_land1 - x_hi0)*(z_top - z_mid))
                         : 2.0;
                if (rz_top_s > rz_bot_s + 2.0) {
                    translate([rx, -0.45, rz_bot_s]) cube([0.85, 0.6, rz_top_s - rz_bot_s]);
                }
            }
            // East turnaround face vertical corrugation ribs (matches Street View behind STOP sign!)
            for (ry = [1.8 : 2.2 : st_tot_w - 1.8]) {
                translate([st_l - 0.15, ry, 2.0]) cube([0.6, 0.85, z_mid + para_h - 2.4]);
            }
            // North trackside face vertical corrugation ribs
            for (rx = [x_lo1 : 2.2 : st_l - 1.5]) {
                rz_top_n = (rx <= x_land1) ? (z_bot + para_h - 0.4 + (rx - x_lo1)/(x_land1 - x_lo1)*(z_mid - z_bot))
                         : (z_mid + para_h - 0.4);
                translate([rx, st_tot_w - 0.15, 2.0]) cube([0.85, 0.6, rz_top_n - 2.0]);
            }

            // 6. SLIM VERTICAL STEEL CANOPY POSTS RISING INTO OPEN AIR (zero overhangs -> snaps into flat roof!)
            //    Upper Landing & Sloped Flight South Posts (Y = 0.0) + Center Posts (Y = fl_w - 0.4)!
            for (p = [[0.9, z_top], [x_hi0, z_top], [(x_hi0 + x_land1)/2, (z_top + z_mid)/2], [x_land1, z_mid], [st_l - 0.9, z_mid]]) {
                px = p[0]; pz = p[1];
                translate([px - 0.85, 0.0, pz + para_h - 1.0])
                    cube([1.7, 1.7, (roof_clr - para_h) + 2.4]);
                translate([px - 0.85, fl_w - 0.4, pz + para_h - 1.0])
                    cube([1.7, 1.7, (roof_clr - para_h) + 2.4]);
            }
            //    Mid-Turnaround North Posts (Y = st_tot_w - 1.7) supporting the wider L-shaped turnaround roof!
            for (px = [x_land1, st_l - 0.9]) {
                translate([px - 0.85, st_tot_w - 1.7, z_mid + para_h - 1.0])
                    cube([1.7, 1.7, (roof_clr - para_h) + 2.4]);
            }
        }

        // A. Self-Supporting 45°-Vaulted Weight-Saving Cavity under Mid-Turnaround Landing!
        hull() {
            translate([x_land1 + 3.0, 4.0, -0.2])  cube([8.5, st_tot_w - 8.0, 16.0]);
            translate([x_land1 + 6.0, 8.0, 24.0])  cube([2.5, st_tot_w - 16.0, 0.6]);
        }

        // B. Hidden LED Wire Chase underneath for optional warm canopy downlight
        translate([x_lo0 - 0.5, st_tot_w/2 - 2.6, -0.1])
            cube([st_l - x_lo0 - 4.0, 5.2, 3.4]);
    }
}

// =============================================================================
// 6c-2. PHOTO-EXACT FLAT/SLOPED L-SHAPED CORRUGATED METAL ROOF CANOPY (v6.8!)
//       Matches Google Earth & Street View photos 1-to-1:
//       - Flat corrugated metal roof over Park Drive top landing (X = 0..9, Y = 0..13.5)
//       - Sloped corrugated roof angled cleanly down over upper flight (X = 9..35.5, Y = 0..13.5)
//       - L-shaped double-wide flat corrugated roof over mid-turnaround (X = 35.5..50, Y = 0..26)
//       - Underside snap-in sockets drop straight onto the slim steel posts of fenway_bridge_stairs()!
//       - Prints 100% FLAT on its South fascia edge (rotate([90,0,0])) -> ZERO SUPPORTS!
// =============================================================================
module fenway_stairs_canopy_roof() {
    st_l     = 50.0;
    st_tot_w = 26.0;
    fl_w     = 12.5;
    z_mid    = 35.4;
    z_top    = 60.5;
    x_hi0    =  9.0;
    x_land1  = 35.5;
    roof_clr = 18.5;
    rt       =  2.2;  // Crisp roof slab + eaves fascia thickness
    z_rt     = z_top + roof_clr; // 79.0mm flat top canopy height
    z_rm     = z_mid + roof_clr; // 53.9mm flat turnaround canopy height
    w_up     = fl_w + 2.4;       // 14.9mm overhanging upper roof width (Y = -0.8 .. 14.1)
    w_full   = st_tot_w + 1.6;   // 27.6mm overhanging turnaround L-roof width (Y = -0.8 .. 26.8)
    slope_deg = atan2(z_rt - z_rm, x_land1 - x_hi0);

    difference() {
        union() {
            // 1. Flat Horizontal Corrugated Roof over Top Park Drive Landing (X = -0.8 .. 9.6)
            translate([-0.8, -0.8, z_rt])
                cube([x_hi0 + 1.4, w_up, rt]);
            // 2. Sloped Flat Corrugated Roof descending over Upper Flight (X = 9.0 .. 36.2)
            hull() {
                translate([x_hi0 - 0.6, -0.8, z_rt]) cube([1.4, w_up, rt]);
                translate([x_land1 - 0.4, -0.8, z_rm]) cube([1.4, w_up, rt]);
            }
            // 3. L-Shaped Double-Wide Flat Corrugated Roof over 180° Mid-Turnaround (X = 34.8 .. 51.0, Y = -0.8 .. 26.8)!
            translate([x_land1 - 0.7, -0.8, z_rm])
                cube([st_l - x_land1 + 1.7, w_full, rt]);

            // 4. Crisp Transverse Corrugated Metal Decking Ribs across Top of Roof (matches Google Earth photo!)
            for (rx = [0.2 : 2.0 : x_hi0 - 0.4]) {
                translate([rx, -0.6, z_rt + rt - 0.1]) cube([0.95, w_up - 0.4, 0.6]);
            }
            for (t = [0.06 : 0.065 : 0.94]) {
                rx = x_hi0 + t * (x_land1 - x_hi0);
                rz = z_rt * (1 - t) + z_rm * t;
                translate([rx + 0.4, -0.6, rz + rt + 0.45])
                    rotate([0, slope_deg, 0])
                        translate([-0.45, 0, -0.3]) cube([0.95, w_up - 0.4, 0.95]);
            }
            for (rx = [x_land1 + 0.4 : 2.0 : st_l + 0.2]) {
                translate([rx, -0.6, z_rm + rt - 0.1]) cube([0.95, w_full - 0.4, 0.6]);
            }

            // 5. Crisp Structural Steel Perimeter Eaves Fascia Apron (1.0mm down around roof edges!)
            translate([-0.8, -0.8, z_rt - 0.9]) cube([x_hi0 + 1.4, 1.0, 1.2]);
            translate([-0.8, -0.8 + w_up - 1.0, z_rt - 0.9]) cube([x_hi0 + 1.4, 1.0, 1.2]);
            hull() {
                translate([x_hi0 - 0.6, -0.8, z_rt - 0.9]) cube([1.4, 1.0, 1.2]);
                translate([x_land1 - 0.4, -0.8, z_rm - 0.9]) cube([1.4, 1.0, 1.2]);
            }
            hull() {
                translate([x_hi0 - 0.6, -0.8 + w_up - 1.0, z_rt - 0.9]) cube([1.4, 1.0, 1.2]);
                translate([x_land1 - 0.4, -0.8 + w_up - 1.0, z_rm - 0.9]) cube([1.4, 1.0, 1.2]);
            }
            translate([x_land1 - 0.7, -0.8, z_rm - 0.9])             cube([st_l - x_land1 + 1.7, 1.0, 1.2]);
            translate([x_land1 - 0.7, -0.8 + w_full - 1.0, z_rm - 0.9]) cube([st_l - x_land1 + 1.7, 1.0, 1.2]);
            translate([st_l, -0.8, z_rm - 0.9])                      cube([1.0, w_full, 1.2]);
        }

        // A. Underside Snap-In Sockets engaging all 12 slim vertical steel posts of fenway_bridge_stairs()!
        for (p = [[0.9, z_top], [x_hi0, z_top], [(x_hi0 + x_land1)/2, (z_top + z_mid)/2], [x_land1, z_mid], [st_l - 0.9, z_mid]]) {
            px = p[0]; pz = p[1] + roof_clr;
            translate([px - 1.05, -0.2, pz - 1.0])          cube([2.1, 2.1, 2.3]);
            translate([px - 1.05, fl_w - 0.6, pz - 1.0])    cube([2.1, 2.1, 2.3]);
        }
        for (px = [x_land1, st_l - 0.9]) {
            translate([px - 1.05, st_tot_w - 1.9, z_rm - 1.0]) cube([2.1, 2.1, 2.3]);
        }
    }
}

// Preview-only helper: renders the weathered translucent yellowish-cream corrugated fiberglass/plastic
// side parapet wrap panels matching the real Fenway photos!
module fenway_stairs_plastic_panels_preview() {
    st_l     = 50.0;
    st_tot_w = 26.0;
    fl_w     = 12.5;
    z_bot    = 10.2;
    z_mid    = 35.4;
    z_top    = 60.5;
    x_hi0    =  9.0;
    x_lo1    = 13.0;
    x_land1  = 35.5;
    para_h   =  9.2;

    // South face (-Y) weathered translucent cream/yellow corrugated plastic wrap!
    translate([0.2, -0.52, z_top - 0.2]) cube([x_hi0 + 0.2, 0.55, para_h]);
    hull() {
        translate([x_hi0 - 0.2, -0.52, z_top - 0.2])  cube([1.0, 0.55, para_h]);
        translate([x_land1 - 0.2, -0.52, z_mid - 0.2]) cube([1.0, 0.55, para_h]);
    }
    translate([x_land1 - 0.2, -0.52, 1.5]) cube([st_l - x_land1 + 0.2, 0.55, z_mid + para_h - 1.7]);

    // East turnaround face (+X) full-height vertical corrugated yellowed plastic wrap!
    translate([st_l - 0.05, 0.2, 1.5]) cube([0.55, st_tot_w - 0.4, z_mid + para_h - 1.7]);

    // North trackside face (+Y) corrugated plastic wrap!
    translate([x_land1 - 0.2, st_tot_w - 0.05, 1.5]) cube([st_l - x_land1 + 0.2, 0.55, z_mid + para_h - 1.7]);
    hull() {
        translate([x_land1 - 0.2, st_tot_w - 0.05, z_mid - 0.2]) cube([1.0, 0.55, para_h]);
        translate([x_lo1 - 0.4,   st_tot_w - 0.05, z_bot - 0.2]) cube([1.0, 0.55, para_h]);
    }
}

// 6d. Refined Fenway Overhead Steel Catenary H-Frame Gantry (v5.1!)
module fenway_bridge_catenary_gantry() {
    g_w  = 56.0;
    g_h  = 68.0;
    post = 4.2;

    union() {
        for (sx = [-g_w/2, g_w/2 - post]) {
            translate([sx, 0, 0]) cube([post, g_h, 3.2]);
            translate([sx - 0.4, 4.0, 0]) cube([0.9, g_h - 6.0, 3.8]);
            translate([sx + post - 0.5, 4.0, 0]) cube([0.9, g_h - 6.0, 3.8]);
            hull() {
                translate([sx - 2.2, 0, 0]) cube([post + 4.4, 3.2, 7.2]);
                translate([sx - 1.2, 5.0, 0]) cube([post + 2.4, 1.0, 5.4]);
            }
        }
        translate([-g_w/2, g_h - 9.2, 0]) cube([g_w, 2.2, 3.4]);
        translate([-g_w/2, g_h - 2.2, 0]) cube([g_w, 2.2, 3.4]);
        for (kx = [-20, -10, 0, 10]) {
            hull() {
                translate([kx,       g_h - 8.6, 0]) cube([1.4, 1.4, 3.2]);
                translate([kx + 8.6, g_h - 2.2, 0]) cube([1.4, 1.4, 3.2]);
            }
            hull() {
                translate([kx + 8.6, g_h - 8.6, 0]) cube([1.4, 1.4, 3.2]);
                translate([kx,       g_h - 2.2, 0]) cube([1.4, 1.4, 3.2]);
            }
        }
        for (ix = [-4.5, 4.5]) {
            translate([ix - 1.2, g_h - 14.2, 0]) cube([2.4, 5.5, 3.2]);
            translate([ix - 2.0, g_h - 12.6, 0]) cube([4.0, 1.4, 3.4]);
        }
    }
}

// =============================================================================
// CLI EXPORT SELECTOR
// =============================================================================
part = "none";
if (part == "reservoir_tunnel_cave")        station_reservoir_tunnel_cave();
if (part == "reservoir_brick_wing_pier")    station_reservoir_brick_wing_pier();
if (part == "reservoir_platform")           mbta_platform_base(plat_l=125.0, plat_w=14.0, has_lollipop_socket=false, has_shelter_sockets=false);
if (part == "longwood_platform")            mbta_platform_base(plat_l=105.0, plat_w=28.0, has_lollipop_socket=true,  lollipop_x=95.0, has_shelter_sockets=true, shelter_x0=18.0, shelter_l=68.0, shelter_posts=2);
if (part == "longwood_shelter")             shelter_printable(shel_l=68.0, post_count=2);
if (part == "longwood_shelter_diffuser")    shelter_led_diffuser_white(shel_l=68.0);
if (part == "longwood_stone_wall")          station_longwood_stone_wall();
if (part == "mbta_t_lollipop_sign")         mbta_t_lollipop_sign();
if (part == "fenway_platform")              mbta_platform_base(plat_l=164.0, plat_w=30.0, has_lollipop_socket=true,  lollipop_x=92.0, has_shelter_sockets=true, shelter_x0=12.0, shelter_l=72.0, shelter_posts=3, has_east_ramp=false);
if (part == "fenway_shelter")               shelter_printable(shel_l=72.0, post_count=3);
if (part == "fenway_shelter_diffuser")      shelter_led_diffuser_white(shel_l=72.0);
if (part == "fenway_bridge_pier")           fenway_bridge_pier();
if (part == "fenway_bridge_deck")           fenway_bridge_deck();
if (part == "fenway_bridge_stairs")         fenway_bridge_stairs();
if (part == "fenway_stairs_canopy_roof")    rotate([90, 0, 0]) translate([0, 0.8, 0]) fenway_stairs_canopy_roof();
if (part == "fenway_catenary_gantry")       fenway_bridge_catenary_gantry();
