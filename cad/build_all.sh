#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Build All Printable MBTA Type 7 (#3656) STLs & Visual Inspection Renders (v3.0)
# =============================================================================

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CAD="$ROOT/cad"
STL="$ROOT/stl"
RENDERS="$ROOT/renders"

echo "=== Cleaning stale STL folders & preparing #3656 Type 7 exports ==="
rm -rf "$STL"/*
mkdir -p "$STL"/{track,drivetrain_and_chassis,body_green,body_white,body_silver_roof,body_dark_charcoal,holiday_accessories}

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

echo "=== 2. Drivetrain, 2-Section Chassis & Bogies (Dark Charcoal PLA) ==="
export_stl "chassis_and_bogies.scad" "drive_wheel"          "$STL/drivetrain_and_chassis/drive_wheel_x2.stl"
export_stl "chassis_and_bogies.scad" "idler_wheel"          "$STL/drivetrain_and_chassis/idler_wheel_x10.stl"
export_stl "chassis_and_bogies.scad" "bearing_spacer_683"   "$STL/drivetrain_and_chassis/bearing_spacer_683_optional.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_L"      "$STL/drivetrain_and_chassis/bogie_powered_L.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_R"      "$STL/drivetrain_and_chassis/bogie_powered_R.stl"
export_stl "chassis_and_bogies.scad" "bogie_trailing"       "$STL/drivetrain_and_chassis/bogie_trailing_x2.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_a"        "$STL/drivetrain_and_chassis/chassis_car_a.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_b"        "$STL/drivetrain_and_chassis/chassis_car_b.stl"
export_stl "chassis_and_bogies.scad" "pwm_shelf_car_b"      "$STL/drivetrain_and_chassis/pwm_shelf_car_b.stl"
export_stl "chassis_and_bogies.scad" "bell_solenoid_mount"  "$STL/drivetrain_and_chassis/bell_solenoid_mount_car_b_optional.stl"

echo "=== 3. Type 7 #3656 — MBTA Green PLA Parts ==="
export_stl "train_body.scad" "body_green_car_a"             "$STL/body_green/body_green_car_a.stl"
export_stl "train_body.scad" "body_green_car_b"             "$STL/body_green/body_green_car_b.stl"
export_stl "train_body.scad" "christmas_wreath_green"       "$STL/holiday_accessories/christmas_wreath_green.stl"

echo "=== 4. Type 7 #3656 — Crisp White PLA Parts ==="
export_stl "train_body.scad" "body_white_upper"             "$STL/body_white/body_white_upper_x2.stl"
export_stl "train_body.scad" "window_diffuser_strip"        "$STL/body_white/window_diffuser_strip_x4.stl"

echo "=== 5. Type 7 #3656 — Arched Silver-Gray Roof PLA Parts ==="
export_stl "train_body.scad" "roof_silver_car_a"            "$STL/body_silver_roof/roof_silver_car_a.stl"
export_stl "train_body.scad" "roof_silver_car_b"            "$STL/body_silver_roof/roof_silver_car_b.stl"

echo "=== 6. Type 7 #3656 — Dark Charcoal Snap-In Trim Parts ==="
export_stl "train_body.scad" "sign_bezel_dark_gray"         "$STL/body_dark_charcoal/sign_bezel_dark_gray_x2.stl"
export_stl "train_body.scad" "bumper_dark_gray"             "$STL/body_dark_charcoal/bumper_dark_gray_x2.stl"
export_stl "train_body.scad" "roof_panel_dark_gray"         "$STL/body_dark_charcoal/roof_panel_dark_gray_x2.stl"
export_stl "train_body.scad" "hvac_speed_knob"              "$STL/body_dark_charcoal/hvac_speed_knob.stl"
export_stl "train_body.scad" "pantograph_z_arm"             "$STL/body_dark_charcoal/pantograph_z_arm.stl"
export_stl "train_body.scad" "pantograph_shoe"              "$STL/body_dark_charcoal/pantograph_shoe.stl"
export_stl "train_body.scad" "mirror_dark_gray"             "$STL/body_dark_charcoal/mirror_dark_gray_x4.stl"
export_stl "chassis_and_bogies.scad" "articulation_bellows" "$STL/body_dark_charcoal/articulation_bellows.stl"

echo "=== 7. Holiday Bow (Red PLA or Red Sharpie) ==="
export_stl "train_body.scad" "christmas_wreath_bow_red"     "$STL/holiday_accessories/christmas_wreath_bow_red.stl"

echo "=== Rendering Photorealistic #3656 Visual Inspection Previews ==="
# 1. Classic 3/4 Hero View (matching the exact angle of #3656 in image.jpeg!)
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=20,0,30,68,0,38,490 -D 'view_mode="assembled"' \
    -o "$RENDERS/01_train_assembled_iso.png" "$CAD/assembly_preview.scad"

# 2. Full Side Elevation showing exact #3656 asymmetric doors, arched roof & Z-pantograph!
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,30,88,0,0,505 -D 'view_mode="assembled"' \
    -o "$RENDERS/02_train_side_profile.png" "$CAD/assembly_preview.scad"

# 3. Dramatic Front Nose Close-Up (Rounded Corners, Raked Split Windshield, Top Wipers, Stacked Lights, Curved Sign Pod & Wreath!)
xvfb-run -a openscad -q --imgsize=1400,900 --colorscheme=Tomorrow \
    --camera=135,0,33,76,0,66,205 -D 'view_mode="assembled"' \
    -o "$RENDERS/03_train_front_nose_wreath.png" "$CAD/assembly_preview.scad"

# 4. Exploded Single-Extruder Click-Together Color Kit View
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=10,0,44,64,0,36,565 -D 'view_mode="exploded"' \
    -o "$RENDERS/04_train_exploded_multicolor.png" "$CAD/assembly_preview.scad"

# 5. Mechanical Cutaway
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,30,84,0,3,480 -D 'view_mode="cutaway"' \
    -o "$RENDERS/05_train_mechanical_cutaway.png" "$CAD/assembly_preview.scad"

echo "=== Build Complete! ==="
