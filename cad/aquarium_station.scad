// =============================================================================
// MBTA AQUARIUM STATION — Phase 1B v2.0 (Adherence-Polished!)
// Long Wharf Headhouse + Underground Blue Line Cutaway Vault + 1:174 NEAq Backdrop
//
// v2.0 Adherence Upgrades (Targeting 90%+ Photo-Exact Match):
//   1. Slim 6.2 mm Central Brick Spine recessed 1.8 mm behind front silver portal,
//      flush-profile metal coping cap (+0.35 mm lip), & crisp vertical front reveals!
//   2. ZERO doorway threshold sill beams (doors terminate cleanly at Z=0 apron!),
//      3.4 mm recessed door vestibules, slim 1.2 mm door stiles, waist-height push
//      bars, triangular sidelights, & 1.6 mm recessed stainless trench drainage grate!
//   3. Widened West Headhouse aspect ratio (68 x 36 mm = 1.89:1!), slim 3.4 mm
//      12-deg battered silver portal fascia, slim 1.4 mm mullions/rafters, & 2-wide
//      airy front transoms (1 central vertical mullion + 1 horizontal bar)!
//   4. Real cantilevered LANDSCAPE digital LED display mounted on the LEFT (+Y)
//      vertical face of the brick spine projecting forward 10.8 mm w/ fluted silver
//      vertical front bezel (snap-fit print-flat piece on STL plate = zero supports!)
//   5. Sunken 7.0 mm stepped concrete stairwells cut into plaza deck beneath BOTH
//      West & East glazed pavilions + dark charcoal/gunmetal inner steel contrast!
//   6. Dark-bezeled AQUARIUM sign boxes w/ top mounting brackets, crisp geometric
//      left arrow before ELEVATOR, generous royal-blue text margins, refined 8.0 mm
//      OD (T) lollipop roundel, & silky-smooth $fn=36 domed granite bollards!
//
// Zero-Support Prusa MINI+ (<= 180 mm per module) & 100% Manifold Watertight!
// =============================================================================

include <params.scad>;
use <track.scad>;

// Export / preview selector (override via -D 'export_part="..."')
export_part = "preview_full";

// Render quality
$fn = 36;
eps = 0.06;

// =============================================================================
// MASTER ARCHITECTURAL DIMENSIONS (Single Source of Truth — synced w/ Laser Cuts!)
// =============================================================================
podium_l      = 350.0;   // X = -175 .. +175 (West/East split at X = 0)
podium_d      = 175.0;   // Y = -26 .. +149 (front face Y = -26 matches Kendall!)
podium_y0     = -26.0;
deck_z        = 58.0;    // Exact Kendall Office deck_z parity!
bore_w        = 48.0;    // True 1:87 HO subway bore (Y = -24 .. +24)
bore_h        = 52.0;    // Bore crown Z = 52.0 mm

// Headhouse Spine Centerline & Geometry (shifted +5 mm to Y=49 for wider 68 mm headhouse + stairwells!)
spine_y       = 49.0;    // Longitudinal axis running W -> E along Long Wharf
cant_deg      = 12.0;    // Unmistakable 12-deg inward-canting trapezoidal walls!
cant_tan      = tan(cant_deg); // ~0.2125566

// Main West Headhouse (X = -126 .. -40, length = 86 mm, 68 x 36 mm = 1.89:1!)
wh_x0         = -126.0;
wh_l          = 86.0;
wh_x1         = wh_x0 + wh_l; // -40.0
wh_w_bot      = 68.0;    // Base width across both bays (Y = +15 .. +83 -> exact 1.89:1!)
wh_h_front    = 36.0;    // Front aluminum portal top height above plaza
wh_h_rear     = 25.5;    // Rear aluminum portal top height (sloped roof!)
spine_t       = 6.2;     // Slim central red-brick fin spine thickness (~9.1% of base width!)
spine_recess  = 1.8;     // Brick spine front face recessed 1.8 mm behind front portal plane!
door_recess   = 3.4;     // Door vestibules recessed 3.4 mm behind front portal plane!

// East Exit Pavilion + Overhead Truss + Elevator Complex
truss_x0      = -39.0;   // Meets West Brick Spine rear peak cleanly
truss_x1      = 34.0;    // Meets East Brick Spine cleanly (span = 73 mm)
truss_z       = 33.5;    // Overhead truss chord height above plaza

ep_x0         = 34.0;    // East brick spine start
ep_l          = 90.0;    // East brick spine end at X = +124.0
ep_pav_x0     = 38.0;    // East sloped glass stair pavilion start
ep_pav_l      = 76.0;    // East sloped glass stair pavilion end at X = +114.0
ep_pav_w_bot  = 27.5;    // Single-bay base width on South side of East spine
ep_pav_h_w    = 29.0;    // West/high end height
ep_pav_h_e    = 21.5;    // East/low end height (descending stair slope!)

elev_x0       = 60.0;    // Square glazed elevator shaft on North side of East spine
elev_w        = 34.0;    // Along X (60..94)
elev_d        = 30.0;    // Along Y (spine North edge +52..+82)
elev_h        = 37.0;    // Shaft height below roof canopy

// 1:174 Half-HO New England Aquarium Waterfront Landmark Backdrop
neaq_w        = 174.0;   // Fits Prusa MINI+ <= 176 mm!
neaq_d        = 48.0;    // Relief depth along Y (+98..+146)
neaq_h_box    = 96.0;    // Brutalist concrete gallery parapet (~55 ft @ 1:174)
neaq_h_total  = 112.0;   // Including Giant Ocean Tank circular skylight drum (~64 ft @ 1:174)
neaq_y0       = 98.0;    // Sits cleanly along rear North edge of plaza!

// =============================================================================
// PHOTO-CALIBRATED ARCHITECTURAL PALETTE (Preview Renders)
// =============================================================================
col_concrete   = [0.76, 0.75, 0.72]; // Cutaway subway concrete & Long Wharf apron
col_brick_plz  = [0.64, 0.34, 0.27]; // Long Wharf red-brick plaza pavers
col_brick_wall = [0.55, 0.24, 0.18]; // Aquarium Station deep red-brown central brick spine
col_aluminum   = [0.79, 0.82, 0.85]; // Bright anodized brushed-silver outer portal cladding
col_charcoal   = [0.17, 0.19, 0.21]; // Dark charcoal/gunmetal inner steel rafters, jambs & sign bezels!
col_alum_dark  = [0.44, 0.48, 0.52]; // Coping cap & dark stainless trench drain
col_stair_pit  = [0.16, 0.18, 0.20]; // Deep dark sunken stairwell shadow walls
col_stair_step = [0.46, 0.48, 0.51]; // Stepped concrete/granite descending stair treads
col_mbta_blue  = [0.00, 0.24, 0.65]; // Official MBTA Blue Line #003DA5!
col_white      = [0.96, 0.97, 0.98]; // Crisp MBTA white sign text & (T) disc
col_black      = [0.11, 0.12, 0.14]; // (T) pylon pole, LED display matte screen
col_yellow     = [0.95, 0.78, 0.14]; // Platform tactile edge strip
col_glow       = [0.96, 0.94, 0.78]; // 5V Subway vault LED illumination
col_glass      = [0.24, 0.40, 0.54, 0.46]; // Laser-cut 1.5 mm clear/tinted acrylic glass
col_glass_tank = [0.18, 0.56, 0.78, 0.65]; // Glowing ocean-blue Giant Ocean Tank skylight
col_brutalist  = [0.71, 0.69, 0.64]; // Board-formed Brutalist concrete (New England Aquarium)
col_kaneko_1   = [0.12, 0.34, 0.68]; // Jun Kaneko "Currents" cobalt blue ceramic accent
col_kaneko_2   = [0.88, 0.86, 0.81]; // Jun Kaneko warm ivory glazed tile
col_kaneko_3   = [0.18, 0.58, 0.64]; // Jun Kaneko sea-teal ceramic tile accent
col_stainless  = [0.82, 0.84, 0.87]; // Blue Line #0700 stainless steel & door push-bars

// =============================================================================
// HELPER: Self-Supporting Arch Cutout Profile (Zero-Support on Prusa MINI+!)
// =============================================================================
module cutaway_arch_2d(w, h, arch_r=14.0) {
    r = min(arch_r, w * 0.32, h * 0.42);
    polygon(points = concat(
        [[-w/2, 0], [w/2, 0], [w/2, h - r]],
        [for (a = [0 : 10 : 90]) [w/2 - r + r * cos(a), h - r + r * sin(a)]],
        [for (a = [90 : 10 : 180]) [-w/2 + r + r * cos(a), h - r + r * sin(a)]],
        [[-w/2, h - r]]
    ));
}

// Helper: Stepped Descending Stair Risers (7 crisp steps descending along +X!)
module sunken_stair_steps(x0, y0, l, w, depth=7.0, steps=7) {
    step_dx = l / steps;
    step_dz = depth / steps;
    for (i = [0 : steps - 1]) {
        // Each step rises from pit floor (Z = deck_z - depth) up to (deck_z - (i+1)*step_dz)
        h_step = depth - (i + 0.5) * step_dz;
        if (h_step > 0.3) {
            translate([x0 + i * step_dx, y0, deck_z - depth - 0.1])
                cube([step_dx + 0.05, w, h_step + 0.1]);
        }
    }
}

// =============================================================================
// 1. UNDERGROUND CUTAWAY BLUE LINE SUBWAY PODIUM (TRUE 1:87 HO, 2 INTERLOCKING HALVES)
//    - aquarium_subway_west.stl: X = -175 .. 0 (175.0 x 175.0 x 58.0 mm)
//    - aquarium_subway_east.stl: X = 0 .. +175 + 3.5 mm dovetails (178.5 x 175.0 x 58.0 mm)
// =============================================================================
module dovetail_key_2d(neck=10.0, head=14.0, len=3.5, tol=0.0) {
    polygon(points = [
        [eps,        -(neck/2 + tol)],
        [-len - tol, -(head/2 + tol)],
        [-len - tol,  (head/2 + tol)],
        [eps,         (neck/2 + tol)]
    ]);
}

module aquarium_subway_half_solid(side="west") {
    is_west = (side == "west");
    x_min = is_west ? -podium_l/2 : 0.0;
    x_len = podium_l / 2; // 175.0 mm exact

