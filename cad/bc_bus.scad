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
bus_r_front   = 2.6;   // Classic upright flat-face Gillig Low Floor transit nose!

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

// Helper: 2D Classic Upright Flat-Face Transit Bus Footprint
module bus_plan_2d(l=bus_l, w=bus_w, r_r=bus_r_rear, r_f=bus_r_front, front_pullback=0) {
    rr = min(r_r, w/2 - 0.5);
    rf = min(r_f, w/2 - 0.5);
    hull() {
        for (sy = [-1, 1]) {
            translate([-l/2 + rr, sy * (w/2 - rr)]) circle(r=rr, $fn=24);
        }
        for (sy = [-1, 1]) {
            translate([ l/2 - rf - front_pullback, sy * (w/2 - rf - 0.25)]) circle(r=rf, $fn=24);
        }
    }
}

// Helper: Smooth Extruded Transit Body Band from z0..z1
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
                                    max(1.0, bus_r_rear - 1.0), max(1.2, bus_r_front - 1.0), pull_bot);
                translate([0, 0, z1 + 0.15])
                    linear_extrude(height=0.1)
                        bus_plan_2d(bus_l - 2*wall - 2*inset_top, bus_w - 2*wall - 2*inset_top,
                                    max(1.0, bus_r_rear - 1.0), max(1.2, bus_r_front - 1.0), pull_top);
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
            linear_extrude(height=2.0) bus_plan_2d(outer_l, outer_w, 1.4, 1.6, pull_parent);
            translate([0, 0, -0.2])
                linear_extrude(height=2.4) bus_plan_2d(inner_l, inner_w, 1.0, 1.2, pull_parent);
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
// 1. BC BUS CHASSIS & 4 SCULPTED TRANSIT WHEELS + LED PORT (Matte Black PLA — v6.3!)
//    Zero wheel-well clipping: pan & inner lip are cleanly notched around all 4 tires!
// =============================================================================
module bc_bus_chassis_black() {
    difference() {
        union() {
            // 1A. Underbody Pan & Alignment Lip — CLEANLY NOTCHED AROUND ALL 4 WHEEL WELLS!
            difference() {
                union() {
                    translate([0, 0, bus_z_skirt])
                        linear_extrude(height=2.4)
                            bus_plan_2d(bus_l - 4.8, bus_w - 5.2, 1.8, 2.0, 0);
                    translate([0, 0, bus_z_skirt + 2.0])
                        linear_extrude(height=2.4)
                            bus_plan_2d(bus_l - 5.2, bus_w - 5.4, 1.6, 1.8, 0);
                }
                for (ax = [bus_ax_front, bus_ax_rear]) {
                    for (sy = [-1, 1]) {
                        translate([ax - 8.2, sy > 0 ? 7.2 : -bus_w/2 - 2.0, bus_z_skirt - 1.0])
                            cube([16.4, bus_w/2 - 5.2, 10.0]);
                    }
                }
            }

            // 1B. Front & Rear Heavy-Duty Rubber Transit Bumpers (firmly embedded into chassis!)
            translate([ bus_l/2 - 4.0, -bus_w/2 + 2.2, bus_z_skirt])
                cube([5.2, bus_w - 4.4, 3.0]);
            translate([-bus_l/2 - 0.8, -bus_w/2 + 2.2, bus_z_skirt])
                cube([4.8, bus_w - 4.4, 2.8]);

            // 1C. Sleek Folded Front 2-Bike Rack Frame mounted firmly onto Front Bumper!
            translate([bus_l/2 + 0.5, -7.8, bus_z_skirt + 0.7]) {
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
                                translate([0, 0, sy > 0 ? -tw/2 + 0.45 : tw/2 - 0.45])
                                    cylinder(d=6.4, h=1.5, center=true, $fn=24);
                            }
                    translate([ax, sy * (bus_w/2 - tw/2 - 0.7), bus_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=2.8, h=tw - 0.4, center=true, $fn=16);
                }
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

        translate([0, 0, -0.5]) cylinder(d=5.8, h=9.5, $fn=20);
        translate([-bus_l, -bus_w, -1.0]) cube([2*bus_l, 2*bus_w, 1.0]);
    }
}

// =============================================================================
// 2. FLAT-FACE LOWER BODY SKIRT (Matte White PLA — v6.3, Zero Clipping!)
// =============================================================================
module bc_bus_lower_white() {
    difference() {
        union() {
            bus_band(bus_z_skirt, bus_z_stripe0, inset_bot=0, inset_top=0, pull_bot=0, pull_top=0, hollow=true);

            for (sy = [-1, 1]) {
                translate([-bus_l/2 + 6.0, sy > 0 ? bus_w/2 - 0.5 : -bus_w/2 - 0.45, bus_z_skirt + 3.2])
                    cube([bus_l - 12.0, 0.95, 1.1]);
            }

            for (ax = [bus_ax_front, bus_ax_rear]) {
                for (sy = [-1, 1]) {
                    translate([ax, sy * (bus_w/2 - 0.85), bus_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=bus_wheel_d + 4.4, h=2.1, center=true, $fn=36);
                }
            }

            bus_reg_lip(bus_z_stripe0, inset_parent=0, pull_parent=0);
        }

        bus_wheel_arches(extra_d=2.8);
        translate([-bus_l, -bus_w, -5.0]) cube([2*bus_l, 2*bus_w, 5.0 + bus_z_skirt]);

        // Recessed twin modern LED headlight pods on upright flat front face (+X)
        for (sy = [-1, 1]) {
            translate([bus_l/2 - 2.4, sy * 9.8, bus_z_skirt + 4.4])
                rotate([0, 90, 0])
                    scale([0.75, 1.25, 1.0])
                        cylinder(d=3.4, h=3.2, $fn=20);
        }
        for (rz = [bus_z_skirt + 3.8, bus_z_skirt + 5.2]) {
            translate([bus_l/2 - 1.8, -5.2, rz]) cube([2.5, 10.4, 0.7]);
        }
        for (ly = [-9.0 : 2.2 : 9.0]) {
            translate([-bus_l/2 - 0.4, ly - 0.4, bus_z_skirt + 3.2])
                cube([1.6, 0.8, 6.2]);
        }
        // Curb-side (-Y) front & center bi-parting transit door recessed outline grooves
        for (dx = [50.0, 54.8, 59.6, -5.0, 0.2, 5.4]) {
            translate([dx - 0.3, -bus_w/2 - 0.6, bus_z_skirt + 0.6])
                cube([0.6, 1.2, bus_z_stripe0 - bus_z_skirt]);
        }
        for (pair = [[50.6, 54.0], [55.4, 58.8]]) {
            translate([pair[0], -bus_w/2 - 1.5, bus_z_stripe0 - 0.6])
                cube([pair[1] - pair[0], 5.5, 3.0]);
        }
    }
}

// =============================================================================
// 3. ICONIC BC MAROON BELTLINE STRIPE (BC Maroon / MBTA Red PLA — v6.3!)
// =============================================================================
module bc_bus_stripe_maroon() {
    difference() {
        union() {
            bus_band(bus_z_stripe0, bus_z_stripe1, inset_bot=0, inset_top=0.1, pull_bot=0, pull_top=0, hollow=true);
            bus_reg_lip(bus_z_stripe1, inset_parent=0.1, pull_parent=0);
        }
        for (pair = [[50.6, 54.0], [55.4, 58.8]]) {
            translate([pair[0], -bus_w/2 - 1.5, bus_z_stripe0 - 0.2])
                cube([pair[1] - pair[0], 5.8, (bus_z_stripe1 - bus_z_stripe0) + 2.2]);
        }
        for (dx = [-5.0, 0.2, 5.4]) {
            translate([dx - 0.3, -bus_w/2 - 0.6, bus_z_stripe0 - 0.1])
                cube([0.6, 1.4, (bus_z_stripe1 - bus_z_stripe0) + 0.2]);
        }
    }
}

// =============================================================================
// 4. UPRIGHT FLAT-FACE PANORAMIC WINDOW BAND & DOORS (Matte Black PLA — v6.3!)
// =============================================================================
module bc_bus_upper_black() {
    win_z0 = bus_z_stripe1 + 0.8;
    win_z1 = bus_z_win_top - 1.2;
    win_h  = win_z1 - win_z0;

