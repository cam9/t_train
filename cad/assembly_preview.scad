// =============================================================================
// Photorealistic MBTA Kinki Sharyo Type 7 (#3656) — 1:87 HO Assembly & D-Branch Diorama (v4.0)
// Includes "assembled", "decorated", "exploded", "cutaway", and "diorama" (Reservoir <-> Fenway!)
// =============================================================================
include <params.scad>;
use <track.scad>;
use <chassis_and_bogies.scad>;
use <train_body.scad>;
use <stations_and_bridge.scad>;
use <bc_bus.scad>;
use <mbta_bus.scad>;

// Photo-Exact #3656, BC Shuttle, MBTA Yellow Bus & Boston D-Branch Palette
col_green       = [0.04, 0.49, 0.25]; // Rich MBTA #3656 Green
col_white       = [0.95, 0.96, 0.97]; // Crisp White upper cabin & bus bodies
col_silver      = [0.64, 0.69, 0.74]; // Metallic blue-silver Type 7 roof & Fenway canopies
col_charcoal    = [0.20, 0.22, 0.24]; // Dark Charcoal trim, bogies, catenary gantry, bus windows
col_bellows     = [0.34, 0.36, 0.39]; // Medium-dark pleated bellows
col_track       = [0.26, 0.27, 0.29]; // 3D-printed HO plastic track
col_stone       = [0.68, 0.66, 0.61]; // Romanticized Boston Emerald Necklace granite stone!
col_concrete    = [0.76, 0.77, 0.76]; // MBTA concrete station platforms
col_asphalt     = [0.30, 0.31, 0.33]; // Reservoir Busway asphalt & curb island
col_girder      = [0.38, 0.49, 0.44]; // Iconic weathered Fenway Park Drive sage-green bridge deck!
col_red         = [0.85, 0.12, 0.14]; // Red marker lights & holiday bow
col_bc_maroon   = [0.54, 0.08, 0.11]; // Boston College Eagles Maroon (#8A100B)!
col_bc_gold     = [0.76, 0.62, 0.30]; // Boston College Eagles Gold accent!
col_mbta_yellow = [0.97, 0.75, 0.07]; // Iconic MBTA Bus Yellow (#FFC72C)!
col_mbta_blue   = [0.05, 0.36, 0.68]; // Crisp MBTA nose hairline accent blue!
col_led_warm    = [1.00, 0.88, 0.48]; // Warm 2700K 5V Diorama LED glow!
col_headlight   = [1.00, 0.96, 0.80]; // Warm-white LED headlights
col_brass       = [0.88, 0.70, 0.22]; // Real Ø22mm spun solid brass bell dome!
col_lipo        = [0.78, 0.80, 0.85]; // Slim #3898 LiPo pouch
col_pcb         = [0.10, 0.35, 0.70]; // Adafruit QT Py & DRV8833 PCBs
col_motor       = [0.82, 0.82, 0.85]; // GW1812-N20 metal worm gearmotor

view_mode = "assembled"; // "assembled" | "decorated" | "exploded" | "cutaway" | "diorama" | "bc_bus_iso" | "bc_bus_exploded" | "mbta_bus_iso" | "mbta_bus_exploded"

module wheelset_idler(ax_x) {
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
                rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    }
    color([0.85, 0.85, 0.88])
        translate([ax_x, 0, axle_z]) rotate([90, 0, 0]) cylinder(d=idler_axle_d, h=idler_axle_len, center=true);
}

module wheelset_drive(ax_x) {
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([ax_x, sy * 6.0, axle_z])
                rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
        color([0.08, 0.08, 0.08])
            translate([ax_x, sy * rail_center_half, axle_z])
                rotate([90, 0, 0]) rotate_extrude()
                    translate([wheel_tread_d/2, 0]) circle(r=0.65, $fn=16);
    }
}

module car_section_body(is_car_b=false, explode=0) {
    s = ho_scale;
    l_base = sec_len - nose_rake_x;

    // 1. MBTA Green Lower Body
    color(col_green)
        translate([0, 0, explode * 0.4])
            body_green_lower(is_car_b=is_car_b);

    // 2. Vertically Stacked Twin Round Light Lenses (Upper Red Marker + Lower 3mm Headlight)
    for (sy = [-1, 1]) {
        color(col_red)
            translate([sec_len + 0.55, sy * (15.2 * s), 22.0 * s + explode * 0.4])
                rotate([0, 90, 0]) cylinder(d=2.0, h=0.45);
        color(is_car_b ? col_red : col_headlight)
            translate([sec_len + 0.55, sy * (15.2 * s), 17.5 * s + explode * 0.4])
                rotate([0, 90, 0]) cylinder(d=2.4, h=0.45);
    }