    difference() {
        union() {
            // A. Main Concrete Subway Podium Block (175 x 175 x 58 mm)
            translate([x_min, podium_y0, 0])
                cube([x_len, podium_d, deck_z]);

            // B. Male Interlocking Dovetail Keys on East Half (X = -3.5 .. 0)
            if (!is_west) {
                for (dy = [62.0, 120.0]) {
                    translate([0, dy, 0])
                        linear_extrude(height = deck_z - 2.0)
                            dovetail_key_2d(neck=10.0, head=14.0, len=3.5, tol=0.0);
                }
            }
        }

        // 1. Female Interlocking Dovetail Sockets on West Half (0.24 mm snap tolerance)
        if (is_west) {
            for (dy = [62.0, 120.0]) {
                translate([0, dy, -0.2])
                    linear_extrude(height = deck_z - 1.6)
                        dovetail_key_2d(neck=10.0, head=14.0, len=3.5, tol=0.24);
            }
        }

        // 2. Continuous 1:87 HO Blue Line Subway Bore (48 x 52 mm) with Self-Supporting Vaulted Crown!
        translate([x_min - 5.0, 0, -0.2])
            rotate([90, 0, 90])
                linear_extrude(height = x_len + 10.0)
                    polygon(points = concat(
                        [[-bore_w/2, 0], [bore_w/2, 0], [bore_w/2, 41.0]],
                        [for (a = [0 : 10 : 180])
                            [(bore_w/2) * cos(a), 41.0 + (bore_h - 41.0) * sin(a)]],
                        [[-bore_w/2, 41.0]]
                    ));

        // 3. Recessed 5V LED Strip Channel along Vault Crown (Y = -4.2 .. +4.2, Z = 50.0 .. 53.2)
        translate([x_min - 5.0, -4.2, 50.0])
            cube([x_len + 10.0, 8.4, 3.4]);

        // 4. Hidden Underside 5V LED Wire Exit Chase
        translate([is_west ? -87.5 : 87.5, 20.0, -0.2])
            translate([-4.0, 0, 0])
                cube([8.0, podium_y0 + podium_d - 18.0, 4.2]);

        // 5. Panoramic Arched Front Cutaway Viewing Windows (2 grand bays per half = 4 bays total!)
        bay_xs = is_west ? [-124.0, -48.0] : [48.0, 124.0];
        for (bx = bay_xs) {
            translate([bx, podium_y0 - 2.0, 4.5])
                rotate([90, 0, 0])
                    translate([0, 0, -10.0])
                        linear_extrude(height = 14.0)
                            cutaway_arch_2d(w = 62.0, h = 40.0, arch_r = 15.0);
        }

        // 6. Red-Brick Long Wharf Plaza Paver Grid Grooves on Top Deck (Z = 57.62 .. 58.2)
        for (gy = [podium_y0 + 10.0 : 8.0 : podium_y0 + podium_d - 6.0]) {
            translate([x_min + 2.0, gy, deck_z - 0.38])
                cube([x_len - 4.0, 0.45, 0.6]);
        }
        for (gx = [x_min + 8.0 : 12.0 : x_min + x_len - 6.0]) {
            translate([gx, podium_y0 + 8.0, deck_z - 0.38])
                cube([0.45, podium_d - 14.0, 0.6]);
        }

        // 7. West Half: Recessed Stainless Trench Drainage Grate + Sunken Stairwell Pits + Sockets!
        if (is_west) {
            // 1.6 mm wide x 0.45 mm recessed trench drainage grate 7 mm in front of West doors!
            translate([wh_x0 - 7.8, spine_y - 34.0, deck_z - 0.45])
                cube([1.6, 68.0, 0.8]);

            // SUNKEN STAIRWELL PITS (7.0 mm deep!) beneath BOTH West Headhouse glazed bays!
            // Safely clears subway bore vault (Y >= 20.5 where vault ceiling Z <= 46.7 mm -> >= 4.3 mm solid concrete!)
            // South Bay Stairwell Pit (X = -114 .. -45, Y = 20.5 .. 44.5)
            translate([wh_x0 + 12.0, spine_y - 28.5, deck_z - 7.0])
                cube([wh_l - 16.5, 24.0, 7.6]);
            // North Bay Stairwell Pit (X = -114 .. -45, Y = 53.5 .. 77.5)
            translate([wh_x0 + 12.0, spine_y + 4.5, deck_z - 7.0])
                cube([wh_l - 16.5, 24.0, 7.6]);

            // Central Brick Spine mounting slot (recessed 1.8 mm from front portal!)
            translate([wh_x0 + spine_recess - 0.25, spine_y - spine_t/2 - 0.25, deck_z - 1.8])
                cube([wh_l + 3.0, spine_t + 0.5, 2.2]);

            // (T) Lollipop Pylon & 3 Granite Bollard sockets (NW of West Headhouse)
            translate([-134.0, 89.5, deck_z - 2.0])
                cylinder(d = 3.8, h = 2.4, $fn = 24);
            for (by = [82.5, 96.0, 102.5]) {
                translate([-134.0, by, deck_z - 1.6])
                    cylinder(d = 5.4, h = 2.0, $fn = 24);
            }
            // Overhead Truss West Column socket at X = -20
            translate([-20.0, spine_y, deck_z - 2.0])
                cube([4.8, 4.8, 2.4], center = true);
        }

        // 8. East Half: Sunken East Stairwell Pit + Mounting Sockets!
        if (!is_west) {
            // SUNKEN STAIRWELL PIT (7.0 mm deep!) beneath East Sloped Glass Stair Pavilion!
            // X = +44 .. +110, Y = 24.5 .. 45.0 (Y >= 24.5 completely clears subway bore!)
            translate([ep_pav_x0 + 6.0, spine_y - ep_pav_w_bot + 3.0, deck_z - 7.0])
                cube([ep_pav_l - 10.0, ep_pav_w_bot - 7.0, 7.6]);

            // Overhead Truss Center/East column sockets
            for (cx = [2.0, 20.0]) {
                translate([cx, spine_y, deck_z - 2.0])
                    cube([4.8, 4.8, 2.4], center = true);
            }
            // East Brick Spine alignment slot
            translate([ep_x0 - 0.3, spine_y - 3.3, deck_z - 1.6])
                cube([ep_l + 0.6, 6.6, 2.0]);
            // Glazed Elevator Tower socket
            translate([elev_x0 - 0.3, spine_y + 3.0, deck_z - 1.6])
                cube([elev_w + 0.6, elev_d + 0.6, 2.0]);
        }

        // 9. Recessed Alignment Socket for Optional 1:174 New England Aquarium Backdrop!
        if (is_west) {
            translate([-neaq_w/2 - 0.3, neaq_y0 - 0.3, deck_z - 1.4])
                cube([neaq_w/2 + 0.6, neaq_d + 0.6, 1.8]);
        } else {
            translate([-0.3, neaq_y0 - 0.3, deck_z - 1.4])
                cube([neaq_w/2 + 0.6, neaq_d + 0.6, 1.8]);
        }
    }

    // --- POSITIVE ARCHITECTURAL FEATURES (All solidly fused & watertight!) ---

    // 10. Stepped Descending Stair Risers inside BOTH Sunken Stairwell Pits!
    if (is_west) {
        // South Bay 7 stepped risers descending toward rear (+X)
        sunken_stair_steps(wh_x0 + 13.0, spine_y - 28.2, wh_l - 22.0, 23.4, depth=7.0, steps=7);
        // North Bay 7 stepped risers descending toward rear (+X)
        sunken_stair_steps(wh_x0 + 13.0, spine_y + 4.8,  wh_l - 22.0, 23.4, depth=7.0, steps=7);
    } else {
        // East Stair Pavilion 7 stepped risers descending toward rear (+X)
        sunken_stair_steps(ep_pav_x0 + 7.0, spine_y - ep_pav_w_bot + 3.3, ep_pav_l - 15.0, ep_pav_w_bot - 7.6, depth=7.0, steps=7);
    }

    // 11. Raised 1:87 HO Passenger Platform along Rear Subway Wall (Y = +16.5 .. +24.2, Z = 0 .. 10.4)
    translate([x_min + (is_west ? 2.0 : 0.0), 16.5, 0])
        cube([x_len - 2.0, 7.8, 10.4]);
    translate([x_min + (is_west ? 2.0 : 0.0), 16.5, 10.35])
        cube([x_len - 2.0, 1.8, 0.55]);

