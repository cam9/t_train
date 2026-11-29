// =============================================================================
// MBTA Green Line AnsaldoBreda Type 8 (Pininfarina) — 1:64 Hot Wheels / S-Scale
// Master Parametric Dimensions — Single Source of Truth (v2.0)
// Target Printer: Prusa MINI+ (180 x 180 x 180 mm, 0.4 mm nozzle, single color)
// =============================================================================

$fn = 48; // Smooth curves & rounded Pininfarina styling

// --- Print Tolerances (Prusa MINI+ PLA, 0.15-0.20mm layers) ---
tol_press = 0.15;   // Press-fit (wheels on axles / TT shaft)
tol_snap  = 0.25;   // Color layer registration lips, track dovetails, snap-in cab mask/prow
tol_loose = 0.40;   // Rotating kingpins, clearance holes

// --- Track System (True 1:64 S-Gauge: 1435mm / 64 = 22.42mm) ---
track_gauge      = 22.4;   // Inside rail-to-rail distance
rail_w           = 2.4;    // Railhead width
rail_h           = 6.0;    // Rail height above ties (clears TT gearbox by +3.0mm)
rail_center_half = (track_gauge + rail_w) / 2; // 12.4 mm
tie_w            = 38.0;   // Tie / roadbed width
tie_h            = 3.0;    // Tie thickness
rail_top_z       = tie_h + rail_h; // 9.0 mm above table

// Track Segment Geometries (all fit comfortably on 180x180mm Prusa MINI bed)
straight_len     = 140.0;  // 140mm straight (prints 3 per bed)
curve_r_std      = 250.0;  // Standard R=250mm centerline curve
curve_ang_std    = 30.0;   // 30 deg -> 12 per circle (5.15 ft); +2 str = 6.07 ft; +4 str = 7.00 ft
curve_r_large    = 360.0;  // Optional large-tree R=360mm curve
curve_ang_large  = 22.5;   // 22.5 deg -> 16 per circle (7.42 ft)

// Track Dovetail Connector
dt_neck          = 8.0;
dt_head          = 12.0;
dt_len           = 7.5;

// --- Wheels, Bearings & Axles ---
wheel_tread_d    = 16.0;   // Tread diameter (O-ring brings drive wheel to ~16.6mm)
wheel_flange_d   = 19.0;   // Flange outer diameter (1.5mm flange depth)
wheel_flange_w   = 1.1;    // Flange thickness
wheel_tread_w    = 4.0;    // Tread width (spans railhead 11.2..13.6mm)
wheel_y_flange   = 9.9;    // Inner face of flange (rail inner edge is 11.2mm -> 1.3mm total play)
axle_z           = 8.0;    // Axle centerline height above railhead (Z=0 is railhead in train coords)

axle_d           = 3.0;    // 3mm stainless steel dowel/rod axle
axle_len         = 32.0;   // Spans inside-frame bearings + both wheels
bearing_od       = 7.0;    // 683ZZ bearing OD
bearing_id       = 3.0;    // 683ZZ bearing ID
bearing_w        = 3.0;    // 683ZZ bearing width

// O-ring Traction Tire Groove (for 12mm ID x 1.5mm CS O-ring)
oring_groove_w   = 1.7;
oring_groove_d   = 0.75;

// --- Adafruit TT Motor (#3777 Plastic 1:48 Quiet OR #3802 All-Metal 1:90) ---
tt_body_w        = 18.6;   // Width across gearbox housing
tt_gearbox_h     = 22.4;   // Height of gearbox (rounded Ø22.4mm front nose around output shaft)
tt_total_len     = 65.0;   // From output shaft center to rear motor cap
tt_front_nose    = 11.2;   // Radius of rounded front nose around output shaft
tt_shaft_d       = 5.4;    // Double-flat output shaft OD
tt_shaft_flat    = 3.66;   // Distance across double flats
tt_shaft_span    = 37.0;   // Tip-to-tip shaft span
tt_mount_hole_d  = 3.1;    // M3 mounting holes
tt_mount_dx      = 20.0;   // Distance from shaft center to vertical M3 mounting hole pair
tt_mount_dz      = 17.5;   // Center-to-center spacing between upper/lower M3 holes
tt_tilt_deg      = 26.0;   // Upward tilt angle into Car A (verified roof + trailing axle clearance)

