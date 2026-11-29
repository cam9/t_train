#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Build All Printable STLs & Render Preview Images from Parametric OpenSCAD
# =============================================================================

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CAD="$ROOT/cad"
STL="$ROOT/stl"
RENDERS="$ROOT/renders"

echo "=== Building MBTA Green Line 1:64 STLs ==="

export_stl() {
    local scad="$1"
    local part="$2"
    local out="$3"
    echo "  -> $out"
    openscad -q -D "part=\"$part\"" -o "$out" "$CAD/$scad"
}

# 1. Track System
export_stl "track.scad" "straight_140mm"    "$STL/track/track_straight_140mm.stl"
export_stl "track.scad" "curve_R250_30deg"  "$STL/track/track_curve_R250_30deg.stl"
export_stl "track.scad" "curve_R360_225deg" "$STL/track/track_curve_R360_225deg.stl"
export_stl "track.scad" "bumper_stop"       "$STL/track/track_bumper_stop.stl"

# 2. Drivetrain, Bogies, Wheels & Chassis (Dark Gray / Black PLA)
export_stl "chassis_and_bogies.scad" "drive_wheel"          "$STL/drivetrain_and_chassis/drive_wheel_x2.stl"
export_stl "chassis_and_bogies.scad" "idler_wheel"          "$STL/drivetrain_and_chassis/idler_wheel_x10.stl"
export_stl "chassis_and_bogies.scad" "bearing_spacer_683"   "$STL/drivetrain_and_chassis/bearing_spacer_683_optional.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_L"      "$STL/drivetrain_and_chassis/bogie_powered_L.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_R"      "$STL/drivetrain_and_chassis/bogie_powered_R.stl"
export_stl "chassis_and_bogies.scad" "bogie_trailing"       "$STL/drivetrain_and_chassis/bogie_trailing_x2.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_a"        "$STL/drivetrain_and_chassis/chassis_car_a.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_b"        "$STL/drivetrain_and_chassis/chassis_car_b.stl"
export_stl "chassis_and_bogies.scad" "pwm_shelf_car_b"      "$STL/drivetrain_and_chassis/pwm_shelf_car_b.stl"
export_stl "chassis_and_bogies.scad" "articulation_bellows" "$STL/car_body_dark_gray/articulation_bellows.stl"

# 3. Color-Separated Body Shells (Single-Extruder Click-Together Kit!)
export_stl "train_body.scad" "skirt_silver_car_a"       "$STL/car_body_silver/skirt_silver_car_a.stl"
export_stl "train_body.scad" "skirt_silver_car_b"       "$STL/car_body_silver/skirt_silver_car_b.stl"
export_stl "train_body.scad" "band_green"               "$STL/car_body_green/band_green_x2.stl"
export_stl "train_body.scad" "upper_white"              "$STL/car_body_white/upper_white_x2.stl"
export_stl "train_body.scad" "window_diffuser_strip"    "$STL/car_body_white/window_diffuser_strip_x4.stl"
export_stl "train_body.scad" "roof_dark_gray_car_a"     "$STL/car_body_dark_gray/roof_dark_gray_car_a.stl"
export_stl "train_body.scad" "roof_dark_gray_car_b"     "$STL/car_body_dark_gray/roof_dark_gray_car_b.stl"
export_stl "train_body.scad" "hvac_speed_knob"          "$STL/car_body_dark_gray/hvac_speed_knob.stl"
export_stl "train_body.scad" "pantograph_side_arm"      "$STL/car_body_dark_gray/pantograph_side_arm_x2.stl"
export_stl "train_body.scad" "pantograph_shoe"          "$STL/car_body_dark_gray/pantograph_shoe.stl"

# 4. Holiday Accessories & Optional Paintable Monolith Shells
export_stl "train_body.scad" "christmas_wreath_green"   "$STL/holiday_accessories/christmas_wreath_green.stl"
export_stl "train_body.scad" "christmas_wreath_bow_red" "$STL/holiday_accessories/christmas_wreath_bow_red.stl"
export_stl "train_body.scad" "body_monolith_car_a"      "$STL/holiday_accessories/optional_paintable_monolith_car_a.stl"
export_stl "train_body.scad" "body_monolith_car_b"      "$STL/holiday_accessories/optional_paintable_monolith_car_b.stl"

echo "=== Rendering Visual Inspection Previews ==="
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,28,62,0,32,520 -D 'view_mode="assembled"' \
    -o "$RENDERS/01_train_assembled_iso.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,28,88,0,0,510 -D 'view_mode="assembled"' \
    -o "$RENDERS/02_train_side_profile.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1400,900 --colorscheme=Tomorrow \
    --camera=135,0,32,75,0,72,205 -D 'view_mode="assembled"' \
    -o "$RENDERS/03_train_front_nose_wreath.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,46,62,0,32,580 -D 'view_mode="exploded"' \
    -o "$RENDERS/04_train_exploded_multicolor.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,28,82,0,3,480 -D 'view_mode="cutaway"' \
    -o "$RENDERS/05_train_mechanical_cutaway.png" "$CAD/assembly_preview.scad"

echo "=== Build Complete! ==="
