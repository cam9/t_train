#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Build All Printable Pininfarina MBTA Type 8 STLs & Visual Inspection Renders
# =============================================================================

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CAD="$ROOT/cad"
STL="$ROOT/stl"
RENDERS="$ROOT/renders"

echo "=== Cleaning stale STL folders & preparing Type 8 exports ==="
rm -rf "$STL"/*
mkdir -p "$STL"/{track,drivetrain_and_chassis,body_green,body_silver,body_dark_charcoal,body_white_and_holiday}

export_stl() {
    local scad="$1"
    local part="$2"
    local out="$3"
    echo "  -> $out"
    openscad -q -D "part=\"$part\"" -o "$out" "$CAD/$scad"
}

echo "=== 1. Track System (Dark Charcoal PLA) ==="
export_stl "track.scad" "straight_140mm"    "$STL/track/track_straight_140mm.stl"
export_stl "track.scad" "curve_R250_30deg"  "$STL/track/track_curve_R250_30deg.stl"
export_stl "track.scad" "curve_R360_225deg" "$STL/track/track_curve_R360_225deg.stl"
export_stl "track.scad" "bumper_stop"       "$STL/track/track_bumper_stop.stl"

echo "=== 2. Drivetrain, 3-Section Chassis & Bogies (Dark Charcoal PLA) ==="
export_stl "chassis_and_bogies.scad" "drive_wheel"          "$STL/drivetrain_and_chassis/drive_wheel_x2.stl"
export_stl "chassis_and_bogies.scad" "idler_wheel"          "$STL/drivetrain_and_chassis/idler_wheel_x10.stl"
export_stl "chassis_and_bogies.scad" "bearing_spacer_683"   "$STL/drivetrain_and_chassis/bearing_spacer_683_optional.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_L"      "$STL/drivetrain_and_chassis/bogie_powered_L.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_R"      "$STL/drivetrain_and_chassis/bogie_powered_R.stl"
export_stl "chassis_and_bogies.scad" "bogie_trailing"       "$STL/drivetrain_and_chassis/bogie_trailing_x2.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_a"        "$STL/drivetrain_and_chassis/chassis_car_a.stl"
export_stl "chassis_and_bogies.scad" "chassis_center_c"     "$STL/drivetrain_and_chassis/chassis_center_c.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_b"        "$STL/drivetrain_and_chassis/chassis_car_b.stl"
export_stl "chassis_and_bogies.scad" "pwm_shelf_car_b"      "$STL/drivetrain_and_chassis/pwm_shelf_car_b.stl"

echo "=== 3. Pininfarina Type 8 — MBTA Green PLA Parts ==="
export_stl "train_body.scad" "skirt_green_end"              "$STL/body_green/skirt_green_end_x2.stl"
export_stl "train_body.scad" "skirt_green_center"           "$STL/body_green/skirt_green_center.stl"
export_stl "train_body.scad" "nose_prow_green_car_a"        "$STL/body_green/nose_prow_green_car_a.stl"
export_stl "train_body.scad" "nose_prow_green_car_b"        "$STL/body_green/nose_prow_green_car_b.stl"
export_stl "train_body.scad" "christmas_wreath_green"       "$STL/body_green/christmas_wreath_green.stl"

echo "=== 4. Pininfarina Type 8 — Metallic Silver PLA Parts ==="
export_stl "train_body.scad" "body_silver_end"              "$STL/body_silver/body_silver_end_x2.stl"
export_stl "train_body.scad" "body_silver_center"           "$STL/body_silver/body_silver_center.stl"
export_stl "train_body.scad" "roof_silver_car_a"            "$STL/body_silver/roof_silver_car_a.stl"
export_stl "train_body.scad" "roof_silver_car_b"            "$STL/body_silver/roof_silver_car_b.stl"
export_stl "train_body.scad" "roof_silver_center"           "$STL/body_silver/roof_silver_center.stl"

echo "=== 5. Pininfarina Type 8 — Dark Charcoal PLA Trim Parts ==="
export_stl "train_body.scad" "cab_face_dark_gray_car_a"     "$STL/body_dark_charcoal/cab_face_dark_gray_car_a.stl"
export_stl "train_body.scad" "cab_face_dark_gray_car_b"     "$STL/body_dark_charcoal/cab_face_dark_gray_car_b.stl"
export_stl "train_body.scad" "roof_grille_dark_gray"        "$STL/body_dark_charcoal/roof_grille_dark_gray_x2.stl"
export_stl "train_body.scad" "hvac_speed_knob"              "$STL/body_dark_charcoal/hvac_speed_knob.stl"
export_stl "train_body.scad" "pantograph_z_arm"             "$STL/body_dark_charcoal/pantograph_z_arm.stl"
export_stl "train_body.scad" "pantograph_shoe"              "$STL/body_dark_charcoal/pantograph_shoe.stl"
export_stl "chassis_and_bogies.scad" "articulation_bellows" "$STL/body_dark_charcoal/articulation_bellows_x2.stl"

echo "=== 6. Window Diffusers & Holiday Bow (White / Red PLA) ==="
export_stl "train_body.scad" "window_diffuser_end"          "$STL/body_white_and_holiday/window_diffuser_end_x4.stl"
export_stl "train_body.scad" "window_diffuser_center"       "$STL/body_white_and_holiday/window_diffuser_center_x2.stl"
export_stl "train_body.scad" "christmas_wreath_bow_red"     "$STL/body_white_and_holiday/christmas_wreath_bow_red.stl"

echo "=== Rendering Pininfarina Type 8 Visual Inspection Previews ==="
# 1. Classic 3/4 Hero View (matching the iconic Comm Ave photo angle!)
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=20,0,30,68,0,40,490 -D 'view_mode="assembled"' \
    -o "$RENDERS/01_train_assembled_iso.png" "$CAD/assembly_preview.scad"

# 2. Full Side Elevation showing 3-section A-C-B articulated profile + stepped crease + Z-pantograph!
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,30,88,0,0,510 -D 'view_mode="assembled"' \
    -o "$RENDERS/02_train_side_profile.png" "$CAD/assembly_preview.scad"

# 3. Dramatic Close-Up of Pininfarina Front Nose (Black Mask, 6-Pod Lights, Green Trapezoid Prow, Wedge Roof Cowl & Wreath!)
xvfb-run -a openscad -q --imgsize=1400,900 --colorscheme=Tomorrow \
    --camera=135,0,34,76,0,66,200 -D 'view_mode="assembled"' \
    -o "$RENDERS/03_train_front_nose_wreath.png" "$CAD/assembly_preview.scad"

# 4. Exploded Single-Extruder Click-Together Color Kit View
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=10,0,44,64,0,38,570 -D 'view_mode="exploded"' \
    -o "$RENDERS/04_train_exploded_multicolor.png" "$CAD/assembly_preview.scad"

# 5. Mechanical Cutaway (26-deg TT Motor, Rigid Center C, LiPo, PWM Roof Knob, USB-C!)
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,30,84,0,3,480 -D 'view_mode="cutaway"' \
    -o "$RENDERS/05_train_mechanical_cutaway.png" "$CAD/assembly_preview.scad"

echo "=== Build Complete! ==="