    // 3. Snap-In Dark Charcoal Full-Width Curved Anti-Climber Bumper + Coupler
    color(col_charcoal)
        translate([sec_len - 2.2 * s + explode * 1.1, 0, z_skirt_bot + 1.8 * s + explode * 0.4])
            rotate([90, 0, 90])
                bumper_dark_gray();

    // 4. Crisp White Raked Upper Window Band
    color(col_white)
        translate([0, 0, explode * 1.1])
            body_white_upper();

    // 4B. Snap-In Operator Cab Side-View Mirrors
    for (sy = [-1, 1]) {
        color(col_charcoal)
            translate([l_base - 3.6 * s, sy * (car_w_roof/2 - 1.5 * s + explode * 0.7), 35.6 * s + explode * 1.1])
                rotate([90, 0, sy > 0 ? 90 : -90])
                    mirror_dark_gray();
    }

    // 5. Sleek Arched Silver-Gray Streamlined Roof & HVAC Pods
    color(col_silver)
        translate([0, 0, explode * 2.0])
            roof_silver_type7(is_car_b=is_car_b);

    // 6. Snap-In Dark Charcoal Curved Destination Sign Pod
    color(col_charcoal)
        translate([l_base - 3.3 * s + explode * 1.1, 0, z_white_top + 2.5 * s + explode * 2.0])
            rotate([90, 0, 90])
                sign_bezel_dark_gray();

    // 7. Slanted Dark-Gray Roof Louver Panel
    color([0.22, 0.27, 0.36])
        translate([(is_car_b ? 74.0 : 79.0) * s, 0, z_roof_top - 0.15 + explode * 2.4])
            roof_panel_dark_gray();

    // 8. Front Car A ONLY: Tall Z-Pantograph + Holiday Wreath & Red Bow!
    if (!is_car_b) {
        color(col_charcoal)
            translate([96.0 * s, 0, z_roof_top + 0.35 + explode * 2.8]) {
                rotate([90, 0, 0]) translate([0, 0, -3.5 * s]) pantograph_z_arm();
                translate([14.0 * s, 0, 21.8 * s]) rotate([0, 0, 90]) pantograph_shoe();
            }
        color([0.05, 0.42, 0.14])
            translate([sec_len + 0.9 + explode * 1.2, 0, 19.8 * s + explode * 0.4])
                rotate([0, 90, 0]) christmas_wreath_green();
        color(col_red)
            translate([sec_len + 2.0 + explode * 1.3, 0, 14.8 * s + explode * 0.4])
                rotate([90, 0, 90]) christmas_wreath_bow_red();
    }
}

module mbta_t_roundel_3d() {
    s = ho_scale;
    color([0.97, 0.97, 0.97]) cylinder(d=5.8 * s, h=0.25, $fn=32);
    color([0.07, 0.08, 0.09]) translate([0, 0, 0.16]) {
        difference() {
            cylinder(d=5.6 * s, h=0.14, $fn=32);
            translate([0, 0, -0.05]) cylinder(d=4.6 * s, h=0.25, $fn=32);
        }
        translate([-1.75 * s,  0.6 * s, 0]) cube([3.5 * s, 0.8 * s, 0.15]);
        translate([-0.42 * s, -1.9 * s, 0]) cube([0.84 * s, 2.7 * s, 0.15]);
    }
}

module decorated_overlay(is_car_b=false) {
    s = ho_scale;
    l_base = sec_len - nose_rake_x;
    win_cz = 35.0 * s;

    // 1. Laser-Cut 1.5mm Smoked Acrylic Windows with Warm Christmas Cabin Glow!
    for (sy = [-1, 1]) {
        color([0.22, 0.18, 0.12, 0.85])
            translate([6.0 * s, sy * (car_w/2 - 1.65), z_green_top + 1.0])
                cube([sec_len - 13.0 * s, 0.9, (z_white_top - z_green_top) - 2.0]);
        // Warm glowing interior backing
        color([1.0, 0.84, 0.45, 0.92])
            translate([7.0 * s, sy * (car_w/2 - 2.4), z_green_top + 1.4])
                cube([sec_len - 15.0 * s, 0.5, (z_white_top - z_green_top) - 2.8]);
    }

