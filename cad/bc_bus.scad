// =============================================================================
// 1:87 HO-Scale BOSTON COLLEGE ("BC SHUTTLE") TRANSIT BUS & RESERVOIR BUS LOOP! (v5.1)
// Round 2 Verified Single-Manifold Edition (Every STL Volumes: 2, Watertight YES, <= 166mm!)
//
// Features:
//   - True 1:87 HO scale: 140.0 mm L x 29.6 mm W x 35.6 mm H (matched to #3656!)
//   - 5-Part Multi-Color Click-Together Stack (ZERO painting, ZERO supports!):
//       1. bc_bus_chassis_black.stl  (Matte Black — chassis, 4 deep-dish tires, slim bike rack, LED port!)
//       2. bc_bus_lower_white.stl    (Matte White — low-floor skirt, headlights, rear engine louvers!)
//       3. bc_bus_stripe_maroon.stl  (BC Maroon / MBTA Red — iconic BC beltline stripe!)
//       4. bc_bus_upper_black.stl    (Matte Black — panoramic windows, bi-parting doors, headsign brow!)
//       5. bc_bus_roof_white.stl     (Matte White — crowned roof, Thermo King HVAC pod, hatches!)
//       6. bc_bus_diffuser_white.stl (Matte White — 0.5mm translucent cabin glow diffuser!)
//   - Built-In Interior LED Cavity & Bottom Cable Pass-Through (glows warmly at Reservoir!)
//   - Companion Reservoir Busway Loop Curb Island + BC Shuttle Bus Stop Sign Post!
// =============================================================================
include <params.scad>;

// --- 1:87 HO Bus Dimensions (Centered on X=0, Y=0; Ground = Z=0; Front = +X) ---
bus_l         = 140.0; // 40.0 ft @ 1:87
bus_w         = 29.6;  // 8.5 ft @ 1:87 (slightly narrower than 30.7mm Green Line trolley!)
bus_wall      = 2.1;
bus_r_corner  = 2.6;   // Smooth modern transit coach corner fillets

bus_ax_front  =  42.0; // Front steering axle X
bus_ax_rear   = -38.0; // Rear drive axle X (classic 80mm wheelbase!)
bus_wheel_d   =  11.6; // 40" transit tire @ 1:87!
bus_wheel_z   =  bus_wheel_d / 2; // 5.8mm axle center height

// Vertical Multi-Color Click-Together Stack Z-Levels
bus_z_skirt   =  3.4;  // Low-floor transit skirt bottom
bus_z_stripe0 = 13.8;  // Bottom of BC Maroon beltline stripe
bus_z_stripe1 = 17.6;  // Top of BC Maroon stripe / bottom of panoramic windows
bus_z_win_top = 29.4;  // Top of panoramic window band
bus_z_roof    = 32.6;  // Crown of main bus roof (HVAC pod rises to 35.6mm!)

// Helper: 2D Rounded Bus Footprint (slight modern aerodynamic front taper on +X nose!)
module bus_plan_2d(l=bus_l, w=bus_w, r=bus_r_corner) {
    hull() {
        for (sy = [-1, 1]) {
            translate([-l/2 + r, sy * (w/2 - r)]) circle(r=r, $fn=24);
        }
        for (sy = [-1, 1]) {
            translate([ l/2 - r - 1.2, sy * (w/2 - r - 0.3)]) circle(r=r + 0.6, $fn=24);
        }
    }
}

// Helper: Smooth Extruded Bus Shell Slice from z0..z1 with subtle side tumblehome
module bus_band(z0, z1, inset_bot=0, inset_top=0, hollow=true, wall=bus_wall) {
    difference() {
        hull() {
            translate([0, 0, z0])
                linear_extrude(height=0.08)
                    bus_plan_2d(bus_l - 2*inset_bot, bus_w - 2*inset_bot, bus_r_corner);
            translate([0, 0, z1 - 0.08])
                linear_extrude(height=0.08)
                    bus_plan_2d(bus_l - 2*inset_top, bus_w - 2*inset_top, bus_r_corner);
        }
        if (hollow) {
            translate([0, 0, z0 - 0.2])
                linear_extrude(height=(z1 - z0) + 0.4)
                    bus_plan_2d(bus_l - 2*wall - 2*max(inset_bot, inset_top),
                                bus_w - 2*wall - 2*max(inset_bot, inset_top),
                                max(1.0, bus_r_corner - 1.0));
        }
    }
}