    difference() {
        union() {
            // Classic crisp upright flat-face transit upper cabin (subtle 0.6mm side tumblehome only!)
            bus_band(bus_z_stripe1, bus_z_win_top, inset_bot=0.1, inset_top=0.65, pull_bot=0, pull_top=0, hollow=true);
            bus_reg_lip(bus_z_win_top, inset_parent=0.65, pull_parent=0);

            // Sculpted side-view transit mirrors on front A-pillars
            for (sy = [-1, 1]) {
                translate([bus_l/2 - 5.5, sy * (bus_w/2 - 0.8), bus_z_stripe1 + 5.5]) {
                    hull() {
                        translate([0, -sy * 0.8, -1.5]) cube([1.6, 2.0, 2.2], center=true);
                        translate([1.6, sy * 2.1,  0.4]) cube([1.4, 1.5, 3.6], center=true);
                    }
                }
            }
        }

        // 5 Wide Side Passenger Windows + Uninterrupted Full-Height Glazed Front Bi-Parting Door!
        for (wx = [-52.0, -31.0, -10.5, 11.5, 32.5]) {
            translate([wx - 8.8, -bus_w/2 - 2.0, win_z0])
                cube([17.6, bus_w + 4.0, win_h]);
        }
        translate([50.6, -bus_w/2 - 2.0, bus_z_stripe1 - 0.2]) cube([3.4, 5.5, win_h + 1.0]);
        translate([55.4, -bus_w/2 - 2.0, bus_z_stripe1 - 0.2]) cube([3.4, 5.5, win_h + 1.0]);
        translate([47.5,  bus_w/2 - 3.5, win_z0])              cube([12.0, 5.5, win_h]);

        // Wide Upright Panoramic Front Windshield (+X)
        translate([bus_l/2 - 5.5, -bus_w/2 + 3.4, win_z0 - 0.2])
            cube([8.0, bus_w - 6.8, win_h - 1.2]);

        // Illuminated Upright Front "BC SHUTTLE" Destination Sign Slot right above windshield!
        translate([bus_l/2 - 5.5, -9.5, bus_z_win_top - 2.4])
            cube([8.0, 19.0, 2.0]);

        // Rear Transit Window (-X)
        translate([-bus_l/2 - 2.0, -bus_w/2 + 4.8, win_z0 + 1.2])
            cube([6.0, bus_w - 9.6, win_h - 2.6]);
    }
}

// =============================================================================
// 5. CLASSIC FLAT-FACE CROWNED ROOF + BROW + THERMO KING HVAC POD (Matte White PLA — v6.3!)
// =============================================================================
module bc_bus_roof_white() {
    difference() {
        union() {
            hull() {
                translate([0, 0, bus_z_win_top])
                    linear_extrude(height=0.8)
                        bus_plan_2d(bus_l - 1.3, bus_w - 1.3, bus_r_rear, bus_r_front, 0);
                translate([0, 0, bus_z_roof - 0.4])
                    linear_extrude(height=0.4)
                        bus_plan_2d(bus_l - 5.2, bus_w - 5.2, bus_r_rear, bus_r_front, 0);
            }

            // Classic Upright Front Destination Sign Brow Overhang!
            translate([bus_l/2 - 8.0, -10.5, bus_z_win_top])
                cube([7.5, 21.0, 1.6]);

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

        translate([0, 0, bus_z_win_top - 0.2])
            linear_extrude(height=2.2)
                bus_plan_2d(bus_l - 8.2, bus_w - 8.2, 1.4, 1.6, 0);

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
            bus_plan_2d(bus_l - 2*bus_wall - 2.0, bus_w - 2*bus_wall - 1.8, 1.4, 1.6, 0);
        translate([0, 0, -0.2])
            linear_extrude(height=d_h + 0.4)
                bus_plan_2d(bus_l - 2*bus_wall - 3.2, bus_w - 2*bus_wall - 3.0, 1.0, 1.2, 0);
    }
}

// =============================================================================
// 7. RESERVOIR CONCRETE STEPPED STAIRS & TOP CONCRETE LANDING (v6.5!)
//    - 14 real carved concrete steps climbing from below-grade Reservoir platform
//      (Z = 10.2mm) straight UP onto the top concrete landing (Z = 58.2mm) flush with
//      the rooftop concrete plaza & over-track concrete overpass!
//    - Built-in north support ledge (Y = -9..0, Z = 0..52) + registration boss so
//      station_reservoir_plaza_overpass() locks dead-flush over the Green Line tracks
//      directly in front of the T Reservoir shelter (ZERO drop-off ledge!).
//    - Prints 100% FLAT on Z=0 on Prusa MINI+ with ZERO supports! (112 x 53 x 60mm)
// =============================================================================
module station_reservoir_busway_base() {
    land_l  = 40.0;  // Top concrete plaza landing at top of stairs (world X = 158 .. 198, Z=58.2mm!)
    land_w  = 44.0;  // Concrete landing width (local Y = 0 .. 44; world Y = 32 .. 76!)
    plaza_z = 58.2;  // Exact flush height matching rooftop concrete plaza & overpass!
    deck_z  = 52.0;  // Exact tunnel roof / overpass deck seat height!
    plat_z  = 10.2;  // Exact below-grade Reservoir train platform surface height!
    st_x0   = 40.0;  // Top step start X (world X = 198)
    st_x1   = 110.0; // Bottom step foot X landing flush onto Reservoir platform (world X = 268)
    st_w    = 18.0;  // Open concrete stair corridor width (local Y = 0 .. 18)
    n_steps = 14;    // 14 crisp visible 3D concrete steps!
    step_dx = (st_x1 - st_x0) / n_steps;
    step_dz = (plaza_z - plat_z) / n_steps;