    // 2. Crisp MBTA "T" Roundels & "3656" Car Numbers on both flanks
    for (sy = [-1, 1]) {
        translate([112.5 * s, sy * (car_w/2 + 0.12), 22.8 * s])
            rotate([sy > 0 ? -90 : 90, 0, 0]) mbta_t_roundel_3d();
        color([0.96, 0.96, 0.96])
            translate([131.0 * s, sy * (car_w/2 + 0.18), 22.8 * s])
                rotate([90, 0, sy > 0 ? 180 : 0])
                    linear_extrude(height=0.14)
                        text("3656", size=2.45 * s, font="DejaVu Sans:style=Bold", halign="center", valign="center");
    }

    // 3. Illuminated Backlit "D RIVERSIDE" / "D FENWAY" Destination Sign
    color([0.98, 0.78, 0.18])
        translate([l_base - 1.55 * s, 0, z_white_top + 2.5 * s])
            rotate([90, 0, 90])
                linear_extrude(height=0.22)
                    text(is_car_b ? "D  FENWAY" : "D  RESERVOIR",
                         size=2.3 * s, font="DejaVu Sans:style=Bold", halign="center", valign="center");

    // 4. Red Passenger Door Safety Trim
    color([0.82, 0.11, 0.13]) {
        translate([30.5 * s, -car_w/2 - 0.18, z_skirt_bot + 2.6])
            cube([2.2 * s, 0.22, (z_green_top - z_skirt_bot) - 3.6]);
        translate([122.0 * s, car_w/2 - 0.04, z_skirt_bot + 2.6])
            cube([2.2 * s, 0.22, (z_green_top - z_skirt_bot) - 3.6]);
    }
}

module car_section_body_decorated(is_car_b=false, explode=0, decorated=false) {
    car_section_body(is_car_b=is_car_b, explode=explode);
    if (decorated && explode == 0) decorated_overlay(is_car_b=is_car_b);
}

module full_train(explode=0, cutaway=false, decorated=false, show_track=true) {
    if (show_track) {
        color(col_track)
            translate([-straight_len * 1.5, 0, -rail_top_z]) {
                track_straight(straight_len);
                translate([straight_len, 0, 0]) track_straight(straight_len);
                translate([2*straight_len, 0, 0]) track_straight(straight_len);
            }
    }

    // --- 3 HO BOGIES ---
    translate([bogie_pivot_x, 0, 0]) {
        color(col_charcoal) bogie_powered_half(side=-1);
        color(col_charcoal) bogie_powered_half(side=1);
        wheelset_drive(drive_axle_dx);
        wheelset_idler(trail_axle_dx);
        if (!decorated) color(col_motor) n20_worm_envelope(clearance=0);
    }
    translate([0, 0, 0]) {
        color(col_charcoal) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }
    translate([-bogie_pivot_x, 0, 0]) {
        color(col_charcoal) bogie_trailing();
        wheelset_idler(-bogie_wb_trail/2);
        wheelset_idler( bogie_wb_trail/2);
    }

    // --- HO CHASSIS DECKS & INTERNAL ELECTRONICS (All hidden BELOW window line!) ---
    color([0.36, 0.38, 0.40]) chassis_car_a();
    color([0.36, 0.38, 0.40]) chassis_car_b();

    if (!decorated) {
        // Car A: Slim Adafruit #3898 400mAh LiPo (36 x 17 x 7.8 mm)
        color(col_lipo)
            translate([15.0, -8.5, z_deck_top + 0.3]) cube([36.0, 17.0, 7.8]);
        // Car B Front: Stacked QT Py #4600 + Charger BFF #5397 (22 x 18 x 9.5 mm)
        color(col_pcb)
            translate([qtpy_x - 11.0, -9.0, z_deck_top + 0.4]) cube([22.0, 18.0, 9.5]);
        // Car B Middle: DRV8833 Motor Driver #3297 (26 x 18 x 4 mm)
        color([0.12, 0.48, 0.28])
            translate([drv_x - 13.0, -9.0, z_deck_top + 0.4]) cube([26.0, 18.0, 4.0]);
        // Car B Rear: Optional Real Ø22mm Brass Bell + Adafruit #2776 5V Solenoid!
        color([0.45, 0.47, 0.50])
            translate([-88.0, 0, z_deck_top + 4.0]) bell_solenoid_mount_car_b();
        color(col_brass)
            translate([-76.2, 0, z_deck_top + 11.0]) cylinder(d=22.0, h=8.0, $fn=32);
    }