    // 12. Iconic Aquarium Station TRIPLE-VAULTED Aluminum Arch Ceiling Ribs!
    for (rx = [x_min + 8.75 : 17.5 : x_min + x_len - 4.0]) {
        intersection() {
            translate([rx - 1.2, -bore_w/2 - 0.5, 39.5])
                cube([2.4, bore_w + 1.0, 13.0]);
            translate([rx - 1.5, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(height = 3.0)
                        difference() {
                            polygon(points = [
                                [-bore_w/2 - 1.0, 39.0], [bore_w/2 + 1.0, 39.0],
                                [bore_w/2 + 1.0, 53.0], [-bore_w/2 - 1.0, 53.0]
                            ]);
                            polygon(points = concat(
                                [[-bore_w/2 + 1.8, 38.0], [bore_w/2 - 1.8, 38.0], [bore_w/2 - 1.8, 40.5]],
                                [for (a = [0 : 10 : 180])
                                    [(bore_w/2 - 1.8) * cos(a), 40.5 + (bore_h - 42.5) * sin(a)]],
                                [[-bore_w/2 + 1.8, 40.5]]
                            ));
                        }
        }
    }
    for (vy = [-12.5, 12.5]) {
        translate([x_min + (is_west ? 1.0 : 0.0), vy - 0.9, 47.6])
            cube([x_len - 1.0, 1.8, 2.2]);
    }

    // 13. Jun Kaneko "Currents" Ceramic Relief Tile Mural along Rear Subway Wall!
    panel_w = 24.0;
    num_panels = 6;
    px_start = is_west ? -156.0 : 12.0;
    for (i = [0 : num_panels - 1]) {
        px = px_start + i * panel_w;
        translate([px, 23.0, 10.4])
            cube([1.6, 1.3, 29.0]);
        if (i % 2 == 0) {
            for (sx = [3.2 : 3.2 : panel_w - 3.0]) {
                translate([px + sx, 23.1, 11.6])
                    cube([1.6, 1.2, 18.2]);
            }
        } else {
            for (sz = [12.4 : 2.8 : 28.8]) {
                translate([px + 2.4, 23.1, sz])
                    cube([panel_w - 3.6, 1.2, 1.4]);
            }
        }
    }
    translate([px_start + num_panels * panel_w, 23.0, 10.4])
        cube([1.6, 1.3, 29.0]);

    // 14. Raised MBTA Blue Line Horizontal Fascia Band & Embossed AQUARIUM Signage!
    translate([x_min + (is_west ? 4.0 : 0.0), 22.9, 31.0])
        cube([x_len - 4.0, 1.4, 5.2]);
    translate([is_west ? -86.0 : 86.0, 22.95, 33.6])
        rotate([90, 0, 0])
            linear_extrude(height = 0.75)
                text("AQUARIUM", size = 3.5, font = "DejaVu Sans:style=Bold",
                     halign = "center", valign = "center");
}

// Colorized preview wrapper for subway half (rich architectural colors + dark sunken stairwells!)
module aquarium_subway_half_colored(side="west") {
    is_west = (side == "west");
    x_min = is_west ? -podium_l/2 : 0.0;
    x_len = podium_l / 2;

    color(col_concrete)
        aquarium_subway_half_solid(side=side);

    // Red-brick Long Wharf plaza finish — CLEANLY CUT OUT around both concrete aprons & stairwell pits!
    color(col_brick_plz)
        difference() {
            translate([x_min + 0.2, podium_y0 + 8.0, deck_z - 0.12])
                cube([x_len - 0.4, podium_d - 9.0, 0.26]);
            if (is_west) {
                // Keep concrete apron around West Headhouse
                translate([wh_x0 - 14.0, spine_y - 38.0, deck_z - 1.0])
                    cube([wh_l + 20.0, 76.0, 2.0]);
            } else {
                // Cut out East Stair Pavilion sunken stairwell pit so NO red brick shows inside!
                translate([ep_pav_x0 - 2.0, spine_y - ep_pav_w_bot - 2.0, deck_z - 1.0])
                    cube([ep_pav_l + 4.0, ep_pav_w_bot + 4.0, 2.0]);
            }
        }

    // Concrete sidewalk curb & West Headhouse apron (cut cleanly around West stairwell pits + trench drain!)
    color(col_concrete) {
        translate([x_min + 0.2, podium_y0 + 0.2, deck_z - 0.05])
            cube([x_len - 0.4, 8.6, 0.28]);
        if (is_west) {
            difference() {
                translate([wh_x0 - 14.0, spine_y - 38.0, deck_z - 0.05])
                    cube([wh_l + 20.0, 76.0, 0.28]);
                // Open stairwell pits
                translate([wh_x0 + 12.0, spine_y - 28.5, deck_z - 1.0])
                    cube([wh_l - 16.5, 24.0, 2.0]);
                translate([wh_x0 + 12.0, spine_y + 4.5, deck_z - 1.0])
                    cube([wh_l - 16.5, 24.0, 2.0]);
                // Trench drain cutout
                translate([wh_x0 - 7.8, spine_y - 34.0, deck_z - 1.0])
                    cube([1.6, 68.0, 2.0]);
            }
        } else {
            // Concrete threshold apron around East Pavilion (cut around stairwell pit!)
            difference() {
                translate([ep_pav_x0 - 2.0, spine_y - ep_pav_w_bot - 2.0, deck_z - 0.05])
                    cube([ep_pav_l + 4.0, ep_pav_w_bot + 4.0, 0.26]);
                translate([ep_pav_x0 + 6.0, spine_y - ep_pav_w_bot + 3.0, deck_z - 1.0])
                    cube([ep_pav_l - 10.0, ep_pav_w_bot - 7.0, 2.0]);
            }
        }
    }

    // Dark recessed stainless trench drainage grate in front of West Headhouse doors!
    if (is_west) {
        color(col_charcoal)
            translate([wh_x0 - 7.8, spine_y - 34.0, deck_z - 0.10])
                cube([1.6, 68.0, 0.30]);
        color(col_alum_dark)
            for (gy = [spine_y - 33.0 : 2.2 : spine_y + 33.0]) {
                translate([wh_x0 - 7.65, gy, deck_z + 0.12])
                    cube([1.3, 0.75, 0.14]);
            }
    }

    // Dark Stairwell Pit Shadows + Crisp Stepped Concrete Risers (clearly visible through glass!)
    if (is_west) {
        for (sy_pit = [spine_y - 28.4, spine_y + 4.6]) {
            color(col_stair_pit)
                translate([wh_x0 + 12.1, sy_pit, deck_z - 6.95])
                    cube([wh_l - 16.7, 23.8, 0.2]);
            color(col_stair_step)
                sunken_stair_steps(wh_x0 + 13.0, sy_pit + 0.2, wh_l - 22.0, 23.4, depth=6.9, steps=7);
        }
    } else {
        color(col_stair_pit)
            translate([ep_pav_x0 + 6.1, spine_y - ep_pav_w_bot + 3.1, deck_z - 6.95])
                cube([ep_pav_l - 10.2, ep_pav_w_bot - 7.2, 0.2]);
        color(col_stair_step)
            sunken_stair_steps(ep_pav_x0 + 7.0, spine_y - ep_pav_w_bot + 3.3, ep_pav_l - 15.0, ep_pav_w_bot - 7.6, depth=6.9, steps=7);
    }

    // Platform yellow tactile safety edge, Blue Line stripe, Kaneko "Currents", LED glow
    color(col_yellow)
        translate([x_min + (is_west ? 2.0 : 0.0), 16.45, 10.35])
            cube([x_len - 2.0, 1.85, 0.6]);
    color(col_mbta_blue)
        translate([x_min + (is_west ? 4.0 : 0.0), 22.85, 31.0])
            cube([x_len - 4.0, 0.3, 5.2]);
    color(col_white)
        translate([is_west ? -86.0 : 86.0, 22.75, 33.6])
            rotate([90, 0, 0])
                linear_extrude(height = 0.65)
                    text("AQUARIUM", size = 3.5, font = "DejaVu Sans:style=Bold",
                         halign = "center", valign = "center");
    px_start = is_west ? -156.0 : 12.0;
    for (i = [0 : 5]) {
        px = px_start + i * 24.0;
        if (i % 2 == 0) {
            for (k = [0 : 5]) {
                color(k % 2 == 0 ? col_kaneko_1 : col_kaneko_3)
                    translate([px + 3.2 + k * 3.2, 23.02, 11.6])
                        cube([1.6, 0.35, 18.2]);
            }
        } else {
            for (k = [0 : 5]) {
                color(k % 2 == 0 ? col_kaneko_2 : col_kaneko_1)
                    translate([px + 2.4, 23.02, 12.4 + k * 2.8])
                        cube([20.4, 0.35, 1.4]);
            }
        }
    }
    color(col_glow)
        translate([x_min + 4.0, -3.6, 50.6])
            cube([x_len - 8.0, 7.2, 1.2]);
}

// =============================================================================
// 2A. MAIN WEST HEADHOUSE — SLOPED TRAPEZOIDAL BRUSHED-ALUMINUM PORTAL FRAME
//     (aquarium_headhouse_west_frame.stl — 86 x 68 x 36 mm = 1.89:1, Zero-Support!)
//     FIXES:
//       - Widened 68 x 36 mm (1.89:1) aspect ratio + slim 3.4 mm outer portal fascia
//       - Slim 1.4 mm rafters & mullions + 2-wide airy front transoms (1 vert + 1 horiz)
//       - ZERO raised threshold sill beams across doorways (clean Z=0 threshold!)
//       - 3.4 mm recessed door vestibules + slim 1.2 mm door stiles + waist-height
//         push-bar mid-rails (Z=10.5..13.0 w/ 0.6 mm push bar) + triangular sidelights!
// =============================================================================
function wh_roof_z(x) = wh_h_front - (wh_h_front - wh_h_rear) * (x / wh_l);
function wh_half_w(z) = wh_w_bot / 2 - z * cant_tan;

module wh_outer_trapezoid_solid(x0=0, x1=wh_l, inset=0.0, z_bot=0.0) {
    h0 = wh_roof_z(x0) - inset;
    h1 = wh_roof_z(x1) - inset;
    hull() {
        translate([x0, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = 0.2)
                    polygon(points = [
                        [-(wh_half_w(z_bot) - inset), z_bot],
                        [ (wh_half_w(z_bot) - inset), z_bot],
                        [ (wh_half_w(h0)    - inset), h0],
                        [-(wh_half_w(h0)    - inset), h0]
                    ]);
        translate([x1 - 0.2, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = 0.2)
                    polygon(points = [
                        [-(wh_half_w(z_bot) - inset), z_bot],
                        [ (wh_half_w(z_bot) - inset), z_bot],
                        [ (wh_half_w(h1)    - inset), h1],
                        [-(wh_half_w(h1)    - inset), h1]
                    ]);
    }
}

// Separate outer brushed-silver cladding vs inner charcoal steel frame for ultra-crisp renders!
module wh_outer_portal_shell() {
    spine_gap = spine_t + 0.5; // 6.7 mm clear straddle channel
    difference() {
        union() {
            // 1. Sleek Front 12-deg Battered Brushed-Silver Portal Surround (3.4 mm fascia width x 3.6 mm deep!)
            difference() {
                wh_outer_trapezoid_solid(0.0, 3.6, inset=0.0, z_bot=0.0);
                wh_outer_trapezoid_solid(-0.5, 4.2, inset=3.4, z_bot=-1.0);
            }
            // 2. Outer Side Wall Top Eave Rails & Bottom Curbs (bright anodized silver trim!)
            difference() {
                wh_outer_trapezoid_solid(0.0, wh_l, inset=0.0, z_bot=0.0);
                wh_outer_trapezoid_solid(-1.0, wh_l + 1.0, inset=2.2, z_bot=-1.0);
            }
            // 3. Outer Side Base Curbs (ONLY along outer canted walls, NEVER crossing front doors!)
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? wh_w_bot/2 - 2.8 : -wh_w_bot/2, 0])
                    cube([wh_l, 2.8, 2.2]);
            }
            // Rear base tie-beam across both bays (leaves central spine channel clear)
            for (sy = [-1, 1]) {
                translate([wh_l - 2.4, sy > 0 ? spine_gap/2 : -wh_w_bot/2, 0])
                    cube([2.4, wh_w_bot/2 - spine_gap/2, 2.2]);
            }
        }

        // Cut crisp 5-bay window & skylight openings (leaving slim 1.4 mm silver outer mullions!)
        bay_n = 5;
        bay_pitch = (wh_l - 6.0) / bay_n; // 16.0 mm pitch
        for (i = [0 : bay_n - 1]) {
            bx0 = 3.6 + i * bay_pitch + 0.7;
            bx1 = 3.6 + (i + 1) * bay_pitch - 0.7;
            // Side wall openings (slim 1.4 mm horizontal mid-transom at Z = 13.8..15.2!)
            for (z_band = [[2.2, 13.8], [15.2, 33.4]]) {
                hull() {
                    translate([bx0, -wh_w_bot/2 - 2.0, z_band[0]])
                        cube([bx1 - bx0, wh_w_bot + 4.0, min(z_band[1], wh_roof_z(bx0) - 2.2) - z_band[0]]);
                    translate([bx1 - 0.1, -wh_w_bot/2 - 2.0, z_band[0]])
                        cube([0.1, wh_w_bot + 4.0, max(0.5, min(z_band[1], wh_roof_z(bx1) - 2.2) - z_band[0])]);
                }
            }
            // Skylight roof openings
            for (sy = [-1, 1]) {
                y_in  = spine_gap/2 + 2.0;
                y_out = wh_half_w(wh_h_front) - 1.8;
                translate([bx0, sy > 0 ? y_in : -y_out, wh_h_rear - 6.0])
                    cube([bx1 - bx0, y_out - y_in, 24.0]);
            }
        }
        // Central Brick Spine straddle slot
        translate([-1.0, -spine_gap/2, -1.0])
            cube([wh_l + 2.0, spine_gap, wh_h_front + 6.0]);
    }
}

module wh_inner_dark_steel_frame() {
    // Dark charcoal/gunmetal interior structural rafters, purlins, transom grid, & door perimeter jambs!
    // ZERO raised doorway threshold sills (doorways terminate cleanly at Z = 0!)
    spine_gap = spine_t + 0.5;
    bay_n = 5;
    bay_pitch = (wh_l - 6.0) / bay_n;

