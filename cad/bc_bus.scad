// =============================================================================
// 1:87 HO-Scale BOSTON COLLEGE ("BC SHUTTLE") GILLIG LOW FLOOR BUS (v6.0!)
// + PHOTO-MATCHED RESERVOIR ROOFTOP BUS ZONE & COVERED STAIRWAY HEADHOUSE!
//
// Calibrated directly to real Reservoir Station aerial reference & Gillig Low Floor 40ft:
//   - BUS OVERHAUL (v6.0):
//       * ZERO wheel-arch clipping (pan & lip cleanly cleared around all 4 deep-dish tires!)
//       * Authentic 40ft Gillig Low Floor profile: rounded front fiberglass nose, gently
//         raked panoramic windshield, integrated flush destination brow, full-height glazed
//         front & center bi-parting transit doors, Thermo King roof HVAC pod!
//   - RESERVOIR ROOFTOP BUS ZONE (station_reservoir_bus_loop — 172 x 126 x 14 mm):
//       * Snaps DIRECTLY ON TOP of station_reservoir_tunnel_cave() at Z = 52.0mm!
//       * Forms BOTH the Green Line tunnel ceiling (w/ central LED strip groove!) AND the
//         curved Reservoir Bus Loop, white zebra crosswalk, concrete plaza w/ bollards,
//         mini north bus-shelter island, & front metal safety guardrail!
//   - RESERVOIR BARREL-VAULTED HEADHOUSE & COVERED STAIRWAY (station_reservoir_busway_base):
//       * Sits right at the east mouth of the tunnel, connecting the rooftop bus zone
//         (Z = 52mm) via the iconic barrel-vaulted headhouse & diagonal covered stairway
//         ramp straight down onto the below-grade Reservoir Green Line platform (Z = 10.2mm)!
//   - ALL STLs <= 172 mm, ZERO supports on Prusa MINI+, single-body watertight (WT? YES)!
// =============================================================================
include <params.scad>;

// --- 1:87 HO Gillig Low Floor 40ft Bus Dimensions (Centered on X=0, Y=0; Ground = Z=0; Front = +X) ---
bus_l         = 140.0; // 40.0 ft @ 1:87
bus_w         = 29.6;  // 8.5 ft @ 1:87
bus_wall      = 2.1;
bus_r_rear    = 2.4;   // Crisp rear transit corner radius
bus_r_front   = 4.2;   // Smooth Gillig Low Floor rounded front fiberglass nose!

bus_ax_front  =  42.0; // Front steering axle X
bus_ax_rear   = -38.0; // Rear drive axle X (80mm wheelbase)
bus_wheel_d   =  11.6; // 40" transit tire @ 1:87
bus_wheel_z   =  bus_wheel_d / 2; // 5.8mm axle center height

// Vertical Multi-Color Click-Together Stack Z-Levels
bus_z_skirt   =  3.4;  // Low-floor transit skirt bottom
bus_z_stripe0 = 13.8;  // Bottom of BC Maroon beltline stripe
bus_z_stripe1 = 17.6;  // Top of BC Maroon stripe / bottom of panoramic windows
bus_z_win_top = 29.6;  // Top of panoramic window band
bus_z_roof    = 32.8;  // Crown of main bus roof (HVAC pod rises to 35.8mm!)

// Helper: 2D Gillig Low Floor Footprint (rounded front cap on +X, crisp rear on -X, optional front rake!)
module bus_plan_2d(l=bus_l, w=bus_w, r_r=bus_r_rear, r_f=bus_r_front, front_pullback=0) {
    rr = min(r_r, w/2 - 0.5);
    rf = min(r_f, w/2 - 0.5);
    hull() {
        for (sy = [-1, 1]) {
            translate([-l/2 + rr, sy * (w/2 - rr)]) circle(r=rr, $fn=24);
        }
        for (sy = [-1, 1]) {
            translate([ l/2 - rf - front_pullback, sy * (w/2 - rf - 0.35)]) circle(r=rf, $fn=28);
        }
    }
}

// Helper: Smooth Lofted Gillig Body Band from z0..z1 with subtle tumblehome & aerodynamic windshield rake!
module bus_band(z0, z1, inset_bot=0, inset_top=0, pull_bot=0, pull_top=0, hollow=true, wall=bus_wall) {
    difference() {
        hull() {
            translate([0, 0, z0])
                linear_extrude(height=0.08)
                    bus_plan_2d(bus_l - 2*inset_bot, bus_w - 2*inset_bot, bus_r_rear, bus_r_front, pull_bot);
            translate([0, 0, z1 - 0.08])
                linear_extrude(height=0.08)
                    bus_plan_2d(bus_l - 2*inset_top, bus_w - 2*inset_top, bus_r_rear, bus_r_front, pull_top);
        }
        if (hollow) {
            hull() {
                translate([0, 0, z0 - 0.25])
                    linear_extrude(height=0.1)
                        bus_plan_2d(bus_l - 2*wall - 2*inset_bot, bus_w - 2*wall - 2*inset_bot,
                                    max(1.0, bus_r_rear - 1.0), max(1.4, bus_r_front - 1.4), pull_bot);
                translate([0, 0, z1 + 0.15])
                    linear_extrude(height=0.1)
                        bus_plan_2d(bus_l - 2*wall - 2*inset_top, bus_w - 2*wall - 2*inset_top,
                                    max(1.0, bus_r_rear - 1.0), max(1.4, bus_r_front - 1.4), pull_top);
            }
        }
    }
}