    difference() {
        union() {
            // 1. Solid Concrete Top Plaza Extension / Shelter Landing (local X = 0..40, Y = 0..44, Z = 0..58.2)
            cube([land_l, land_w, plaza_z]);

            // 1B. Built-In North Tunnel Wall & Overpass Support Ledge (local X = 0..40, Y = -9..0.5, Z = 0..52)
            //     Aligns cleanly at world Y = 23.0 (exact north wall of 46mm Green Line tunnel bore!)
            translate([0, -9.0, 0])
                cube([land_l, 9.5, deck_z]);
            // Registration boss locking station_reservoir_plaza_overpass() dead-square onto north ledge!
            translate([8.0, -7.2, deck_z - 0.4])
                cube([24.0, 5.4, 2.2]);

            // 2. Real 3D Carved Concrete Stepped Staircase (14 visible steps climbing straight up to concrete!)
            for (s = [0 : n_steps - 1]) {
                sx = st_x0 + s * step_dx;
                sz = plaza_z - (s + 1) * step_dz;
                translate([sx - 0.2, 0, 0])
                    cube([step_dx + 0.4, st_w, sz]);
            }

            // 3. Sleek Concrete Stair Stringer Curbs flanking Front (-Y) & Rear (+Y) of Steps (hold canopy posts!)
            for (sy = [0.0, st_w - 2.6]) {
                hull() {
                    translate([st_x0 - 2.0, sy, 0])  cube([4.0, 2.6, plaza_z + 1.8]);
                    translate([st_x1 - 2.0, sy, 0])  cube([4.0, 2.6, plat_z + 2.2]);
                }
            }

            // 4. Stepped Masonry Retaining Wing-Wall behind Staircase (local X = 40 .. 110, Y = 18 .. 44)
            hull() {
                translate([st_x0 - 1.0, st_w - 0.5, 0])   cube([2.0, land_w - st_w + 0.5, plaza_z]);
                translate([st_x1 - 6.0, st_w - 0.5, 0])   cube([8.0, land_w - st_w + 0.5, plat_z + 6.0]);
            }
        }

        // A. 6 Snap-In Post Sockets along Front & Back Stair Curbs for Open Overhead Stair Canopy!
        for (px = [st_x0 + 4.0, (st_x0 + st_x1)/2, st_x1 - 5.0]) {
            t  = (px - st_x0) / (st_x1 - st_x0);
            pz = plaza_z * (1 - t) + plat_z * t;
            for (py = [1.3, st_w - 1.3]) {
                translate([px, py, pz - 2.2])
                    cylinder(d=2.2 + tol_snap, h=5.5, $fn=16);
            }
        }

        // B. 4 Snap-In Alignment Sockets on Top Concrete Landing (Z = 58.2) where Plaza Shelter snaps cleanly on!
        for (sx = [3.1, 34.9]) {
            for (sy = [4.1, 39.9]) {
                translate([sx, sy, plaza_z - 2.6])
                    cylinder(d=2.4 + tol_snap, h=3.2, $fn=16);
            }
        }

        // C. Self-Supporting 45°-Vaulted Weight-Saving Cavity underneath Concrete Landing!
        hull() {
            translate([6.0, 8.0, -0.2])    cube([28.0, 28.0, 22.2]);
            translate([13.0, 15.0, 40.0])  cube([14.0, 14.0,  1.0]);
        }
    }
}

// =============================================================================
// 7B. OPEN-SIDED OVERHEAD STAIR CANOPY (Dark Slate PLA — NO WALLS, NO WINDOWS!) (v6.5!)
//     Just slim steel support columns holding up a sleek diagonal rain canopy over the
//     visible 3D concrete steps — prints roof-down flat on Z=0 with ZERO supports!
// =============================================================================
module station_reservoir_stair_canopy() {
    plaza_z = 58.2;
    plat_z  = 10.2;
    st_x0   = 40.0;
    st_x1   = 110.0;
    st_w    = 18.0;
    can_h   = 18.5; // Generous open-air headroom above the steps!

