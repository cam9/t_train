// =============================================================================
// MBTA Green Line Kinki Sharyo Type 7 (#3656) — 1:87 HO-Scale Body CAD (v4.0)
// Exact "Hot Wheels Width" (30.66mm W x 229.2mm L x 36.8mm H)
// Preserves 100% of our museum-grade v3.2 #3656 sculpted details at ho_scale=0.73,
// with 1:1 unscaled hardware bores (3mm warm-white headlights, 1.8mm red markers, M2.5 screws)!
// =============================================================================
include <params.scad>;
use <train_body_v3_base.scad>;

// --- 1. MBTA Green Lower Body (1:87 HO, Car A & Car B sleek identical noses!) ---
module body_green_lower(is_car_b=false) {
    difference() {
        scale([ho_scale, ho_scale, ho_scale])
            base_body_green_lower(is_car_b=false);
        // Re-bore lower headlight pods to exact 1:1 3mm warm-white LED fit
        for (sy = [-1, 1]) {
            translate([sec_len - 4.0, sy * (15.2 * ho_scale), 17.5 * ho_scale])
                rotate([0, 90, 0]) cylinder(d=led_3mm_d, h=8.0, $fn=24);
            // Upper red taillight/marker pods -> exact 1.8mm mini red LED through-bore!
            translate([sec_len - 4.0, sy * (15.2 * ho_scale), 22.0 * ho_scale])
                rotate([0, 90, 0]) cylinder(d=led_18mm_d, h=8.0, $fn=20);
        }
        // Re-bore 4x chassis retention bosses to exact M2.5 self-tapping pilot (2.25mm)
        for (mx = [11.0, sec_len - 8.0])
            for (my = [-9.8, 9.8])
                translate([mx, my, z_skirt_bot - 0.5])
                    cylinder(d=2.25, h=5.0, $fn=18);
    }
}

// --- 2. Crisp White Raked Upper Window Band (1:87 HO — Print 2x!) ---
module body_white_upper() {
    scale([ho_scale, ho_scale, ho_scale]) base_body_white_upper();
}

// --- 3. Sleek Arched Silver-Gray Roof (1:87 HO — Car A & Car B both sleek, no knob cutout!) ---
module roof_silver_type7(is_car_b=false) {
    scale([ho_scale, ho_scale, ho_scale]) base_roof_silver_type7(is_car_b=false);
}

// --- 4. Dark Charcoal Snap-In Trim Parts (1:87 HO) ---
module sign_bezel_dark_gray()  { scale([ho_scale, ho_scale, ho_scale]) base_sign_bezel_dark_gray(); }
module bumper_dark_gray()      { scale([ho_scale, ho_scale, ho_scale]) base_bumper_dark_gray(); }
module roof_panel_dark_gray()  { scale([ho_scale, ho_scale, ho_scale]) base_roof_panel_dark_gray(); }
module pantograph_z_arm()      { scale([ho_scale, ho_scale, ho_scale]) base_pantograph_z_arm(); }
module pantograph_shoe()       { scale([ho_scale, ho_scale, ho_scale]) base_pantograph_shoe(); }
module mirror_dark_gray()      { scale([ho_scale, ho_scale, ho_scale]) base_mirror_dark_gray(); }

// --- 5. Window Diffusers & Holiday Wreath (1:87 HO) ---
module window_diffuser_strip()    { scale([ho_scale, ho_scale, ho_scale]) base_window_diffuser_strip(); }
module christmas_wreath_green()   { scale([ho_scale, ho_scale, ho_scale]) base_christmas_wreath_green(); }
module christmas_wreath_bow_red() { scale([ho_scale, ho_scale, ho_scale]) base_christmas_wreath_bow_red(); }

// --- Printable Pre-Oriented Wrappers (Flat on Z=0, Zero Supports!) ---
module body_green_car_a_printable() { translate([0, 0, -z_skirt_bot]) body_green_lower(is_car_b=false); }
module body_green_car_b_printable() { translate([0, 0, -z_skirt_bot]) body_green_lower(is_car_b=true); }
module body_white_upper_printable() { translate([0, 0, -z_green_top]) body_white_upper(); }
module roof_silver_car_a_printable(){ translate([0, 0, -(z_white_top - 2.4 * ho_scale)]) roof_silver_type7(is_car_b=false); }
module roof_silver_car_b_printable(){ translate([0, 0, -(z_white_top - 2.4 * ho_scale)]) roof_silver_type7(is_car_b=true); }

// --- CLI Export Selector ---
part = "none";
if (part == "body_green_car_a")         body_green_car_a_printable();
if (part == "body_green_car_b")         body_green_car_b_printable();
if (part == "body_white_upper")         body_white_upper_printable();
if (part == "roof_silver_car_a")        roof_silver_car_a_printable();
if (part == "roof_silver_car_b")        roof_silver_car_b_printable();
if (part == "sign_bezel_dark_gray")     sign_bezel_dark_gray();
if (part == "bumper_dark_gray")         bumper_dark_gray();
if (part == "roof_panel_dark_gray")     roof_panel_dark_gray();
if (part == "pantograph_z_arm")         pantograph_z_arm();
if (part == "pantograph_shoe")          pantograph_shoe();
if (part == "mirror_dark_gray")         mirror_dark_gray();
if (part == "window_diffuser_strip")    window_diffuser_strip();
if (part == "christmas_wreath_green")   christmas_wreath_green();
if (part == "christmas_wreath_bow_red") christmas_wreath_bow_red();
