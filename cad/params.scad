// =============================================================================
// MBTA Green Line Kinki Sharyo Type 7 (#3656) — 1:64 Hot Wheels / S-Scale
// Master Parametric Dimensions — Single Source of Truth (v3.0 Photorealistic)
// Target Printer: Prusa MINI+ (180 x 180 x 180 mm, 0.4 mm nozzle, single color)
// =============================================================================

$fn = 48; // Smooth fillets, curved roof arch, and rounded cab corners

// --- Print Tolerances (Prusa MINI+ PLA, 0.15-0.20mm layers) ---
tol_press = 0.15;   // Press-fit (wheels on axles / TT shaft)
tol_snap  = 0.25;   // Interlocking color bands, track dovetails, roof tabs, snap-in bezels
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
// MBTA KINKI SHARYO TYPE 7 (#3656) — 2-SECTION ARTICULATED ARCHITECTURE
// Real Type 7: 74ft (22,555mm) long, 8ft 8in (2,642mm) wide, 11ft 10in (3,607mm) tall
// World Coordinate Convention:
//   Z = 0 at Railhead top
//   X = 0 at Center Jacobs Articulation Kingpin (under central bellows!)
//   +X forward into Car A (Motorized), -X backward into Car B (Battery/Controls)
// =============================================================================
car_w            = 42.0;   // Outer body width (real 2642/64 = 41.3mm)
car_w_roof       = 40.6;   // Subtle sleek taper at upper cantrail
wall_t           = 2.0;    // Shell wall thickness
car_inner_w      = car_w - 2 * wall_t; // 38.0 mm

sec_len          = 150.0;  // Length of each articulated section (fits 180mm Prusa MINI bed!)
artic_gap        = 14.0;   // Central articulation gap filled by ribbed accordion bellows
sec_x_start      = artic_gap / 2;       // ±7.0 mm from Center Jacobs Kingpin
sec_x_end        = sec_x_start + sec_len; // ±157.0 mm (front/rear cab noses!)

nose_corner_r    = 4.2;    // Iconic Type 7 rounded wrap-around cab corners!
nose_rake_x      = 2.8;    // Authentic ~7.5 deg aerodynamic windshield rake from beltline to brow!

// Bogie Pivot Positions (symmetric 3-truck Jacobs layout!)
bogie_pivot_x    = 110.0;  // Car A front pivot at +110mm, Car B rear pivot at -110mm
bogie_wb_trail   = 28.0;   // Center Jacobs & Rear bogie wheelbase
bogie_wb_drive   = 34.0;   // Front powered bogie wheelbase (driven axle +132, trail +98)
drive_axle_dx    = 22.0;   // Driven axle is +22mm ahead of Front Bogie pivot (+132mm)
trail_axle_dx    = -12.0;  // Trailing axle is -12mm behind Front Bogie pivot (+98mm)

// --- Vertical Color-Layer Z-Levels (Photo-Exact #3656 Proportions!) ---
// 1. MBTA GREEN (#00843D)   : Full Lower Body & Cab Nose (Z = 10.2 .. 26.8 mm, 16.6mm = 41.3%)
// 2. CRISP WHITE            : Tall Panoramic Window Band (Z = 26.8 .. 43.0 mm, 16.2mm = 40.3%)
// 3. SILVER / LIGHT GRAY    : Sleek Arched Streamlined Roof (Z = 43.0 .. 50.4 mm, 7.4mm = 18.4%)
z_skirt_bot      = 10.2;   // Bottom edge of MBTA Green lower body
z_deck_top       = 12.5;   // Top of 2.2mm chassis floor deck
z_green_top      = 26.8;   // Beltline seam: Green lower body -> White window band (16.6mm tall!)
z_white_top      = 43.0;   // Cantrail seam: White window band -> Curved Silver Roof (16.2mm tall!)
z_roof_top       = 50.4;   // Crown of sleek arched Silver-Gray roof (7.4mm arch, clears TT motor by +2.5mm!)
lip_h            = 1.6;    // Interlocking registration lip height between color bands

// --- Electronics Dimensions (Car B: X = -7 .. -157) ---
// Adafruit #258 1200mAh 3.7V LiPo (62 x 34 x 6.2 mm)
lipo_len         = 66.0;   // Bay X = -18 .. -84 mm
lipo_w           = 35.5;
lipo_h           = 7.5;

// 1803BK Low-Voltage PWM Speed Controller (32 x 32 x 14 mm)
pwm_len          = 33.5;
pwm_w            = 33.5;
pwm_knob_x       = -52.0;  // Centered above LiPo bay; exits through Car B's circular HVAC fan shroud!
pwm_shaft_d      = 7.5;

// Adafruit #4410 USB-C Micro-Lipo Charger (24 x 19 x 7.2 mm)
chg_len          = 25.0;
chg_w            = 20.5;
chg_h            = 8.0;
usbc_w           = 10.0;
usbc_h           = 4.5;

// LEDs (3mm standard T1)
led_3mm_d        = 3.25;