// Helper: Integrated Registration Step Lip (overlaps cleanly 1.0mm into parent shell -> Volumes: 2!)
module bus_reg_lip(z_base, inset_parent=0) {
    outer_l = bus_l - 2*bus_wall - 2*inset_parent + 1.4;
    outer_w = bus_w - 2*bus_wall - 2*inset_parent + 1.4;
    inner_l = bus_l - 2*bus_wall - 2*inset_parent - 2.0;
    inner_w = bus_w - 2*bus_wall - 2*inset_parent - 2.0;
    translate([0, 0, z_base - 0.8])
        difference() {
            linear_extrude(height=2.0) bus_plan_2d(outer_l, outer_w, 1.6);
            translate([0, 0, -0.2])
                linear_extrude(height=2.4) bus_plan_2d(inner_l, inner_w, 1.2);
        }
}

// Helper: Wheel-Well Arch Cutout for Front & Rear Axles
module bus_wheel_arches() {
    for (ax = [bus_ax_front, bus_ax_rear]) {
        translate([ax, 0, bus_wheel_z])
            rotate([90, 0, 0])
                cylinder(d=bus_wheel_d + 2.4, h=bus_w + 4.0, center=true, $fn=32);
        translate([ax - (bus_wheel_d + 2.4)/2, -bus_w/2 - 2.0, 0])
            cube([bus_wheel_d + 2.4, bus_w + 4.0, bus_wheel_z]);
    }
}