// =============================================================================
// PININFARINA MBTA ANSALDOBREDA TYPE 8 (3-SECTION Mc-T-Mc ARCHITECTURE)
// Real Type 8: 74ft (22,555mm) long, 8ft 8in (2,642mm) wide, 11ft 9.6in (3,596mm) tall
// World Coordinate Convention:
//   Z = 0 at Railhead top
//   X = 0 at Center Bogie / Center Section C centerline
//   +X forward into Car A (Motorized), -X backward into Car B (Battery/Controls)
// =============================================================================
car_w            = 42.0;   // Outer lower-body width (real 2642/64 = 41.3mm)
car_w_top        = 39.2;   // Subtle Pininfarina tumblehome taper at roofline (1.4mm/side!)
wall_t           = 2.0;    // Shell wall thickness
car_inner_w      = car_w - 2 * wall_t; // 38.0 mm

// 3-Section Longitudinal Layout (Total = 316 mm / 12.4 inches!)
center_len       = 52.0;   // Center Section C: X = -26.0 .. +26.0 mm (rides on Center Bogie!)
artic_gap        = 10.0;   // Gap between Section C and each End Section (filled by bellows)
joint_x          = center_len/2 + artic_gap/2; // ±31.0 mm (Articulation kingpin pivot X!)
end_x_start      = center_len/2 + artic_gap;   // ±36.0 mm (Inner bulkhead of Car A & Car B)
end_len          = 122.0;  // Length of each End Section (including dark cab mask!)
cab_mask_depth   = 4.5;    // Thickness of snap-in Dark Charcoal Pininfarina Cab Face Mask
body_end_len     = end_len - cab_mask_depth; // 117.5 mm metallic silver shell length
end_x_end        = end_x_start + end_len;    // ±158.0 mm (Cab face front plane!)

// Bogie Pivot Positions (Determinate 3-body articulation — zero wobble!)
bogie_pivot_x    = 116.0;  // Car A front pivot at +116mm, Car B rear pivot at -116mm (85mm from Joint!)
bogie_wb_trail   = 28.0;   // Center & Rear bogie wheelbase
bogie_wb_drive   = 34.0;   // Front powered bogie wheelbase (driven axle +138, trail +104)
drive_axle_dx    = 22.0;   // Driven axle is +22mm ahead of Front Bogie pivot (+138mm, 20mm behind nose!)
trail_axle_dx    = -12.0;  // Trailing axle is -12mm behind Front Bogie pivot (+104mm)

// --- Vertical Color-Layer Z-Levels (Authentic Pininfarina Type 8 Livery!) ---
// Type 8 Livery: MBTA GREEN lower skirt -> METALLIC SILVER upper body -> Sculpted SILVER Roof Cowl!
z_skirt_bot      = 10.2;   // Low-floor bottom edge of MBTA Green Skirt
z_deck_top       = 12.5;   // Top of 2.2mm chassis floor deck
z_green_top      = 20.5;   // Top of MBTA Green Lower Skirt (10.3mm tall!)
z_silver_top     = 47.5;   // Top of Sculpted Metallic Silver Body (27.0mm tall!)
z_roof_base      = 47.5;   // Seam where removable sculpted Pininfarina Roof Cowl snaps on
z_roof_top       = 51.0;   // Main roof deck height (sculpted HVAC fairing rises to Z = 58.5mm!)
lip_h            = 1.6;    // Interlocking registration lip height between Green Skirt & Silver Body

// --- Electronics Dimensions (Car B: X = -36 .. -158) ---
// Adafruit #258 1200mAh 3.7V LiPo (62 x 34 x 6.2 mm)
lipo_len         = 64.0;   // Bay X = -39 .. -103 mm
lipo_w           = 35.5;
lipo_h           = 7.5;

// 1803BK Low-Voltage PWM Speed Controller (32 x 32 x 14 mm)
pwm_len          = 33.5;
pwm_w            = 33.5;
pwm_knob_x       = -72.0;  // Centered above LiPo bay, exits through Car B roof HVAC cowl!
pwm_shaft_d      = 7.5;

// Adafruit #4410 USB-C Micro-Lipo Charger (24 x 19 x 7.2 mm)
chg_len          = 25.0;
chg_w            = 20.5;
chg_h            = 8.0;
usbc_w           = 10.0;
usbc_h           = 4.5;

// LEDs (3mm standard T1)
led_3mm_d        = 3.25;