    union() {
        // 1. Longitudinal Ridge Beams flanking Central Brick Spine (slim 1.5 mm)
        for (sy = [-1, 1]) {
            hull() {
                translate([1.8, sy * (spine_gap/2 + 0.75) - 0.75, wh_h_front - 2.8]) cube([0.4, 1.5, 2.6]);
                translate([wh_l - 0.4, sy * (spine_gap/2 + 0.75) - 0.75, wh_h_rear - 2.8]) cube([0.4, 1.5, 2.6]);
            }
        }
        // 2. Slim 1.4 mm Longitudinal Skylight Purlins (2 per bay)
        for (sy = [-1, 1]) {
            for (frac = [0.35, 0.68]) {
                y_f = sy * (spine_gap/2 + 1.5 + frac * (wh_half_w(wh_h_front) - spine_gap/2 - 3.0));
                y_r = sy * (spine_gap/2 + 1.5 + frac * (wh_half_w(wh_h_rear)  - spine_gap/2 - 3.0));
                hull() {
                    translate([2.0, y_f - 0.7, wh_h_front - 2.1]) cube([0.4, 1.4, 1.8]);
                    translate([wh_l - 1.4, y_r - 0.7, wh_h_rear - 2.1]) cube([0.4, 1.4, 1.8]);
                }
            }
        }
        // 3. Recessed Interior Dark-Steel Transverse Rafters (1.4 mm slim!)
        for (i = [1 : bay_n - 1]) {
            rx = 3.6 + i * bay_pitch;
            rz = wh_roof_z(rx);
            for (sy = [-1, 1]) {
                // Roof rafter span
                translate([rx - 0.7, sy > 0 ? spine_gap/2 + 0.4 : -(wh_half_w(rz) - 1.6), rz - 2.6])
                    cube([1.4, wh_half_w(rz) - spine_gap/2 - 2.0, 1.4]);
            }
        }

        // 4. Twin Recessed Double-Door Entry Vestibules (X = door_recess = 3.4 mm!)
        //    Outer vertical jamb at Y = ±23.6 -> leaves crisp open triangular sidelight to ±34.0!
        //    ZERO bottom threshold bar across doorway!
        for (sy = [-1, 1]) {
            bay_y_in  = sy * (spine_gap/2 + 0.35); // ±3.70
            bay_y_out = sy * 23.8;                 // ±23.80 (wide 20.1 mm bay!)
            y_lo = min(bay_y_in, bay_y_out);
            y_hi = max(bay_y_in, bay_y_out);
            bw   = y_hi - y_lo;                    // 20.1 mm

            // Vertical perimeter door jambs extending straight to Z = 0! (Slim 1.4 mm)
            translate([door_recess, y_lo, 0]) cube([1.8, 1.4, 33.4]);
            translate([door_recess, y_hi - 1.4, 0]) cube([1.8, 1.4, 33.4]);

            // Subtle side-cheek horizontal transom mullion inside triangular sidelight (Z = 20.4)
            y_tri_out = sy * (wh_half_w(20.4) - 2.0);
            y_tri_lo = min(bay_y_out, y_tri_out);
            y_tri_hi = max(bay_y_out, y_tri_out);
            translate([door_recess, y_tri_lo, 20.4])
                cube([1.5, y_tri_hi - y_tri_lo, 1.3]);

            // Door Header Transom Beam (Z = 20.4 .. 22.0) + Sign Mounting Brackets!
            translate([door_recess - 0.4, y_lo, 20.4]) cube([2.2, bw, 1.6]);
            // Two slim horizontal top brackets supporting the sign box from the transom!
            for (bx_frac = [0.22, 0.78]) {
                translate([door_recess - 1.8, y_lo + bw * bx_frac - 0.6, 25.4])
                    cube([2.4, 1.2, 0.9]);
            }

            // AIRY 2-WIDE FRONT TRANSOM ABOVE SIGN (1 central vertical mullion + 1 horizontal bar!)
            translate([door_recess, y_lo, 29.4]) cube([1.6, bw, 1.3]); // Horizontal mid-transom bar
            translate([door_recess, (y_lo + y_hi)/2 - 0.65, 25.6]) cube([1.6, 1.3, 8.0]); // 1 central vertical mullion!
        }

        // 5. Rear End-Wall Dark-Steel Mullions
        for (sy = [-1, 1]) {
            y_lo = (sy < 0) ? -(wh_half_w(wh_h_rear) - 1.4) : (spine_gap/2 + 0.3);
            bw = wh_half_w(wh_h_rear) - 1.4 - (spine_gap/2 + 0.3);
            translate([wh_l - 2.0, y_lo, 12.0]) cube([1.6, bw, 1.3]);
            translate([wh_l - 2.0, y_lo + bw/2 - 0.65, 0]) cube([1.6, 1.3, wh_h_rear - 1.5]);
        }
    }
}

module wh_door_leaves_silver() {
    // Crisp recessed brushed-silver double-door leaves (slim 1.2 mm stiles + 2.6 mm push-bar rail!)
    // ZERO bottom threshold sill — doors terminate cleanly just above Z = 0!
    spine_gap = spine_t + 0.5;
    for (sy = [-1, 1]) {
        bay_y_in  = sy * (spine_gap/2 + 0.35);
        bay_y_out = sy * 23.8;
        y_lo = min(bay_y_in, bay_y_out) + 1.4;
        y_hi = max(bay_y_in, bay_y_out) - 1.4;
        bw   = y_hi - y_lo; // 17.3 mm clear double-door opening
        ymid = (y_lo + y_hi) / 2;

        // Slim 1.2 mm double-door vertical stiles (left leaf + right leaf meeting at center!)
        translate([door_recess + 0.2, y_lo, 0]) cube([1.4, 1.2, 20.4]);
        translate([door_recess + 0.2, ymid - 1.3, 0]) cube([1.4, 1.15, 20.4]);
        translate([door_recess + 0.2, ymid + 0.15, 0]) cube([1.4, 1.15, 20.4]);
        translate([door_recess + 0.2, y_hi - 1.2, 0]) cube([1.4, 1.2, 20.4]);

        // Door top rails (Z = 19.2 .. 20.4)
        translate([door_recess + 0.2, y_lo, 19.2]) cube([1.4, bw, 1.2]);

        // Waist-height horizontal push-bar mid-rails (Z = 10.4 .. 13.0 -> 2.6 mm tall!)
        translate([door_recess + 0.2, y_lo, 10.4]) cube([1.4, bw, 2.6]);
        // Crisp 0.6 mm raised brushed-stainless horizontal push-bar across each door leaf!
        translate([door_recess - 0.35, y_lo + 1.0, 11.4]) cube([0.6, bw/2 - 2.2, 0.7]);
        translate([door_recess - 0.35, ymid + 1.2, 11.4]) cube([0.6, bw/2 - 2.2, 0.7]);
    }
}

module aquarium_headhouse_west_frame() {
    // Complete manifold STL combining outer portal + inner mullions + slim double doors!
    union() {
        wh_outer_portal_shell();
        wh_inner_dark_steel_frame();
        wh_door_leaves_silver();
    }
}

module aquarium_headhouse_west_frame_colored() {
    color(col_aluminum) wh_outer_portal_shell();
    color(col_charcoal) wh_inner_dark_steel_frame();
    color(col_stainless) wh_door_leaves_silver();
}

// =============================================================================
// 2B. MAIN WEST HEADHOUSE — SLIM CENTRAL RED-BRICK FIN SPINE + LANDSCAPE LED SIGN
//     (aquarium_headhouse_brick_spine.stl — Zero-Support!)
//     FIXES:
//       - Slim 6.2 mm brick spine recessed 1.8 mm behind front portal plane
//       - Flush-profile metal coping cap (+0.35 mm lip, 1.4 mm thick)
//       - Crisp 0.5 x 0.5 mm vertical architectural reveal grooves near front nose
//       - REAL cantilevered LANDSCAPE digital LED display mounted on LEFT (+Y)
//         vertical face projecting forward 10.8 mm w/ fluted silver vertical front bezel!
//         (Printed flat beside brick spine on STL plate w/ snap-fit tenon = ZERO SUPPORTS!)
// =============================================================================
module landscape_led_display_solid(with_tenon=true) {
    // Local origin: rear mounting edge at X=0, inner brick face at Y=0, bottom at Z=0
    // Projects forward in -X by 10.8 mm (total length 14.5 mm along X), thickness 2.5 mm (+Y), height 9.5 mm (+Z)!
    disp_l = 14.5;
    disp_t = 2.5;
    disp_h = 9.5;
    union() {
        // Main landscape rectangular housing
        translate([-10.8, 0, 0])
            cube([disp_l, disp_t, disp_h]);
        // 1.0 mm Fluted Silver Vertical Front Bezel at -X nose!
        difference() {
            translate([-11.7, -0.15, -0.15])
                cube([1.0, disp_t + 0.3, disp_h + 0.3]);
            // Crisp vertical fluting grooves on front nose face
            for (fz = [1.0 : 1.5 : disp_h - 1.0]) {
                translate([-11.9, -0.25, fz])
                    cube([0.45, disp_t + 0.5, 0.45]);
            }
        }
        // Snap-fit mounting tenon into brick spine left face (+Y)
        if (with_tenon) {
            translate([-0.2, -2.0, 2.0])
                cube([3.4, 2.2, 5.5]);
        }
    }
}

module landscape_led_display_colored() {
    disp_l = 14.5;
    disp_t = 2.5;
    disp_h = 9.5;
    // Matte dark charcoal housing + display screen faces
    color(col_black)
        translate([-10.8, 0, 0])
            cube([disp_l, disp_t, disp_h]);
    // Subtle dark screen inner frame & warm amber horizon stripe (matching photo 1!)
    color([0.18, 0.14, 0.12])
        translate([-10.2, -0.06, 0.8])
            cube([disp_l - 1.4, disp_t + 0.12, disp_h - 1.6]);
    color([0.62, 0.40, 0.24])
        translate([-9.8, -0.08, 3.8])
            cube([disp_l - 2.2, disp_t + 0.16, 1.4]);
    // 1.0 mm Brushed-Silver Fluted Vertical Front Bezel (unmistakable photo 1 feature!)
    color(col_aluminum)
        difference() {
            translate([-11.7, -0.15, -0.15])
                cube([1.0, disp_t + 0.3, disp_h + 0.3]);
            for (fz = [1.0 : 1.5 : disp_h - 1.0]) {
                translate([-11.9, -0.25, fz])
                    cube([0.45, disp_t + 0.5, 0.45]);
            }
        }
}

module aquarium_headhouse_brick_spine_blade() {
    spine_l   = wh_l + 2.4;  // 88.4 mm (starts at wh_x0 + 1.8 recessed!)
    h_front   = 41.2;        // Rises +5.2 mm above 36 mm front silver portal!
    h_rear    = 52.8;        // Ramps dramatically upward above rear skylight!