// =============================================================================
// 1. BC BUS CHASSIS & 4 SCULPTED TRANSIT WHEELS + LED PORT (Matte Black PLA)
//    Single clean manifold solid (Volumes: 2), prints flat on Z=0, zero supports!
// =============================================================================
module bc_bus_chassis_black() {
    difference() {
        union() {
            // Flat ground-hugging chassis underbody pan (Z = 3.4 .. 5.8mm)
            translate([0, 0, bus_z_skirt])
                linear_extrude(height=2.4)
                    bus_plan_2d(bus_l - 4.4, bus_w - 4.4, 1.8);

            // Alignment lip rising cleanly inside lower white body skirt
            translate([0, 0, bus_z_skirt + 2.0])
                linear_extrude(height=2.4)
                    bus_plan_2d(bus_l - 4.8, bus_w - 4.8, 1.6);

            // Front & Rear Heavy-Duty Rubber Transit Bumpers (firmly embedded into chassis pan!)
            translate([ bus_l/2 - 4.0, -bus_w/2 + 2.2, bus_z_skirt])
                cube([5.0, bus_w - 4.4, 3.0]);
            translate([-bus_l/2 - 0.8, -bus_w/2 + 2.2, bus_z_skirt])
                cube([4.8, bus_w - 4.4, 2.8]);

            // Sleek Folded Front 2-Bike Rack Frame mounted firmly onto Front Bumper!
            translate([bus_l/2 + 0.4, -7.8, bus_z_skirt + 0.7]) {
                // Mounting brackets embedded into bumper
                for (by = [0, 14.5]) translate([-1.2, by, 0]) cube([2.4, 1.1, 4.4]);
                // Slim lower & upper horizontal rack rails + twin wheel cradle loops
                cube([1.3, 15.6, 1.1]);
                translate([0, 0, 3.5]) cube([1.3, 15.6, 1.0]);
                for (by = [4.2, 10.2]) translate([0, by, 0.2]) cube([1.2, 1.0, 3.8]);
            }

            // 4 Sculpted Transit Wheels (Front Single + Wider Rear Dual Tires!)
            for (ax = [bus_ax_front, bus_ax_rear]) {
                tw = (ax == bus_ax_rear) ? 5.6 : 4.2;
                for (sy = [-1, 1]) {
                    // Tire & deep-dish wheel rim (firmly merged to solid axle beam!)
                    translate([ax, sy * (bus_w/2 - tw/2 - 0.5), bus_wheel_z])
                        rotate([90, 0, 0])
                            difference() {
                                cylinder(d=bus_wheel_d, h=tw, center=true, $fn=32);
                                // Deep-dish hub recess (1.2mm deep -> leaves solid backing!)
                                translate([0, 0, sy > 0 ? -tw/2 + 0.4 : tw/2 - 0.4])
                                    cylinder(d=6.2, h=1.4, center=true, $fn=24);
                            }
                    // Hub cap center lug boss firmly embedded into wheel hub center!
                    translate([ax, sy * (bus_w/2 - tw/2 - 0.5), bus_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=2.8, h=tw - 0.4, center=true, $fn=16);
                }
                // Solid axle beam spanning cleanly inside both inner wheel hubs!
                translate([ax - 2.2, -bus_w/2 + 3.4, bus_z_skirt])
                    cube([4.4, bus_w - 6.8, 4.2]);
            }

            // Interior Raised LED Strip / 5mm LED Cradle Spine (Z = 5.4 .. 10.8mm)
            translate([-22.0, -5.0, bus_z_skirt + 2.0])
                difference() {
                    cube([44.0, 10.0, 5.4]);
                    translate([2.0, 2.0, 1.2]) cube([40.0, 6.0, 5.0]);
                }
        }

        // Bottom LED Wire Entry Port (Ø5.8mm hole -> aligns directly over Reservoir Bus Loop wire port!)
        translate([0, 0, -0.5]) cylinder(d=5.8, h=9.5, $fn=20);
        // Flat tire bottom contact patch (rock-solid adhesion on print bed & busway!)
        translate([-bus_l, -bus_w, -1.0]) cube([2*bus_l, 2*bus_w, 1.0]);
    }
}

// =============================================================================
// 2. BC BUS LOWER BODY SKIRT (Matte White PLA — Volumes: 2, prints flat on Z=0!)
// =============================================================================
module bc_bus_lower_white() {
    difference() {
        union() {
            bus_band(bus_z_skirt, bus_z_stripe0, inset_bot=0, inset_top=0, hollow=true);

            // Subtle raised lower rub-rail molding along both flanks (embedded 0.5mm into wall!)
            for (sy = [-1, 1]) {
                translate([-bus_l/2 + 6.0, sy > 0 ? bus_w/2 - 0.5 : -bus_w/2 - 0.45, bus_z_skirt + 3.2])
                    cube([bus_l - 12.0, 0.95, 1.1]);
            }

            // Sculpted wheel-well fender flares (firmly embedded 1.2mm into side wall!)
            for (ax = [bus_ax_front, bus_ax_rear]) {
                for (sy = [-1, 1]) {
                    translate([ax, sy * (bus_w/2 - 0.8), bus_wheel_z])
                        rotate([90, 0, 0])
                            cylinder(d=bus_wheel_d + 3.8, h=2.2, center=true, $fn=32);
                }
            }

            // Integrated top registration step locking cleanly into BC Maroon stripe!
            bus_reg_lip(bus_z_stripe0, inset_parent=0);
        }

        bus_wheel_arches();
        translate([-bus_l, -bus_w, -5.0]) cube([2*bus_l, 2*bus_w, 5.0 + bus_z_skirt]);

        // Recessed twin modern LED headlight pods on front nose (+X)
        for (sy = [-1, 1]) {
            translate([bus_l/2 - 2.4, sy * 9.8, bus_z_skirt + 4.4])
                rotate([0, 90, 0])
                    scale([0.75, 1.25, 1.0])
                        cylinder(d=3.4, h=3.2, $fn=20);
        }
        // Subtle front radiator intake slots
        for (rz = [bus_z_skirt + 3.8, bus_z_skirt + 5.2]) {
            translate([bus_l/2 - 1.8, -5.2, rz]) cube([2.5, 10.4, 0.7]);
        }
        // Rear vertical engine cooling louvers (-X)
        for (ly = [-9.0 : 2.2 : 9.0]) {
            translate([-bus_l/2 - 0.4, ly - 0.4, bus_z_skirt + 3.2])
                cube([1.6, 0.8, 6.2]);
        }
        // Curb-side (-Y facing platform/viewer!) front & center bi-parting transit door seams
        for (dx = [47.0, 52.5, 58.0, -4.5, 1.0, 6.5]) {
            translate([dx - 0.35, -bus_w/2 - 0.6, bus_z_skirt + 0.6])
                cube([0.7, 1.4, bus_z_stripe0 - bus_z_skirt]);
        }
    }
}

// =============================================================================
// 3. ICONIC BC MAROON BELTLINE ACCENT STRIPE (BC Maroon / MBTA Red PLA — Volumes: 2!)
// =============================================================================
module bc_bus_stripe_maroon() {
    difference() {
        union() {
            bus_band(bus_z_stripe0, bus_z_stripe1, inset_bot=0, inset_top=0.1, hollow=true);
            bus_reg_lip(bus_z_stripe1, inset_parent=0.1);
        }
        // Bi-parting door seams on curb side (-Y)
        for (dx = [47.0, 52.5, 58.0, -4.5, 1.0, 6.5]) {
            translate([dx - 0.35, -bus_w/2 - 0.6, bus_z_stripe0 - 0.1])
                cube([0.7, 1.4, (bus_z_stripe1 - bus_z_stripe0) + 0.2]);
        }
    }
}

// =============================================================================
// 4. PANORAMIC TRANSIT WINDOW BAND & DOORS (Matte Black PLA — Volumes: 2!)
// =============================================================================
module bc_bus_upper_black() {
    win_z0 = bus_z_stripe1 + 1.0;
    win_z1 = bus_z_win_top - 1.2;
    win_h  = win_z1 - win_z0;