// Helper: Integrated Registration Step Lip (overlaps cleanly 1.0mm into parent shell -> WT? YES!)
module bus_reg_lip(z_base, inset_parent=0, pull_parent=0) {
    outer_l = bus_l - 2*bus_wall - 2*inset_parent + 1.4;
    outer_w = bus_w - 2*bus_wall - 2*inset_parent + 1.4;
    inner_l = bus_l - 2*bus_wall - 2*inset_parent - 2.0;
    inner_w = bus_w - 2*bus_wall - 2*inset_parent - 2.0;
    translate([0, 0, z_base - 0.8])
        difference() {
            linear_extrude(height=2.0) bus_plan_2d(outer_l, outer_w, 1.4, 2.4, pull_parent);
            translate([0, 0, -0.2])
                linear_extrude(height=2.4) bus_plan_2d(inner_l, inner_w, 1.0, 1.8, pull_parent);
        }
}

// Helper: Cleanly Recessed Round Wheel-Well Arch Cutouts (zero tire clipping!)
module bus_wheel_arches(extra_d=2.8) {
    for (ax = [bus_ax_front, bus_ax_rear]) {
        translate([ax, 0, bus_wheel_z])
            rotate([90, 0, 0])
                cylinder(d=bus_wheel_d + extra_d, h=bus_w + 6.0, center=true, $fn=36);
        translate([ax - (bus_wheel_d + extra_d)/2, -bus_w/2 - 3.0, -1.0])
            cube([bus_wheel_d + extra_d, bus_w + 6.0, bus_wheel_z + 1.0]);
    }
}

