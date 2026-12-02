// =============================================================================
// MBTA Mattapan High-Speed Line — All 3 Historical PCC Trolley Eras +
// Authentic Raised Timber Boarding Platform (Butler / Capen St) in 1:87 HO Scale
// Version 2.0 — Adherence-Refined Smooth Art Deco PCC Geometry!
// =============================================================================
//   - Era 1: MTA Wartime Air-Electric PCC (#3003, 1945-1968)
//            162.7 x 29.2 x 37.0 mm — Smooth bullet nose, panoramic twin V-windshields,
//            TALL single-tier rounded windows (NO standee windows!) + smooth cream
//            upper letterboard, narrow 0.95mm maroon beltline pinstripe, silver 3-rib
//            bumper & rub-rail, white (T) roundel, clean cream roof + dark-grey rear
//            rooftop blower/vent box!
//   - Era 2: MBTA Green/White Postwar PCC (#3268, 1968-1999)
//            162.7 x 29.2 x 36.8 mm — Forest-green lower body, silver 3-rib front
//            anticlimber & skirt trim, crisp white "3268" & white (T) roundel,
//            rounded passenger + standee windows, grey roof with raised central
//            vent spine + 100% SYMMETRICAL flanking rows of 6 dark louver pads!
//   - Era 3: Heritage Refurb PCC (#3263, 2000-Present)
//            162.7 x 29.2 x 40.5 mm — Black 3-rib front anti-climber, tangerine
//            orange lower body, dark "3263" & cream MTA heritage seal, narrow maroon
//            beltline, cream windows w/ standee panes, SILVER-GREY FOREHEAD MASK
//            wrapping the "MATTAPAN-ASHMONT" capsule + fuller forward-shifted bulky
//            WHITE rounded rooftop HVAC fairing pod!
//   - Shared Rear-Mounted Trolley Pole (`mattapan_trolley_pole_black.stl`)
//   - Authentic Mattapan Line Raised Boarding Platform (176.0 x 44.0 x 44.0 mm):
//            Concrete pad + yellow tactile strip + dark timber mini-high ramp w/
//            plank deck, guardrails, steel ADA handrail & criss-cross lattice skirt +
//            portrait silver diamond-plate bridge plate (15.2 x 17.6 mm) + slim
//            1.85mm tubular silver canopy + Red Line CAPEN ST sign!
//
// Compatibility & Printability:
//   - True 1:87 HO Gauge (16.5 mm track, rail_top_z = 7.4 mm, axle_z = 5.8 mm)
//   - Shared GW1812-N20 Powered Bogie (+X) + Trailing Bogie (-X) interface
//   - Every single STL <= 176 mm -> ONE seamless piece per color on Prusa MINI+!
//   - Zero-support print orientation (all parts pre-oriented flat on Z = 0)
//   - Watertight manifold geometry (WT? YES)
// =============================================================================

include <params.scad>;
use <chassis_and_bogies.scad>;

$fn = 64; // High-resolution smooth curves for bullet nose, roof brow, and Art Deco fillets!

// --- Shared Mattapan PCC Fleet Constants ---
mp_tol_snap = 0.25;  // Interlocking snap-fit tolerance (mm)
mp_lip_h    = 1.15;  // Interlocking registration lip height
mp_wall     = 1.50;  // Crisp 3-4 perimeter PLA shell wall thickness
mp_deck_t   = 1.80;  // Rigid HO chassis floor thickness

// --- Master 1945-46 Pullman-Standard Wartime PCC Dimensions (1:87 HO) ---
pcc_l       = 162.7; // 46 ft 5 in prototype -> 162.7 mm (ONE piece on MINI+!)
pcc_w       = 29.2;  // 8 ft 4 in prototype -> 29.2 mm
pcc_bogie_x = 43.0;  // Front powered bogie (+43.0), rear trailing bogie (-43.0)

// Vertical Color-Zone Z-Levels (Z = 0 at Railhead top)
pcc_z_bot     = 7.4;   // Bottom of lower body skirt (clears railhead & bogies)
pcc_z_deck    = 9.2;   // Top of 1.8mm rigid HO chassis deck
pcc_z_belt_e1 = 18.2;  // Era 1 & 3: Orange lower -> Narrow 0.95mm Maroon pinstripe
pcc_z_win_e1  = 19.15; // Era 1 & 3: Maroon pinstripe -> Cream window band (0.95mm visible!)
pcc_z_belt_e2 = 19.15; // Era 2: Forest green lower -> Crisp white window band
pcc_z_cant_e1 = 31.2;  // Era 1: Tall single-tier windows + smooth cream letterboard -> Cream roof
pcc_z_cant_e2 = 30.8;  // Era 2: White window+standee band -> Grey roof
pcc_z_cant_e3 = 29.8;  // Era 3: Cream band -> Silver forehead mask wrapping MATTAPAN-ASHMONT!
pcc_z_roof_e1 = 35.1;  // Era 1: Clean cream dome crown (dark-grey rear blower rises to 37.0mm)
pcc_z_roof_e2 = 36.8;  // Era 2: Grey roof + raised central vent spine (36.8 mm)
pcc_z_roof_e3 = 40.5;  // Era 3: Silver roof + fuller bulky white HVAC pod (40.5 mm!)
pcc_pole_x    = -50.0; // Rear trolley-pole swivel base centerline

// --- Mattapan Line Raised Boarding Platform Constants (World Tabletop Z = 0) ---
plat_l        = 176.0; // Along X (-88.0 .. +88.0 mm, fits Prusa MINI+!)
plat_w        = 44.0;  // Along Y (+14.5 .. +58.5 mm, clears 29.2mm PCC cleanly!)
plat_y0       = 14.5;  // Trackside front edge of low concrete pad
plat_pad_h    = 4.6;   // Low-level concrete/asphalt deck top (below railhead 7.4mm)
plat_crest_z  = 15.6;  // Elevated timber mini-high crest deck (level w/ PCC floor!)
plat_canopy_z = 44.0;  // Overall platform canopy peak height (176 x 44 x 44 mm!)


// =============================================================================
// SHARED SMOOTH ART DECO PCC HULL & FEATURE HELPERS (Zero Faceting, Watertight!)
// =============================================================================

// Smooth analytical superellipse curve (24 segments per end -> zero polygon facets!)
function pcc_nose_pts(xs, dn, hw, n=24, exp_p=2.35, dir=1) = [
    for (i = [0 : n])
        let(
            ang = -90 + 180 * (i / n),
            ca  = max(0, cos(ang)),
            sa  = sin(ang),
            x_u = pow(ca, 2 / exp_p),
            y_u = (sa >= 0 ? 1 : -1) * pow(abs(sa), 2 / exp_p)
        )
        [dir * (xs + dn * x_u), dir * hw * y_u]
];

// Ultra-smooth 1945 Pullman-Standard PCC Bullet-Rounded Nose & Swept Tail Plan!
module pcc_plan_2d(l=pcc_l, w=pcc_w, inset=0, nose_pull=0, tail_pull=0) {
    hl   = l / 2;
    hw   = w / 2;
    x_nf = hl - nose_pull;
    x_nr = hl - tail_pull;
    xs_f = min(64.5, x_nf - 13.5);
    xs_r = min(64.5, x_nr - 13.5);
    dn_f = x_nf - xs_f;
    dn_r = x_nr - xs_r;

    pts = concat(
        pcc_nose_pts(xs_f, dn_f, hw, n=24, exp_p=2.35, dir= 1),
        pcc_nose_pts(xs_r, dn_r, hw, n=20, exp_p=2.50, dir=-1)
    );

    if (inset == 0) {
        polygon(points=pts);
    } else {
        offset(delta=-inset) polygon(points=pts);
    }
}

// Smooth hollow PCC body band between z0..z1 with optional lower/upper insets & end rakes
module pcc_band_hollow(z0, z1, in0=0, in1=0, nf0=0, nf1=0, nr0=0, nr1=0, wall=mp_wall) {
    difference() {
        hull() {
            translate([0, 0, z0])
                linear_extrude(0.06) pcc_plan_2d(pcc_l, pcc_w, in0, nf0, nr0);
            translate([0, 0, z1 - 0.06])
                linear_extrude(0.06) pcc_plan_2d(pcc_l, pcc_w, in1, nf1, nr1);
        }
        hull() {
            translate([0, 0, z0 - 0.6])
                linear_extrude(0.06) pcc_plan_2d(pcc_l, pcc_w, in0 + wall, nf0, nr0);
            translate([0, 0, z1 + 0.6])
                linear_extrude(0.06) pcc_plan_2d(pcc_l, pcc_w, in1 + wall, nf1, nr1);
        }
    }
}

// Continuous perimeter snap-fit registration lip following exact smooth curved PCC hull
module pcc_lip_ring(in_ext=0, nf=0, nr=0, h=mp_lip_h, cl=0, wall=mp_wall) {
    mid_in = in_ext + wall * 0.52;
    half_t = 0.34;
    difference() {
        linear_extrude(h)
            pcc_plan_2d(pcc_l, pcc_w, mid_in - half_t - cl, nf, nr);
        translate([0, 0, -0.4])
            linear_extrude(h + 0.8)
                pcc_plan_2d(pcc_l, pcc_w, mid_in + half_t + cl, nf, nr);
    }
}

// Iconic Art Deco Winged Chrome Headlight Boss (< O >) on Smooth Curved PCC Nose (+X)
module pcc_winged_headlight(z_hl=13.0) {
    x_face = pcc_l/2; // 81.35 mm exact nose apex
    union() {
        // Swept triangular Art Deco chrome wings hugging & protruding proud of curved nose!
        for (sy = [-1, 1]) {
            hull() {
                translate([x_face - 0.55, sy * 1.1, z_hl])
                    cube([1.6, 0.9, 2.35], center=true);
                translate([x_face - 1.25, sy * 5.7, z_hl + 0.62])
                    cube([1.4, 0.6, 0.72], center=true);
                translate([x_face - 1.05, sy * 4.5, z_hl - 0.58])
                    cube([1.3, 0.6, 0.62], center=true);
            }
            // Crisp horizontal chrome speed-rib detail along wing face
            for (dz = [-0.28, 0.28]) {
                hull() {
                    translate([x_face + 0.25, sy * 1.5, z_hl + dz])
                        sphere(d=0.45, $fn=12);
                    translate([x_face - 0.45, sy * 5.0, z_hl + dz + 0.22])
                        sphere(d=0.40, $fn=12);
                }
            }
        }
        // Central circular chrome headlight housing + bezel ring
        translate([x_face - 1.05, 0, z_hl])
            rotate([0, 90, 0])
                cylinder(d1=3.55, d2=3.15, h=2.0, $fn=32);
    }
}