    // --- CENTER ARCHED ACCORDION BELLOWS ---
    color(col_bellows)
        translate([0, 0, explode * 0.4])
            articulation_bellows();

    // --- 2-SECTION ARTICULATED #3656 TYPE 7 BODIES ---
    if (!cutaway) {
        translate([sec_x_start, 0, 0])
            car_section_body_decorated(is_car_b=false, explode=explode, decorated=decorated);
        translate([-sec_x_start, 0, 0])
            rotate([0, 0, 180])
                car_section_body_decorated(is_car_b=true, explode=explode, decorated=decorated);
    } else {
        difference() {
            union() {
                translate([sec_x_start, 0, 0]) car_section_body(is_car_b=false, explode=0);
                translate([-sec_x_start, 0, 0]) rotate([0, 0, 180]) car_section_body(is_car_b=true, explode=0);
            }
            translate([-140, -35, -5]) cube([280, 35, 80]);
        }
    }
}

// =============================================================================
// 1:87 HO GILLIG LOW FLOOR BOSTON COLLEGE ("BC SHUTTLE") BUS — v6.0 PREVIEW!
// =============================================================================
module bc_bus_full(explode=0, lit=true) {
    color(col_charcoal)  translate([0, 0, 0])              bc_bus_chassis_black();
    color(col_white)     translate([0, 0, explode * 0.6])  bc_bus_lower_white();
    color(col_bc_maroon) translate([0, 0, explode * 1.25]) bc_bus_stripe_maroon();
    color(col_charcoal)  translate([0, 0, explode * 1.9])  bc_bus_upper_black();
    color(col_white)     translate([0, 0, explode * 2.6])  bc_bus_roof_white();