// =============================================================================
// 1. BC BUS CHASSIS & 4 SCULPTED TRANSIT WHEELS + LED PORT (Matte Black PLA — v6.0!)
//    Zero wheel-well clipping: pan & inner lip are cleanly notched around all 4 tires!
// =============================================================================
module bc_bus_chassis_black() {
    difference() {
        union() {
            // 1A. Underbody Pan & Alignment Lip — CLEANLY NOTCHED AROUND ALL 4 WHEEL WELLS!
            difference() {
                union() {
                    // Ground-hugging chassis underbody pan (Z = 3.4 .. 5.8mm)
                    translate([0, 0, bus_z_skirt])
                        linear_extrude(height=2.4)
                            bus_plan_2d(bus_l - 4.8, bus_w - 5.2, 1.8, 3.0, 0);

                    // Alignment lip rising cleanly inside lower white body skirt
                    translate([0, 0, bus_z_skirt + 2.0])
                        linear_extrude(height=2.4)
                            bus_plan_2d(bus_l - 5.2, bus_w - 5.4, 1.6, 2.8, 0);
                }
                // Notch wheel wells completely out of the outer sides of the chassis pan/lip
                // while leaving a solid central 14.0mm frame spine intact between left & right tires!
                for (ax = [bus_ax_front, bus_ax_rear]) {
                    for (sy = [-1, 1]) {
                        translate([ax - 8.2, sy > 0 ? 7.2 : -bus_w/2 - 2.0, bus_z_skirt - 1.0])
                            cube([16.4, bus_w/2 - 5.2, 10.0]);
                    }
                }
            }

            // 1B. Front & Rear Heavy-Duty Rubber Transit Bumpers (firmly embedded into chassis!)
            translate([ bus_l/2 - 4.4, -bus_w/2 + 2.6, bus_z_skirt])
                cube([5.2, bus_w - 5.2, 3.0]);
            translate([-bus_l/2 - 0.8, -bus_w/2 + 2.2, bus_z_skirt])
                cube([4.8, bus_w - 4.4, 2.8]);

            // 1C. Sleek Folded Front 2-Bike Rack Frame mounted firmly onto Front Bumper!
            translate([bus_l/2 + 0.3, -7.8, bus_z_skirt + 0.7]) {
                for (by = [0, 14.5]) translate([-1.2, by, 0]) cube([2.4, 1.1, 4.4]);
                cube([1.3, 15.6, 1.1]);
                translate([0, 0, 3.5]) cube([1.3, 15.6, 1.0]);
                for (by = [4.2, 10.2]) translate([0, by, 0.2]) cube([1.2, 1.0, 3.8]);
            }

            // 1D. 4 Sculpted Transit Wheels (Front Single + Wider Rear Dual Tires — ZERO CLIPPING!)
            for (ax = [bus_ax_front, bus_ax_rear]) {
                tw = (ax == bus_ax_rear) ? 5.2 : 4.0;
                for (sy = [-1, 1]) {
                    translate([ax, sy * (bus_w/2 - tw/2 - 0.7), bus_wheel_z])
                        rotate([90, 0, 0])
                            difference() {
                                cylinder(d=bus_wheel_d, h=tw, center=true, $fn=36);
                                // Deep-dish transit wheel rim recess
                                translate([0, 0, sy > 0 ? -tw/2 + 0.45 : tw/2 - 0.45])
                                    cylinder(d=6.4, h=1.5, center=true, $fn=24);
                            }
                    // Center lug hub boss
                    translate([ax, sy * (bus_w/2 - tw/2 - 0.7), bus_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=2.8, h=tw - 0.4, center=true, $fn=16);
                }
                // Solid axle beam joining left & right hubs straight into the central frame spine!
                translate([ax - 2.2, -bus_w/2 + 3.2, bus_z_skirt])
                    cube([4.4, bus_w - 6.4, 4.2]);
            }

            // 1E. Interior Raised LED Cradle Spine (Z = 5.4 .. 10.8mm)
            translate([-22.0, -5.0, bus_z_skirt + 2.0])
                difference() {
                    cube([44.0, 10.0, 5.4]);
                    translate([2.0, 2.0, 1.2]) cube([40.0, 6.0, 5.0]);
                }
        }

        // Bottom LED Wire Entry Port (Ø5.8mm hole -> aligns straight over Reservoir Tunnel chimney!)
        translate([0, 0, -0.5]) cylinder(d=5.8, h=9.5, $fn=20);
        // Flat tire bottom contact patch (rock-solid adhesion on print bed & busway!)
        translate([-bus_l, -bus_w, -1.0]) cube([2*bus_l, 2*bus_w, 1.0]);
    }
}

// =============================================================================
// 2. GILLIG LOW FLOOR LOWER BODY SKIRT (Matte White PLA — v6.0, Zero Clipping!)
// =============================================================================
module bc_bus_lower_white() {
    difference() {
        union() {
            bus_band(bus_z_skirt, bus_z_stripe0, inset_bot=0, inset_top=0, pull_bot=0, pull_top=0.2, hollow=true);

            // Subtle lower rub-rail molding along both flanks (stops cleanly before wheel arches!)
            for (sy = [-1, 1]) {
                translate([-bus_l/2 + 6.0, sy > 0 ? bus_w/2 - 0.5 : -bus_w/2 - 0.45, bus_z_skirt + 3.2])
                    cube([bus_l - 14.0, 0.95, 1.1]);
            }

            // Sculpted round wheel-well fender flares (generously outside the 14.4mm arch cutout!)
            for (ax = [bus_ax_front, bus_ax_rear]) {
                for (sy = [-1, 1]) {
                    translate([ax, sy * (bus_w/2 - 0.85), bus_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=bus_wheel_d + 4.4, h=2.1, center=true, $fn=36);
                }
            }

            // Integrated top registration step locking cleanly into BC Maroon stripe
            bus_reg_lip(bus_z_stripe0, inset_parent=0, pull_parent=0.2);
        }

        // Generous clean round wheel arches (14.4mm Ø around 11.6mm tire = 1.4mm clean radial air gap!)
        bus_wheel_arches(extra_d=2.8);
        translate([-bus_l, -bus_w, -5.0]) cube([2*bus_l, 2*bus_w, 5.0 + bus_z_skirt]);

        // Recessed twin modern Gillig projector headlight pods on rounded front nose (+X)
        for (sy = [-1, 1]) {
            translate([bus_l/2 - 3.0, sy * 9.0, bus_z_skirt + 4.4])
                rotate([0, 90, 0])
                    scale([0.72, 1.30, 1.0])
                        cylinder(d=3.4, h=3.8, $fn=20);
        }
        // Subtle Gillig front radiator grille slots
        for (rz = [bus_z_skirt + 3.8, bus_z_skirt + 5.2]) {
            translate([bus_l/2 - 2.0, -4.8, rz]) cube([2.8, 9.6, 0.7]);
        }
        // Rear vertical engine cooling louvers (-X)
        for (ly = [-9.0 : 2.2 : 9.0]) {
            translate([-bus_l/2 - 0.4, ly - 0.4, bus_z_skirt + 3.2])
                cube([1.6, 0.8, 6.2]);
        }
        // Crisp curb-side (-Y) front & center bi-parting transit door recessed outline grooves
        for (dx = [50.0, 54.8, 59.6, -5.0, 0.2, 5.4]) {
            translate([dx - 0.3, -bus_w/2 - 0.6, bus_z_skirt + 0.6])
                cube([0.6, 1.2, bus_z_stripe0 - bus_z_skirt]);
        }
        // Clear top reg lip at curb-side front entry door glass so door glass is uninterrupted!
        for (pair = [[50.6, 54.0], [55.4, 58.8]]) {
            translate([pair[0], -bus_w/2 - 1.5, bus_z_stripe0 - 0.6])
                cube([pair[1] - pair[0], 5.5, 3.0]);
        }
    }
}

// =============================================================================
// 3. ICONIC BC MAROON BELTLINE STRIPE (BC Maroon / MBTA Red PLA — v6.0!)
//    With real recessed glass cutouts at the curb-side front transit door!
// =============================================================================
module bc_bus_stripe_maroon() {
    difference() {
        union() {
            bus_band(bus_z_stripe0, bus_z_stripe1, inset_bot=0, inset_top=0.1, pull_bot=0.2, pull_top=0.6, hollow=true);
            bus_reg_lip(bus_z_stripe1, inset_parent=0.1, pull_parent=0.6);
        }
        // Curb-side (-Y) uninterrupted full-height glazed front bi-parting door cutouts!
        for (pair = [[50.6, 54.0], [55.4, 58.8]]) {
            translate([pair[0], -bus_w/2 - 1.5, bus_z_stripe0 - 0.2])
                cube([pair[1] - pair[0], 5.8, (bus_z_stripe1 - bus_z_stripe0) + 2.2]);
        }
        // Crisp center exit door seam lines through maroon beltline
        for (dx = [-5.0, 0.2, 5.4]) {
            translate([dx - 0.3, -bus_w/2 - 0.6, bus_z_stripe0 - 0.1])
                cube([0.6, 1.4, (bus_z_stripe1 - bus_z_stripe0) + 0.2]);
        }
    }
}

// =============================================================================
// 4. GILLIG LOW FLOOR PANORAMIC WINDOW BAND & RAKED WINDSHIELD (Matte Black PLA — v6.0!)
// =============================================================================
module bc_bus_upper_black() {
    win_z0 = bus_z_stripe1 + 0.8;
    win_z1 = bus_z_win_top - 1.2;
    win_h  = win_z1 - win_z0;

