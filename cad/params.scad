// =============================================================================
// MBTA Green Line Kinki Sharyo Type 7 (#3656) — 1:87 HO-Scale ("Hot Wheels Width")
// Master Parametric Dimensions — Single Source of Truth (v4.0 Reservoir <-> Fenway)
// Target Printer: Prusa MINI+ (180 x 180 x 180 mm, 0.4 mm nozzle, single extruder)
// =============================================================================

$fn = 48; // Smooth fillets, curved roof arch, stone arches, and rounded cab corners

// --- Master Scale Factor Relative to v3.2 1:64 Body Geometry ---
// Real Type 7: 74 ft (22,555 mm) long, 8 ft 8 in (2,642 mm) wide, 11 ft 10 in (3,607 mm) tall
// At ho_scale = 0.73 (exact 1:87.7 HO Scale):
//   Total 2-Section Length = 229.2 mm (9.02")  |  Width = 30.66 mm (1.21", Hot Wheels width!)
//   Body Height (rail to roof crown) = 36.8 mm (1.45", < 1/3 of a 12 oz soda can!)
ho_scale = 0.73;

// --- Print Tolerances (Prusa MINI+ PLA, 0.15-0.20mm layers) ---
tol_press = 0.15;   // Press-fit (wheels on GW1812-N20 3mm D-shaft, magnet pockets)
tol_snap  = 0.22;   // Interlocking color bands, track dovetails, roof tabs, station joints
tol_loose = 0.35;   // Rotating kingpins, idler wheel axles, clearance holes

// --- Track System (True 1:87 HO-Gauge: 1435 mm / 87 = 16.49 mm -> 16.5 mm!) ---
track_gauge      = 16.5;   // Inside rail-to-rail distance (true HO gauge!)
rail_w           = 1.9;    // Crisp printable railhead width (4-5 perimeters on 0.4mm nozzle)
rail_h           = 4.6;    // Rail height above ties (clears GW1812-N20 gearbox cleanly)
rail_center_half = (track_gauge + rail_w) / 2; // 9.20 mm
tie_w            = 28.5;   // Tie / ballast width (1.12" slim credenza footprint!)
tie_h            = 2.8;    // Tie thickness (houses 2mm thick hidden neodymium station magnets!)
rail_top_z       = tie_h + rail_h; // 7.4 mm above tabletop

// Track Segment Geometries (7x 135mm straights + 2x bumpers = 970 mm = 38.2" exact!)
straight_len     = 135.0;  // 135mm straight (fits 4 per Prusa MINI+ bed! 7x = 37.2")
curve_r_std      = 175.0;  // Optional future-expansion R=175mm HO curve (15" wide oval)
curve_ang_std    = 30.0;   // 30 deg -> 12 per circle

// Track Dovetail Connector (sized cleanly for 1:87 HO)
dt_neck          = 6.0;
dt_head          = 9.2;
dt_len           = 6.0;

// Underside Neodymium Station Magnet Pockets (for 5x2 mm or 6x2 mm disc magnets)
mag_pocket_d     = 6.25;
mag_pocket_h     = 2.15;

// --- Wheels & Axles (1:87 HO — Prototype 28" Light-Rail Wheel = 11.6mm tread) ---
wheel_tread_d    = 11.6;   // Tread diameter (O-ring brings drive wheel to ~12.0mm)
wheel_flange_d   = 13.8;   // Flange outer diameter (1.1mm crisp flange depth)
wheel_flange_w   = 0.95;   // Flange thickness
wheel_tread_w    = 3.2;    // Tread width (spans railhead 8.25..10.15mm cleanly)
wheel_y_flange   = 7.35;   // Inner face of flange (rail inner edge is 8.25mm -> 0.9mm play/side)
axle_z           = 5.8;    // Axle centerline above railhead (Z=0 is railhead in train coords)

// Drive Motor: GW1812-N20 Double-Shaft Right-Angle Metal Worm Gearmotor (3V-12V)
//   Gearbox: 18.1 x 12.0 x 10.2 mm | N20 Motor Tail: 15.2 x 12.0 x 10.0 mm
//   Dual D-Shaft: Ø3.0 mm (2.5 mm flat), protrudes 10 mm each side (total span ~32 mm)
n20_gb_l         = 18.1;   // Gearbox length along X
n20_gb_w         = 12.0;   // Gearbox width along Y (fits inside 14.5mm inner bogie!)
n20_gb_h         = 10.2;   // Gearbox height along Z (stays 100% BELOW window sill!)
n20_motor_l      = 16.0;   // N20 motor body length behind gearbox
n20_shaft_d      = 3.0;    // Ø3.0 mm steel output shaft
n20_shaft_flat   = 2.5;    // D-cut flat thickness
n20_shaft_span   = 32.0;   // Tip-to-tip dual shaft length

// Idler Axles: Simple Ø2.0 mm stainless steel dowel pins (24 mm long) or M2x25 screws
idler_axle_d     = 2.0;
idler_axle_len   = 24.0;

// O-ring Traction Tire Groove (for 8 mm ID x 1.5 mm CS silicone O-ring)
oring_groove_w   = 1.6;
oring_groove_d   = 0.65;