    union() {
        // 1. Sleek Sloped Overhead Rain Canopy Roof Slab + Projecting Eaves Fascia (NO walls, NO windows!)
        hull() {
            translate([st_x0 - 6.0, -1.6, plaza_z + can_h])        cube([6.0, st_w + 3.2, 2.2]);
            translate([st_x1 - 2.0, -1.6, plat_z + can_h + 1.0])   cube([6.0, st_w + 3.2, 2.2]);
        }
        // Subtle structural steel eaves ribs underneath canopy edges
        for (sy = [-1.4, st_w + 0.2]) {
            hull() {
                translate([st_x0 - 6.0, sy, plaza_z + can_h - 1.0])      cube([6.0, 1.2, 1.4]);
                translate([st_x1 - 2.0, sy, plat_z + can_h + 0.0])       cube([6.0, 1.2, 1.4]);
            }
        }

        // 2. 6 Slim Vertical Steel Canopy Posts (3 open pairs -> 100% open air, see right through to steps!)
        for (px = [st_x0 + 4.0, (st_x0 + st_x1)/2, st_x1 - 5.0]) {
            t  = (px - st_x0) / (st_x1 - st_x0);
            pz = plaza_z * (1 - t) + plat_z * t;
            top_z = (plaza_z + can_h + 0.8) * (1 - t) + (plat_z + can_h + 1.8) * t;
            for (py = [1.3, st_w - 1.3]) {
                // Vertical post + bottom snap-in pin engaging concrete stair curb socket!
                translate([px, py, pz - 1.6])
                    cylinder(d=2.0, h=(top_z - pz) + 1.8, $fn=16);
            }
        }
    }
}

// =============================================================================
// 7C. OPEN-FRONT WINDOWED BARREL-VAULTED "T RESERVOIR" SHELTER ON CONCRETE! (v6.4!)
//     Sits DIRECTLY ON TOP OF THE CONCRETE PLAZA LANDING (Z = 58.2mm) at top of stairs!
//     - OPEN FRONT (-Y facing tracks/viewer & wide walk-in -X plaza entry!)
//     - WINDOWED side (+X) & back (+Y) walls w/ crisp slim steel mullions (NO dark bunker!)
//     - Iconic ribbed curved barrel-vaulted metal roof + interior waiting bench + "T Reservoir" brow!
//     - Prints flat on its +Y back wall with ZERO supports! (36 x 40 x 28mm)
// =============================================================================
module station_reservoir_plaza_shelter() {
    sh_l   = 34.0; // X = 0 .. 34 (sits cleanly on 40mm concrete landing!)
    sh_w   = 38.0; // Y = 0 .. 38 (sits cleanly on 44mm concrete landing!)
    wall_h = 18.0; // Full above-grade walk-in shelter height
    t_w    =  1.8; // Crisp structural steel frame thickness