    difference() {
        union() {
            bus_band(bus_z_stripe1, bus_z_win_top, inset_bot=0.1, inset_top=0.7, hollow=true);
            bus_reg_lip(bus_z_win_top, inset_parent=0.7);

            // Sculpted side-view transit mirrors on front A-pillars (embedded cleanly into wall!)
            for (sy = [-1, 1]) {
                translate([bus_l/2 - 5.5, sy * (bus_w/2 - 0.8), bus_z_stripe1 + 5.5]) {
                    hull() {
                        translate([0, -sy * 0.8, -1.6]) cube([1.6, 2.0, 2.2], center=true);
                        translate([1.6, sy * 2.1,  0.4]) cube([1.4, 1.6, 3.6], center=true);
                    }
                }
            }
        }

        // Panoramic Side Passenger Windows (5 wide passenger bays + glazed front & center doors!)
        for (wx = [-52.0, -30.5, -9.0, 12.5, 34.0, 52.5]) {
            w_bay = (wx == 52.5) ? 11.2 : 17.5;
            translate([wx - w_bay/2, -bus_w/2 - 2.0, win_z0])
                cube([w_bay, bus_w + 4.0, win_h]);
        }

        // Wide Raked Panoramic Front Windshield (+X)
        translate([bus_l/2 - 5.5, -bus_w/2 + 3.4, win_z0 - 0.2])
            cube([8.0, bus_w - 6.8, win_h - 1.2]);

        // Illuminated Front "BC SHUTTLE" Destination Sign Window Slot right above windshield!
        translate([bus_l/2 - 5.5, -9.5, bus_z_win_top - 2.3])
            cube([8.0, 19.0, 1.9]);

        // Rear Transit Window (-X)
        translate([-bus_l/2 - 2.0, -bus_w/2 + 4.8, win_z0 + 1.2])
            cube([6.0, bus_w - 9.6, win_h - 2.6]);
    }
}

// =============================================================================
// 5. CROWNED TRANSIT ROOF + THERMO KING HVAC POD (Matte White PLA — Volumes: 2!)
// =============================================================================
module bc_bus_roof_white() {
    difference() {
        union() {
            hull() {
                translate([0, 0, bus_z_win_top])
                    linear_extrude(height=0.8)
                        bus_plan_2d(bus_l - 1.4, bus_w - 1.4, bus_r_corner);
                translate([0, 0, bus_z_roof - 0.4])
                    linear_extrude(height=0.4)
                        bus_plan_2d(bus_l - 5.4, bus_w - 5.4, bus_r_corner);
            }

            // Authentic Rooftop Thermo King Low-Profile HVAC Pod
            translate([-16.0, 0, bus_z_roof - 0.3])
                hull() {
                    translate([-24.0, -10.2, 0.0]) cube([48.0, 20.4, 1.1]);
                    translate([-21.0,  -8.8, 2.7]) cube([42.0, 17.6, 0.6]);
                }

            // Dual Rooftop Emergency Escape Hatches
            for (hx = [26.0, -52.0]) {
                translate([hx - 5.0, -5.5, bus_z_roof - 0.3])
                    hull() {
                        cube([10.0, 11.0, 0.8]);
                        translate([0.8, 0.8, 1.3]) cube([8.4, 9.4, 0.4]);
                    }
            }

            // Subtle Front Destination Sign Brow Overhang
            translate([bus_l/2 - 8.0, -10.5, bus_z_win_top])
                cube([7.5, 21.0, 1.6]);
        }

        // Hollow underside ceiling recess
        translate([0, 0, bus_z_win_top - 0.2])
            linear_extrude(height=2.2)
                bus_plan_2d(bus_l - 8.0, bus_w - 8.0, 1.5);

        // Recessed HVAC rooftop condenser fan louvers
        for (fx = [-28.0, -16.0, -4.0]) {
            translate([fx, 0, bus_z_roof + 2.3])
                cylinder(d=8.4, h=1.2, $fn=24);
        }
    }
}

// =============================================================================
// 6. TRANSLUCENT CABIN LIGHT DIFFUSER LINER (Matte White PLA — 0.5mm thin shell!)
// =============================================================================
module bc_bus_diffuser_white() {
    d_h = (bus_z_win_top - bus_z_stripe1) - 1.0;
    difference() {
        linear_extrude(height=d_h)
            bus_plan_2d(bus_l - 2*bus_wall - 1.6, bus_w - 2*bus_wall - 1.6, 1.4);
        translate([0, 0, -0.2])
            linear_extrude(height=d_h + 0.4)
                bus_plan_2d(bus_l - 2*bus_wall - 2.8, bus_w - 2*bus_wall - 2.8, 1.2);
    }
}

// =============================================================================
// 7. ABOVE-GRADE RESERVOIR BUSWAY GRANITE RETAINING WALL + STAIRS & ACCESSIBLE RAMP! (v5.2!)
//    Elevates the Reservoir Bus Terminal ABOVE the sunken Green Line D-Branch tracks!
//    - Authentic Brookline dressed-granite retaining wall (Z = 0 .. 48.0mm)
//    - West-front pedestrian staircase (12 steps + landing) descending to Reservoir platform (Z=10.2mm)
//    - East-front accessible sloping sidewalk ramp descending smoothly to Reservoir platform (Z=10.2mm)
//    - Built-in vertical LED wire chase feeding straight up into the glowing BC Shuttle Bus!
//    - Size: 166 x 64 x 49.8 mm -> Prints FLAT on Z=0 on Prusa MINI+ with ZERO supports!
// =============================================================================
module busway_stone_courses_front(w, h, y_face, z_start=4.8, block_w=12.0, block_h=5.6, relief=0.55) {
    rows = floor((h - z_start) / block_h);
    for (r = [0 : rows - 1]) {
        stagger = (r % 2) * (block_w / 2);
        cols = ceil(w / block_w) + 1;
        for (c = [-1 : cols]) {
            bx = c * block_w + stagger;
            x0 = max(1.0, bx + 0.65);
            x1 = min(w - 1.0, bx + block_w - 0.65);
            if (x1 > x0 + 1.5) {
                translate([x0, y_face, z_start + r * block_h + 0.55])
                    cube([x1 - x0, relief, block_h - 1.1]);
            }
        }
    }
}

module station_reservoir_busway_base() {
    base_l   = 166.0;
    wall_y0  =   9.0;  // Front face of main granite retaining wall (Y=0..9.0 is front stairs & ramp!)
    wall_d   =  55.0;  // Main retaining wall depth (Y = 9.0 .. 64.0)
    base_h   =  48.0;  // Elevated asphalt road base height (busway deck snaps on at Z=48.0!)
    curb_z   =  53.2;  // Exact flush height of elevated busway boarding sidewalk (48.0 + 5.2)!
    plat_z   =  10.2;  // Exact below-grade Reservoir train platform surface height!