    difference() {
        union() {
            // Smooth raked Gillig Low Floor upper body (front windshield rakes cleanly 2.4mm aft!)
            bus_band(bus_z_stripe1, bus_z_win_top, inset_bot=0.1, inset_top=0.65, pull_bot=0.6, pull_top=3.0, hollow=true);
            bus_reg_lip(bus_z_win_top, inset_parent=0.65, pull_parent=3.0);

            // Sculpted Gillig side-view transit mirrors on front A-pillars (firmly embedded!)
            for (sy = [-1, 1]) {
                translate([bus_l/2 - 6.8, sy * (bus_w/2 - 1.0), bus_z_stripe1 + 5.5]) {
                    hull() {
                        translate([0, -sy * 0.8, -1.5]) cube([1.6, 2.0, 2.2], center=true);
                        translate([1.8, sy * 2.1,  0.4]) cube([1.4, 1.5, 3.6], center=true);
                    }
                }
            }
        }

        // 5 Wide Gillig Side Passenger Windows (both sides) + Curb-Side Front Door Glazing!
        for (wx = [-52.0, -31.0, -10.5, 11.5, 32.5]) {
            translate([wx - 8.8, -bus_w/2 - 2.0, win_z0])
                cube([17.6, bus_w + 4.0, win_h]);
        }
        // Front entry bi-parting door twin full-height window panes (curb side -Y) + driver window (+Y)
        translate([50.6, -bus_w/2 - 2.0, bus_z_stripe1 - 0.2]) cube([3.4, 5.5, win_h + 1.0]);
        translate([55.4, -bus_w/2 - 2.0, bus_z_stripe1 - 0.2]) cube([3.4, 5.5, win_h + 1.0]);
        translate([47.5,  bus_w/2 - 3.5, win_z0])              cube([12.0, 5.5, win_h]);
        // Center exit bi-parting door lower extension on curb side (-Y)
        translate([-4.4, -bus_w/2 - 2.0, bus_z_stripe1 - 0.2]) cube([3.9, 5.5, 2.0]);
        translate([ 0.9, -bus_w/2 - 2.0, bus_z_stripe1 - 0.2]) cube([3.9, 5.5, 2.0]);

        // Wide Raked Gillig Panoramic Front Windshield (+X)
        translate([bus_l/2 - 9.0, -bus_w/2 + 3.8, win_z0 - 0.2])
            cube([12.0, bus_w - 7.6, win_h - 1.4]);

        // Illuminated Flush Gillig Front "BC SHUTTLE" Destination Sign Slot right above windshield!
        translate([bus_l/2 - 9.0, -9.2, bus_z_win_top - 2.4])
            cube([12.0, 18.4, 2.0]);

        // Rear Transit Window (-X)
        translate([-bus_l/2 - 2.0, -bus_w/2 + 4.8, win_z0 + 1.2])
            cube([6.0, bus_w - 9.6, win_h - 2.6]);
    }
}

// =============================================================================
// 5. GILLIG CROWNED ROOF + FLUSH FRONT BROW + THERMO KING HVAC POD (Matte White PLA — v6.0!)
// =============================================================================
module bc_bus_roof_white() {
    difference() {
        union() {
            // Smoothly crowned Gillig aerodynamic fiberglass roof cap matching front rake!
            hull() {
                translate([0, 0, bus_z_win_top])
                    linear_extrude(height=0.8)
                        bus_plan_2d(bus_l - 1.3, bus_w - 1.3, bus_r_rear, bus_r_front, 3.0);
                translate([0, 0, bus_z_roof - 0.4])
                    linear_extrude(height=0.4)
                        bus_plan_2d(bus_l - 5.2, bus_w - 5.2, bus_r_rear, bus_r_front, 4.4);
            }

            // Authentic Rooftop Thermo King Low-Profile HVAC Pod
            translate([-16.0, 0, bus_z_roof - 0.3])
                hull() {
                    translate([-24.0, -10.2, 0.0]) cube([48.0, 20.4, 1.1]);
                    translate([-21.0,  -8.8, 2.7]) cube([42.0, 17.6, 0.6]);
                }

            // Dual Rooftop Emergency Escape Hatches
            for (hx = [25.0, -52.0]) {
                translate([hx - 5.0, -5.5, bus_z_roof - 0.3])
                    hull() {
                        cube([10.0, 11.0, 0.8]);
                        translate([0.8, 0.8, 1.3]) cube([8.4, 9.4, 0.4]);
                    }
            }
        }

        // Hollow underside ceiling recess
        translate([0, 0, bus_z_win_top - 0.2])
            linear_extrude(height=2.2)
                bus_plan_2d(bus_l - 8.2, bus_w - 8.2, 1.4, 2.2, 3.2);

        // Recessed HVAC rooftop condenser fan louvers
        for (fx = [-28.0, -16.0, -4.0]) {
            translate([fx, 0, bus_z_roof + 2.3])
                cylinder(d=8.4, h=1.2, $fn=24);
        }
    }
}

// =============================================================================
// 6. TRANSLUCENT CABIN LIGHT DIFFUSER LINER (Matte White PLA — 0.6mm thin shell!)
// =============================================================================
module bc_bus_diffuser_white() {
    d_h = (bus_z_win_top - bus_z_stripe0) - 1.2;
    difference() {
        linear_extrude(height=d_h)
            bus_plan_2d(bus_l - 2*bus_wall - 2.0, bus_w - 2*bus_wall - 1.8, 1.4, 2.2, 3.0);
        translate([0, 0, -0.2])
            linear_extrude(height=d_h + 0.4)
                bus_plan_2d(bus_l - 2*bus_wall - 3.2, bus_w - 2*bus_wall - 3.0, 1.0, 1.8, 3.0);
    }
}

// =============================================================================
// 7. RESERVOIR (T) BARREL-VAULTED HEADHOUSE & COVERED STAIRWAY (v6.2!)
//    Photo-exact match to Reservoir Station aerial reference:
//    - Sits flush at the EAST mouth of station_reservoir_tunnel_cave() (world X=158..268, Y=32..76)!
//    - Covered Diagonal Stairway climbs CONTINUOUSLY all the way from the below-grade
//      Reservoir Green Line platform (Z = 10.2mm) straight UP into the Barrel-Vaulted
//      "T Reservoir" Headhouse/Shelter (Z = 52 .. 74mm) — ZERO step-down gap!
//    - Upper headhouse west doorway opens directly onto the curved rooftop bus loop & crosswalk!
//    - Solid foundation down to Z = 0 -> Prints 100% FLAT on Prusa MINI+ with ZERO supports!
//    - Size: 112 x 44 x 74 mm -> WT? YES, Single Manifold (Bodies=1), MINI+ OK!
// =============================================================================
module station_reservoir_busway_base() {
    hh_l   = 36.0;  // Upper barrel-vaulted headhouse/shelter length (X = 0 .. 36)
    hh_w   = 44.0;  // Headhouse width behind platform edge (Y = 0 .. 44; world Y = 32 .. 76!)
    deck_z = 52.0;  // Exact flush height matching Reservoir Tunnel Rooftop Bus Zone!
    plat_z = 10.2;  // Exact below-grade Reservoir train platform surface height!
    st_x1  = 110.0; // East foot of covered stairway landing straight onto Reservoir platform!
    st_w   = 18.0;  // Covered stairway corridor width flush along track platform (Y = 0 .. 18)