    difference() {
        union() {
            // 1. Slim Base Sill Perimeter (on back +Y & side +X/-X only — FRONT -Y IS 100% WIDE OPEN!)
            translate([0, sh_w - t_w, 0]) cube([sh_l, t_w, wall_h]);           // Back windowed wall (+Y)
            translate([sh_l - t_w, 0, 0]) cube([t_w, sh_w, wall_h]);           // East windowed wall (+X)
            translate([0, sh_w - 14.0, 0]) cube([t_w, 14.0, wall_h]);          // Partial West windowed flank (+Y rear corner, front-west open!)
            // Slim Front-Left (-X,-Y) & Front-Right (+X,-Y) Corner Columns framing the OPEN FRONT!
            translate([0, 0, 0])          cube([2.2, 2.2, wall_h]);
            translate([sh_l - 2.2, 0, 0]) cube([2.2, 2.2, wall_h]);

            // 2. Front Overhead "T Reservoir" Header Beam spanning the OPEN FRONT entryway!
            translate([0, 0, wall_h - 4.2]) cube([sh_l, 2.4, 4.2]);
            // West side overhead lintel beam above the open walk-in bus-plaza entry!
            translate([0, 0, wall_h - 3.2]) cube([2.2, sh_w, 3.2]);

            // 3. Projecting Roof Eaves Cornice + Clean UPPER HALF-CYLINDER Ribbed Barrel-Vault Roof!
            translate([-1.4, -1.2, wall_h - 0.6]) cube([sh_l + 2.8, sh_w + 2.4, 1.5]);
            intersection() {
                union() {
                    translate([sh_l/2, -1.0, wall_h + 0.7])
                        rotate([-90, 0, 0])
                            scale([1.0, 0.54, 1.0])
                                cylinder(d=sh_l + 1.8, h=sh_w + 2.0, $fn=44);
                    for (ry = [2.5, 11.0, 19.0, 27.0, 35.5]) {
                        translate([sh_l/2, ry - 0.7, wall_h + 0.7])
                            rotate([-90, 0, 0])
                                scale([1.02, 0.56, 1.0])
                                    cylinder(d=sh_l + 2.6, h=1.4, $fn=44);
                    }
                }
                // Clean upper half-arch only -> ZERO belly hanging down into the open front!
                translate([-5.0, -5.0, wall_h + 0.5])
                    cube([sh_l + 10.0, sh_w + 10.0, 20.0]);
            }

            // 4. Compact Interior Waiting Bench mounted cleanly against the windowed back wall!
            translate([6.0, sh_w - 6.2, 2.6]) cube([22.0, 4.6, 1.2]);
            for (bx = [8.0, 24.0]) translate([bx, sh_w - 5.2, 0]) cube([1.8, 3.4, 2.8]);

            // 5. Recessed "T Reservoir" Sign Plaque Frame right on the Open Front Header Brow!
            translate([3.5, -0.8, wall_h - 3.8])
                difference() {
                    cube([27.0, 1.4, 3.4]);
                    translate([0.9, -0.3, 0.5]) cube([25.2, 1.0, 2.4]);
                }

            // 6. 4 Bottom Snap-In Pins centered cleanly under all 4 corner columns!
            for (px = [1.1, sh_l - 1.1]) {
                for (py = [1.1, sh_w - 1.1]) {
                    translate([px, py, -2.0]) cylinder(d=2.0, h=2.6, $fn=16);
                }
            }
        }

        // A. LARGE OPEN WINDOW BAY CUTOUTS on Back Wall (+Y) — 3 Crisp Window Panes!
        for (wx = [3.2, 13.0, 22.8]) {
            translate([wx, sh_w - t_w - 1.0, 3.2])
                cube([8.0, t_w + 2.0, wall_h - 6.6]);
        }

        // B. LARGE OPEN WINDOW BAY CUTOUTS on East Side Wall (+X) — 3 Crisp Window Panes!
        for (wy = [3.6, 14.6, 25.6]) {
            translate([sh_l - t_w - 1.0, wy, 3.2])
                cube([t_w + 2.0, 9.2, wall_h - 6.6]);
        }

        // C. Open Window Bay on Rear-West Side Flank (-X)
        translate([-1.0, sh_w - 11.8, 3.2])
            cube([t_w + 2.0, 8.6, wall_h - 6.6]);
    }
}

// Helper: Smooth 2D Curved Concrete Sidewalk Ribbon around the Bus Loop -> Widening into East Station Platform!
module reservoir_curved_plaza_2d(deck_l=172.0, y_south=-30.0) {
    polygon(points=[
        [0.0,    y_south],
        [deck_l, y_south],
        [deck_l,  78.0],    // Seamless flush concrete station platform connecting straight to shelter & overpass!
        [156.0,   78.0],
        [150.0,   56.0],
        [145.0,   36.0],    // Clean curved sidewalk ribbon sweeping around the bus loop!
        [136.0,   18.0],
        [120.0,    4.0],
        [ 98.0,   -6.0],
        [ 72.0,  -13.5],
        [ 44.0,  -18.0],
        [ 18.0,  -20.5],
        [  0.0,  -22.0]
    ]);
}

// Helper: Smooth 2D Curved North-West Teardrop Bus-Shelter Island (frames the sweeping curved road!)
module reservoir_north_island_2d(deck_l=172.0, y_north=80.0) {
    polygon(points=[
        [  8.0, y_north],
        [ 90.0, y_north],
        [ 86.0, 72.0],
        [ 74.0, 63.0],
        [ 56.0, 58.0],
        [ 38.0, 58.5],
        [ 20.0, 64.5],
        [ 10.0, 73.0]
    ]);
}

// =============================================================================
// 8. CURVED ROOFTOP RESERVOIR BUS ZONE DECK DIRECTLY ON TOP OF TUNNEL! (v6.5!)
//    Snaps flush onto station_reservoir_tunnel_cave() at Z = 52.0mm!
//    - Sleek curved concrete SIDEWALK around the bus loop widening cleanly into the
//      station PLATFORM on the east edge (seamless flush transition onto overpass!)
//    - Recessed SE corner dirt/mulch planter edge continuing into the overpass corner!
//    - Size: 172 x 110 x 16 mm -> Prints 100% FLAT on Z=0 on Prusa MINI+ (ZERO supports)!
// =============================================================================
module station_reservoir_bus_loop() {
    deck_l  = 172.0; // Exact match to tunnel length (world X = -14 .. 158)
    y_south = -30.0; // Tight front brick wall edge
    y_north =  80.0; // North embankment edge
    slab_h  =   4.4; // Solid tunnel ceiling + curved asphalt roadway thickness
    plaza_h =   6.2; // Raised curved concrete sidewalk & station platform (+1.8mm curb!)