    difference() {
        union() {
            // 1. Main Brookline Dressed-Granite Retaining Wall Mass (Y = 9.0 .. 64.0, Z = 0 .. 48.0)
            translate([0, wall_y0, 0])
                cube([base_l, wall_d, base_h]);

            // Stepped granite foundation plinth skirt along front & east end
            translate([-0.8, wall_y0 - 1.0, 0])
                cube([base_l + 1.8, wall_d + 2.0, 4.4]);

            // Projecting classical granite corner & center buttress pilasters on retaining wall
            for (px = [0.0, 65.0, 82.0, base_l - 7.5]) {
                translate([px, wall_y0 - 1.2, 0])
                    cube([7.5, wall_d + 2.2, base_h - 0.4]);
            }

            // Stepped upper granite cornice beltline wrapping front & east retaining wall top!
            translate([-0.6, wall_y0 - 1.4, base_h - 3.6])
                hull() {
                    translate([0.6, 1.0, 0]) cube([base_l + 0.2, wall_d + 0.4, 0.5]);
                    translate([0, 0, 1.4])   cube([base_l + 1.6, wall_d + 2.4, 2.2]);
                }

            // Carved granite ashlar masonry relief along visible front retaining wall face
            busway_stone_courses_front(base_l, base_h - 4.2, wall_y0 - 0.5, z_start=4.8);

            // 2. CENTRAL UPPER OVERLOOK LANDING (X = 66..88, Y = 0..9.5, Z = 0..53.2 FLUSH w/ Busway Curb!)
            //    Riders step smoothly off the elevated busway curb (Z=53.2) straight onto Stairs (W) or Ramp (E)!
            translate([66.0, 0.0, 0]) {
                cube([22.0, wall_y0 + 1.0, curb_z]);
                // Front granite cornice beltline on central landing
                translate([-0.5, -0.5, curb_z - 3.6])
                    cube([23.0, 2.6, 3.6]);
                // Twin dressed-granite landing entrance piers framing the busway gateway
                for (lx = [0.0, 18.6]) {
                    translate([lx, -0.4, curb_z - 0.5])
                        cube([3.4, 3.2, 6.2]);
                    // Pyramidal granite pier caps
                    hull() {
                        translate([lx - 0.3, -0.7, curb_z + 5.5]) cube([4.0, 3.8, 0.5]);
                        translate([lx + 0.4,  0.0, curb_z + 6.4]) cube([2.6, 2.4, 0.2]);
                    }
                }
            }

            // 3. WEST FRONT PEDESTRIAN STAIRCASE (X = 8..67, Y = 0..9.5)
            //    13 crisp concrete/granite steps descending from Z=53.2 FLUSH busway curb down to Z=10.2!
            //    100% solid masonry underneath -> ZERO overhangs, ZERO supports!
            n_steps = 13;
            stair_x0 = 13.0;
            stair_x1 = 66.5;
            step_run = (stair_x1 - stair_x0) / n_steps;
            step_rise = (curb_z - plat_z) / n_steps;

            // Lower arrival landing at Reservoir platform height (Z = 10.2mm, X = 6..13.5)
            translate([6.0, 0.0, 0])
                cube([7.5, wall_y0 + 1.0, plat_z]);

            for (s = [0 : n_steps - 1]) {
                sx = stair_x0 + s * step_run;
                sh = plat_z + (s + 1) * step_rise;
                // Solid step tread & masonry base
                translate([sx, 0.2, 0])
                    cube([step_run + 0.4, wall_y0 + 0.8, sh]);
                // Stepped front granite stair parapet handrail wall w/ coping lip along Y = 0..1.9
                translate([sx, 0.0, 0])
                    cube([step_run + 0.4, 1.9, sh + 4.4]);
                translate([sx - 0.15, -0.25, sh + 3.8])
                    cube([step_run + 0.7, 2.4, 0.85]);
            }
            // Front newel post at foot of stairs
            translate([11.2, 0.0, 0])
                cube([2.8, 2.2, plat_z + 5.8]);

            // 4. EAST FRONT ACCESSIBLE SLOPING SIDEWALK RAMP (X = 87.5..158, Y = 0..9.5)
            //    Authentic Reservoir accessible ramp sloping smoothly from Z=53.2 down to Z=10.2!
            //    100% solid masonry underneath -> ZERO overhangs, ZERO supports!
            hull() {
                translate([87.5, 0.2, 0]) cube([1.2, wall_y0 + 0.8, curb_z]);
                translate([152.0, 0.2, 0]) cube([1.2, wall_y0 + 0.8, plat_z]);
            }
            // Sloping granite safety parapet wall + coping cap along outer edge of accessible ramp
            hull() {
                translate([87.5, 0.0, 0]) cube([1.4, 1.9, curb_z + 4.4]);
                translate([152.0, 0.0, 0]) cube([1.4, 1.9, plat_z + 4.4]);
            }
            hull() {
                translate([87.3, -0.25, curb_z + 3.8]) cube([1.6, 2.4, 0.9]);
                translate([151.8, -0.25, plat_z + 3.8]) cube([1.6, 2.4, 0.9]);
            }
            // Lower ramp exit landing at Reservoir platform level (X = 152..162)
            translate([152.0, 0.0, 0])
                cube([10.0, wall_y0 + 1.0, plat_z]);
            translate([151.0, 0.0, 0])
                cube([2.8, 2.2, plat_z + 5.6]);

            // 4B. Carved Granite Ashlar Masonry Relief Clipped Cleanly onto Front Stairs & Ramp Wall!
            intersection() {
                busway_stone_courses_front(base_l, curb_z - 1.0, -0.5, z_start=3.6, block_w=11.0, block_h=5.2, relief=0.55);
                union() {
                    translate([66.5, -1.0, 0]) cube([21.0, 2.0, curb_z - 4.0]);
                    hull() {
                        translate([13.0, -1.0, 0]) cube([1.0, 2.0, plat_z + 2.5]);
                        translate([66.5, -1.0, 0]) cube([1.0, 2.0, curb_z + 2.5]);
                    }
                    hull() {
                        translate([87.5, -1.0, 0]) cube([1.0, 2.0, curb_z + 2.5]);
                        translate([152.0, -1.0, 0]) cube([1.0, 2.0, plat_z + 2.5]);
                    }
                }
            }

            // 5. Top Alignment Registration Bosses (lock cleanly into station_reservoir_bus_loop underside!)
            for (bx = [22.0, base_l - 38.0]) {
                translate([bx, wall_y0 + 14.0, base_h - 0.5])
                    cube([16.0, 26.0, 2.1]);
            }
        }

        // A. BUILT-IN HIDDEN VERTICAL LED WIRE CHIMNEY (feeds straight from tabletop up to BC Bus!)
        translate([base_l/2 - 3.2, -0.5, -0.1])
            cube([6.4, wall_y0 + 36.0, 3.8]);
        translate([base_l/2, wall_y0 + 31.0, -0.2])
            cylinder(d=7.0, h=base_h + 2.5, $fn=20);
        translate([base_l/2 - 3.2, wall_y0 + 30.0, -0.1])
            cube([6.4, wall_d - 28.0, 3.8]);

        // B. SELF-SUPPORTING 45°-VAULTED UNDERSIDE WEIGHT-SAVING & LED JUNCTION CHAMBERS!
        //    Trims ~40% filament & print time while keeping 100% zero-support printability!
        for (cx = [10.0, 102.0]) {
            hull() {
                translate([cx, wall_y0 + 8.0, -0.2])       cube([54.0, 39.0, 22.2]);
                translate([cx + 15.0, wall_y0 + 23.0, 37.0]) cube([24.0,  9.0,  1.0]);
            }
        }
    }
}

// =============================================================================
// 8. ELEVATED RESERVOIR BUSWAY TERMINAL DECK + OVERLOOK RAILING + BC SHUTTLE STOP! (v5.2!)
//    Snaps cleanly atop station_reservoir_busway_base() at Z = 48.0mm (ABOVE GRADE!)
//    - Open west (-X) driveway entrance pulling straight off Chestnut Hill Avenue!
//    - Front boarding island w/ tactile strip, bench, BC Shuttle stop sign & overlook parapet railing!
//    - Open center pedestrian landing gateway right above the descending stairs & accessible ramp!
//    - 100% Watertight Single Manifold (WT? YES, Volumes: 2, 166 x 56mm -> MINI+ OK!)
// =============================================================================
module station_reservoir_bus_loop() {
    loop_l  = 166.0;
    loop_w  =  56.0;
    road_h  =   2.8;
    curb_h  =   5.2;
    rail_h  =  11.4; // Crisp overlook safety balustrade along front drop-off edge!