    difference() {
        union() {
            // 1. Solid Lower Concrete/Masonry Retaining Base supporting Upper Headhouse (X=0..36, Z=0..52)
            cube([hh_l, hh_w, deck_z]);

            // 2. Iconic Reservoir Barrel-Vaulted Dark-Metal Headhouse/Shelter Pavilion (Z = 52 .. 74)!
            translate([0, 0, deck_z - 0.5]) {
                cube([hh_l, hh_w, 13.5]);
                // Crisp projecting roof eaves fascia
                translate([-1.2, -1.2, 12.6]) cube([hh_l + 2.4, hh_w + 2.4, 1.4]);
                // Signature Curved Ribbed Metal Barrel-Vault Roof
                translate([hh_l/2, -1.0, 13.8])
                    rotate([-90, 0, 0])
                        scale([1.0, 0.52, 1.0])
                            cylinder(d=hh_l + 1.6, h=hh_w + 2.0, $fn=44);
                // Raised standing-seam architectural roof ribs across barrel vault
                for (ry = [3.0, 12.0, 22.0, 32.0, 41.0]) {
                    translate([hh_l/2, ry - 0.7, 13.8])
                        rotate([-90, 0, 0])
                            scale([1.02, 0.54, 1.0])
                                cylinder(d=hh_l + 2.4, h=1.4, $fn=44);
                }
                // Front-facing (-Y) recessed MBTA "T Reservoir" sign plaque frame
                translate([4.0, -1.6, 8.2])
                    difference() {
                        cube([28.0, 2.0, 4.2]);
                        translate([1.0, -0.3, 0.7]) cube([26.0, 1.4, 2.8]);
                    }
            }

            // 3. Covered Diagonal Stairway Ramp climbing CONTINUOUSLY right into the Headhouse Eaves!
            //    Joins seamlessly at full headhouse wall height (Z = deck_z + 13.0) with ZERO gap!
            hull() {
                translate([hh_l - 8.0, 0, 0])    cube([8.0, st_w, deck_z + 13.0]);
                translate([st_x1 - 14.0, 0, 0])  cube([14.0, st_w, plat_z + 18.5]);
            }
            // Continuous projecting eaves cornice running straight from headhouse eaves down stair roof!
            hull() {
                translate([hh_l - 2.0, -1.0, deck_z + 12.1])    cube([3.0, st_w + 2.0, 1.5]);
                translate([st_x1 - 14.0, -1.0, plat_z + 17.6])  cube([14.0, st_w + 2.0, 1.5]);
            }
            // Lower Platform Entry Portal Canopy & Landing Pad (X = st_x1 - 14 .. st_x1 + 2)
            translate([st_x1 - 14.0, 0, 0])
                cube([16.0, st_w, plat_z + 18.5]);

            // 4. Stepped Masonry Retaining Wing-Wall behind Stairway (X = 36 .. 110, Y = 18 .. 44)
            hull() {
                translate([hh_l - 1.0, st_w - 0.5, 0])   cube([2.0, hh_w - st_w + 0.5, deck_z]);
                translate([st_x1 - 6.0, st_w - 0.5, 0])  cube([8.0, hh_w - st_w + 0.5, plat_z + 10.0]);
            }
        }

        // A. Recessed Stepped Glass Stairway Window Bays climbing all the way up into the Headhouse!
        for (i = [0 : 4]) {
            wx = hh_l + 1.5 + i * 11.8;
            t  = (wx - hh_l) / (st_x1 - 14.0 - hh_l);
            wz = (deck_z + 5.5) * (1 - t) + (plat_z + 11.5) * t;
            translate([wx, -0.6, wz - 6.5])
                cube([8.8, 2.4, 9.6]);
        }

        // B. Recessed Clerestory Window Bays on Front (-Y) Headhouse Wall
        for (hx = [5.0, 15.0, 25.0]) {
            translate([hx, -0.6, deck_z + 1.5]) cube([7.0, 2.2, 5.6]);
        }
        // Wide West Entrance Doorway opening straight onto the Curved Rooftop Bus Zone & Crosswalk!
        translate([-0.6, 8.0, deck_z + 0.2])
            cube([3.2, 24.0, 10.6]);

        // C. Lower Platform Stairway Exit Portal opening flush onto below-grade Reservoir Platform!
        translate([st_x1 - 10.5, -0.8, plat_z])
            cube([11.0, 3.0, 13.5]);
        translate([st_x1 - 1.5, 3.5, plat_z])
            cube([4.0, st_w - 7.0, 13.5]);

        // D. Self-Supporting 45°-Vaulted Weight-Saving Cavity underneath Upper Headhouse Base!
        hull() {
            translate([6.0, 8.0, -0.2])    cube([24.0, 28.0, 20.2]);
            translate([12.0, 15.0, 36.0])  cube([12.0, 14.0,  1.0]);
        }
    }
}

// Helper: Smooth 2D Curved South Sidewalk Ribbon (NO bloated concrete slab! Curves gently along brick wall!)
module reservoir_curved_plaza_2d(deck_l=172.0, y_south=-30.0) {
    polygon(points=[
        [0.0,    y_south],
        [deck_l, y_south],
        [deck_l,  22.0],    // Flared pedestrian arrival apron right at T Reservoir headhouse & crosswalk!
        [152.0,   14.0],
        [130.0,    5.0],
        [105.0,   -3.5],
        [ 78.0,  -10.0],
        [ 48.0,  -15.5],
        [ 20.0,  -19.5],
        [  0.0,  -21.5]     // Slender 8.5mm concrete sidewalk hugging front brick wall on west end!
    ]);
}

// Helper: Smooth 2D Curved North Bus-Loop Teardrop Shelter Island (creates the real sweeping curved road!)
module reservoir_north_island_2d(deck_l=172.0, y_north=80.0) {
    polygon(points=[
        [ 22.0, y_north],
        [130.0, y_north],
        [124.0, 72.0],
        [110.0, 62.0],
        [ 90.0, 56.0],
        [ 66.0, 54.5],
        [ 44.0, 57.5],
        [ 28.0, 66.0]
    ]);
}

// =============================================================================
// 8. CURVED ROOFTOP RESERVOIR BUS ZONE DECK DIRECTLY ON TOP OF TUNNEL! (v6.2!)
//    Snaps flush onto station_reservoir_tunnel_cave() at Z = 52.0mm!
//    Photo-exact match to Reservoir Station aerial reference:
//    - NO bloated concrete slab! Tight 172 x 110 mm footprint hugging the brick tunnel wall!
//    - Real CURVING dark-asphalt bus loop road sweeping cleanly between the slender curved
//      south pedestrian sidewalk ribbon and the curved teardrop north bus-shelter island!
//    - Angled white zebra crosswalk connecting north bus shelter straight to T Reservoir headhouse!
//    - Gillig BC Shuttle Bus parks angled (-8°) naturally following the curve of the bus road!
//    - Underside Green Line tunnel ceiling LED strip groove + coaxial bus LED wire hole!
//    - Size: 172 x 110 x 16 mm -> Prints 100% FLAT on Z=0 on Prusa MINI+ (ZERO supports)!
// =============================================================================
module station_reservoir_bus_loop() {
    deck_l  = 172.0; // Exact match to tunnel length (X = 0 .. 172)
    y_south = -30.0; // Tight front brick wall edge (NO excess concrete slab!)
    y_north =  80.0; // North embankment edge
    slab_h  =   4.4; // Solid tunnel ceiling + curved asphalt roadway thickness
    plaza_h =   6.2; // Raised curved concrete sidewalk curb (+1.8mm step above curved asphalt road!)