    difference() {
        union() {
            // 1. Full Tunnel Roof & Curved Busway Asphalt Deck Slab (local X = 0..172, Y = -30..+80)
            translate([0, y_south, 0])
                cube([deck_l, y_north - y_south, slab_h]);

            // 2. Sleek CURVED Sidewalk around Bus Loop widening into East Concrete Platform!
            linear_extrude(height=plaza_h)
                reservoir_curved_plaza_2d(deck_l, y_south);

            // 3. Curved North-West Teardrop Bus-Loop Island (gives the bus road its real sweeping arc!)
            linear_extrude(height=plaza_h)
                reservoir_north_island_2d(deck_l, y_north);

            // Mini Covered Bus Waiting Shelter on Curved North-West Island (matches aerial photo!)
            translate([34.0, 64.0, plaza_h - 0.3]) {
                for (px = [0, 12.0, 24.0]) translate([px, 9.0, 0]) cube([1.8, 1.8, 10.0]);
                translate([0, 9.6, 0]) cube([25.8, 1.0, 9.5]);
                translate([4.5, 6.2, 0]) cube([16.8, 2.8, 2.4]);
            }

            // 4. White Zebra Crosswalk Stripes crossing Curved Bus Exit Road between North Island & Plaza!
            translate([115.0, 68.0, slab_h - 0.15])
                rotate([0, 0, -24])
                    for (cx = [-12.0 : 5.2 : 14.0]) {
                        translate([cx, -6.0, 0]) cube([2.8, 12.0, 0.55]);
                    }

            // 5. Iconic Round Concrete Bollards curving smoothly along the Sidewalk Curb!
            for (pt = [[22, -18.5], [46, -15.5], [72, -11.0], [98, -4.0], [120, 6.5], [136, 21.5], [144, 41.0]]) {
                translate([pt[0], pt[1], plaza_h - 0.3])
                    cylinder(d=2.4, h=4.6, $fn=16);
            }

            // 6. Sleek Continuous Metal Safety Guardrail hugging Front Brick Wall Overlook (Y = -29.2)!
            //    Runs cleanly right to X = 172 so it joins seamlessly with station_reservoir_plaza_overpass()!
            translate([4.0, y_south + 0.8, plaza_h - 0.4]) {
                cube([deck_l - 4.0, 1.8, 1.8]);
                translate([0, 0.2, 5.2]) cube([deck_l - 4.0, 1.4, 1.3]);
                for (px = [0.0 : 18.0 : deck_l - 6.0]) {
                    translate([px, 0, 0]) cube([1.8, 1.8, 6.6]);
                }
                for (kx = [6.0 : 6.0 : deck_l - 8.0]) {
                    translate([kx, 0.35, 1.2]) cube([1.0, 1.0, 4.4]);
                }
            }
        }

        // A. Subtle Recessed Dirt/Mulch Planter Corner Pocket (west taper meeting overpass corner bed!)
        //    Leaves a clean 14mm+ curved concrete sidewalk all around the bus loop!
        translate([0, 0, plaza_h - 0.9])
            linear_extrude(height=1.2)
                polygon(points=[
                    [154.0, -26.0],
                    [172.5, -26.0],
                    [172.5,  -7.0],
                    [163.0,  -7.0]
                ]);

        // B. UNDERSIDE GREEN LINE TUNNEL CEILING LED STRIP GROOVE (directly over Y=0 tracks!)
        translate([12.0, -5.2, -0.2])
            cube([deck_l - 11.0, 10.4, 2.0]);

        // C. Underside Registration Pockets (lock dead-square onto tunnel top bosses!)
        for (bx = [22.0, 126.0]) {
            translate([bx - 0.4, y_south + 1.1, -0.1]) cube([22.8, 4.8, 2.0]);
            translate([bx - 0.4, 46.6, -0.1])          cube([22.8, 18.8, 2.0]);
        }

        // D. Built-In Hidden LED Wire Hole directly under the Curved Rooftop BC Shuttle Bus (X=64, Y=28)!
        translate([64.0, 28.0, -0.2])
            cylinder(d=7.0, h=slab_h + 1.0, $fn=20);

        // E. Angled Bus Tire Alignment Dimples (+10° curve following the curved Reservoir Bus Loop!)
        translate([64.0, 28.0, 0])
            rotate([0, 0, 10])
                for (ax = [bus_ax_front, bus_ax_rear]) {
                    for (sy = [-1, 1]) {
                        translate([ax - 3.5, sy * (bus_w/2 - 2.8) - 3.0, slab_h - 0.45])
                            cube([7.0, 6.0, 0.6]);
                    }
                }

        // F. Clean Snap-In Socket for BC Shuttle Bus Stop Sign right along the curved boarding sidewalk!
        translate([138.0, 14.0, plaza_h - 3.8])
            cylinder(d=3.0 + tol_snap, h=4.6, $fn=16);
    }
}

// =============================================================================
// 8B. RESERVOIR OVER-TRACK CONCRETE PLAZA OVERPASS + BENCH BY SHELTER + CORNER DIRT BED (v6.5!)
//     Snaps directly onto station_reservoir_brick_wing_pier() (south) & station_reservoir_busway_base()
//     north ledge at Z = 52.0mm -> top surface DEAD FLUSH at Z = 58.2mm directly in front of the
//     open-front T Reservoir shelter over the Green Line tracks (ZERO drop-off ledge!).
//     - Wide flush concrete station platform directly outside shelter (-Y walk-out)
//     - Waiting bench positioned right beside the T Reservoir shelter!
//     - Recessed corner dirt/mulch planter bed w/ sculpted stones in the very SE corner!
//     - Continuous South & East overlook safety guardrails!
//     - Size: 40 x 62.5 x 12.8 mm -> Prints 100% FLAT on Z=0 on Prusa MINI+ (ZERO supports)!
// =============================================================================
module station_reservoir_plaza_overpass() {
    ov_l    = 40.0;  // World X = 158 .. 198 (aligns dead-flush with shelter & stairs!)
    y_south = -30.0; // Flush with south brick wing pier!
    y_north =  32.5; // Overlaps cleanly onto busway_base north ledge (Y = 23..32.5)!
    plaza_h =   6.2; // World Z = 52.0 .. 58.2 (DEAD FLUSH with bus loop & shelter concrete!)

