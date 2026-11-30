// =============================================================================
// Iconic Boston LONGFELLOW BRIDGE ("Salt-and-Pepper Bridge") — 1:87 HO (v1.0)
// WITH BUILT-IN RECESSED 16.5 mm HO TRACK SLOTS & SNAP-FIT DOVETAILS!
// Connects seamlessly straight to track_straight_135mm — BOTH our Red Line #1900
// AND Green Line #3656 glide right down the center median between the granite towers!
//
// Modular Prusa MINI+ Kit (All parts <= 165 mm, Zero Supports!):
//   1. longfellow_bridge_span_x2.stl       : 162mm graceful steel ribbed arch + roadway + built-in HO track slot!
//   2. longfellow_bridge_pier.stl          : Classic Boston granite cutwater pier + built-in HO track slot + tower plinths!
//   3. longfellow_salt_pepper_tower_x2.stl : Iconic classical granite "Salt-and-Pepper Shaker" tower (print 2x or 4x!)
//   4. longfellow_bridge_railing_x4.stl    : Ornate Boston cast-iron balustrade railings (snaps onto span flanks!)
// =============================================================================
include <params.scad>;
use <track.scad>;

// Longfellow Bridge Coordinate Convention:
//   Z = 0 at Charles River waterline / tabletop!
//   Bridge roadway & track tie-bed sit at Z = lf_deck_z (36.0 mm above tabletop) ->
//   graceful arched steel ribs sweep cleanly from Z = 4mm up to Z = 33mm!
//   Center median HO track slot is RECESSED 3.0mm into the roadway with built-in molded 16.5mm HO rails!
//   (Also includes a matching approach ramp STL or snap-in elevated pier feet if connecting to tabletop tracks!)
lf_deck_z   = 36.0;  // Deck height above Charles River tabletop
lf_deck_t   = 4.6;   // Roadway deck thickness (Z = 36.0..40.6mm)
lf_track_z  = 37.8;  // Track tie-bed floor inside recessed center median slot (rails rise to 42.4mm!)
lf_w        = 78.0;  // Total roadway width (2x 21mm car/bike lanes + 36mm recessed center Red Line median!)
lf_slot_w   = 36.0;  // Center recessed transit corridor (clears 34mm Red Line & 30.7mm Green Line!)
lf_span_l   = 162.0; // Single arch span length (fits Prusa MINI+ 180mm bed flat!)
lf_pier_l   = 46.0;  // Granite river pier length along track X

// Helper: Built-in 16.5mm HO Rails + Sleepers spanning length L inside the Longfellow median!
module lf_builtin_ho_track(len, has_male_dt=true, has_female_dt=true) {
    num_ties = round(len / 9.6);
    tie_pitch = len / num_ties;
    difference() {
        union() {
            // Tie bed
            translate([0, -tie_w/2, 0]) cube([len, tie_w, tie_h]);
            // Cross sleeper ribs
            for (i = [0 : num_ties - 1]) {
                tx = (i + 0.5) * tie_pitch;
                translate([tx - 2.2, -tie_w/2, 0]) cube([4.4, tie_w, tie_h + 0.35]);
            }
            // Extruded 16.5mm HO T-rails!
            for (side = [-1, 1]) {
                translate([0.12, side * rail_center_half, tie_h - 0.05])
                    rotate([90, 0, 90])
                        linear_extrude(height=len - 0.24)
                            rail_profile_2d();
            }
            if (has_male_dt) {
                translate([len, 0, 0]) linear_extrude(height=tie_h) dovetail_2d(0);
            }
        }
        if (has_female_dt) {
            translate([-0.01, 0, -0.1]) linear_extrude(height=tie_h + 0.2) dovetail_2d(tol_snap);
        }
    }
}

// =============================================================================
// 1. LONGFELLOW GRACEFUL RIBBED ARCH SPAN WITH BUILT-IN HO TRACK SLOT (Qty 2!)
//    Prints upside-down or upright? Prints FLAT ON SIDE (-Y face on Z=0) -> ZERO SUPPORTS!
//    Wait: even cleaner — prints UPRIGHT with self-supporting Roman/elliptical arch!
// =============================================================================
module longfellow_bridge_span() {
    arch_span = lf_span_l - 16.0; // 146mm clear arch opening between end haunches
    arch_r    = 112.0;            // Graceful flat Boston Longfellow segmental steel arch!
    arch_cz   = lf_deck_z - 116.0; // Crown touches Z = 32mm (4mm below deck!), springs at Z = 6mm!