    union() {
        difference() {
            // Main slim 6.2 mm upward-ramping trapezoidal red-brick fin blade
            translate([0, -spine_t/2, 0])
                rotate([90, 0, 0])
                    translate([0, 0, -spine_t])
                        linear_extrude(height = spine_t)
                            polygon(points = [
                                [0, 0], [spine_l, 0], [spine_l, h_rear], [0, h_front]
                            ]);

            // Subtle horizontal brick course grooves on both sides (0.35 mm deep)
            for (bz = [4.0 : 3.8 : h_rear - 2.0]) {
                for (sy = [-1, 1]) {
                    translate([-0.5, sy > 0 ? spine_t/2 - 0.35 : -spine_t/2 - 0.15, bz])
                        cube([spine_l + 1.0, 0.5, 0.4]);
                }
            }
            // Crisp vertical architectural reveal grooves (0.5 mm wide x 0.5 mm deep) near front edge!
            for (vx = [2.2, 4.4]) {
                for (sy = [-1, 1]) {
                    translate([vx, sy > 0 ? spine_t/2 - 0.5 : -spine_t/2 - 0.1, 1.0])
                        cube([0.5, 0.6, h_front - 2.0]);
                }
            }
            // Vertical fluted grooves on front nose pier (0.5 x 0.5 mm)
            for (vy = [-1.6, 0.0, 1.6]) {
                translate([-0.15, vy - 0.25, 21.0])
                    cube([0.65, 0.5, h_front - 22.0]);
            }
            // Recessed mortise socket on LEFT (+Y) vertical face for snap-in landscape LED display!
            translate([-0.4, spine_t/2 - 2.2, 29.0])
                cube([3.8, 2.5, 5.9]);
        }