    if (lit && explode == 0) {
        // Warm glowing translucent cabin windows & glazed doors + backlit amber "BC SHUTTLE" sign!
        color(col_led_warm) translate([0, 0, 14.3]) bc_bus_diffuser_white();
        for (sy = [-1, 1]) {
            color(col_headlight)
                translate([69.2, sy * 9.8, 7.8])
                    rotate([0, 90, 0]) scale([0.75, 1.25, 1.0]) cylinder(d=3.0, h=0.8, $fn=16);
        }
        color([0.98, 0.78, 0.18])
            translate([69.3, 0, 28.2])
                rotate([90, 0, 90])
                    linear_extrude(0.22)
                        text("BC SHUTTLE", size=1.45, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        // Subtle BC Gold pinstripe + "BOSTON COLLEGE" flank lettering cleanly on solid maroon panel!
        for (sy = [-1, 1]) {
            color(col_bc_gold)
                translate([-58.0, sy > 0 ? 14.85 : -15.0, 13.7])
                    cube([104.0, 0.18, 0.6]);
            color(col_white)
                translate([-28.0, sy * 14.95, 15.7])
                    rotate([90, 0, sy > 0 ? 180 : 0])
                        linear_extrude(0.15)
                            text("BOSTON COLLEGE", size=2.0, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
    }
}

// =============================================================================
// FULL 38.2" BOSTON GREEN LINE D-BRANCH DIORAMA (v6.3 — ABOVE-GRADE HEADHOUSE & SEPARATED CURVED BUS LOOP!):
//   WEST:   Reservoir Tunnel w/ CURVED BUS LOOP ON ROOF (clean concrete plaza buffer separating road & above-grade barrel-vaulted headhouse!) + Flat-Face BC Shuttle Bus!
//   CENTER: Longwood Station (Glowing Shelter + Brookline Olmsted Granite Retaining Wall)
//   EAST:   Fenway Waiting Area WEST of Park Drive Bridge (Platform stretches UNDER Bridge + Stairs!)
// =============================================================================
module d_branch_full_diorama() {
    d_plat_h    = rail_top_z + 2.8; // 10.2 mm
    tun_deck_z  = 52.0;             // Exact top of Reservoir Tunnel where Rooftop Bus Zone snaps on!
    plaza_top_z = tun_deck_z + 6.2; // 58.2 mm — exact ABOVE-GRADE concrete plaza surface!

    // 7x 135mm HO Straight Plastic Tracks (X = 0 .. 945mm = 37.2") + Bumpers = 38.2"!
    color(col_track) {
        track_bumper_male();
        for (i = [0 : 6]) {
            translate([i * straight_len, 0, 0]) track_straight(straight_len);
        }
        translate([7 * straight_len, 0, 0]) track_bumper_female();
    }

    // 1. WEST: PHOTO-EXACT RESERVOIR CONCRETE/BRICK TUNNEL DIRECTLY BENEATH BUS ZONE (X = -14 .. 158)
    color([0.52, 0.30, 0.25]) { // Authentic reddish-brown Brookline brick retaining wall!
        translate([-14.0, 0, 0]) station_reservoir_tunnel_cave();
        // 1A-2. Seamless Brick Retaining Wall Extension Pier (X = 158 .. 198) supporting over-track concrete plaza!
        translate([158.0, 0, 0]) station_reservoir_brick_wing_pier();
    }

    // 1B. CURVED ROOFTOP RESERVOIR BUS ZONE DECK SNAPPED DIRECTLY ON TOP OF THE TUNNEL ROOF (Z = 52.0mm!)
    color(col_asphalt)
        translate([-14.0, 0, tun_deck_z]) station_reservoir_bus_loop();
    // Visual color accents on curved rooftop busway (curved sidewalk ribbon around loop + NW island + crosswalk!)
    color(col_concrete) {
        translate([-14.0, 0, tun_deck_z + 5.75])
            linear_extrude(height=0.55)
                difference() {
                    reservoir_curved_plaza_2d(172.0, -30.0);
                    polygon(points=[[154.0, -26.0], [172.5, -26.0], [172.5, -7.0], [163.0, -7.0]]);
                }
        translate([-14.0, 0, tun_deck_z + 5.75])
            linear_extrude(height=0.55) reservoir_north_island_2d(172.0, 80.0);
    }
    // 1B-2. EXTENDED FLUSH CONCRETE PLAZA OVERPASS RIGHT OVER THE TRAIN IN FRONT OF SHELTER (X = 158 .. 198)!
    //       ZERO ledge off the shelter + waiting bench right by the shelter + corner dirt/mulch planter bed!
    color(col_concrete)
        translate([158.0, 0, tun_deck_z]) station_reservoir_plaza_overpass();
    // Earthy dirt/mulch fill + dark-slate rail/bench visual accents on the very SE corner & overpass!
    color([0.46, 0.32, 0.20])
        translate([-14.0, 0, tun_deck_z + 5.32])
            linear_extrude(height=0.35)
                polygon(points=[
                    [154.2, -25.8],
                    [205.8, -25.8],
                    [205.8,  -7.2],
                    [163.2,  -7.2]
                ]);
    // Dark green/stone visual highlights on the 3 sculpted corner landscaping shrubs/boulders!
    color([0.26, 0.42, 0.24])
        for (rock = [[8.0, -19.5, 4.9, 3.9, 2.9], [19.5, -14.0, 5.7, 4.3, 3.3], [28.0, -21.0, 4.3, 3.5, 2.5]]) {
            translate([158.0 + rock[0], rock[1], tun_deck_z + 5.15])
                scale([1.0, rock[3]/rock[2], rock[4]/rock[2]])
                    sphere(d=rock[2], $fn=18);
        }
    // Crisp charcoal visual accent on the waiting bench RIGHT BY THE SHELTER & overpass guardrails!
    color(col_charcoal) {
        translate([158.0 + 32.4, 4.0, tun_deck_z + 8.4]) cube([4.1, 24.0, 1.3]);
        translate([158.0 + 35.6, 4.4, tun_deck_z + 9.2]) cube([1.0, 23.2, 3.1]);
        translate([158.0, -29.2, tun_deck_z + 11.0]) cube([40.0, 1.8, 1.4]);
        translate([158.0 + 38.2, -29.2, tun_deck_z + 11.0]) cube([1.8, 61.0, 1.4]);
    }

    // Lush green tree/grass accent inside NW teardrop island (exact match to aerial photo!)
    color([0.22, 0.50, 0.22])
        translate([34.0, 68.0, tun_deck_z + 6.3])
            scale([1.4, 0.85, 0.5]) cylinder(r=12.0, h=2.0, $fn=24);
    color(col_white)
        translate([101.0, 68.0, tun_deck_z + 4.35])
            rotate([0, 0, -24])
                for (cx = [-12.0 : 5.2 : 14.0]) {
                    translate([cx, -6.0, 0]) cube([2.8, 12.0, 0.45]);
                }
    // Glowing Warm-White Tunnel Ceiling LED Strip illuminating #3656 inside tunnel & under overpass!
    color(col_led_warm)
        translate([-2.0, -4.5, tun_deck_z + 0.1]) cube([190.0, 9.0, 1.0]);

    // 1C. REAL 3D CONCRETE STEPPED STAIRS CLIMBING UP TO CONCRETE LANDING (X = 158 .. 268, Y = 23 .. 76)!
    color(col_concrete)
        translate([158.0, 32.0, 0]) station_reservoir_busway_base();

    // 1C-2. OPEN-SIDED OVERHEAD STAIR CANOPY (Dark Slate — slim posts, NO walls, NO windows!)
    color([0.24, 0.27, 0.31])
        translate([158.0, 32.0, 0]) station_reservoir_stair_canopy();

    // 1C-3. OPEN-FRONT WINDOWED BARREL-VAULTED "T RESERVOIR" SHELTER SITTING RIGHT ON THE CONCRETE (Z = 58.2)!
    color([0.24, 0.27, 0.31])
        translate([160.0, 35.0, plaza_top_z]) station_reservoir_plaza_shelter();
    // Translucent glass window panes inside back (+Y) & side (+X/-X) shelter frames (OPEN FRONT -Y!)
    color([0.62, 0.78, 0.88, 0.45]) {
        translate([162.5, 71.8, plaza_top_z + 3.2]) cube([29.0, 0.6, 11.4]); // Back window glass
        translate([192.8, 38.2, plaza_top_z + 3.2]) cube([0.6, 31.6, 11.4]); // East window glass
        translate([160.6, 61.0, plaza_top_z + 3.2]) cube([0.6,  9.2, 11.4]); // Rear-west glass
    }
    // Crisp white/black "T Reservoir" sign plaque on the Open-Front Shelter Header Brow!
    color(col_white)
        translate([164.4, 34.1, plaza_top_z + 14.7]) cube([25.2, 0.4, 2.4]);
    color([0.10, 0.12, 0.14])
        translate([177.0, 33.9, plaza_top_z + 15.9])
            rotate([90, 0, 0])
                linear_extrude(0.2)
                    text("T  Reservoir", size=1.8, font="DejaVu Sans:style=Bold", halign="center", valign="center");

    // 1D. BELOW-GRADE RESERVOIR GREEN LINE PLATFORM (X = 210 .. 335, west ramp starts cleanly at X = 198!)
    color(col_concrete)
        translate([210.0, 18.0, 0])
            mbta_platform_base(plat_l=125.0, plat_w=14.0, has_lollipop_socket=false, has_shelter_sockets=false);

    // 1E. BC SHUTTLE BUS STOP SIGN + 1:87 HO FLAT-FACE BC SHUTTLE BUS CURVING ALONG ROOFTOP BUS LOOP!
    //     Cleanly separated from T Reservoir Shelter by curved sidewalk + open concrete platform!
    color(col_bc_maroon)
        translate([124.0, 14.0, plaza_top_z - 0.2]) rotate([90, 0, 0]) bc_bus_stop_sign();
    translate([50.0, 28.0, tun_deck_z + 4.4])
        rotate([0, 0, 10])
            bc_bus_full(explode=0, lit=true);

    // 2. CENTER: LONGWOOD STOP (GLOWING CURVED SHELTER + OLMSTED STONE WALL + "T" SIGN) (X = 415..520)
    color(col_concrete)
        translate([415.0, 18.0, 0])
            mbta_platform_base(plat_l=105.0, plat_w=28.0, has_lollipop_socket=true, lollipop_x=95.0,
                               has_shelter_sockets=true, shelter_x0=18.0, shelter_l=68.0, shelter_posts=2);
    color(col_silver)
        translate([433.0, 36.5, d_plat_h]) mbta_curved_shelter(shel_l=68.0, post_count=2);
    color(col_led_warm)
        translate([437.0, 30.0, d_plat_h + 31.6]) shelter_led_diffuser_white(shel_l=68.0);
    color(col_white)
        translate([510.0, 27.8, d_plat_h]) rotate([90, 0, 0]) mbta_t_lollipop_sign();
    color(col_stone)
        translate([407.0, 48.0, 0]) station_longwood_stone_wall();

    // 3. EAST: FENWAY STATION — WAITING AREA WEST OF PARK DRIVE BRIDGE + PLATFORM EXTENDING UNDER BRIDGE TO EAST STAIRS!
    //    Fenway Platform (X = 732..896, Y = 18..48): waiting area WEST of bridge, runs all the way UNDER Park Drive to meet East wrapping stairs!
    color(col_concrete)
        translate([732.0, 18.0, 0])
            mbta_platform_base(plat_l=164.0, plat_w=30.0, has_lollipop_socket=true, lollipop_x=92.0,
                               has_shelter_sockets=true, shelter_x0=12.0, shelter_l=72.0, shelter_posts=3,
                               has_east_ramp=false);
    //    Fenway Glowing Curved Waiting Shelter WEST of Park Drive Bridge (X = 744..816)!
    color(col_silver)
        translate([744.0, 37.8, d_plat_h]) mbta_curved_shelter(shel_l=72.0, post_count=3);
    color(col_led_warm)
        translate([748.0, 31.3, d_plat_h + 31.6]) shelter_led_diffuser_white(shel_l=72.0);
    //    Fenway MBTA "T" Lollipop Sign standing right beside West Bridge Entrance!
    color(col_white)
        translate([824.0, 28.5, d_plat_h]) rotate([90, 0, 0]) mbta_t_lollipop_sign();
    //    Overhead Catenary H-Gantry framing West Approach into Fenway Station (X = 696 — completely clear of platform & East stairs!)
    color(col_charcoal)
        translate([696.0, 0, 0]) rotate([90, 0, 90]) fenway_bridge_catenary_gantry();

    // 4. FAR EAST BOOKEND: FENWAY / PARK DRIVE OVERPASS BRIDGE + YELLOW MBTA XCELSIOR BUS + EAST WRAPPING PLASTIC STAIRS!
    color(col_stone) {
        translate([834.0, -44.0, 0]) fenway_bridge_pier();
        translate([834.0,  48.5, 0]) fenway_bridge_pier();
    }
    color(col_girder)
        translate([834.0, -62.0, 54.0]) fenway_bridge_deck();
    //    Dark asphalt roadway strip on top of Fenway Park Drive Bridge
    color(col_asphalt)
        translate([843.6, -61.8, 59.85]) cube([38.8, 151.6, 0.3]);
    //    1:87 HO Glowing Yellow MBTA New Flyer Xcelsior Bus (#2085 — Route 47) ATOP FENWAY BRIDGE!
    translate([863.0, 14.0, 60.0])
        rotate([0, 0, -90])
            mbta_bus_full(explode=0, lit=true);
    //    Glowing Overhead Underpass LED Strip illuminating Track + Under-Bridge Fenway Platform!
    color(col_led_warm)
        translate([858.5, -19.5, 53.8]) cube([9.0, 66.0, 1.0]);

    // 4B. PHOTO-EXACT FENWAY SOUTH-EAST CORRUGATED-PLASTIC STAIRCASE + FLAT CORRUGATED ROOF (X = 892..942, Y = -45..-19)!
    //     Compact 180° switchback w/ weathered yellowed corrugated plastic parapet wrap & open-air flat steel roof!
    color([0.32, 0.34, 0.36])
        translate([892.0, -45.0, 0]) fenway_bridge_stairs();
    //     Weathered translucent yellowish-cream corrugated fiberglass/plastic side panels (exact match to photos!)
    color([0.84, 0.80, 0.56, 0.82])
        translate([892.0, -45.0, 0]) fenway_stairs_plastic_panels_preview();
    //     Flat/sloped L-shaped silver-gray corrugated metal roof canopy snapped cleanly onto vertical steel posts!
    color(col_silver)
        translate([892.0, -45.0, 0]) fenway_stairs_canopy_roof();
    //     Glowing white overhead ceiling downlights under top landing & turnaround roof (visible in Street View!)
    color(col_led_warm) {
        translate([892.0 + 3.5,  -45.0 + 5.2, 78.4]) cube([2.4, 2.4, 0.6]);
        translate([892.0 + 41.5, -45.0 + 5.5, 53.3]) cube([2.4, 2.4, 0.6]);
        translate([892.0 + 41.5, -45.0 + 18.0, 53.3]) cube([2.4, 2.4, 0.6]);
    }
    //     Tall Park Drive sidewalk MBTA "(T)" Lollipop Sign right on SW corner of top stair landing (visible in Street View!)
    color(col_white)
        translate([893.2, -46.6, 60.5]) rotate([90, 0, 0]) mbta_t_lollipop_sign();

    // 5. OUR 1:87 HO #3656 GREEN LINE TROLLEY EMERGING STRAIGHT OUT OF EXTENDED RESERVOIR TUNNEL & OVERPASS!
    translate([252.0, 0, rail_top_z])
        full_train(explode=0, cutaway=false, decorated=true, show_track=false);
}

// =============================================================================
// 1:87 HO MBTA YELLOW NEW FLYER XCELSIOR XDE40 HYBRID BUS (#2085) — MULTI-COLOR PREVIEW!
// =============================================================================
module mbta_bus_full(explode=0, lit=true) {
    color(col_charcoal)    translate([0, 0, 0])              mbta_bus_chassis_black();
    color(col_white)       translate([0, 0, explode * 0.6])  mbta_bus_lower_white();
    color(col_mbta_yellow) translate([0, 0, explode * 1.25]) mbta_bus_stripe_yellow();
    color(col_charcoal)    translate([0, 0, explode * 1.9])  mbta_bus_upper_black();
    color(col_white)       translate([0, 0, explode * 2.6])  mbta_bus_roof_white();

    if (lit && explode == 0) {
        // Warm glowing cabin windows & glazed doors + backlit amber "47 CENTRAL SQ" destination sign!
        color(col_led_warm) translate([0, 0, 9.8]) mbta_bus_diffuser_white();
        // Slanted Xcelsior LED headlights!
        for (sy = [-1, 1]) {
            color(col_headlight)
                translate([69.2, sy * 9.8, 11.0])
                    rotate([sy * -12, 90, 0]) scale([0.55, 1.38, 1.0]) cylinder(d=3.3, h=0.8, $fn=20);
        }
        // Bright Amber LED Front Destination Sign ("47 CENTRAL SQ" — runs right across Fenway Bridge!)
        color([0.98, 0.78, 0.12])
            translate([67.4, 0, 26.8])
                rotate([90, 0, 90])
                    linear_extrude(0.22)
                        text("47 CENTRAL SQ", size=1.65, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        // Iconic Black lower accent pinstripe + MBTA Blue top accent + "(T)" roundels + "2085" fleet number!
        for (sy = [-1, 1]) {
            // Crisp black accent stripe right beneath yellow band (signature MBTA Xcelsior livery!)
            color(col_charcoal)
                translate([-62.0, sy > 0 ? 14.9 : -15.1, 8.9])
                    cube([94.0, 0.22, 0.8]);
            // Subtle MBTA blue hairline along top of yellow wrap
            color(col_mbta_blue)
                translate([-62.0, sy > 0 ? 14.88 : -15.08, 15.2])
                    cube([94.0, 0.20, 0.45]);
            // Crisp MBTA "(T)" Roundel on both yellow flanks (just behind front wheel like photo #2085!)
            translate([26.0, sy * 15.02, 12.4])
                rotate([sy > 0 ? -90 : 90, 0, 0]) mbta_t_roundel_3d();
            // Fleet number "2085" on white upper frieze above front passenger window!
            color([0.12, 0.14, 0.16])
                translate([34.0, sy * 14.45, 30.2])
                    rotate([90, 0, sy > 0 ? 180 : 0])
                        linear_extrude(0.15)
                            text("2085", size=1.65, font="DejaVu Sans:style=Bold", halign="center", valign="center");
        }
        // Iconic Front Nose MBTA "(T)" Roundel right behind bike rack!
        translate([70.22, 0, 12.2])
            rotate([90, 0, 90]) mbta_t_roundel_3d();
    }
}

if (view_mode == "assembled")         full_train(explode=0,    cutaway=false, decorated=false);
if (view_mode == "decorated")         full_train(explode=0,    cutaway=false, decorated=true);
if (view_mode == "exploded")          full_train(explode=12.0, cutaway=false, decorated=false);
if (view_mode == "cutaway")           full_train(explode=0,    cutaway=true,  decorated=false);
if (view_mode == "diorama")           d_branch_full_diorama();
if (view_mode == "bc_bus_iso")        bc_bus_full(explode=0,   lit=true);
if (view_mode == "bc_bus_exploded")   bc_bus_full(explode=9.0, lit=false);
if (view_mode == "mbta_bus_iso")      mbta_bus_full(explode=0,   lit=true);
if (view_mode == "mbta_bus_exploded") mbta_bus_full(explode=9.0, lit=false);