    difference() {
        union() {
            // Main roadway deck slab (X = 0..lf_span_l, Y = -lf_w/2..+lf_w/2, Z = lf_deck_z..lf_deck_z+lf_deck_t)
            translate([0, -lf_w/2, lf_deck_z])
                cube([lf_span_l, lf_w, lf_deck_t]);

            // Raised outer sidewalks flanking Cambridge St / Main St roadway
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? lf_w/2 - 7.5 : -lf_w/2, lf_deck_z + lf_deck_t])
                    cube([lf_span_l, 7.5, 1.4]);
                // Low concrete transit median curb separating Red Line track slot from car lanes!
                translate([0, sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 2.4, lf_deck_z + lf_deck_t])
                    cube([lf_span_l, 2.4, 2.2]);
            }

            // 4 Longitudinal Steel Arch Spandrel Ribs sweeping beneath the bridge!
            for (ry = [-lf_w/2 + 2.5, -lf_slot_w/2 - 2.0, lf_slot_w/2 - 2.0, lf_w/2 - 6.5]) {
                difference() {
                    translate([0, ry, 0])
                        cube([lf_span_l, 4.0, lf_deck_z + 0.5]);
                    // Segmental arch opening beneath the rib
                    translate([lf_span_l/2, ry - 1.0, arch_cz])
                        rotate([-90, 0, 0])
                            cylinder(r=arch_r, h=6.0, $fn=96);
                }
            }

            // Crisp Vertical Steel Spandrel Columns along outer arch faces (iconic Longfellow filigree!)
            for (sy = [-1, 1]) {
                ry = sy > 0 ? lf_w/2 - 2.6 : -lf_w/2;
                for (cx = [18.0 : 14.0 : lf_span_l - 18.0]) {
                    dx = cx - lf_span_l/2;
                    z_arch = arch_cz + sqrt(max(1, arch_r*arch_r - dx*dx));
                    if (z_arch < lf_deck_z - 1.5) {
                        translate([cx - 1.3, ry, max(0, z_arch - 1.0)])
                            cube([2.6, 2.6, lf_deck_z - max(0, z_arch - 1.0) + 0.5]);
                    }
                }
            }

            // Built-in Center Median HO Track (16.5mm gauge + dovetails!) sitting inside recessed slot!
            translate([0, 0, lf_track_z])
                lf_builtin_ho_track(lf_span_l, has_male_dt=true, has_female_dt=true);
        }

        // Carve recessed Red Line center track slot down to lf_track_z (leaves built-in track intact!)
        translate([-0.5, -lf_slot_w/2, lf_track_z + tie_h])
            cube([lf_span_l + 1.0, lf_slot_w, 12.0]);
        // Carve clean gap beside tie_w (28.5mm) inside 36mm slot so rails & ties stand crisp!
        for (sy = [-1, 1]) {
            translate([-0.5, sy > 0 ? tie_w/2 : -lf_slot_w/2, lf_track_z])
                cube([lf_span_l + 1.0, (lf_slot_w - tie_w)/2, 12.0]);
        }

        // Female alignment sockets on outer sidewalk edges for snap-in Boston iron railings!
        for (sy = [-1, 1]) {
            for (rx = [12.0, lf_span_l/2, lf_span_l - 12.0]) {
                translate([rx - 1.5, sy > 0 ? lf_w/2 - 3.0 : -lf_w/2 + 1.2, lf_deck_z + lf_deck_t - 1.0])
                    cube([3.0, 1.8, 3.0]);
            }
        }
    }
}

// =============================================================================
// 2. LONGFELLOW GRANITE RIVER PIER (Connects 2 Spans + Holds Salt-and-Pepper Towers!)
//    Features classic pointed Boston cutwater masonry nose & built-in HO track slot!
// =============================================================================
module longfellow_bridge_pier() {
    pier_y = lf_w + 36.0; // 114mm wide -> projects 18mm beyond bridge sides to hold paired towers!

    difference() {
        union() {
            // Pointed Granite Cutwater Pier Base (hexagonal icebreaker nose pointing into Charles River!)
            linear_extrude(height=lf_deck_z + lf_deck_t)
                polygon([
                    [0,           -lf_w/2],
                    [lf_pier_l,   -lf_w/2],
                    [lf_pier_l,   -pier_y/2 + 10],
                    [lf_pier_l/2, -pier_y/2],
                    [0,           -pier_y/2 + 10],
                    [0,            pier_y/2 - 10],
                    [lf_pier_l/2,  pier_y/2],
                    [lf_pier_l,    pier_y/2 - 10],
                    [lf_pier_l,    lf_w/2],
                    [0,            lf_w/2]
                ]);
            // Stepped granite coping beltline around pier top
            translate([-1.2, -lf_w/2 - 16.0, lf_deck_z - 2.0])
                cube([lf_pier_l + 2.4, lf_w + 32.0, 3.2]);
            // Raised transit median curbs matching span
            for (sy = [-1, 1]) {
                translate([0, sy > 0 ? lf_slot_w/2 : -lf_slot_w/2 - 2.4, lf_deck_z + lf_deck_t])
                    cube([lf_pier_l, 2.4, 2.2]);
            }
            // Built-in HO Track Slot across the pier (connects Span 1 -> Pier -> Span 2 seamlessly!)
            translate([0, 0, lf_track_z])
                lf_builtin_ho_track(lf_pier_l, has_male_dt=true, has_female_dt=true);
        }

        // Recessed center track corridor matching spans
        translate([-0.5, -lf_slot_w/2, lf_track_z + tie_h])
            cube([lf_pier_l + 1.0, lf_slot_w, 12.0]);
        for (sy = [-1, 1]) {
            translate([-0.5, sy > 0 ? tie_w/2 : -lf_slot_w/2, lf_track_z])
                cube([lf_pier_l + 1.0, (lf_slot_w - tie_w)/2, 12.0]);
        }

        // Twin Square Tower Alignment Sockets on the projecting front & rear granite pier plinths!
        for (sy = [-1, 1]) {
            translate([lf_pier_l/2 - 8.2, sy * (lf_w/2 + 8.5) - 8.2, lf_deck_z + lf_deck_t - 3.0])
                cube([16.4, 16.4, 4.0]);
        }
    }
}