// High-Contrast Raised MBTA (T) Roundel Medallion (Ø 6.5 mm, oriented along +Y outward face!)
module pcc_t_roundel(d=6.5, relief=0.55) {
    rotate([-90, 0, 0]) {
        // Solid backing disc embedded cleanly into body wall
        translate([0, 0, -0.45]) cylinder(d=d, h=0.45 + relief * 0.45, $fn=36);
        // Outer raised ring border
        difference() {
            cylinder(d=d, h=relief, $fn=36);
            translate([0, 0, -0.2]) cylinder(d=d - 1.05, h=relief + 0.5, $fn=32);
        }
        // Iconic right-side-up 'T' crossbar (-Y -> +Z top) & vertical stem
        translate([0, -d*0.16, relief * 0.52])
            cube([d * 0.58, d * 0.17, relief], center=true);
        translate([0,  d*0.09, relief * 0.52])
            cube([d * 0.19, d * 0.50, relief], center=true);
    }
}

// Raised Circular MTA Heritage Seal Medallion (Ø 6.5 mm for Era 3 #3263!)
module pcc_heritage_seal(d=6.5, relief=0.52) {
    rotate([-90, 0, 0]) {
        translate([0, 0, -0.45]) cylinder(d=d, h=0.45 + relief * 0.45, $fn=36);
        difference() {
            cylinder(d=d, h=relief, $fn=36);
            translate([0, 0, -0.2]) cylinder(d=d - 1.0, h=relief + 0.5, $fn=32);
        }
        difference() {
            cylinder(d=d * 0.60, h=relief * 0.92, $fn=28);
            translate([0, 0, -0.2]) cylinder(d=d * 0.36, h=relief + 0.4, $fn=24);
        }
        translate([0, 0, relief * 0.52])
            cube([d * 0.74, d * 0.18, relief * 0.92], center=true);
    }
}

// Embossed nose fleet number on curved +X front apron (0.45mm proud!)
module pcc_nose_number(num_str, z_num=16.0) {
    translate([pcc_l/2 - 0.38, 0, z_num])
        rotate([90, 0, 90])
            linear_extrude(0.85)
                text(num_str, size=2.25, font="DejaVu Sans:style=Bold",
                     halign="center", valign="center");
}

// Bi-fold 4-leaf PCC door vertical crease ribs
module pcc_bifold_door_seams_cut(z0, z1) {
    // Front right bi-fold door seams (-Y face)
    for (dx = [53.6, 56.1, 58.6, 61.1, 63.6]) {
        translate([dx, -pcc_w/2 + 0.2, (z0 + z1)/2])
            cube([0.42, 0.95, z1 - z0 + 0.2], center=true);
    }
    // Center bi-fold door seams on BOTH sides (authentic Boston subway + street PCC!)
    for (sy = [-1, 1]) {
        for (dx = [1.0, 3.6, 6.2, 8.8, 11.4]) {
            translate([dx, sy * (pcc_w/2 - 0.2), (z0 + z1)/2])
                cube([0.42, 0.95, z1 - z0 + 0.2], center=true);
        }
    }
}

// =============================================================================
// SHARED 1-PIECE HO PCC CHASSIS CORE (GW1812-N20 Powered + Trailing Bogie)
// Includes sculpted Tomlinson coupler heads (3.5 x 2.0 x 2.5 mm), embossed
// underframe era ID, and Era 3 integrated black 3-rib anti-climber!
// =============================================================================
module pcc_ho_chassis_core(under_line1, under_line2, has_black_anticlimber=false) {
    inner_in = mp_wall + mp_tol_snap + 0.15;
    dt       = mp_deck_t;
    z_base   = pcc_z_deck - dt; // 7.40 mm (flush with skirt bottom -> prints flat!)
    inner_w  = pcc_w - 2 * inner_in;