    union() {
        difference() {
            union() {
                // 1. Solid Flush Concrete Platform Deck bridging straight over the Green Line tracks!
                translate([0, y_south, 0])
                    cube([ov_l, y_north - y_south, plaza_h]);

                // 2. Seamless South Front Safety Guardrail Continuation (Y = -29.2, local X = 0 .. 40)
                translate([0, y_south + 0.8, plaza_h - 0.4]) {
                    cube([ov_l, 1.8, 1.8]);
                    translate([0, 0.2, 5.2]) cube([ov_l, 1.4, 1.3]);
                    for (px = [14.0, 28.0, ov_l - 1.8]) {
                        translate([px, 0, 0]) cube([1.8, 1.8, 6.6]);
                    }
                    for (kx = [2.0 : 6.0 : ov_l - 4.0]) {
                        translate([kx, 0.35, 1.2]) cube([1.0, 1.0, 4.4]);
                    }
                }

                // 3. East Overlook Safety Guardrail along New Over-Track Edge (local X = 38.2 .. 40.0, Y = -29.2 .. +31.8)
                translate([ov_l - 1.8, y_south + 0.8, plaza_h - 0.4]) {
                    cube([1.8, (y_north - 0.7) - (y_south + 0.8), 1.8]);
                    translate([0.2, 0, 5.2]) cube([1.4, (y_north - 0.7) - (y_south + 0.8), 1.3]);
                    for (py = [0.0, 15.0, 30.0, 45.0, (y_north - 0.7) - (y_south + 0.8) - 1.8]) {
                        translate([0, py, 0]) cube([1.8, 1.8, 6.6]);
                    }
                    for (ky = [5.0 : 5.5 : (y_north - 0.7) - (y_south + 0.8) - 4.0]) {
                        translate([0.35, ky, 1.2]) cube([1.0, 1.0, 4.4]);
                    }
                }

                // 4. Passenger Waiting Bench RIGHT BY THE T RESERVOIR SHELTER!
                //    Mounted along the east platform edge right outside the open shelter entrance (Y = 4..28)!
                translate([ov_l - 7.8, 4.0, plaza_h - 0.4]) {
                    for (ly = [3.0, 19.0]) translate([0.5, ly, 0]) cube([3.2, 2.2, 3.2]);
                    translate([0.2, 0, 2.6]) cube([4.0, 24.0, 1.2]);
                    // Subtle backrest slats facing west onto the open concrete platform
                    translate([3.4, 0.4, 3.4]) cube([0.9, 23.2, 3.0]);
                }
            }

            // A. Recessed Dirt/Mulch Corner Planter Bed in the Very SE Corner of the Concrete!
            //    Clean concrete curb rim borders the east (X=34..38) and north (Y=-7..+32.5) station platform!
            translate([-0.5, -26.0, plaza_h - 0.9])
                cube([34.5, 19.0, 1.2]);

            // B. Underside Registration Pockets (lock cleanly onto brick wing pier south & busway_base north ledge!)
            translate([7.6, y_south + 1.1, -0.1]) cube([24.8, 4.8, 2.1]);
            translate([7.6, 24.4, -0.1])          cube([24.8, 6.2, 2.1]);

            // C. Underside Tunnel Ceiling LED Strip Groove Continuation over Track Centerline (Y = 0)!
            translate([-0.5, -5.2, -0.2])
                cube([ov_l - 6.0, 10.4, 2.0]);
        }