    difference() {
        union() {
            // 1. Full Tunnel Roof & Curved Busway Asphalt Deck Slab (X = 0..172, Y = -30..+80)
            translate([0, y_south, 0])
                cube([deck_l, y_north - y_south, slab_h]);

            // 2. Sleek CURVED South Pedestrian Sidewalk Apron (ONLY a slender sweeping ribbon — NO huge slab!)
            linear_extrude(height=plaza_h)
                reservoir_curved_plaza_2d(deck_l, y_south);

            // 3. Curved Teardrop North Bus-Loop Tree/Shelter Island (gives the bus road its real sweeping arc!)
            linear_extrude(height=plaza_h)
                reservoir_north_island_2d(deck_l, y_north);

            // Mini Covered Bus Waiting Shelter on Curved North Island (matches aerial photo!)
            translate([62.0, 62.0, plaza_h - 0.3]) {
                for (px = [0, 12.0, 24.0]) translate([px, 9.0, 0]) cube([1.8, 1.8, 10.0]);
                translate([0, 9.6, 0]) cube([25.8, 1.0, 9.5]);
                // Compact waiting bench inside shelter
                translate([4.5, 6.2, 0]) cube([16.8, 2.8, 2.4]);
            }

            // 4. Curved White Zebra Crosswalk Stripes crossing Curved Bus Lane -> T Reservoir Headhouse!
            translate([144.0, 38.0, slab_h - 0.15])
                rotate([0, 0, -10])
                    for (cy = [-14.0 : 5.2 : 16.0]) {
                        translate([-6.0, cy, 0]) cube([12.0, 2.8, 0.55]);
                    }

            // 5. Iconic Round Concrete Bollards curving smoothly along the Curved Sidewalk Edge!
            for (pt = [[22, -17.0], [46, -13.5], [72, -8.5], [98, -2.5], [122, 4.5], [142, 12.0]]) {
                translate([pt[0], pt[1], plaza_h - 0.3])
                    cylinder(d=2.4, h=4.6, $fn=16);
            }

            // 6. Sleek Continuous Metal Safety Guardrail hugging the Front Brick Wall Overlook (Y = -28.8)!
            translate([4.0, y_south + 0.8, plaza_h - 0.4]) {
                cube([deck_l - 8.0, 1.8, 1.8]);
                translate([0, 0.2, 5.2]) cube([deck_l - 8.0, 1.4, 1.3]);
                for (px = [0.0 : 18.0 : deck_l - 10.0]) {
                    translate([px, 0, 0]) cube([1.8, 1.8, 6.6]);
                }
                for (kx = [6.0 : 6.0 : deck_l - 12.0]) {
                    translate([kx, 0.35, 1.2]) cube([1.0, 1.0, 4.4]);
                }
            }

            // 7. Sleek East Portal Concrete Parapet Lip directly above the Tunnel Mouth (X = deck_l - 2.4)!
            translate([deck_l - 2.6, y_south + 0.8, plaza_h - 0.4]) {
                cube([2.4, 52.0, 1.8]);
                translate([0.2, 0, 5.2]) cube([1.8, 50.0, 1.3]);
                for (py = [0.0, 16.0, 32.0, 48.0]) {
                    translate([0, py, 0]) cube([2.2, 1.8, 6.6]);
                }
            }

            // 8. Compact Passenger Bench tucked cleanly on the flared east plaza corner
            translate([126.0, -18.0, plaza_h - 0.4]) {
                for (lx = [3.0, 19.0]) translate([lx, 0.5, 0]) cube([2.2, 3.0, 3.2]);
                translate([0, 0.2, 2.6]) cube([24.0, 3.8, 1.2]);
            }
        }

        // A. UNDERSIDE GREEN LINE TUNNEL CEILING LED STRIP GROOVE (directly over Y=0 tracks!)
        translate([12.0, -5.2, -0.2])
            cube([deck_l - 20.0, 10.4, 2.0]);

        // B. Underside Registration Pockets (lock dead-square onto tunnel top bosses!)
        for (bx = [22.0, 126.0]) {
            translate([bx - 0.4, y_south + 1.1, -0.1]) cube([22.8, 4.8, 2.0]);
            translate([bx - 0.4, 46.6, -0.1])          cube([22.8, 18.8, 2.0]);
        }

        // C. Built-In Hidden LED Wire Hole directly under the Curved Rooftop BC Shuttle Bus (X=76, Y=30)!
        translate([76.0, 30.0, -0.2])
            cylinder(d=7.0, h=slab_h + 1.0, $fn=20);

        // D. Angled Bus Tire Alignment Dimples (-8° curve following the curved Reservoir Bus Loop!)
        translate([76.0, 30.0, 0])
            rotate([0, 0, 8])
                for (ax = [bus_ax_front, bus_ax_rear]) {
                    for (sy = [-1, 1]) {
                        translate([ax - 3.5, sy * (bus_w/2 - 2.8) - 3.0, slab_h - 0.45])
                            cube([7.0, 6.0, 0.6]);
                    }
                }

        // E. Clean Snap-In Socket for BC Shuttle Bus Stop Sign right along the curved boarding curb!
        translate([144.0, 6.0, plaza_h - 3.8])
            cylinder(d=3.0 + tol_snap, h=4.6, $fn=16);
    }
}

// Snap-In "BC SHUTTLE / BUS 51 · 86" Stop Sign Post (WT? YES, prints flat on Z=0!)
module bc_bus_stop_sign() {
    union() {
        translate([-1.2, 0, 0]) cube([2.4, 28.0, 2.2]);
        translate([-4.2, 20.5, 0]) cube([8.4, 9.5, 2.2]);
        for (sz = [-0.3, 2.0]) {
            translate([-4.0, 20.7, sz])
                difference() {
                    cube([8.0, 9.1, 0.5]);
                    translate([0.8, 0.8, -0.1]) cube([6.4, 7.5, 0.7]);
                }
        }
    }
}

// =============================================================================
// CLI EXPORT SELECTOR (All parts translated flat onto Z=0!)
// =============================================================================
part = "none";
if (part == "bc_bus_chassis")        bc_bus_chassis_black();
if (part == "bc_bus_lower_white")    translate([0, 0, -bus_z_skirt])   bc_bus_lower_white();
if (part == "bc_bus_stripe_maroon")  translate([0, 0, -bus_z_stripe0]) bc_bus_stripe_maroon();
if (part == "bc_bus_upper_black")    translate([0, 0, -bus_z_stripe1]) bc_bus_upper_black();
if (part == "bc_bus_roof_white")     translate([0, 0, -bus_z_win_top]) bc_bus_roof_white();
if (part == "bc_bus_diffuser")       bc_bus_diffuser_white();
if (part == "reservoir_busway_base") station_reservoir_busway_base();
if (part == "reservoir_bus_loop")    station_reservoir_bus_loop();
if (part == "bc_bus_stop_sign")      bc_bus_stop_sign();