// =============================================================================
// MBTA KINKI SHARYO TYPE 7 (#3656) — 1:87 HO 2-SECTION ARTICULATED ARCHITECTURE
// World Coordinate Convention:
//   Z = 0 at Railhead top
//   X = 0 at Center Jacobs Articulation Kingpin (under central bellows!)
//   +X forward into Car A (Motorized + LiPo + Reed Switch)
//   -X backward into Car B (QT Py Auto-Shuttle + DRV8833 + Optional Ø22mm Brass Bell)
// =============================================================================
// Reference v3.2 1:64 base values (used inside scaled body geometry)
s64_car_w        = 42.0;
s64_car_w_roof   = 40.6;
s64_wall_t       = 2.0;
s64_sec_len      = 150.0;
s64_artic_gap    = 14.0;
s64_nose_r       = 4.2;
s64_nose_rake_x  = 2.8;
s64_z_skirt_bot  = 10.2;
s64_z_deck_top   = 12.5;
s64_z_green_top  = 26.8;
s64_z_white_top  = 43.0;
s64_z_roof_top   = 50.4;
s64_lip_h        = 1.6;

// Actual 1:87 HO Dimensions (mm)
car_w            = s64_car_w * ho_scale;       // 30.66 mm (1.21" — Hot Wheels width!)
car_w_roof       = s64_car_w_roof * ho_scale;  // 29.64 mm
wall_t           = s64_wall_t * ho_scale;      // 1.46 mm (3 crisp perimeters on 0.4mm nozzle)
car_inner_w      = car_w - 2 * wall_t;         // 27.74 mm clear lower interior width!

sec_len          = s64_sec_len * ho_scale;     // 109.50 mm (4.31" per section)
artic_gap        = s64_artic_gap * ho_scale;   // 10.22 mm center bellows gap
sec_x_start      = artic_gap / 2;              // ±5.11 mm from Center Jacobs Kingpin
sec_x_end        = sec_x_start + sec_len;      // ±114.61 mm (229.2 mm = 9.02" total!)

nose_corner_r    = s64_nose_r * ho_scale;      // 3.07 mm
nose_rake_x      = s64_nose_rake_x * ho_scale; // 2.04 mm

// Bogie Pivot Positions (symmetric 3-truck Jacobs layout!)
bogie_pivot_x    = 80.3;   // Car A front pivot at +80.3mm, Car B rear pivot at -80.3mm
bogie_wb_trail   = 20.4;   // Center Jacobs & Rear bogie wheelbase
bogie_wb_drive   = 22.0;   // Front powered bogie wheelbase (drive +11, trail -11)
drive_axle_dx    = 11.0;   // Driven axle is +11mm ahead of Front Bogie pivot (+91.3mm)
trail_axle_dx    = -11.0;  // Trailing axle is -11mm behind Front Bogie pivot (+69.3mm)

// Vertical Color-Layer Z-Levels (Photo-Exact #3656 Proportions at 1:87 HO!)
z_skirt_bot      = s64_z_skirt_bot * ho_scale; // 7.45 mm
z_deck_top       = s64_z_deck_top * ho_scale;  // 9.13 mm (top of 1.8mm chassis deck)
z_green_top      = s64_z_green_top * ho_scale; // 19.56 mm (beltline: Green -> White)
z_white_top      = s64_z_white_top * ho_scale; // 31.39 mm (cantrail: White -> Silver Roof)
z_roof_top       = s64_z_roof_top * ho_scale;  // 36.79 mm (1.45" tall crown!)
lip_h            = s64_lip_h * ho_scale;       // 1.17 mm

// --- Onboard Electronics Dimensions (Exact 1:1 Unscaled Hardware mm!) ---
// Car A: Adafruit #3898 Slim 3.7V 400mAh LiPo (36 x 17 x 7.8 mm)
lipo_len         = 38.0;   // Bay X = +14 .. +52 mm (flat behind GW1812-N20 motor!)
lipo_w           = 18.0;
lipo_h           = 8.4;

// Car B Front: Stacked Adafruit QT Py SAMD21 (#4600) + LiPo Charger BFF (#5397) (22 x 18 x 10 mm)
qtpy_len         = 23.0;
qtpy_w           = 18.8;
qtpy_x           = -24.0;  // Centered at X = -24mm (USB-C accessible through belly hatch!)

// Car B Middle: Adafruit DRV8833 Dual H-Bridge Motor Driver (#3297) (26 x 18 x 4 mm)
drv_len          = 27.0;
drv_w            = 18.8;
drv_x            = -53.0;  // Centered at X = -53mm

// Car B Rear Optional Bell Bay (X = -70 .. -108 mm):
//   Adafruit #2776 5V Mini Solenoid (20 x 12 x 11 mm) + Ø22 mm solid brass mini bell dome
bell_dome_d      = 22.5;

// LEDs
led_3mm_d        = 3.15;   // Standard 3mm warm-white lower headlight & interior LEDs
led_18mm_d       = 2.00;   // 1.8mm mini red upper taillight/marker LEDs