        // 5. Sculpted Low Landscaping Boulders/Shrub Mounds sitting proudly inside the Recessed SE Corner Dirt Bed!
        for (rock = [[8.0, -19.5, 4.8, 3.8, 2.8], [19.5, -14.0, 5.6, 4.2, 3.2], [28.0, -21.0, 4.2, 3.4, 2.4]]) {
            translate([rock[0], rock[1], plaza_h - 1.1])
                scale([1.0, rock[3]/rock[2], rock[4]/rock[2]])
                    sphere(d=rock[2], $fn=18);
        }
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
// CLI EXPORT SELECTOR (All parts oriented for ZERO-SUPPORT flat printing on Z=0!)
// =============================================================================
part = "none";
if (part == "bc_bus_chassis")            bc_bus_chassis_black();
if (part == "bc_bus_lower_white")        translate([0, 0, -bus_z_skirt])   bc_bus_lower_white();
if (part == "bc_bus_stripe_maroon")      translate([0, 0, -bus_z_stripe0]) bc_bus_stripe_maroon();
if (part == "bc_bus_upper_black")        translate([0, 0, -bus_z_stripe1]) bc_bus_upper_black();
if (part == "bc_bus_roof_white")         translate([0, 0, -bus_z_win_top]) bc_bus_roof_white();
if (part == "bc_bus_diffuser")           bc_bus_diffuser_white();
if (part == "reservoir_busway_base")     station_reservoir_busway_base();
if (part == "reservoir_stair_canopy")    rotate([0, 145.6, 0]) station_reservoir_stair_canopy();
if (part == "reservoir_plaza_shelter")   rotate([-90, 0, 0])   station_reservoir_plaza_shelter();
if (part == "reservoir_bus_loop")        station_reservoir_bus_loop();
if (part == "reservoir_plaza_overpass")  station_reservoir_plaza_overpass();
if (part == "bc_bus_stop_sign")          bc_bus_stop_sign();