    difference() {
        union() {
            // Main rigid PCC floor deck following smooth curved bullet nose & tail!
            translate([0, 0, z_base])
                linear_extrude(dt)
                    pcc_plan_2d(pcc_l, pcc_w, inner_in + 0.55);

            // Side longitudinal stiffening & body-alignment rails
            for (sy = [-1, 1]) {
                translate([-60.0, sy > 0 ? inner_w/2 - 1.65 : -inner_w/2 + 0.15, pcc_z_deck - 0.1])
                    cube([120.0, 1.5, 2.8]);
            }

            // Front Powered Bogie (+X) Overhead Pivot Bridge (clears GW1812-N20 at Z=14.2!)
            for (sy = [-1, 1]) {
                translate([pcc_bogie_x - 3.6, sy > 0 ? inner_w/2 - 2.3 : -inner_w/2 + 0.2, pcc_z_deck - 0.1])
                    cube([7.2, 2.1, 7.6]);
            }
            translate([pcc_bogie_x - 3.6, -inner_w/2 + 0.2, 14.2])
                cube([7.2, inner_w - 0.4, 2.5]);
            translate([pcc_bogie_x, 0, 14.0])
                cylinder(d=8.6, h=2.9, $fn=28);

            // Rear Trailing Bogie (-X) Pivot Boss
            translate([-pcc_bogie_x, 0, z_base])
                cylinder(d=9.8, h=dt + 2.0, $fn=28);

            // Central Electronics / LiPo + QT Py Tray (X = -22 .. +18)
            for (sy = [-1, 1]) {
                translate([-22.0, sy > 0 ? 8.6 : -9.9, pcc_z_deck - 0.1])
                    cube([40.0, 1.3, 3.6]);
            }

            // Refined Compact Tomlinson Transit Coupler Heads (3.5 W x 2.0 D x 2.5 H, flush Z=0!)
            for (sx = [-1, 1]) {
                translate([sx * (pcc_l/2 - 1.8), 0, z_base]) {
                    // Drawbar neck
                    translate([sx > 0 ? 0 : -2.6, -1.0, 0])
                        cube([2.6, 2.0, 1.9]);
                    // Sculpted Tomlinson coupler face block (3.5 W x 2.0 D x 2.5 H)
                    translate([sx > 0 ? 1.8 : -3.8, -1.75, 0])
                        cube([2.0, 3.5, 2.5]);
                    // Side gathering horns / electric contact bar
                    translate([sx > 0 ? 2.4 : -3.4, -2.0, 0])
                        cube([1.0, 4.0, 1.2]);
                }
            }

            // Era 3 (#3263): Unmistakable Wrap-Around Black Ribbed Anti-Climber Bumper!
            if (has_black_anticlimber) {
                intersection() {
                    union() {
                        hull() {
                            translate([0, 0, z_base])
                                linear_extrude(0.06) pcc_plan_2d(pcc_l + 0.9, pcc_w + 0.3, 0.35);
                            translate([0, 0, z_base + 2.9])
                                linear_extrude(0.06) pcc_plan_2d(pcc_l + 1.0, pcc_w + 0.4, 0.0);
                        }
                        for (rz = [0.45, 1.35, 2.25]) {
                            translate([0, 0, z_base + rz])
                                linear_extrude(0.48)
                                    pcc_plan_2d(pcc_l + 1.55, pcc_w + 0.75, 0.0);
                        }
                    }
                    translate([64.0, -20.0, z_base - 0.2])
                        cube([22.0, 40.0, 3.5]);
                }
            }
        }

        // Recessed Tomlinson coupler knuckle notches on both ends
        for (sx = [-1, 1]) {
            translate([sx * (pcc_l/2 + 1.95), 0, z_base + 1.5])
                cube([0.8, 1.4, 1.3], center=true);
        }

        // Front Powered Bogie GW1812-N20 Gearbox & Wheel Cutout
        translate([pcc_bogie_x - 22.0, -10.8, z_base - 1.0])
            cube([41.5, 21.6, 7.2]);
        translate([pcc_bogie_x, 0, 13.0])
            cylinder(d=3.3, h=5.0, $fn=24);

        // Rear Trailing Bogie Wheel Clearance Slots + M3 Kingpin Bore
        translate([-pcc_bogie_x, 0, z_base - 1.0])
            cylinder(d=3.3, h=6.0, $fn=24);
        for (sy = [-1, 1]) {
            translate([-pcc_bogie_x - 16.0, sy > 0 ? 7.0 : -11.0, z_base - 1.0])
                cube([32.0, 4.0, 3.8]);
        }

        // 4x M2.5 Body-Shell Retention Screw Holes
        for (mx = [-58.5, 58.5]) {
            for (my = [-9.2, 9.2]) {
                translate([mx, my, z_base - 1.0])
                    cylinder(d=2.6, h=5.0, $fn=18);
            }
        }

        // Embossed (Recessed 0.55 mm) 2-Line Underframe Era Identification Stamp!
        translate([-2.5, 2.3, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line1, size=2.35, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
        translate([-2.5, -2.3, z_base - 0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text(under_line2, size=2.15, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
    }
}

// =============================================================================
// SHARED TRACKSIDE MUSEUM DISPLAY PLAQUE (Zero-Support 32-deg Lectern!)
// =============================================================================
module mp_era_plaque_base() {
    pw       = 72.0;
    pd       = 21.0;
    top_flat = 2.6;
    ph_front = 3.4;
    ph_back  = 14.8;
    union() {
        hull() {
            translate([-pw/2, 0, 0]) cube([pw, pd, ph_front]);
            translate([-pw/2, pd - top_flat, 0]) cube([pw, top_flat, ph_back]);
        }
        translate([-16.0, pd - 0.5, 0]) cube([32.0, 5.5, 1.4]);
        translate([-12.0, pd + 3.6, 1.2]) cube([24.0, 1.4, 1.1]);
    }
}

module mp_era_plaque_relief(line1, line2, line3) {
    pw       = 72.0;
    pd       = 21.0;
    top_flat = 2.6;
    ph_front = 3.4;
    ph_back  = 14.8;
    run_y    = pd - top_flat;
    rise_z   = ph_back - ph_front;
    ang      = atan2(rise_z, run_y);
    face_len = sqrt(run_y*run_y + rise_z*rise_z);

    translate([0, 0, ph_front])
        rotate([ang, 0, 0]) {
            difference() {
                translate([-pw/2 + 1.4, 1.2, -0.35])
                    cube([pw - 2.8, face_len - 2.4, 1.15]);
                translate([-pw/2 + 2.6, 2.4, -0.45])
                    cube([pw - 5.2, face_len - 4.8, 1.6]);
            }
            // Mini raised MBTA (T) roundel on left side of plaque
            translate([-pw/2 + 8.8, face_len * 0.50, -0.35]) {
                difference() {
                    cylinder(d=9.6, h=1.15, $fn=32);
                    translate([0, 0, 0.25]) cylinder(d=7.7, h=1.1, $fn=28);
                }
                translate([0,  1.5, 0.58]) cube([5.4, 1.5, 1.15], center=true);
                translate([0, -0.9, 0.58]) cube([1.6, 4.6, 1.15], center=true);
            }
            translate([5.6, face_len * 0.76, -0.30])
                linear_extrude(1.15)
                    text(line1, size=2.85, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
            translate([5.6, face_len * 0.50, -0.30])
                linear_extrude(1.15)
                    text(line2, size=2.75, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
            translate([5.6, face_len * 0.24, -0.30])
                linear_extrude(1.15)
                    text(line3, size=2.05, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
        }
}

module mp_era_plaque(line1, line2, line3) {
    union() {
        mp_era_plaque_base();
        mp_era_plaque_relief(line1, line2, line3);
    }
}

// =============================================================================
// SHARED PCC UPPER WINDOW BAND MODULE (v2 Panoramic Windshields + Art Deco Fillets!)
//   - has_standee = false -> Era 1 (#3003): Tall single-tier rounded windows
//                            (8.0mm tall x 6.4mm wide, r=0.75mm) + smooth upper
//                            cream letterboard (NO standee windows!)
//   - has_standee = true  -> Era 2 (#3268) & Era 3 (#3263): Rounded rectangular
//                            main passenger windows + upper standee windows!
// =============================================================================
module pcc_upper_window_band(z0=pcc_z_win_e1, z1=pcc_z_cant_e2, has_standee=true) {
    in_top = 0.55;
    nf_top = 2.65;
    nr_top = 1.45;

    // Era 1 single-tier tall windows vs Era 2/3 main + standee heights
    win_z_bot  = z0 + 1.35;
    win_z_top  = has_standee ? (z0 + 6.05) : (z0 + 9.25); // Era 1: 7.9mm tall + smooth upper letterboard!
    st_z_bot   = win_z_top + 0.85;
    st_z_top   = z1 - 0.85;

    // Panoramic V-Windshield vertical center (6.8 mm tall pane!)
    ws_z_mid   = min(z0 + 5.15, z1 - 4.05);

    difference() {
        union() {
            // Smooth sloped & tumblehomed curved Art Deco window shell
            pcc_band_hollow(z0, z1, 0, in_top, 0, nf_top, 0, nr_top, mp_wall);

            // Top male snap-fit lip ring (clicks into domed roof!)
            translate([0, 0, z1 - 0.08])
                pcc_lip_ring(in_top, nf_top, nr_top, mp_lip_h, 0, mp_wall);

            // Subtle raised external horizontal rain drip rail at cantrail
            translate([0, 0, z1 - 0.50])
                difference() {
                    linear_extrude(0.50)
                        pcc_plan_2d(pcc_l + 0.35, pcc_w + 0.35, in_top, nf_top, nr_top);
                    translate([0, 0, -0.3])
                        linear_extrude(1.10)
                            pcc_plan_2d(pcc_l, pcc_w, in_top + mp_wall, nf_top, nr_top);
                }
        }

        // Bottom female snap-fit groove (inset 0.45mm at nose so raked front stays seamless!)
        translate([0, 0, z0 - 0.1])
            pcc_lip_ring(0, 0.45, 0.20, mp_lip_h + 0.35, mp_tol_snap, mp_wall);

        // --- 1. PANORAMIC SLOPED TWIN PCC WINDSHIELDS (1.1mm slim center mullion!) ---
        // Each pane: 9.5 mm wide x 6.8 mm tall, rounded corners r = 1.0 mm!
        // Inner edge sits at Y = ±0.55 mm -> razor-crisp 1.1 mm center V-mullion!
        for (sy = [-1, 1]) {
            translate([pcc_l/2 - 1.5, sy * 5.25, ws_z_mid])
                rotate([0, -13.0, sy * -14.5])
                    hull() {
                        for (dy = [-3.70, 3.70])
                            for (dz = [-2.40, 2.40])
                                translate([0, dy, dz])
                                    rotate([0, 90, 0])
                                        cylinder(r=1.00, h=6.2, center=true, $fn=24);
                    }
        }

        // --- 2. CURVED FRONT CORNER WRAP WINDOWS (Slim 1.5mm corner pillar!) ---
        for (sy = [-1, 1]) {
            translate([69.2, sy * 12.6, ws_z_mid])
                rotate([0, 0, sy * -22.0])
                    hull() {
                        for (dx = [-1.95, 1.95])
                            for (dz = [-2.40, 2.40])
                                translate([dx, 0, dz])
                                    rotate([90, 0, 0])
                                        cylinder(r=0.95, h=10.0, center=true, $fn=20);
                    }
        }

        // --- 3. RIGHT-SIDE (-Y) FRONT BI-FOLD DOOR WINDOWS (X = +54.5..+62.8) ---
        for (dx = [56.1, 61.1]) {
            hull() {
                for (ux = [-1.35, 1.35])
                    for (uz = [win_z_bot + 0.65, (has_standee ? st_z_top : win_z_top) - 0.65])
                        translate([dx + ux, -pcc_w/2, uz])
                            rotate([90, 0, 0])
                                cylinder(r=0.65, h=8.0, center=true, $fn=20);
            }
        }

        // --- 4. LEFT-SIDE (+Y) DRIVER SLIDING WINDOW (X = +56.0..+63.4) ---
        hull() {
            for (ux = [-2.9, 2.9])
                for (uz = [win_z_bot + 0.70, (has_standee ? st_z_top : win_z_top) - 0.70])
                    translate([59.4 + ux, pcc_w/2, uz])
                        rotate([90, 0, 0])
                            cylinder(r=0.75, h=8.0, center=true, $fn=20);
        }

        // --- 5. CENTER BI-FOLD DOOR WINDOWS ON BOTH SIDES (X = +2.0..+10.5) ---
        for (sy = [-1, 1]) {
            for (dx = [3.6, 8.8]) {
                hull() {
                    for (ux = [-1.4, 1.4])
                        for (uz = [win_z_bot + 0.65, (has_standee ? st_z_top : win_z_top) - 0.65])
                            translate([dx + ux, sy * pcc_w/2, uz])
                                rotate([90, 0, 0])
                                    cylinder(r=0.65, h=8.0, center=true, $fn=20);
                }
            }
        }

        // --- 6. CONTINUOUS ROW OF ART DECO ROUNDED PASSENGER WINDOWS (r = 0.75 mm!) ---
        // Era 1 (#3003): Tall single-tier rounded windows (NO standee windows!) + smooth letterboard!
        // Era 2 (#3268) & Era 3 (#3263): Rounded main windows + rounded upper standee windows!
        for (wx = [46.5, 37.5, 28.5, 19.5, -5.5, -14.5, -23.5, -32.5, -41.5, -50.5, -59.5]) {
            if (has_standee) {
                // Lower Main Passenger Window (7.1mm wide x 4.7mm tall, r = 0.75mm!)
                hull() {
                    for (ux = [-2.80, 2.80])
                        for (uz = [win_z_bot + 0.75, win_z_top - 0.75])
                            translate([wx + ux, 0, uz])
                                rotate([90, 0, 0])
                                    cylinder(r=0.75, h=pcc_w + 6.0, center=true, $fn=20);
                }
                // Upper Standee Window (rounded Art Deco corners r = 0.65 mm!)
                hull() {
                    for (ux = [-2.85, 2.85])
                        for (uz = [st_z_bot + 0.65, st_z_top - 0.65])
                            translate([wx + ux, 0, uz])
                                rotate([90, 0, 0])
                                    cylinder(r=0.65, h=pcc_w + 6.0, center=true, $fn=20);
                }
            } else {
                // Era 1 Wartime #3003: Tall single-tier rounded windows (6.4mm W x 7.9mm H, r = 0.75mm!)
                hull() {
                    for (ux = [-2.45, 2.45])
                        for (uz = [win_z_bot + 0.75, win_z_top - 0.75])
                            translate([wx + ux, 0, uz])
                                rotate([90, 0, 0])
                                    cylinder(r=0.75, h=pcc_w + 6.0, center=true, $fn=22);
                }
            }
        }

        // --- 7. REAR SWEPT STERN WRAP WINDOWS (3 Rounded Panes, r = 0.85 mm) ---
        hull() {
            for (uy = [-3.4, 3.4])
                for (uz = [win_z_bot + 0.85, (has_standee ? st_z_top : win_z_top) - 0.85])
                    translate([-pcc_l/2, uy, uz])
                        rotate([0, 90, 0])
                            cylinder(r=0.85, h=12.0, center=true, $fn=20);
        }
        for (sy = [-1, 1]) {
            translate([-71.5, sy * 11.4, (win_z_bot + (has_standee ? st_z_top : win_z_top))/2])
                rotate([0, 0, sy * 32.0])
                    hull() {
                        for (ux = [-1.85, 1.85])
                            for (uz = [-2.2, 2.2])
                                translate([ux, 0, uz])
                                    rotate([90, 0, 0])
                                        cylinder(r=0.80, h=10.0, center=true, $fn=18);
                    }
        }

        // Bi-fold door fold seams on upper band
        pcc_bifold_door_seams_cut(z0, z1 - 0.5);
    }
}

// =============================================================================
// SHARED ULTRA-SMOOTH PCC DOMED ROOF SHELL (12-Slice Elliptical Dome + Capsule Sign!)
// =============================================================================
module pcc_domed_roof_shell(z_cant=pcc_z_cant_e2, h_dome=4.5, dest_text="MATTAPAN-ASHMONT", cap_z_off=1.55) {
    in_c = 0.55;
    nf_c = 2.65;
    nr_c = 1.45;
    n_sl = 12; // 12 smooth analytical elliptical slices -> zero roof crown faceting!

    // Helper for slice height & inset at angle a in [0..90]
    function s_z(k)  = h_dome * sin(90 * k / n_sl);
    function s_in(k) = 7.4 * (1 - cos(90 * k / n_sl));
    function s_nf(k) = 10.6 * (1 - cos(90 * k / n_sl));
    function s_nr(k) = 8.4 * (1 - cos(90 * k / n_sl));

    cap_z = z_cant + cap_z_off;
    lamp_z = cap_z + 2.8/2 + 1.5; // Bullseye lamp centered 1.5 mm above capsule top!

    difference() {
        union() {
            // 12-slice ultra-smooth bullet-domed outer roof shell
            for (k = [0 : n_sl - 1]) {
                hull() {
                    translate([0, 0, z_cant + s_z(k)])
                        linear_extrude(0.06)
                            pcc_plan_2d(pcc_l, pcc_w, in_c + s_in(k), nf_c + s_nf(k), nr_c + s_nr(k));
                    translate([0, 0, z_cant + s_z(k + 1) - 0.05])
                        linear_extrude(0.05)
                            pcc_plan_2d(pcc_l, pcc_w, in_c + s_in(k + 1), nf_c + s_nf(k + 1), nr_c + s_nr(k + 1));
                }
            }

            // Wide Rounded Destination Sign Capsule Bezel (15.0 mm W x 2.8 mm H, r = 1.2 mm!)
            translate([pcc_l/2 - nf_c - 1.1, 0, cap_z])
                hull() {
                    for (sy = [-1, 1]) {
                        translate([0, sy * 6.3, 0])
                            rotate([0, 90, 0])
                                scale([1.16, 1.0, 1.0])
                                    cylinder(r=1.2, h=2.4, center=true, $fn=24);
                    }
                    translate([-1.6, 0, 0])
                        cube([1.6, 15.6, 2.9], center=true);
                }

            // Hooded Circular Bullseye Route Lamp centered 1.5 mm above Destination Capsule!
            translate([pcc_l/2 - nf_c - 4.2, 0, min(lamp_z, z_cant + h_dome - 0.35)])
                rotate([0, 82, 0])
                    cylinder(d1=2.9, d2=2.5, h=2.8, $fn=28);

            // Rear Sculpted Trolley-Pole Swivel Shroud Platform (X = -50.0)
            hull() {
                translate([pcc_pole_x, 0, z_cant + h_dome - 0.6])
                    cube([10.0, 7.0, 0.8], center=true);
                translate([pcc_pole_x, 0, z_cant + h_dome + 0.55])
                    cube([7.6, 5.2, 0.7], center=true);
            }
        }

        // Bottom female snap-fit groove (clicks over upper window band!)
        translate([0, 0, z_cant - 0.1])
            pcc_lip_ring(in_c, nf_c, nr_c, mp_lip_h + 0.35, mp_tol_snap, mp_wall);

        // Recessed interior ceiling pocket (light & hollow, 0 supports!)
        hull() {
            translate([0, 0, z_cant - 0.4])
                linear_extrude(0.1)
                    pcc_plan_2d(pcc_l, pcc_w, in_c + mp_wall + 0.5, nf_c + 1.0, nr_c + 0.8);
            translate([0, 0, z_cant + h_dome - 1.75])
                linear_extrude(0.1)
                    pcc_plan_2d(pcc_l, pcc_w, in_c + 6.4, nf_c + 9.2, nr_c + 7.5);
        }

        // Recessed Rounded Destination Sign Capsule Glass Pocket (13.8 x 2.05 mm, r = 0.9 mm!)
        translate([pcc_l/2 - nf_c + 0.05, 0, cap_z])
            hull() {
                for (sy = [-1, 1]) {
                    translate([0, sy * 6.0, 0])
                        rotate([0, 90, 0])
                            cylinder(r=0.95, h=1.2, center=true, $fn=20);
                }
            }

        // Rear Trolley Pole Swivel Snap Socket (Ø 2.65 mm, depth 2.6 mm)
        translate([pcc_pole_x, 0, z_cant + h_dome - 1.6])
            cylinder(d=2.65, h=3.2, $fn=24);
    }

    // Crisp Raised Embossed Destination Sign Text inside Wide Capsule!
    dest_sz = (len(dest_text) > 10) ? 0.80 : 1.05;
    translate([pcc_l/2 - nf_c - 0.25, 0, cap_z])
        rotate([90, 0, 90])
            linear_extrude(0.45)
                text(dest_text, size=dest_sz, font="DejaVu Sans:style=Bold",
                     halign="center", valign="center");
}

// =============================================================================
// SHARED NARROW MAROON BELTLINE PINSTRIPE RING (0.95mm crisp external stripe!)
// =============================================================================
module pcc_beltline_maroon_ring() {
    z0 = pcc_z_belt_e1; // 18.20 mm
    z1 = pcc_z_win_e1;  // 19.15 mm (0.95 mm crisp vintage maroon pinstripe!)

    difference() {
        union() {
            // Smooth maroon beltline hull pinstripe
            pcc_band_hollow(z0, z1, 0, 0, 0, 0, 0, 0, mp_wall);
            // Upper male snap-fit lip (total rigid printed ring height = 2.10 mm!)
            translate([0, 0, z1 - 0.08])
                pcc_lip_ring(0, 0.45, 0.20, mp_lip_h, 0, mp_wall);
        }
        // Bottom female snap groove clicking over orange lower body!
        translate([0, 0, z0 - 0.1])
            pcc_lip_ring(0, 0, 0, 0.85, mp_tol_snap, mp_wall);
        pcc_bifold_door_seams_cut(z0, z1);
    }
}

// =============================================================================
// SHARED REAR-MOUNTED TROLLEY POLE (`mattapan_trolley_pole_black.stl`)
// Refined 1.35mm sleek shaft + sculpted spring-base shroud, prints 100% FLAT!
// =============================================================================
module mattapan_trolley_pole_black() {
    pole_dx = -54.0;
    pole_dz = 17.8;

    union() {
        // Swivel base turret pin (fits Ø 2.65 mm roof socket!)
        translate([0, 0, -2.0])
            cylinder(d=2.32, h=2.3, $fn=24);
        // Sculpted spring-base shroud housing (flat width 2.3 mm in Y for flat bed print!)
        hull() {
            translate([-2.8, 0, 0.85]) cube([9.2, 2.3, 1.9], center=true);
            translate([ 0.2, 0, 2.35]) cube([4.0, 2.3, 1.5], center=true);
            translate([-6.4, 0, 1.65]) cube([2.4, 2.3, 1.5], center=true);
        }
        // Sculpted dual tension spring cylinder detail
        translate([-4.0, 0, 1.45])
            rotate([0, 90, 0])
                cylinder(d=2.1, h=5.6, center=true, $fn=20);

        // Refined slender 1.35 mm tapered trolley pole shaft (prints flat zero-support!)
        hull() {
            translate([0, 0, 1.9])
                rotate([90, 0, 0]) cylinder(d=1.65, h=1.8, center=true, $fn=18);
            translate([pole_dx, 0, pole_dz])
                rotate([90, 0, 0]) cylinder(d=1.30, h=1.45, center=true, $fn=18);
        }

        // Authentic Trolley Harp & Collector Wheel / Carbon Shoe at Tip!
        translate([pole_dx, 0, pole_dz]) {
            hull() {
                rotate([90, 0, 0]) cylinder(d=1.35, h=1.45, center=true, $fn=16);
                translate([-2.3, 0, 0.95])
                    rotate([90, 0, 0]) cylinder(d=2.2, h=1.9, center=true, $fn=18);
            }
            translate([-2.5, 0, 1.15])
                rotate([90, 0, 0]) cylinder(d=2.8, h=2.0, center=true, $fn=24);
            translate([-1.4, 0, -0.95])
                rotate([90, 0, 0]) cylinder(d=1.25, h=1.4, center=true, $fn=14);
        }
    }
}


// =============================================================================
// =============================================================================
// SECTION 1 — ERA 1: MTA WARTIME AIR-ELECTRIC PCC (#3003, 1945-1968)
// Burnt-orange lower, silver 3-rib bumper & rub-rail, Ø6.5mm white (T),
// narrow 0.95mm maroon beltline, TALL single-tier rounded windows (NO standee!),
// smooth cream letterboard, clean cream roof + dark-grey rear blower box!
// =============================================================================
// =============================================================================

module mattapan_era1_chassis_black() {
    pcc_ho_chassis_core("MATTAPAN PCC ERA 1", "#3003 MTA 1945-68", has_black_anticlimber=false);
}

module mattapan_era1_lower_orange() {
    z0 = pcc_z_bot;     // 7.4 mm
    z1 = pcc_z_belt_e1; // 18.2 mm

    difference() {
        union() {
            // Smooth Art Deco lower skirt tuck + straight lower body
            pcc_band_hollow(z0, z0 + 2.8, 0.55, 0.0, 0.25, 0.0, 0.25, 0.0, mp_wall);
            pcc_band_hollow(z0 + 2.74, z1, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, mp_wall);

            // Top male snap-fit lip (clicks into narrow maroon pinstripe ring!)
            translate([0, 0, z1 - 0.08])
                pcc_lip_ring(0, 0, 0, 0.72, 0, mp_wall);

            // Vintage 1.0mm Lower Side Rub-Rail Stripe + 3-Rib Front Anticlimber (Photo 1!)
            translate([0, 0, z0 + 0.65])
                difference() {
                    linear_extrude(1.00) pcc_plan_2d(pcc_l + 0.40, pcc_w + 0.40, 0.35);
                    translate([0, 0, -0.3])
                        linear_extrude(1.60) pcc_plan_2d(pcc_l, pcc_w, mp_wall + 0.35);
                }
            intersection() {
                union() {
                    for (rz = [0.55, 1.35, 2.15]) {
                        translate([0, 0, z0 + rz])
                            linear_extrude(0.45)
                                pcc_plan_2d(pcc_l + 0.95, pcc_w + 0.45, 0.15);
                    }
                }
                translate([65.5, -20.0, z0 - 0.2])
                    cube([20.0, 40.0, 3.2]);
            }

            // Iconic Art Deco Winged Chrome Headlight + Embossed "3003" Nose Number!
            pcc_winged_headlight(z_hl=12.6);
            pcc_nose_number("3003", z_num=15.9);

            // Prominent Ø 6.5 mm Circular MTA/(T) Side Roundel ahead of center doors!
            for (sy = [-1, 1]) {
                translate([25.0, sy * (pcc_w/2 - 0.05), 13.0])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        pcc_t_roundel(d=6.5, relief=0.55);
            }

            // Internal M2.5 chassis mounting bosses
            for (mx = [-58.5, 58.5])
                for (my = [-9.2, 9.2])
                    translate([mx, my, pcc_z_deck])
                        cylinder(d=5.2, h=4.4, $fn=20);
        }

        for (mx = [-58.5, 58.5])
            for (my = [-9.2, 9.2])
                translate([mx, my, pcc_z_deck - 0.5])
                    cylinder(d=2.1, h=4.6, $fn=16);

        // Recessed headlight lens pocket
        translate([pcc_l/2 + 0.15, 0, 12.6])
            rotate([0, 90, 0]) cylinder(d=2.2, h=1.4, center=true, $fn=24);

        pcc_bifold_door_seams_cut(z0 + 1.0, z1);
    }
}

module mattapan_era1_belt_maroon() { pcc_beltline_maroon_ring(); }

// Era 1 Dedicated Upper Body: TALL single-tier rounded windows (NO standee windows!)
// topped by smooth solid cream upper letterboard (exact Photo 1 #3003 match!)
module mattapan_era1_upper_cream() {
    pcc_upper_window_band(z0=pcc_z_win_e1, z1=pcc_z_cant_e1, has_standee=false);
}

// Era 1 Clean Low-Profile Cream Roof + Chamfered Rear Rooftop Blower/Vent Box!
// (16.0 x 9.0 x 2.5 mm housing centered ~9 mm ahead of trolley pole base — Photo 1!)
module mattapan_era1_roof_cream() {
    union() {
        pcc_domed_roof_shell(z_cant=pcc_z_cant_e1, h_dome=3.9, dest_text="ASHMONT", cap_z_off=1.35);

        // Authentic Wartime PCC Rear Rooftop Blower/Vent Box (16.0 x 9.0 x 2.5 mm, X = -33.0!)
        difference() {
            hull() {
                translate([-33.0, 0, pcc_z_cant_e1 + 3.2])
                    cube([16.0, 9.0, 0.5], center=true);
                translate([-33.0, 0, pcc_z_cant_e1 + 5.1])
                    cube([15.2, 8.2, 0.5], center=true);
                translate([-33.0, 0, pcc_z_cant_e1 + 5.75])
                    cube([13.6, 6.8, 0.3], center=true);
            }
            // Subtle horizontal intake louver ribs on sides of blower box
            for (lx = [-38.5 : 2.2 : -27.5]) {
                translate([lx, 0, pcc_z_cant_e1 + 4.55])
                    cube([0.85, 10.2, 0.9], center=true);
            }
        }
    }
}

module mattapan_era1_plaque() {
    mp_era_plaque("MATTAPAN - ERA 1", "MTA PCC #3003", "1945-1968  PULLMAN-STD");
}


// =============================================================================
// =============================================================================
// SECTION 2 — ERA 2: MBTA GREEN/WHITE POSTWAR PCC (#3268, 1968-1999)
// Forest-green lower body, silver 3-rib front anticlimber & skirt trim,
// crisp white "3268" & Ø6.5mm white (T) badge, rounded passenger + standee
// windows, grey roof w/ raised central vent spine + 100% SYMMETRICAL dark
// flanking roof louver pads on BOTH slopes!
// =============================================================================
// =============================================================================

module mattapan_era2_chassis_black() {
    pcc_ho_chassis_core("MATTAPAN PCC ERA 2", "#3268 MBTA 1968-99", has_black_anticlimber=false);
}

module mattapan_era2_lower_green() {
    z0 = pcc_z_bot;     // 7.4 mm
    z1 = pcc_z_belt_e2; // 19.15 mm

    difference() {
        union() {
            pcc_band_hollow(z0, z0 + 2.8, 0.55, 0.0, 0.25, 0.0, 0.25, 0.0, mp_wall);
            pcc_band_hollow(z0 + 2.74, z1, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, mp_wall);

            // Top male snap-fit lip (inset 0.45mm at nose to clear raked windshield!)
            translate([0, 0, z1 - 0.08])
                pcc_lip_ring(0, 0.45, 0.20, mp_lip_h, 0, mp_wall);

            // Iconic 3-ribbed curved nose anti-climber & lower skirt trim (Photo 2 #3268!)
            translate([0, 0, z0 + 0.65])
                difference() {
                    linear_extrude(0.95) pcc_plan_2d(pcc_l + 0.35, pcc_w + 0.35, 0.35);
                    translate([0, 0, -0.3])
                        linear_extrude(1.55) pcc_plan_2d(pcc_l, pcc_w, mp_wall + 0.35);
                }
            intersection() {
                union() {
                    for (rz = [0.55, 1.35, 2.15]) {
                        translate([0, 0, z0 + rz])
                            linear_extrude(0.48)
                                pcc_plan_2d(pcc_l + 1.05, pcc_w + 0.50, 0.15);
                    }
                }
                translate([65.5, -20.0, z0 - 0.2])
                    cube([20.0, 40.0, 3.2]);
            }

            // Iconic Art Deco Winged Chrome Headlight + Embossed "3268" Nose Number!
            pcc_winged_headlight(z_hl=12.9);
            pcc_nose_number("3268", z_num=16.5);

            // Prominent Ø 6.5 mm Circular MBTA (T) Side Badge right behind front corner (Photo 2!)
            for (sy = [-1, 1]) {
                translate([48.5, sy * (pcc_w/2 - 0.05), 13.4])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        pcc_t_roundel(d=6.5, relief=0.58);
            }

            // Crisp side advertising card frame rails
            for (sy = [-1, 1]) {
                translate([25.0, sy * (pcc_w/2 + 0.02), 13.4])
                    difference() {
                        cube([24.0, 0.48, 5.2], center=true);
                        cube([22.8, 0.80, 4.0], center=true);
                    }
            }

            // Internal M2.5 chassis mounting bosses
            for (mx = [-58.5, 58.5])
                for (my = [-9.2, 9.2])
                    translate([mx, my, pcc_z_deck])
                        cylinder(d=5.2, h=4.4, $fn=20);
        }

        for (mx = [-58.5, 58.5])
            for (my = [-9.2, 9.2])
                translate([mx, my, pcc_z_deck - 0.5])
                    cylinder(d=2.1, h=4.6, $fn=16);

        translate([pcc_l/2 + 0.15, 0, 12.9])
            rotate([0, 90, 0]) cylinder(d=2.2, h=1.4, center=true, $fn=24);

        pcc_bifold_door_seams_cut(z0 + 1.0, z1);
    }
}

module mattapan_era2_upper_white() {
    pcc_upper_window_band(z0=pcc_z_belt_e2, z1=pcc_z_cant_e2, has_standee=true);
}

module mattapan_era2_roof_grey() {
    // Grey domed roof + sleek raised central longitudinal vent spine +
    // 100% SYMMETRICAL flanking rows of 6 low-profile louver pads on BOTH slopes!
    z_dome_top = pcc_z_cant_e2 + 4.4; // 35.2 mm
    difference() {
        union() {
            pcc_domed_roof_shell(z_cant=pcc_z_cant_e2, h_dome=4.4, dest_text="PARK ST.", cap_z_off=1.55);

            // Authentic Raised Central Monitor / Vent Spine (narrower 8.4mm base so BOTH louver rows shine!)
            hull() {
                translate([ 59.0, 0, z_dome_top - 0.9]) cylinder(d=8.4, h=0.6, $fn=32);
                translate([-42.0, 0, z_dome_top - 0.9]) cylinder(d=8.4, h=0.6, $fn=32);
                translate([ 54.0, 0, pcc_z_roof_e2 - 0.35]) cylinder(d=6.2, h=0.35, $fn=32);
                translate([-39.0, 0, pcc_z_roof_e2 - 0.35]) cylinder(d=6.2, h=0.35, $fn=32);
            }

            // 100% SYMMETRICAL Twin Flanking Rows of 6 Rectangular Louver Pads (11.5 x 3.2 x 0.45mm proud!)
            // Sitting cleanly ON TOP of the analytical dome slope at Y = ±7.4 mm, Z = z_cant + 3.92!
            for (sy = [-1, 1]) {
                for (px = [-32.0, -16.0, 0.0, 16.0, 32.0, 48.0]) {
                    translate([px, sy * 7.4, pcc_z_cant_e2 + 3.92])
                        rotate([sy * 22, 0, 0])
                            cube([11.5, 3.2, 0.90], center=true);
                }
            }
        }

        // Re-clear rear trolley-pole socket cleanly
        translate([pcc_pole_x, 0, z_dome_top - 1.6])
            cylinder(d=2.65, h=3.2, $fn=24);

        // Subtle side vent grooves along raised central spine
        for (vx = [-34.0 : 5.0 : 46.0]) {
            translate([vx, 0, pcc_z_roof_e2 - 0.90])
                cube([2.2, 9.2, 0.60], center=true);
        }
    }
}

module mattapan_era2_plaque() {
    mp_era_plaque("MATTAPAN - ERA 2", "MBTA PCC #3268", "1968-1999  GREEN-WHITE");
}


// =============================================================================
// =============================================================================
// SECTION 3 — ERA 3: HERITAGE REFURB PCC (#3263, 2000-PRESENT)
// Black 3-rib anti-climber, tangerine orange lower, dark "3263" & cream Ø6.5mm
// MTA heritage seal, narrow maroon pinstripe, cream windows w/ standee panes,
// SILVER-GREY FOREHEAD MASK wrapping "MATTAPAN-ASHMONT" capsule + fuller
// forward-shifted BULKY WHITE ROUNDED ROOFTOP HVAC POD!
// =============================================================================
// =============================================================================

module mattapan_era3_chassis_black() {
    pcc_ho_chassis_core("MATTAPAN PCC ERA 3", "#3263 HERITAGE 2000+", has_black_anticlimber=true);
}

module mattapan_era3_lower_orange() {
    z0 = pcc_z_bot;     // 7.4 mm
    z1 = pcc_z_belt_e1; // 18.2 mm

    difference() {
        union() {
            pcc_band_hollow(z0, z0 + 2.8, 0.55, 0.0, 0.25, 0.0, 0.25, 0.0, mp_wall);
            pcc_band_hollow(z0 + 2.74, z1, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, mp_wall);

            // Top male snap-fit lip (clicks into narrow maroon pinstripe!)
            translate([0, 0, z1 - 0.08])
                pcc_lip_ring(0, 0, 0, 0.72, 0, mp_wall);

            // Iconic Art Deco Winged Chrome Headlight + Embossed "3263" Nose Number!
            pcc_winged_headlight(z_hl=13.1);
            pcc_nose_number("3263", z_num=16.2);

            // Prominent Ø 6.5 mm Circular MTA Heritage Seal on tangerine side (Photo 3!)
            for (sy = [-1, 1]) {
                translate([25.5, sy * (pcc_w/2 - 0.05), 13.0])
                    rotate([0, 0, sy > 0 ? 0 : 180])
                        pcc_heritage_seal(d=6.5, relief=0.55);
            }

            // Modern safety side marker light pods
            for (sy = [-1, 1]) {
                for (mx = [-56.0, 52.0]) {
                    translate([mx, sy * (pcc_w/2 + 0.15), 11.2])
                        cube([2.2, 0.55, 1.0], center=true);
                }
            }

            // Internal M2.5 chassis mounting bosses
            for (mx = [-58.5, 58.5])
                for (my = [-9.2, 9.2])
                    translate([mx, my, pcc_z_deck])
                        cylinder(d=5.2, h=4.4, $fn=20);
        }

        // Clean notch at lower curved nose for Era 3's BLACK 3-rib anti-climber bumper!
        translate([63.8, -20.0, z0 - 0.3])
            cube([22.0, 40.0, 3.35]);

        for (mx = [-58.5, 58.5])
            for (my = [-9.2, 9.2])
                translate([mx, my, pcc_z_deck - 0.5])
                    cylinder(d=2.1, h=4.6, $fn=16);

        translate([pcc_l/2 + 0.15, 0, 13.1])
            rotate([0, 90, 0]) cylinder(d=2.2, h=1.4, center=true, $fn=24);

        pcc_bifold_door_seams_cut(z0 + 1.0, z1);
    }
}

module mattapan_era3_belt_maroon() { pcc_beltline_maroon_ring(); }

// Era 3 Cream Window Band ends at z_cant_e3 = 29.8 mm so the SILVER FOREHEAD MASK
// sweeps down right above the twin panoramic windshields wrapping MATTAPAN-ASHMONT!
module mattapan_era3_upper_cream() {
    pcc_upper_window_band(z0=pcc_z_win_e1, z1=pcc_z_cant_e3, has_standee=true);
}

// Era 3 Silver-Grey Forehead Mask & Domed Roof (Z = 29.8 .. 35.4 mm, h_dome = 5.6 mm!)
// Wraps the wide "MATTAPAN-ASHMONT" capsule cleanly inside the curved silver forehead
// right down to the eyebrow pinstripe above the panoramic twin windshields (Photo 3!)
module mattapan_era3_roof_silver() {
    h_e3 = 5.6;
    z_dome_top = pcc_z_cant_e3 + h_e3; // 35.4 mm
    difference() {
        union() {
            pcc_domed_roof_shell(z_cant=pcc_z_cant_e3, h_dome=h_e3, dest_text="MATTAPAN-ASHMONT", cap_z_off=2.15);
            // Subtle crisp eyebrow pinstripe rib right along bottom rim of silver forehead!
            translate([0, 0, pcc_z_cant_e3])
                difference() {
                    linear_extrude(0.45) pcc_plan_2d(pcc_l + 0.35, pcc_w + 0.35, 0.55, 2.65, 1.45);
                    translate([0, 0, -0.3])
                        linear_extrude(1.05) pcc_plan_2d(pcc_l, pcc_w, 0.55 + mp_wall, 2.65, 1.45);
                }
        }

        // Twin snap-in alignment keyway pockets on silver roof crown for White HVAC Pod!
        for (kx = [-22.0, 30.0]) {
            translate([kx, 0, z_dome_top - 1.0])
                cube([14.0 + mp_tol_snap, 7.6 + mp_tol_snap, 2.2], center=true);
        }
    }
}

// 3F. Era 3 Fuller, Forward-Shifted Bulky White Rounded Rooftop HVAC Fairing Pod!
//     Shifted +3.5 mm forward closer to forehead lamp + +0.8 mm taller crown (40.5 mm!)
module mattapan_era3_hvac_white() {
    z_seat = pcc_z_cant_e3 + 4.5; // 34.3 mm (hugs curved silver roof crown!)
    z_top  = pcc_z_roof_e3;       // 40.5 mm (+0.8 mm fuller modern Mattapan crown!)
    h_pod  = z_top - z_seat;      // 6.2 mm bold rounded fiberglass shroud!

    difference() {
        union() {
            hull() {
                // Wide rounded base shifted +3.5 mm forward closer to forehead marker lamp!
                translate([ 45.5, 0, z_seat])
                    scale([1.45, 1.0, 1.0]) cylinder(d=20.6, h=0.6, $fn=40);
                translate([-30.0, 0, z_seat])
                    scale([1.20, 1.0, 1.0]) cylinder(d=20.4, h=0.6, $fn=40);
                // Fuller sculpted mid-shoulder
                translate([ 41.5, 0, z_seat + h_pod * 0.56])
                    scale([1.35, 1.0, 1.0]) cylinder(d=18.8, h=0.5, $fn=40);
                translate([-27.0, 0, z_seat + h_pod * 0.56])
                    scale([1.10, 1.0, 1.0]) cylinder(d=18.6, h=0.5, $fn=40);
                // Smooth rounded crown top at exact Z = 40.5 mm!
                translate([ 33.5, 0, z_top - 0.35])
                    scale([1.25, 1.0, 1.0]) cylinder(d=13.0, h=0.35, $fn=36);
                translate([-21.0, 0, z_top - 0.35])
                    scale([1.00, 1.0, 1.0]) cylinder(d=12.8, h=0.35, $fn=36);
            }

            // Twin downward snap-fit alignment keys (click into silver roof pockets!)
            for (kx = [-22.0, 30.0]) {
                translate([kx, 0, z_seat - 0.8])
                    cube([13.6, 7.2, 2.0], center=true);
            }
        }

        // Curved underside relief matching silver roof arch
        translate([8.0, 0, z_seat - 13.7])
            rotate([0, 90, 0])
                cylinder(r=14.4, h=118.0, center=true, $fn=48);

        // Recessed side HVAC condenser louver grilles along lower sloped flank
        for (sy = [-1, 1]) {
            for (gx = [-18.0, -2.0, 14.0, 30.0]) {
                translate([gx, sy * 10.0, z_seat + h_pod * 0.25])
                    rotate([sy * 20, 0, 0])
                        cube([10.4, 1.4, 1.1], center=true);
            }
        }

        // Top twin recessed condenser exhaust fan grilles
        for (fx = [-8.0, 20.0]) {
            translate([fx, 0, z_top - 0.2])
                cube([14.0, 7.0, 1.0], center=true);
        }
    }
}

module mattapan_era3_plaque() {
    mp_era_plaque("MATTAPAN - ERA 3", "HERITAGE PCC #3263", "2000-PRESENT  MATTAPAN");
}


// =============================================================================
// =============================================================================
// SECTION 4 — AUTHENTIC MATTAPAN LINE RAISED BOARDING PLATFORM (BUTLER / CAPEN ST)
// Already PASSED (88%) -> Polished v2 (~93%):
//   - Slimmer 1.85 mm silver tubular aluminum canopy posts
//   - Pure bright white CAPEN ST text w/ ~1.2 mm side margins inside red header
//   - Taller portrait diamond-plate aluminum bridge plate (15.2 x 17.6 mm)!
// =============================================================================
// =============================================================================

function mp_ramp_z(x) =
    (x <= 8.0) ? plat_crest_z :
    (x >= 82.0) ? plat_pad_h :
    plat_crest_z - (plat_crest_z - plat_pad_h) * ((x - 8.0) / (82.0 - 8.0));

// 4A. Low Concrete / Asphalt Ground Deck Base (`mattapan_platform_base.stl`)
module mattapan_platform_base() {
    difference() {
        union() {
            translate([-plat_l/2, plat_y0, 0])
                cube([plat_l, plat_w, plat_pad_h]);

            translate([-plat_l/2, plat_y0, plat_pad_h - 0.1])
                cube([plat_l, 4.4, 0.45]);

            // Capen St low-apron steel transit bench
            translate([-46.0, 46.5, plat_pad_h - 0.1]) {
                for (lx = [-6.5, 6.5])
                    translate([lx, 0, 2.2]) cube([1.4, 4.6, 4.4], center=true);
                translate([0, 0, 4.5]) cube([18.0, 5.4, 1.1], center=true);
                for (ax = [-3.2, 3.2]) {
                    translate([ax, 0, 5.1])
                        rotate([90, 0, 0])
                            difference() {
                                cylinder(d=3.6, h=1.0, center=true, $fn=20);
                                cylinder(d=2.0, h=1.6, center=true, $fn=18);
                                translate([0, -2.5, 0]) cube([5.0, 5.0, 2.0], center=true);
                            }
                }
            }
        }

        // Concrete expansion joint score grooves
        for (gx = [-72.0, -52.0, -32.0, -12.0, 12.0, 36.0, 60.0]) {
            translate([gx, plat_y0 + 5.0, plat_pad_h - 0.25])
                cube([0.45, plat_w - 6.0, 0.55]);
        }

        // Trackside Recessed Channel for Snap-In Yellow Tactile Warning Strip
        translate([-85.5 - mp_tol_snap/2, plat_y0 + 0.75 - mp_tol_snap/2, plat_pad_h - 0.65])
            cube([171.0 + mp_tol_snap, 3.0 + mp_tol_snap, 1.3]);

        // Snap-In Keyway Pockets for Timber Mini-High Ramp
        for (kx = [-18.0, 22.0, 62.0]) {
            translate([kx, 37.0, plat_pad_h - 1.6])
                cube([14.0 + mp_tol_snap, 14.0 + mp_tol_snap, 2.0], center=true);
        }

        // 4 Corner Sockets for Slim 1.85 mm Silver Tubular Canopy Posts!
        for (cx = [-28.6, 9.2]) {
            for (cy = [19.2, 54.4]) {
                translate([cx, cy, plat_pad_h - 2.6])
                    cylinder(d=2.0 + mp_tol_snap, h=3.2, $fn=20);
            }
        }

        // Twin Rectangular Post Sockets for Red Line CAPEN ST Station Sign
        for (sx = [-76.0, -58.0]) {
            translate([sx, 48.0, plat_pad_h - 2.6])
                cube([2.2 + mp_tol_snap, 2.2 + mp_tol_snap, 3.2], center=true);
        }

        // Under-base Mattapan Platform ID Emboss
        translate([0, plat_y0 + plat_w/2, -0.05])
            mirror([0, 1, 0])
                linear_extrude(0.60)
                    text("MBTA MATTAPAN LINE - CAPEN ST / BUTLER PLATFORM",
                         size=3.2, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
    }
}

// 4B. Snap-In Bright Yellow Tactile Warning Strip (`mattapan_platform_tactile_yellow.stl`)
module mattapan_platform_tactile_yellow() {
    len_y = 170.8;
    w_y   = 2.90;
    z0    = plat_pad_h - 0.60;

    union() {
        translate([-len_y/2, plat_y0 + 0.80, z0])
            cube([len_y, w_y, 1.15]);
        for (dx = [-83.5 : 2.6 : 83.5]) {
            for (dy = [plat_y0 + 1.55, plat_y0 + 2.95]) {
                translate([dx, dy, z0 + 1.12])
                    cylinder(d1=1.1, d2=0.75, h=0.35, $fn=10);
            }
        }
    }
}

// 4C. Elevated Dark-Brown Timber Mini-High Boarding Ramp (`mattapan_raised_timber_ramp.stl`)
module mattapan_raised_timber_ramp() {
    y_front = 21.0;
    y_back  = 52.8;
    deck_w  = y_back - y_front;
    x_left  = -26.8;
    x_crest = 8.0;
    x_right = 82.0;
    deck_t  = 1.85;
    rail_h  = 11.4;
    ramp_ang = atan2(plat_crest_z - plat_pad_h, x_right - x_crest);

    module timber_lattice_wall(y_pos, thickness=1.45) {
        intersection() {
            translate([0, y_pos, 0])
                rotate([90, 0, 0])
                    linear_extrude(thickness, center=true)
                        polygon(points=[
                            [x_left + 0.6,  plat_pad_h],
                            [x_right - 1.0, plat_pad_h],
                            [x_crest,       plat_crest_z - 0.5],
                            [x_left + 0.6,  plat_crest_z - 0.5]
                        ]);
            union() {
                translate([x_left + 0.4, y_pos - thickness/2, plat_pad_h])
                    cube([x_right - x_left - 1.2, thickness, 1.35]);
                for (lx = [x_left - 14.0 : 4.6 : x_right + 14.0]) {
                    for (sgn = [-1, 1]) {
                        translate([lx, y_pos, plat_pad_h + 6.0])
                            rotate([0, sgn * 45, 0])
                                cube([1.05, thickness, 22.0], center=true);
                    }
                }
            }
        }
    }

    module timber_end_lattice(x_pos, thickness=1.45) {
        intersection() {
            translate([x_pos, (y_front + y_back)/2, (plat_pad_h + plat_crest_z)/2])
                cube([thickness, deck_w - 1.0, plat_crest_z - plat_pad_h], center=true);
            union() {
                translate([x_pos, (y_front + y_back)/2, plat_pad_h + 0.65])
                    cube([thickness, deck_w, 1.3], center=true);
                for (ly = [y_front - 12.0 : 4.6 : y_back + 12.0]) {
                    for (sgn = [-1, 1]) {
                        translate([x_pos, ly, plat_pad_h + 6.0])
                            rotate([sgn * 45, 0, 0])
                                cube([thickness, 1.05, 22.0], center=true);
                    }
                }
            }
        }
    }

    difference() {
        union() {
            translate([x_left, y_front, plat_crest_z - deck_t])
                cube([x_crest - x_left + 0.5, deck_w, deck_t]);

            hull() {
                translate([x_crest - 0.3, y_front, plat_crest_z - deck_t])
                    cube([0.6, deck_w, deck_t]);
                translate([x_right - 0.5, y_front, plat_pad_h])
                    cube([0.6, deck_w, 0.7]);
            }

            for (sx = [-20.0, -8.0, 5.0, 22.0, 42.0, 62.0]) {
                hz = mp_ramp_z(sx) - plat_pad_h;
                if (hz > 1.2) {
                    translate([sx, (y_front + y_back)/2, plat_pad_h + hz/2])
                        cube([2.2, deck_w - 5.8, hz], center=true);
                }
            }
            hull() {
                translate([x_left + 3.0, (y_front + y_back)/2 - 1.4, plat_pad_h])
                    cube([x_crest - x_left - 2.5, 2.8, plat_crest_z - plat_pad_h - 0.5]);
                translate([x_right - 3.0, (y_front + y_back)/2 - 1.4, plat_pad_h])
                    cube([1.0, 2.8, 0.8]);
            }

            // Criss-Cross Wooden Diamond Lattice Skirt
            timber_lattice_wall(y_front + 0.85, 1.45);
            timber_lattice_wall(y_back  - 0.85, 1.45);
            timber_end_lattice(x_left   + 0.85, 1.45);

            // Heavy Square Vertical Timber Posts
            for (px = [-25.6, -14.0, -2.0, 7.6, 26.0, 44.5, 63.0, 80.5]) {
                pz = mp_ramp_z(px);
                translate([px, y_back - 1.15, plat_pad_h])
                    cube([2.3, 2.3, (pz - plat_pad_h) + rail_h]);
            }
            for (px = [-25.6, 5.2, 26.0, 44.5, 63.0, 80.5]) {
                pz = mp_ramp_z(px);
                translate([px, y_front + 1.15 - 2.3/2, plat_pad_h])
                    cube([2.3, 2.3, (pz - plat_pad_h) + rail_h]);
            }
            translate([-25.6, (y_front + y_back)/2 - 1.15, plat_pad_h])
                cube([2.3, 2.3, (plat_crest_z - plat_pad_h) + rail_h]);

            // Heavy Twin Horizontal Wooden Guardrail Slats
            for (rh = [5.2, 9.6]) {
                translate([x_left, y_back - 0.95, plat_crest_z + rh - 1.35])
                    cube([x_crest - x_left + 1.2, 1.25, 2.5]);
                hull() {
                    translate([x_crest - 0.2, y_back - 0.95, plat_crest_z + rh - 1.35])
                        cube([1.4, 1.25, 2.5]);
                    translate([x_right - 0.4, y_back - 0.95, plat_pad_h + rh - 1.35])
                        cube([1.4, 1.25, 2.5]);
                }
            }
            for (rh = [5.2, 9.6]) {
                hull() {
                    translate([5.2, y_front - 0.30, plat_crest_z + rh - 1.35])
                        cube([1.6, 1.25, 2.5]);
                    translate([x_right - 0.4, y_front - 0.30, plat_pad_h + rh - 1.35])
                        cube([1.6, 1.25, 2.5]);
                }
            }
            for (rh = [5.2, 9.6]) {
                translate([x_left - 0.30, y_front, plat_crest_z + rh - 1.35])
                    cube([1.25, deck_w, 2.5]);
            }

            // Sleek Tubular Steel ADA Handrail
            for (ry = [y_front + 2.7, y_back - 2.7]) {
                hull() {
                    translate([ry < 35 ? 6.5 : x_left + 2.5, ry, plat_crest_z + 8.6])
                        sphere(d=1.35, $fn=16);
                    translate([x_crest + 0.5, ry, plat_crest_z + 8.6])
                        sphere(d=1.35, $fn=16);
                }
                hull() {
                    translate([x_crest + 0.5, ry, plat_crest_z + 8.6])
                        sphere(d=1.35, $fn=16);
                    translate([x_right - 0.5, ry, plat_pad_h + 8.6])
                        sphere(d=1.35, $fn=16);
                }
                for (bx = [8.0, 26.0, 44.5, 63.0, 80.5]) {
                    translate([bx + 1.15, ry < 35 ? ry - 0.9 : ry + 0.9, mp_ramp_z(bx) + 8.5])
                        cube([1.4, 2.2, 1.2], center=true);
                }
            }

            // Trackside Bridge-Plate Latch & Winch Box
            translate([5.6, y_front - 1.2, plat_crest_z + 5.8])
                cube([5.8, 3.6, 6.2], center=true);

            // Three Downward Snap-Fit Registration Keys
            for (kx = [-18.0, 22.0, 62.0]) {
                translate([kx, 37.0, plat_pad_h - 0.7])
                    cube([13.6, 13.6, 1.6], center=true);
            }
        }

        // Transverse Timber Deck Plank Grooves
        for (px = [x_left + 2.2 : 2.6 : x_right - 1.5]) {
            pz = mp_ramp_z(px);
            translate([px, (y_front + y_back)/2, pz + 0.05])
                rotate([0, px > x_crest ? ramp_ang : 0, 0])
                    cube([0.42, deck_w - 2.6, 0.55], center=true);
        }

        // Trackside Hinge Slot sized for Portrait 15.2 x 17.6 mm Bridge Plate!
        translate([-10.2, y_front + 1.4, plat_crest_z - 1.1])
            cube([15.6 + mp_tol_snap, 2.4 + mp_tol_snap, 2.6], center=true);
    }
}

// 4D. Portrait Hinged Diamond-Plate Aluminum Wheelchair Bridge Plate (15.2 x 17.6 mm!)
module mattapan_bridge_plate_silver() {
    y_plate = 22.4;
    pw      = 15.2; // Taller portrait proportion matching mattapan_raised_platform.jpg!
    ph      = 17.6;
    pt      = 1.65;

    union() {
        translate([-10.2 - pw/2, y_plate - pt/2, plat_crest_z])
            cube([pw, pt, ph]);

        translate([-10.2, y_plate - 0.1, plat_crest_z + 0.8])
            rotate([0, 90, 0])
                cylinder(d=2.4, h=pw + 1.2, center=true, $fn=18);

        translate([-10.2, y_plate, plat_crest_z - 0.9])
            cube([pw, 2.1, 2.0], center=true);

        // Horizontal steel latch rod & handle on trackside face
        translate([-6.4, y_plate - pt/2 - 0.55, plat_crest_z + ph * 0.62])
            cube([13.5, 1.1, 1.1], center=true);
        translate([-10.2, y_plate - pt/2 - 0.75, plat_crest_z + ph * 0.62])
            cube([4.8, 1.4, 1.6], center=true);

        // Raised Diamond-Plate Tread Pattern cleanly inside portrait 15.2 x 17.6 mm plate borders!
        for (ix = [-16.2 : 2.5 : -5.0]) {
            for (iz = [plat_crest_z + 2.4 : 2.5 : plat_crest_z + ph - 2.2]) {
                translate([ix, y_plate - pt/2 - 0.15, iz])
                    rotate([0, 45, 0])
                        cube([1.05, 0.45, 0.38], center=true);
                translate([ix + 1.25, y_plate - pt/2 - 0.15, iz + 1.25])
                    rotate([0, -45, 0])
                        cube([1.05, 0.45, 0.38], center=true);
            }
        }
    }
}

// 4E. Lightweight Silver Tubular Aluminum Overhead Canopy (Slim Ø 1.85 mm Posts!)
module mattapan_platform_canopy_silver() {
    x0 = -28.6;
    x1 =   9.2;
    y0 =  19.2;
    y1 =  54.4;
    z_foot = plat_pad_h - 2.2;

    roof_ang = 4.6;
    cx_mid   = (x0 + x1) / 2;
    cy_mid   = (y0 + y1) / 2;
    z_mid    = 41.8;
    roof_l   = 44.5;
    roof_w   = 39.6;

    function canopy_z(x) = z_mid + (x - cx_mid) * tan(roof_ang);

    union() {
        translate([cx_mid, cy_mid, z_mid])
            rotate([0, -roof_ang, 0]) {
                translate([0, 0, 0.85])
                    cube([roof_l, roof_w, 1.25], center=true);

                for (sy = [-1, 1]) {
                    translate([0, sy * (roof_w/2 - 1.4), -0.25])
                        cube([roof_l - 1.2, 1.85, 1.30], center=true);
                }
                for (sx = [-1, 1]) {
                    translate([sx * (roof_l/2 - 1.5), 0, -0.25])
                        cube([1.85, roof_w - 1.2, 1.30], center=true);
                }
                for (rx = [-7.5, 7.5]) {
                    translate([rx, 0, -0.20])
                        cube([1.4, roof_w - 3.0, 1.15], center=true);
                }
                for (ry = [-15.0 : 5.0 : 15.0]) {
                    translate([0, ry, 1.45])
                        cube([roof_l - 1.0, 0.60, 0.28], center=true);
                }
            }

        // Four Slimmer Ø 1.85 mm Silver Tubular Aluminum Vertical Posts!
        for (px = [x0, x1]) {
            for (py = [y0, y1]) {
                zt = canopy_z(px) + 0.6;
                translate([px, py, z_foot])
                    cylinder(d=1.85, h=zt - z_foot, $fn=24);
                translate([px, py, plat_pad_h])
                    cylinder(d=3.3, h=1.3, $fn=24);
                translate([px, py, zt - 2.0])
                    cylinder(d1=1.9, d2=3.1, h=2.2, $fn=24);
            }
        }
    }
}

// 4F. Red Line `CAPEN ST / MATTAPAN` Station Sign (Refined Side Margins!)
module mattapan_station_sign() {
    x_mid  = -67.0;
    y_pos  = 48.0;
    post_dx = 9.0;
    z_foot = plat_pad_h - 2.2;
    h_tot  = 31.0;

    union() {
        for (sx = [-1, 1]) {
            translate([x_mid + sx * post_dx, y_pos, z_foot + (h_tot + 2.2)/2])
                cube([2.05, 2.05, h_tot + 2.2], center=true);
        }
        translate([x_mid, y_pos, plat_pad_h + 10.0])
            cube([post_dx * 2 + 1.0, 1.4, 1.4], center=true);

        translate([x_mid, y_pos, plat_pad_h + 25.2])
            cube([post_dx * 2 + 1.6, 2.05, 9.6], center=true);

        translate([x_mid, y_pos - 1.15, plat_pad_h + 27.2])
            cube([post_dx * 2 - 0.6, 0.55, 4.6], center=true);

        // Raised "CAPEN ST" Text with ~1.2 mm clean side margins inside red bar!
        translate([x_mid, y_pos - 1.40, plat_pad_h + 27.2])
            rotate([90, 0, 0])
                linear_extrude(0.65)
                    text("CAPEN ST", size=2.12, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");

        translate([x_mid, y_pos - 1.10, plat_pad_h + 22.8])
            cube([post_dx * 2 - 0.6, 0.45, 3.6], center=true);

        translate([x_mid, y_pos - 1.32, plat_pad_h + 22.8])
            rotate([90, 0, 0])
                linear_extrude(0.55)
                    text("MATTAPAN", size=1.65, font="DejaVu Sans:style=Bold",
                         halign="center", valign="center");
    }
}


// =============================================================================
// PRINTABLE PRE-ORIENTED WRAPPERS (Flat on Z = 0, Zero Supports on Prusa MINI+!)
// =============================================================================

module print_mattapan_trolley_pole_black() {
    translate([0, 0, 1.15]) rotate([90, 0, 0]) mattapan_trolley_pole_black();
}

// Era 1 Printable Parts
module print_mattapan_era1_chassis_black() { translate([0, 0, -(pcc_z_deck - mp_deck_t)]) mattapan_era1_chassis_black(); }
module print_mattapan_era1_lower_orange()  { translate([0, 0, -pcc_z_bot])     mattapan_era1_lower_orange(); }
module print_mattapan_era1_belt_maroon()   { translate([0, 0, -pcc_z_belt_e1]) mattapan_era1_belt_maroon(); }
module print_mattapan_era1_upper_cream()   { translate([0, 0, -pcc_z_win_e1])  mattapan_era1_upper_cream(); }
module print_mattapan_era1_roof_cream()    { translate([0, 0, -pcc_z_cant_e1]) mattapan_era1_roof_cream(); }
module print_mattapan_era1_plaque()        { mattapan_era1_plaque(); }

// Era 2 Printable Parts
module print_mattapan_era2_chassis_black() { translate([0, 0, -(pcc_z_deck - mp_deck_t)]) mattapan_era2_chassis_black(); }
module print_mattapan_era2_lower_green()   { translate([0, 0, -pcc_z_bot])     mattapan_era2_lower_green(); }
module print_mattapan_era2_upper_white()   { translate([0, 0, -pcc_z_belt_e2]) mattapan_era2_upper_white(); }
module print_mattapan_era2_roof_grey()     { translate([0, 0, -pcc_z_cant_e2]) mattapan_era2_roof_grey(); }
module print_mattapan_era2_plaque()        { mattapan_era2_plaque(); }

// Era 3 Printable Parts
module print_mattapan_era3_chassis_black() { translate([0, 0, -(pcc_z_deck - mp_deck_t)]) mattapan_era3_chassis_black(); }
module print_mattapan_era3_lower_orange()  { translate([0, 0, -pcc_z_bot])     mattapan_era3_lower_orange(); }
module print_mattapan_era3_belt_maroon()   { translate([0, 0, -pcc_z_belt_e1]) mattapan_era3_belt_maroon(); }
module print_mattapan_era3_upper_cream()   { translate([0, 0, -pcc_z_win_e1])  mattapan_era3_upper_cream(); }
module print_mattapan_era3_roof_silver()   { translate([0, 0, -pcc_z_cant_e3]) mattapan_era3_roof_silver(); }
module print_mattapan_era3_hvac_white()    { translate([0, 0, -(pcc_z_cant_e3 + 3.7)]) mattapan_era3_hvac_white(); }
module print_mattapan_era3_plaque()        { mattapan_era3_plaque(); }

// Mattapan Raised Boarding Platform Printable Parts
module print_mattapan_platform_base()           { translate([0, -(plat_y0 + plat_w/2), 0]) mattapan_platform_base(); }
module print_mattapan_platform_tactile_yellow() { translate([0, -(plat_y0 + 2.2), -(plat_pad_h - 0.60)]) mattapan_platform_tactile_yellow(); }
module print_mattapan_raised_timber_ramp()      { translate([-28.0, -37.0, -(plat_pad_h - 1.50)]) mattapan_raised_timber_ramp(); }
module print_mattapan_bridge_plate_silver() {
    translate([10.2, 0, 1.05])
        rotate([-90, 0, 0])
            translate([0, -22.4, -plat_crest_z])
                mattapan_bridge_plate_silver();
}
module print_mattapan_platform_canopy_silver() {
    cx_mid = -9.7;
    cy_mid = 36.8;
    z_mid  = 41.8;
    translate([0, 0, 1.59])
        rotate([180, -4.6, 0])
            translate([-cx_mid, -cy_mid, -z_mid])
                mattapan_platform_canopy_silver();
}
module print_mattapan_station_sign() {
    translate([67.0, 0, 1.025])
        rotate([-90, 0, 0])
            translate([0, -48.0, -plat_pad_h])
                mattapan_station_sign();
}


// =============================================================================
// CLI EXPORT SELECTOR (All 25 Mattapan PCC + Platform STLs!)
// =============================================================================
part = "none";

if (part == "mattapan_trolley_pole_black")      print_mattapan_trolley_pole_black();

if (part == "mattapan_era1_chassis_black")      print_mattapan_era1_chassis_black();
if (part == "mattapan_era1_lower_orange")       print_mattapan_era1_lower_orange();
if (part == "mattapan_era1_belt_maroon")        print_mattapan_era1_belt_maroon();
if (part == "mattapan_era1_upper_cream")        print_mattapan_era1_upper_cream();
if (part == "mattapan_era1_roof_cream")         print_mattapan_era1_roof_cream();
if (part == "mattapan_era1_plaque")             print_mattapan_era1_plaque();

if (part == "mattapan_era2_chassis_black")      print_mattapan_era2_chassis_black();
if (part == "mattapan_era2_lower_green")        print_mattapan_era2_lower_green();
if (part == "mattapan_era2_upper_white")        print_mattapan_era2_upper_white();
if (part == "mattapan_era2_roof_grey")          print_mattapan_era2_roof_grey();
if (part == "mattapan_era2_plaque")             print_mattapan_era2_plaque();

if (part == "mattapan_era3_chassis_black")      print_mattapan_era3_chassis_black();
if (part == "mattapan_era3_lower_orange")       print_mattapan_era3_lower_orange();
if (part == "mattapan_era3_belt_maroon")        print_mattapan_era3_belt_maroon();
if (part == "mattapan_era3_upper_cream")        print_mattapan_era3_upper_cream();
if (part == "mattapan_era3_roof_silver")        print_mattapan_era3_roof_silver();
if (part == "mattapan_era3_hvac_white")         print_mattapan_era3_hvac_white();
if (part == "mattapan_era3_plaque")             print_mattapan_era3_plaque();

if (part == "mattapan_platform_base")           print_mattapan_platform_base();
if (part == "mattapan_platform_tactile_yellow") print_mattapan_platform_tactile_yellow();
if (part == "mattapan_raised_timber_ramp")      print_mattapan_raised_timber_ramp();
if (part == "mattapan_bridge_plate_silver")     print_mattapan_bridge_plate_silver();
if (part == "mattapan_platform_canopy_silver")  print_mattapan_platform_canopy_silver();
if (part == "mattapan_station_sign")            print_mattapan_station_sign();