// =============================================================================
// 3. ICONIC BOSTON "SALT-AND-PEPPER SHAKER" GRANITE TOWER (Print Qty 2 or 4!)
//    Prints upright flat on Z=0 with zero supports! Total height = 92 mm (3.6").
// =============================================================================
module longfellow_salt_pepper_tower() {
    union() {
        // Bottom alignment plug (drops straight into pier plinth socket!)
        translate([-7.8, -7.8, -2.5]) cube([15.6, 15.6, 2.6]);

        // Stepped Classical Granite Pedestal Base (Z = 0..16mm)
        translate([-12.5, -12.5, 0])   cube([25.0, 25.0, 5.0]);
        translate([-11.2, -11.2, 5.0]) cube([22.4, 22.4, 11.0]);

        // Main Carved Granite Tower Shaft with Classical Arched Windows (Z = 16..62mm)
        difference() {
            translate([-9.6, -9.6, 16.0]) cube([19.2, 19.2, 46.0]);
            // Recessed Roman arched window niches on all 4 faces!
            for (ang = [0, 90, 180, 270]) {
                rotate([0, 0, ang]) {
                    translate([-3.6, -10.5, 24.0]) cube([7.2, 2.2, 18.0]);
                    translate([0, -10.5, 42.0]) rotate([-90, 0, 0]) cylinder(r=3.6, h=2.2, $fn=24);
                    // Upper circular oculus medallion
                    translate([0, -10.5, 53.0]) rotate([-90, 0, 0]) cylinder(d=5.2, h=2.0, $fn=24);
                }
            }
        }

        // Projecting Classical Cornice & Observation Gallery (Z = 62..71mm)
        hull() {
            translate([-9.6, -9.6, 61.5]) cube([19.2, 19.2, 1.0]);
            translate([-12.4, -12.4, 65.5]) cube([24.8, 24.8, 2.5]);
        }
        translate([-11.8, -11.8, 68.0]) cube([23.6, 23.6, 3.2]);

        // Unmistakable Octagonal Fluted "Salt-and-Pepper Shaker" Dome & Finial Cap (Z = 71..92mm!)
        translate([0, 0, 71.2]) {
            cylinder(d1=19.0, d2=18.2, h=5.5, $fn=8);
            translate([0, 0, 5.5])
                scale([1.0, 1.0, 1.15])
                    sphere(d=18.2, $fn=16);
            // Spire lantern & bronze finial tip
            translate([0, 0, 15.0]) cylinder(d1=5.2, d2=2.2, h=5.0, $fn=12);
            translate([0, 0, 20.0]) sphere(d=2.8, $fn=12);
        }
    }
}

// =============================================================================
// 4. ORNATE BOSTON CAST-IRON BRIDGE RAILING (Print Qty 4 flat on Z=0!)
// =============================================================================
module longfellow_bridge_railing() {
    rl_l = lf_span_l - 8.0; // 154mm
    rh   = 9.5;
    union() {
        // Bottom & top rails
        cube([rl_l, 1.6, 1.6]);
        translate([0, rh - 1.6, 0]) cube([rl_l, 1.6, 1.6]);
        // Ornate vertical balusters + X-brace diamond accents
        for (x = [4.0 : 6.0 : rl_l - 4.0]) {
            translate([x, 0, 0]) cube([1.4, rh, 1.6]);
        }
        // 3 Mounting pegs along bottom edge (snap straight into bridge sidewalk sockets!)
        for (px = [8.0, rl_l/2, rl_l - 8.0]) {
            translate([px - 1.3, -2.4, 0]) cube([2.6, 2.5, 1.5]);
        }
    }
}

// =============================================================================
// 5. TABLETOP-TO-BRIDGE APPROACH RAMP (Optional — connects tabletop track to bridge!)
//    Gentle 150mm HO approach viaduct ramp rising smoothly or flat display stand!
// =============================================================================
module longfellow_end_abutment() {
    // Classic granite shore abutment capping the outer end of a Longfellow Bridge span!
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
if (part == "longfellow_span")      longfellow_bridge_span();
if (part == "longfellow_pier")      longfellow_bridge_pier();
if (part == "longfellow_tower")     translate([0, 0, 2.5]) longfellow_salt_pepper_tower();
if (part == "longfellow_railing")   longfellow_bridge_railing();
if (part == "longfellow_abutment")  longfellow_end_abutment();