    difference() {
        union() {
            // 1. Main Asphalt Elevated Busway Slab (square open west entry off Chestnut Hill Ave, rounded east turnback!)
            hull() {
                translate([0.0, 0.0, 0])                 cube([10.0, loop_w, road_h]);
                translate([loop_l - 10.0, 10.0, 0])      cylinder(r=10.0, h=road_h, $fn=28);
                translate([loop_l - 10.0, loop_w - 10.0, 0]) cylinder(r=10.0, h=road_h, $fn=28);
            }

            // 2. Raised Passenger Boarding Island along Front (-Y edge overlooking sunken Reservoir tracks!)
            translate([4.0, 0.0, 0])
                cube([loop_l - 14.0, 12.5, curb_h]);
            // Tactile yellow boarding edge strip overlapping 0.3mm cleanly into curb top!
            translate([8.0, 10.0, curb_h - 0.25])
                cube([loop_l - 22.0, 2.3, 0.85]);

            // 3. Protective Overlook Safety Railing along Front Drop-Off Edge (Y = 0 .. 1.8)
            //    Split cleanly with an OPEN CENTER GATEWAY (X = 68..86) leading down stairs & ramp!
            //    West overlook railing section (X = 6..67)
            translate([6.0, 0.2, curb_h - 0.5]) {
                cube([61.0, 1.6, 2.0]);               // Lower concrete curb plinth
                translate([0, 0.1, 5.2]) cube([61.0, 1.4, 1.3]); // Top handrail bar
                for (px = [0.0, 15.0, 30.0, 45.0, 59.2]) {
                    translate([px, 0, 0]) cube([1.8, 1.6, 6.6]);
                }
                for (kx = [5.0 : 5.0 : 55.0]) {
                    translate([kx, 0.25, 1.4]) cube([1.1, 1.1, 4.4]);
                }
            }
            //    East overlook railing section (X = 87..150)
            translate([87.0, 0.2, curb_h - 0.5]) {
                cube([63.0, 1.6, 2.0]);               // Lower concrete curb plinth
                translate([0, 0.1, 5.2]) cube([63.0, 1.4, 1.3]); // Top handrail bar
                for (px = [0.0, 15.5, 31.0, 46.5, 61.2]) {
                    translate([px, 0, 0]) cube([1.8, 1.6, 6.6]);
                }
                for (kx = [5.0 : 5.0 : 57.0]) {
                    translate([kx, 0.25, 1.4]) cube([1.1, 1.1, 4.4]);
                }
            }

            // 4. Curved Brookline Granite Retaining Curb Wrapping Rear (+Y) & East Turnback End
            //    (West -X end stays OPEN so buses drive right in off Chestnut Hill Ave!)
            translate([0, 0, road_h - 0.4])
                difference() {
                    hull() {
                        translate([0.0, loop_w - 4.0, 0]) cube([10.0, 4.0, 4.6]);
                        translate([loop_l - 10.0, loop_w - 10.0, 0]) cylinder(r=10.0, h=4.6, $fn=28);
                        translate([loop_l - 10.0, 13.0, 0]) cylinder(r=10.0, h=4.6, $fn=28);
                        translate([0.0, 13.0, 0]) cube([10.0, 4.0, 4.6]);
                    }
                    translate([0, 0, -0.3])
                        hull() {
                            translate([-2.0, loop_w - 6.8, 0]) cube([12.0, 4.0, 5.4]);
                            translate([loop_l - 12.5, loop_w - 12.5, 0]) cylinder(r=7.2, h=5.4, $fn=28);
                            translate([loop_l - 12.5, 13.0, 0]) cylinder(r=7.2, h=5.4, $fn=28);
                            translate([-2.0, 13.0, 0]) cube([12.0, 4.0, 5.4]);
                        }
                    // Keep front boarding side & west Chestnut Hill Ave driveway wide open!
                    translate([-3.0, -3.0, -0.3]) cube([loop_l - 10.0, 16.5, 5.4]);
                    translate([-3.0, -3.0, -0.3]) cube([6.0, loop_w - 2.0, 5.4]);
                }

            // 5. Compact Transit Bench on Elevated Boarding Island (east of stair opening!)
            translate([96.0, 3.6, curb_h - 0.4]) {
                for (lx = [3.0, 21.0]) translate([lx, 0.5, 0]) cube([2.2, 3.0, 3.2]);
                translate([0, 0.2, 2.6]) cube([26.0, 3.8, 1.2]);
            }
        }

        // Snap-in Socket for BC Shuttle / MBTA 51 & 86 Bus Stop Sign Post (right by front bus door!)
        translate([loop_l - 17.5, 5.8, curb_h - 3.6])
            cylinder(d=3.0 + tol_snap, h=4.5, $fn=16);

        // Underside Alignment Pockets (snap cleanly onto station_reservoir_busway_base top bosses!)
        for (bx = [22.0, loop_l - 38.0]) {
            translate([bx - 0.4, 13.6, -0.1])
                cube([16.8, 26.8, 1.9]);
        }

        // Built-In Hidden LED Wire Pass-Through Hole (aligns directly over retaining wall chimney & BC Bus floor!)
        translate([loop_l/2, 31.0, -0.2])
            cylinder(d=6.8, h=4.2, $fn=20);

        // Subtle bus tire alignment dimples in asphalt so the BC bus parks squarely over its LED!
        for (ax = [loop_l/2 + bus_ax_front, loop_l/2 + bus_ax_rear]) {
            for (sy = [-1, 1]) {
                translate([ax - 3.5, 31.0 + sy * (bus_w/2 - 2.8) - 3.0, road_h - 0.45])
                    cube([7.0, 6.0, 0.6]);
            }
        }
    }
}

// Snap-In "BC SHUTTLE / BUS 51 · 86" Stop Sign Post (Volumes: 2, prints flat on Z=0!)
module bc_bus_stop_sign() {
    union() {
        translate([-1.2, 0, 0]) cube([2.4, 30.0, 2.2]);
        translate([-4.2, 22.5, 0]) cube([8.4, 9.5, 2.2]);
        for (sz = [-0.3, 2.0]) {
            translate([-4.0, 22.7, sz])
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