        // Flush-Profile Metal Coping Cap (max +0.35 mm overhang per side, 1.4 mm thick!)
        hull() {
            translate([-0.2, -(spine_t/2 + 0.35), h_front - 0.6]) cube([0.5, spine_t + 0.7, 1.4]);
            translate([spine_l - 0.3, -(spine_t/2 + 0.35), h_rear - 0.6]) cube([0.5, spine_t + 0.7, 1.4]);
        }
    }
}

module aquarium_headhouse_brick_spine(layout="print_plate") {
    if (layout == "print_plate") {
        // Print brick spine upright + landscape LED display flat on Z=0 right beside it -> ZERO SUPPORTS!
        aquarium_headhouse_brick_spine_blade();
        translate([16.0, 12.0, 0])
            rotate([90, 0, 0])
                translate([0, 0, -2.5])
                    landscape_led_display_solid(with_tenon = true);
    } else {
        aquarium_headhouse_brick_spine_blade();
        // Installed cleanly on LEFT (+Y) vertical face above left AQUARIUM sign!
        translate([0, spine_t/2 - 0.05, 27.2])
            landscape_led_display_solid(with_tenon = true);
    }
}

module aquarium_headhouse_brick_spine_colored() {
    color(col_brick_wall)
        aquarium_headhouse_brick_spine_blade();
    // Flush-profile anodized aluminum coping cap
    color(col_alum_dark)
        hull() {
            translate([-0.22, -(spine_t/2 + 0.37), 40.6]) cube([0.55, spine_t + 0.74, 1.45]);
            translate([wh_l + 2.1, -(spine_t/2 + 0.37), 52.2]) cube([0.55, spine_t + 0.74, 1.45]);
        }
    // Cantilevered landscape digital LED display on LEFT (+Y) face!
    translate([0, spine_t/2 - 0.05, 27.2])
        landscape_led_display_colored();
}

// =============================================================================
// 2C. MBTA BLUE LINE "AQUARIUM / TO TRAINS" BEZELED SIGN BOXES
//     (aquarium_blue_signs.stl — print flat on Z=0 for crisp M600 Blue/White swap!)
//     FIXES:
//       - 1.0 mm dark charcoal/black bezel housing (2.0 mm deep)
//       - AQUARIUM text scaled ~15% smaller (size=1.42) w/ generous royal-blue margins
//       - Crisp geometric left arrow (<-) before ELEVATOR on left sign!
// =============================================================================
module left_arrow_2d(sz=0.9) {
    // Razor-sharp geometric left arrow polygon (font-independent!)
    polygon(points = [
        [-sz*1.1, 0],
        [-sz*0.35, sz*0.55],
        [-sz*0.35, sz*0.20],
        [ sz*0.95, sz*0.20],
        [ sz*0.95, -sz*0.20],
        [-sz*0.35, -sz*0.20],
        [-sz*0.35, -sz*0.55]
    ]);
}

module sign_bar_single(w=19.2, h=5.0, t=2.0, top_txt="AQUARIUM", bot_txt="TO TRAINS", has_arrow=false) {
    // Lies flat in X-Y plane (Z = 0 .. t + 0.55) w/ 1.0 mm outer bezel frame!
    bz = 0.65; // Crisp outer bezel lip
    union() {
        // Outer dark bezel housing
        difference() {
            cube([w, h, t]);
            translate([bz, bz, t - 0.45])
                cube([w - 2*bz, h - 2*bz, 0.55]);
        }
        // Inner sign face plate
        translate([bz - 0.05, bz - 0.05, 0])
            cube([w - 2*bz + 0.1, h - 2*bz + 0.1, t - 0.35]);
        // Upper Blue-band raised bold lettering (generous horizontal margins!)
        translate([w/2, h * 0.64, t - 0.40])
            linear_extrude(height = 0.65)
                text(top_txt, size = 1.42, font = "DejaVu Sans:style=Bold",
                     halign = "center", valign = "center");
        // Lower white-band raised strip & sub-text
        translate([bz + 0.1, bz + 0.05, t - 0.40])
            cube([w - 2*bz - 0.2, (h - 2*bz) * 0.38, 0.25]);
        if (has_arrow) {
            translate([bz + 1.5, h * 0.26, t - 0.20])
                linear_extrude(height = 0.35)
                    left_arrow_2d(0.75);
            translate([w/2 + 0.9, h * 0.26, t - 0.20])
                linear_extrude(height = 0.35)
                    text(bot_txt, size = 0.68, font = "DejaVu Sans:style=Bold",
                         halign = "center", valign = "center");
        } else {
            translate([w/2, h * 0.26, t - 0.20])
                linear_extrude(height = 0.35)
                    text(bot_txt, size = 0.72, font = "DejaVu Sans:style=Bold",
                         halign = "center", valign = "center");
        }
    }
}

module sign_bar_colored(w=19.2, h=5.0, t=2.0, top_txt="AQUARIUM", bot_txt="TO TRAINS", has_arrow=false) {
    bz = 0.65;
    // 1.0 mm Dark Charcoal/Black Bezel Housing (2.0 mm deep!)
    color(col_charcoal)
        difference() {
            cube([w, h, t]);
            translate([bz, bz, t - 0.40])
                cube([w - 2*bz, h - 2*bz, 0.55]);
        }
    // Upper MBTA Royal Blue fascia half (generous margins!)
    color(col_mbta_blue)
        translate([bz, bz + (h - 2*bz) * 0.38, t - 0.42])
            cube([w - 2*bz, (h - 2*bz) * 0.62, 0.35]);
    // Lower Crisp White half
    color(col_white)
        translate([bz, bz, t - 0.42])
            cube([w - 2*bz, (h - 2*bz) * 0.38, 0.38]);
    // Crisp White AQUARIUM text (~15% smaller -> generous blue margins, zero clipping!)
    color(col_white)
        translate([w/2, bz + (h - 2*bz) * 0.69, t - 0.12])
            linear_extrude(height = 0.42)
                text(top_txt, size = 1.42, font = "DejaVu Sans:style=Bold",
                     halign = "center", valign = "center");
    // Dark sub-text (+ crisp geometric left arrow before ELEVATOR!)
    color(col_black) {
        if (has_arrow) {
            translate([bz + 1.5, bz + (h - 2*bz) * 0.19, t - 0.08])
                linear_extrude(height = 0.32)
                    left_arrow_2d(0.75);
            translate([w/2 + 0.9, bz + (h - 2*bz) * 0.19, t - 0.08])
                linear_extrude(height = 0.32)
                    text(bot_txt, size = 0.68, font = "DejaVu Sans:style=Bold",
                         halign = "center", valign = "center");
        } else {
            translate([w/2, bz + (h - 2*bz) * 0.19, t - 0.08])
                linear_extrude(height = 0.32)
                    text(bot_txt, size = 0.72, font = "DejaVu Sans:style=Bold",
                         halign = "center", valign = "center");
        }
    }
}

module aquarium_blue_signs(layout="print_plate") {
    if (layout == "print_plate") {
        // Neat single-plate layout on Z = 0
        translate([0,  0, 0]) sign_bar_single(19.2, 5.0, 2.0, "AQUARIUM", "ELEVATOR   TO TRAINS", has_arrow=true);
        translate([23, 0, 0]) sign_bar_single(19.2, 5.0, 2.0, "AQUARIUM", "TO TRAINS", has_arrow=false);
        translate([46, 0, 0]) sign_bar_single(16.0, 4.4, 2.0, "AQUARIUM", "EXIT", has_arrow=false);
        translate([0, 10, 0]) sign_bar_single(34.0, 5.2, 1.8, "AQUARIUM", "BLUE LINE", has_arrow=false);
        translate([38,10, 0]) sign_bar_single(34.0, 5.2, 1.8, "AQUARIUM", "BLUE LINE", has_arrow=false);
    } else {
        // Installed inside recessed West Headhouse vestibules (X = wh_x0 + 3.2, centered inside 20.1 mm bays!)
        // Left Bay (+Y side: Y = spine_y + 4.15 .. spine_y + 23.35)
        translate([wh_x0 + 3.2, spine_y + 23.35, deck_z + 21.4])
            rotate([90, 0, -90])
                sign_bar_colored(19.2, 5.0, 2.0, "AQUARIUM", "ELEVATOR   TO TRAINS", has_arrow=true);
        // Right Bay (-Y side: Y = spine_y - 23.35 .. spine_y - 4.15)
        translate([wh_x0 + 3.2, spine_y - 4.15, deck_z + 21.4])
            rotate([90, 0, -90])
                sign_bar_colored(19.2, 5.0, 2.0, "AQUARIUM", "TO TRAINS", has_arrow=false);
        // East Pavilion Sign (Y = spine_y - 21.4 .. spine_y - 5.4, facing -X)
        translate([ep_pav_x0 + 1.2, spine_y - 5.4, deck_z + 20.2])
            rotate([90, 0, -90])
                sign_bar_colored(16.0, 4.4, 2.0, "AQUARIUM", "EXIT", has_arrow=false);
    }
}

// =============================================================================
// 3. EAST SLOPED EXIT PAVILION + OVERHEAD ALUMINUM TRUSS + GLAZED ELEVATOR TOWER
//    + REFINED (T) LOLLIPOP PYLON (8.0 mm OD) & SMOOTH $fn=36 LONG WHARF BOLLARDS
//    (aquarium_headhouse_east_and_elevator.stl — <= 176 mm, Zero-Support!)
// =============================================================================
module mbta_t_lollipop_pylon() {
    // Refined scale: 8.0 mm OD roundel disc (~28% smaller than v1!) + slender 1.6 mm pole
    union() {
        cylinder(d = 3.4, h = 1.6, $fn = 24);
        cylinder(d = 1.6, h = 18.8, $fn = 20);
        translate([0, 0, 21.8])
            rotate([0, 90, 0]) {
                cylinder(d = 8.0, h = 2.0, center = true, $fn = 36);
                for (sx = [-1, 1]) {
                    translate([0, 0, sx * 0.95])
                        rotate([0, 0, 90]) {
                            translate([0, 1.4, 0]) cube([4.2, 1.2, 0.5], center = true);
                            translate([0, -0.5, 0]) cube([1.35, 3.8, 0.5], center = true);
                        }
                }
            }
    }
}

module mbta_t_lollipop_colored() {
    color(col_black) {
        cylinder(d = 3.4, h = 1.6, $fn = 24);
        cylinder(d = 1.6, h = 18.8, $fn = 20);
        translate([0, 0, 21.8])
            rotate([0, 90, 0])
                difference() {
                    cylinder(d = 8.0, h = 2.0, center = true, $fn = 36);
                    cylinder(d = 6.4, h = 2.4, center = true, $fn = 36);
                }
    }
    color(col_white)
        translate([0, 0, 21.8])
            rotate([0, 90, 0])
                cylinder(d = 6.5, h = 1.7, center = true, $fn = 36);
    color(col_black)
        translate([0, 0, 21.8])
            rotate([0, 90, 0])
                for (sx = [-1, 1]) {
                    translate([0, 0, sx * 0.88])
                        rotate([0, 0, 90]) {
                            translate([0, 1.4, 0]) cube([4.2, 1.2, 0.45], center = true);
                            translate([0, -0.5, 0]) cube([1.35, 3.8, 0.45], center = true);
                        }
                }
}

module long_wharf_bollard() {
    // Smooth $fn=36 Boston domed concrete/granite security bollard!
    union() {
        cylinder(d1 = 4.6, d2 = 4.1, h = 8.4, $fn = 36);
        translate([0, 0, 8.4]) sphere(d = 4.1, $fn = 36);
    }
}

module east_overhead_truss_solid() {
    span = truss_x1 - truss_x0; // 73.0 mm
    union() {
        translate([truss_x0, spine_y - 1.4, truss_z + 2.8]) cube([span + 2.0, 2.8, 1.9]);
        translate([truss_x0, spine_y - 1.2, truss_z - 1.1]) cube([span + 2.0, 2.4, 1.6]);
        for (tx = [truss_x0 + 4.0 : 11.0 : truss_x1 - 4.0]) {
            translate([tx - 0.65, spine_y - 1.0, truss_z])
                cube([1.3, 2.0, 3.4]);
            hull() {
                translate([tx, spine_y - 0.9, truss_z]) cube([0.9, 1.8, 0.9]);
                translate([tx + 9.5, spine_y - 0.9, truss_z + 2.8]) cube([0.9, 1.8, 0.9]);
            }
        }
        // 3 Slender Structural Support Columns + Self-Supporting 45-deg V-Knee Braces!
        for (cx = [-20.0, 2.0, 20.0]) {
            translate([cx - 2.0, spine_y - 2.0, 0]) cube([4.0, 4.0, 1.6]);
            translate([cx - 1.2, spine_y - 1.2, 0]) cube([2.4, 2.4, truss_z + 3.6]);
            for (sx = [-1, 1]) {
                hull() {
                    translate([cx - 0.9, spine_y - 1.0, truss_z - 7.0]) cube([1.8, 2.0, 1.6]);
                    translate([cx + sx * 7.2 - 0.9, spine_y - 1.0, truss_z - 0.9]) cube([1.8, 2.0, 1.6]);
                }
            }
        }
        hull() {
            translate([-20.0 - 0.9, spine_y - 1.0, truss_z - 13.5]) cube([1.8, 2.0, 1.8]);
            translate([truss_x0 + 1.0, spine_y - 1.0, truss_z - 0.9]) cube([2.0, 2.0, 2.0]);
        }
    }
}

module east_brick_spine_solid() {
    // Slim 6.0 mm East brick spine wall + flush-profile metal coping cap!
    h_w = 39.5;
    h_e = 33.8;
    union() {
        difference() {
            translate([ep_x0, spine_y - 3.0, 0])
                rotate([90, 0, 0])
                    translate([0, 0, -6.0])
                        linear_extrude(height = 6.0)
                            polygon(points = [
                                [0, 0], [ep_l, 0], [ep_l, h_e], [0, h_w]
                            ]);
            for (bz = [4.0 : 3.8 : h_w - 2.0]) {
                for (sy = [-1, 1]) {
                    translate([ep_x0 - 0.5, spine_y + (sy > 0 ? 2.65 : -3.15), bz])
                        cube([ep_l + 1.0, 0.5, 0.4]);
                }
            }
        }
        // Flush coping cap (+0.35 mm lip)
        hull() {
            translate([ep_x0 - 0.25, spine_y - 3.35, h_w - 0.6]) cube([0.6, 6.7, 1.3]);
            translate([ep_x0 + ep_l - 0.35, spine_y - 3.35, h_e - 0.6]) cube([0.6, 6.7, 1.3]);
        }
    }
}

function ep_z(lx) = ep_pav_h_w - (ep_pav_h_w - ep_pav_h_e) * (lx / ep_pav_l);

module ep_prism(x0, x1, inset=0.0, z_bot=0.0) {
    h0 = ep_z(x0) - inset;
    h1 = ep_z(x1) - inset;
    y_n = spine_y - 2.6;
    y_s_bot = spine_y - 3.0 - ep_pav_w_bot + inset;
    hull() {
        translate([ep_pav_x0 + x0, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = 0.2)
                    polygon(points = [
                        [y_s_bot, z_bot],
                        [y_n, z_bot],
                        [y_n, h0],
                        [y_s_bot + h0 * cant_tan, h0]
                    ]);
        translate([ep_pav_x0 + x1 - 0.2, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = 0.2)
                    polygon(points = [
                        [y_s_bot, z_bot],
                        [y_n, z_bot],
                        [y_n, h1],
                        [y_s_bot + h1 * cant_tan, h1]
                    ]);
    }
}

module east_sloped_pavilion_outer() {
    // Bright brushed-silver outer shell of East Sloped Stair Pavilion — ZERO doorway threshold sill!
    difference() {
        union() {
            difference() {
                ep_prism(0, ep_pav_l, inset=0.0, z_bot=0.0);
                ep_prism(-1.0, ep_pav_l + 1.0, inset=2.2, z_bot=-1.0);
            }
            // Side wall curb (strictly on South canted wall, NEVER crossing West exit opening!)
            translate([ep_pav_x0, spine_y - 3.0 - ep_pav_w_bot, 0])
                cube([ep_pav_l, 2.8, 2.2]);
        }
        // Cut 5 slim-mullioned skylight & sloped South wall window bays (1.4 mm rafters!)
        bay_n = 5;
        pitch = (ep_pav_l - 5.0) / bay_n;
        for (i = [0 : bay_n - 1]) {
            bx0 = ep_pav_x0 + 2.5 + i * pitch + 0.7;
            bx1 = ep_pav_x0 + 2.5 + (i + 1) * pitch - 0.7;
            for (zb = [[2.4, 11.4], [12.8, 24.8]]) {
                translate([bx0, spine_y - 3.0 - ep_pav_w_bot - 3.0, zb[0]])
                    cube([bx1 - bx0, 14.0, min(zb[1], ep_z(bx1 - ep_pav_x0) - 2.2) - zb[0]]);
            }
            translate([bx0, spine_y - 23.0, ep_pav_h_e - 4.0])
                cube([bx1 - bx0, 18.0, 18.0]);
        }
        // Clean full-height West exit opening terminating cleanly at Z = 0!
        translate([ep_pav_x0 - 1.0, spine_y - 22.0, -0.5])
            cube([4.0, 18.0, 20.5]);
    }
}

module east_sloped_pavilion_inner() {
    // Dark charcoal inner skylight purlin & doorway jambs (terminates cleanly at Z=0!)
    union() {
        hull() {
            translate([ep_pav_x0 + 1.0, spine_y - 15.0, ep_pav_h_w - 2.0]) cube([0.4, 1.4, 1.8]);
            translate([ep_pav_x0 + ep_pav_l - 1.4, spine_y - 15.5, ep_pav_h_e - 2.0]) cube([0.4, 1.4, 1.8]);
        }
        // Clean West exit vertical jambs & header (ZERO threshold beam at Z=0!)
        translate([ep_pav_x0 + 0.4, spine_y - 22.2, 0]) cube([1.8, 1.4, 24.5]);
        translate([ep_pav_x0 + 0.4, spine_y - 22.2, 19.8]) cube([1.8, 19.6, 1.6]);
    }
}

module east_sloped_pavilion_solid() {
    union() {
        east_sloped_pavilion_outer();
        east_sloped_pavilion_inner();
    }
}

module east_elevator_tower_outer() {
    y0 = spine_y + 2.6;
    d  = elev_d + 0.5;
    t  = 2.2;
    union() {
        difference() {
            translate([elev_x0, y0, 0])
                cube([elev_w, d, elev_h]);
            translate([elev_x0 + t, y0 + t, -1.0])
                cube([elev_w - 2*t, d - 2*t, elev_h - 1.5]);
            for (z_tier = [2.6, 14.2, 25.8]) {
                h_tier = 10.2;
                for (kx = [0, 1]) {
                    translate([elev_x0 + 2.6 + kx * 15.2, y0 + d - 4.0, z_tier])
                        cube([13.6, 6.0, h_tier]);
                }
                for (ky = [0, 1]) {
                    translate([elev_x0 - 2.0, y0 + 2.6 + ky * 13.2, z_tier])
                        cube([elev_w + 4.0, 11.8, h_tier]);
                }
            }
        }
        // Overhanging flat brushed-aluminum elevator roof canopy (beveled underside = zero support!)
        hull() {
            translate([elev_x0, y0, elev_h - 1.4])
                cube([elev_w, d, 1.4]);
            translate([elev_x0 - 1.2, y0 - 0.6, elev_h])
                cube([elev_w + 2.4, d + 1.8, 2.2]);
        }
    }
}

module east_elevator_tower_inner() {
    y0 = spine_y + 2.6;
    union() {
        for (gx = [elev_x0 + 9.0, elev_x0 + elev_w - 11.0]) {
            translate([gx, y0 + 8.0, 0])
                cube([1.8, 1.8, elev_h - 1.0]);
        }
        translate([elev_x0 + 9.0, y0 + 8.0, 0])
            cube([elev_w - 18.0, 13.5, 16.0]);
    }
}

module east_elevator_tower_solid() {
    union() {
        east_elevator_tower_outer();
        east_elevator_tower_inner();
    }
}

module aquarium_headhouse_east_and_elevator(layout="installed") {
    if (layout == "installed") {
        translate([0, 0, deck_z]) {
            east_overhead_truss_solid();
            east_brick_spine_solid();
            east_sloped_pavilion_solid();
            east_elevator_tower_solid();
            translate([-134.0, 89.5, 0]) mbta_t_lollipop_pylon();
            for (by = [82.5, 96.0, 102.5]) {
                translate([-134.0, by, 0]) long_wharf_bollard();
            }
            for (bx = [66.0, 84.0]) {
                translate([bx, 88.0, 0]) long_wharf_bollard();
            }
        }
    } else {
        // Compact Prusa MINI+ Print Plate Layout (<= 176 mm X, <= 70 mm Y, Z = 0 flat!)
        translate([40.0, -18.0, 0]) {
            east_overhead_truss_solid();
            east_brick_spine_solid();
            east_sloped_pavilion_solid();
            east_elevator_tower_solid();
            translate([-30.0, 72.0, 0]) mbta_t_lollipop_pylon();
            for (i = [0 : 4]) {
                translate([-16.0 + i * 9.0, 72.0, 0]) long_wharf_bollard();
            }
        }
    }
}

module aquarium_headhouse_east_and_elevator_colored() {
    translate([0, 0, deck_z]) {
        color(col_aluminum) {
            east_overhead_truss_solid();
            east_sloped_pavilion_outer();
            east_elevator_tower_outer();
        }
        color(col_charcoal) {
            east_sloped_pavilion_inner();
            east_elevator_tower_inner();
        }
        color(col_brick_wall)
            east_brick_spine_solid();
        // Refined (T) Lollipop Pylon (8.0 mm OD) & Smooth $fn=36 Granite Bollards!
        translate([-134.0, 89.5, 0]) mbta_t_lollipop_colored();
        color(col_concrete) {
            for (by = [82.5, 96.0, 102.5]) {
                translate([-134.0, by, 0]) long_wharf_bollard();
            }
            for (bx = [66.0, 84.0]) {
                translate([bx, 88.0, 0]) long_wharf_bollard();
            }
        }
    }
}

// =============================================================================
// 4. OPTIONAL 1:174 HALF-HO NEW ENGLAND AQUARIUM WATERFRONT LANDMARK BACKDROP
//    (aquarium_neaq_backdrop_1_174.stl — 175.2 x 50.4 x 112.0 mm, Zero-Support!)
// =============================================================================
module aquarium_neaq_backdrop_1_174() {
    z_arcade = 22.0;
    z_cant   = 29.0;
    y_recess = 8.0;
    z_sign   = 80.5;

    union() {
        difference() {
            translate([-neaq_w/2 + 2.0, y_recess, 0])
                cube([neaq_w - 4.0, neaq_d - y_recess, z_arcade + 2.0]);
            for (lx = [-72.0 : 24.0 : 60.0]) {
                translate([lx, y_recess - 1.0, 2.0])
                    cube([17.0, 4.5, z_arcade - 4.5]);
            }
        }
        for (px = [-85.0, -56.0, -24.0, 24.0, 56.0, 85.0]) {
            translate([px - 2.6, 1.5, 0])
                cube([5.2, y_recess + 2.0, z_arcade + 4.0]);
        }
        hull() {
            translate([-neaq_w/2 + 1.5, y_recess, z_arcade])
                cube([neaq_w - 3.0, neaq_d - y_recess, 0.5]);
            translate([-neaq_w/2, 0, z_cant])
                cube([neaq_w, neaq_d, 0.5]);
        }
        difference() {
            translate([-neaq_w/2, 0, z_cant])
                cube([neaq_w, neaq_d, neaq_h_box - z_cant]);
            for (fx = [-78.0 : 12.0 : 72.0]) {
                translate([fx, -1.0, z_cant + 8.0])
                    cube([3.2, 3.8, 36.0]);
            }
            for (rz = [z_cant + 6.0, z_cant + 47.0, neaq_h_box - 3.0]) {
                translate([-neaq_w/2 - 1.0, -0.5, rz])
                    cube([neaq_w + 2.0, 1.6, 1.4]);
            }
            translate([-neaq_w/2 + 4.0, 4.0, neaq_h_box - 3.5])
                cube([neaq_w - 8.0, neaq_d - 8.0, 4.5]);
            translate([0, neaq_d * 0.52, -0.5])
                cylinder(d = 30.0, h = neaq_h_box + 2.0, $fn = 32);
        }
        for (vx = [-neaq_w/2 + 2.0 : 6.0 : neaq_w/2 - 2.0]) {
            if (abs(vx) > 58.0) {
                translate([vx - 1.0, -2.2, z_cant])
                    cube([2.0, 2.8, neaq_h_box - z_cant]);
            } else {
                translate([vx - 1.0, -2.2, z_cant])
                    cube([2.0, 2.8, (z_sign - 2.0) - z_cant]);
                translate([vx - 1.0, -2.2, z_sign + 9.5])
                    cube([2.0, 2.8, neaq_h_box - (z_sign + 9.5)]);
            }
        }
        translate([-58.0, -1.6, z_sign - 1.0])
            cube([116.0, 2.0, 9.6]);
        translate([0, -1.55, z_sign + 3.8])
            rotate([90, 0, 0])
                linear_extrude(height = 0.85)
                    text("NEW ENGLAND AQUARIUM", size = 4.9, font = "DejaVu Sans:style=Bold",
                         halign = "center", valign = "center");
        translate([0, neaq_d * 0.52, neaq_h_box - 4.0]) {
            difference() {
                cylinder(d = 42.0, h = neaq_h_total - neaq_h_box + 4.0, $fn = 48);
                translate([0, 0, -0.5])
                    cylinder(d = 34.0, h = neaq_h_total - neaq_h_box + 5.0, $fn = 48);
            }
            for (a = [0 : 20 : 340]) {
                rotate([0, 0, a])
                    translate([20.2, -0.9, 0])
                        cube([2.0, 1.8, neaq_h_total - neaq_h_box + 3.2]);
            }
            translate([0, 0, neaq_h_total - neaq_h_box + 2.2]) {
                for (a = [0 : 45 : 135]) {
                    rotate([0, 0, a])
                        cube([36.0, 1.4, 1.8], center = true);
                }
                difference() {
                    cylinder(d = 14.0, h = 1.8, center = true, $fn = 24);
                    cylinder(d = 10.0, h = 2.4, center = true, $fn = 24);
                }
            }
        }
    }
}

module aquarium_neaq_backdrop_colored() {
    color(col_brutalist)
        aquarium_neaq_backdrop_1_174();
    color([0.16, 0.24, 0.34]) {
        for (lx = [-72.0 : 24.0 : 60.0]) {
            translate([lx, 8.2, 2.2]) cube([17.0, 0.6, 17.2]);
        }
        for (fx = [-78.0 : 12.0 : 72.0]) {
            translate([fx, 1.8, 37.0]) cube([3.2, 0.6, 36.0]);
        }
    }
    color(col_mbta_blue)
        translate([0, -1.65, 84.3])
            rotate([90, 0, 0])
                linear_extrude(height = 0.85)
                    text("NEW ENGLAND AQUARIUM", size = 4.9, font = "DejaVu Sans:style=Bold",
                         halign = "center", valign = "center");
    color(col_glass_tank)
        translate([0, neaq_d * 0.52, neaq_h_total - 2.6])
            cylinder(d = 34.5, h = 1.2, $fn = 40);
}

// =============================================================================
// 5. PREVIEW-ONLY LASER-CUT 1.5 MM CLEAR ACRYLIC GLAZING PANELS (Visual Realism!)
// =============================================================================
module aquarium_acrylic_glazing_preview() {
    color(col_glass) {
        // West Headhouse sloped side curtain walls & roof skylights
        translate([wh_x0, spine_y, deck_z]) {
            difference() {
                wh_outer_trapezoid_solid(2.2, wh_l - 2.0, inset=1.3, z_bot=2.2);
                wh_outer_trapezoid_solid(1.0, wh_l - 1.0, inset=2.6, z_bot=1.5);
                translate([-1.0, -(spine_t/2 + 0.6), -1.0])
                    cube([wh_l + 2.0, spine_t + 1.2, wh_h_front + 4.0]);
            }
            // Front recessed transom, double-door glass leaves & triangular sidelights!
            for (sy = [-1, 1]) {
                y0 = (sy > 0) ? (spine_t/2 + 0.6) : -23.6;
                translate([door_recess + 0.6, y0, 0.4]) cube([0.8, 19.8, 32.8]);
            }
            // Triangular glazed sidelight panes flanking outer door jambs
            for (sy = [-1, 1]) {
                translate([door_recess + 0.6, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = 0.8)
                            polygon(points = [
                                [sy * 23.8, 0.4],
                                [sy * (wh_w_bot/2 - 2.6), 0.4],
                                [sy * (wh_half_w(33.0) - 1.8), 33.0],
                                [sy * 23.8, 33.0]
                            ]);
            }
        }
        // East Sloped Stair Pavilion exact 12-deg trapezoidal acrylic glazing shell!
        translate([0, 0, deck_z]) {
            difference() {
                ep_prism(1.8, ep_pav_l - 1.8, inset=1.2, z_bot=2.2);
                ep_prism(0.8, ep_pav_l - 0.8, inset=2.4, z_bot=1.5);
            }
        }
        // Glazed Elevator Tower acrylic panels
        translate([elev_x0 + 1.4, spine_y + 4.0, deck_z + 2.0])
            cube([elev_w - 2.8, elev_d - 2.2, elev_h - 3.5]);
    }
}

// =============================================================================
// 6. PREVIEW-ONLY 1:87 HO MBTA BLUE LINE #0700 SIEMENS TRAIN (For Cutaway Hero!)
// =============================================================================
module blue_line_0700_preview_car(len=164.0, w=29.5, h=35.5) {
    z_floor = 7.5;
    color(col_black) {
        for (bx = [-len * 0.32, len * 0.32]) {
            translate([bx - 13.0, -11.5, 2.0]) cube([26.0, 23.0, 5.8]);
            for (wx = [-8.5, 8.5]) {
                translate([bx + wx, 0, 5.2])
                    rotate([90, 0, 0]) cylinder(d = 10.4, h = 21.0, center = true, $fn = 20);
            }
        }
        translate([-36.0, -10.0, 3.6]) cube([72.0, 20.0, 4.2]);
    }
    color(col_stainless) {
        translate([-len/2, -w/2, z_floor])
            cube([len, w, h - z_floor - 3.0]);
        translate([-len/2, -w/2 + 2.0, h - 3.2])
            cube([len, w - 4.0, 3.2]);
        for (hx = [-38.0, 38.0]) {
            translate([hx - 14.0, -9.5, h - 0.2]) cube([28.0, 19.0, 2.6]);
        }
        translate([-10.0, -6.0, h - 0.1]) cube([20.0, 12.0, 1.8]);
    }
    color(col_mbta_blue) {
        translate([-len/2 - 0.2, -w/2 - 0.25, z_floor + 3.2])
            cube([len + 0.4, w + 0.5, 5.8]);
        translate([-len/2 - 0.2, -w/2 - 0.25, h - 6.8])
            cube([len + 0.4, w + 0.5, 3.0]);
    }
    color([0.11, 0.14, 0.19]) {
        for (wx = [-64, -40, -12, 12, 40, 64]) {
            translate([wx - 8.5, -w/2 - 0.35, z_floor + 10.2])
                cube([17.0, w + 0.7, 11.2]);
        }
        translate([-len/2 - 0.35, -w/2 + 3.0, z_floor + 11.0])
            cube([len + 0.7, w - 6.0, 11.5]);
    }
    color([1.0, 0.96, 0.80]) {
        for (sx = [-1, 1]) {
            for (sy = [-1, 1]) {
                translate([sx * (len/2 + 0.2), sy * 9.0, z_floor + 5.8])
                    rotate([0, 90, 0]) cylinder(d = 2.4, h = 0.6, center = true, $fn = 12);
            }
        }
    }
    color([0.98, 0.65, 0.10]) {
        translate([-len/2 - 0.45, -7.5, h - 6.0]) cube([0.4, 15.0, 2.2]);
        translate([ len/2 + 0.05, -7.5, h - 6.0]) cube([0.4, 15.0, 2.2]);
    }
}

// =============================================================================
// 7. COMPLETE ASSEMBLED DIORAMA (Multi-Color Preview!)
// =============================================================================
module aquarium_station_full_assembly(show_neaq=true, show_train=true, show_glass=true) {
    // 1. Interlocking Underground Blue Line Cutaway Subway Podium + Sunken Stairwells
    aquarium_subway_half_colored(side = "west");
    aquarium_subway_half_colored(side = "east");

    // 2. HO Track + Blue Line #0700 Train Gliding Through Aquarium Station!
    color([0.22, 0.24, 0.26]) {
        for (tx = [-170.0, -35.0, 100.0]) {
            intersection() {
                translate([tx, 0, 0]) track_straight(135.0);
                translate([-podium_l/2 - 6.0, -22.0, -1.0]) cube([podium_l + 12.0, 44.0, 12.0]);
            }
        }
    }
    if (show_train) {
        translate([-22.0, 0, rail_top_z])
            blue_line_0700_preview_car();
    }

    // 3. Main West Long Wharf Headhouse (Bright Silver Cladding + Charcoal Inner Steel + Recessed Slim Brick Spine + Landscape LED Display!)
    translate([wh_x0, spine_y, deck_z]) {
        aquarium_headhouse_west_frame_colored();
        // Brick spine recessed 1.8 mm behind front portal plane!
        translate([spine_recess, 0, 0])
            aquarium_headhouse_brick_spine_colored();
    }
    aquarium_blue_signs(layout = "installed");

    // 4. East Sloped Exit Pavilion + Overhead Truss + Glazed Elevator Tower + Refined (T) Pylon & Smooth Bollards
    aquarium_headhouse_east_and_elevator_colored();

    // 5. Laser-Cut 1.5 mm Clear Acrylic Glazing Preview
    if (show_glass) {
        aquarium_acrylic_glazing_preview();
    }

    // 6. Optional 1:174 Half-HO New England Aquarium Waterfront Landmark Backdrop!
    if (show_neaq) {
        translate([0, neaq_y0, deck_z])
            aquarium_neaq_backdrop_colored();
    }
}

// =============================================================================
// EXPORT & RENDER DISPATCHER
// =============================================================================
if (export_part == "aquarium_subway_west") {
    aquarium_subway_half_solid(side = "west");
} else if (export_part == "aquarium_subway_east") {
    aquarium_subway_half_solid(side = "east");
} else if (export_part == "aquarium_headhouse_west_frame") {
    aquarium_headhouse_west_frame();
} else if (export_part == "aquarium_headhouse_brick_spine") {
    aquarium_headhouse_brick_spine(layout = "print_plate");
} else if (export_part == "aquarium_blue_signs") {
    aquarium_blue_signs(layout = "print_plate");
} else if (export_part == "aquarium_headhouse_east_and_elevator") {
    aquarium_headhouse_east_and_elevator(layout = "print_plate");
} else if (export_part == "aquarium_neaq_backdrop_1_174") {
    aquarium_neaq_backdrop_1_174();
} else if (export_part == "preview_headhouse_only") {
    aquarium_station_full_assembly(show_neaq = false, show_train = true, show_glass = true);
} else {
    aquarium_station_full_assembly(show_neaq = true, show_train = true, show_glass = true);
}
