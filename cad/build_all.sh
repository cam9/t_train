#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Build All Printable 1:87 HO MBTA Type 7 (#3656) + Reservoir <-> Fenway STLs (v4.0)
# =============================================================================

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CAD="$ROOT/cad"
STL="$ROOT/stl"
RENDERS="$ROOT/renders"

echo "=== Cleaning stale STL folders & preparing v4.0 1:87 HO exports ==="
rm -rf "$STL"/*
mkdir -p "$STL"/{track,drivetrain_and_chassis,body_green,body_white,body_silver_roof,body_dark_charcoal,holiday_accessories,stations_and_bridge}

export_stl() {
    local scad="$1"
    local part="$2"
    local out="$3"
    echo "  -> $out"
    openscad -q -D "part=\"$part\"" -o "$out" "$CAD/$scad"
}

echo "=== 1. 1:87 HO Track System (Dark Charcoal PLA — Print 7x Straights = 37.2\"!) ==="
export_stl "track.scad" "straight_135mm"    "$STL/track/track_straight_135mm_x7.stl"
export_stl "track.scad" "bumper_reservoir"  "$STL/track/track_bumper_reservoir.stl"
export_stl "track.scad" "bumper_fenway"     "$STL/track/track_bumper_fenway.stl"
export_stl "track.scad" "curve_R175_30deg"  "$STL/track/track_curve_R175_30deg_optional.stl"

echo "=== 2. 1:87 HO Drivetrain, 2-Section Chassis & Bogies (Dark Charcoal PLA) ==="
export_stl "chassis_and_bogies.scad" "drive_wheel"          "$STL/drivetrain_and_chassis/drive_wheel_x2.stl"
export_stl "chassis_and_bogies.scad" "idler_wheel"          "$STL/drivetrain_and_chassis/idler_wheel_x10.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_L"      "$STL/drivetrain_and_chassis/bogie_powered_L.stl"
export_stl "chassis_and_bogies.scad" "bogie_powered_R"      "$STL/drivetrain_and_chassis/bogie_powered_R.stl"
export_stl "chassis_and_bogies.scad" "bogie_trailing"       "$STL/drivetrain_and_chassis/bogie_trailing_x2.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_a"        "$STL/drivetrain_and_chassis/chassis_car_a.stl"
export_stl "chassis_and_bogies.scad" "chassis_car_b"        "$STL/drivetrain_and_chassis/chassis_car_b.stl"
export_stl "chassis_and_bogies.scad" "bell_solenoid_mount"  "$STL/drivetrain_and_chassis/bell_solenoid_mount_car_b_optional.stl"

echo "=== 3. Type 7 #3656 (1:87 HO) — MBTA Green PLA Parts ==="
export_stl "train_body.scad" "body_green_car_a"             "$STL/body_green/body_green_car_a.stl"
export_stl "train_body.scad" "body_green_car_b"             "$STL/body_green/body_green_car_b.stl"
export_stl "train_body.scad" "christmas_wreath_green"       "$STL/holiday_accessories/christmas_wreath_green.stl"

echo "=== 4. Type 7 #3656 (1:87 HO) — Crisp White PLA Parts ==="
export_stl "train_body.scad" "body_white_upper"             "$STL/body_white/body_white_upper_x2.stl"
export_stl "train_body.scad" "window_diffuser_strip"        "$STL/body_white/window_diffuser_strip_x4.stl"

echo "=== 5. Type 7 #3656 (1:87 HO) — Arched Silver-Gray Roof PLA Parts ==="
export_stl "train_body.scad" "roof_silver_car_a"            "$STL/body_silver_roof/roof_silver_car_a.stl"
export_stl "train_body.scad" "roof_silver_car_b"            "$STL/body_silver_roof/roof_silver_car_b.stl"

echo "=== 6. Type 7 #3656 (1:87 HO) — Dark Charcoal Snap-In Trim Parts ==="
export_stl "train_body.scad" "sign_bezel_dark_gray"         "$STL/body_dark_charcoal/sign_bezel_dark_gray_x2.stl"
export_stl "train_body.scad" "bumper_dark_gray"             "$STL/body_dark_charcoal/bumper_dark_gray_x2.stl"
export_stl "train_body.scad" "roof_panel_dark_gray"         "$STL/body_dark_charcoal/roof_panel_dark_gray_x2.stl"
export_stl "train_body.scad" "pantograph_z_arm"             "$STL/body_dark_charcoal/pantograph_z_arm.stl"
export_stl "train_body.scad" "pantograph_shoe"              "$STL/body_dark_charcoal/pantograph_shoe.stl"
export_stl "train_body.scad" "mirror_dark_gray"             "$STL/body_dark_charcoal/mirror_dark_gray_x4.stl"
export_stl "chassis_and_bogies.scad" "articulation_bellows" "$STL/body_dark_charcoal/articulation_bellows.stl"

echo "=== 7. Holiday Bow (Red PLA or Red Sharpie) ==="
export_stl "train_body.scad" "christmas_wreath_bow_red"     "$STL/holiday_accessories/christmas_wreath_bow_red.stl"

echo "=== 8. Boston D-Branch Landmarks: Reservoir Tunnel Cave, Longwood & Fenway Bridge! ==="
export_stl "stations_and_bridge.scad" "reservoir_tunnel_cave"   "$STL/stations_and_bridge/station_reservoir_tunnel_cave.stl"
export_stl "stations_and_bridge.scad" "reservoir_platform"      "$STL/stations_and_bridge/station_reservoir_platform.stl"
export_stl "stations_and_bridge.scad" "longwood_platform"       "$STL/stations_and_bridge/station_longwood_platform.stl"
export_stl "stations_and_bridge.scad" "longwood_shelter"        "$STL/stations_and_bridge/station_longwood_shelter.stl"
export_stl "stations_and_bridge.scad" "mbta_t_lollipop_sign"    "$STL/stations_and_bridge/mbta_t_lollipop_sign_x2.stl"
export_stl "stations_and_bridge.scad" "fenway_platform"         "$STL/stations_and_bridge/station_fenway_platform.stl"
export_stl "stations_and_bridge.scad" "fenway_shelter"          "$STL/stations_and_bridge/station_fenway_shelter.stl"
export_stl "stations_and_bridge.scad" "fenway_bridge_pier"      "$STL/stations_and_bridge/fenway_bridge_pier_x2.stl"
export_stl "stations_and_bridge.scad" "fenway_bridge_deck"      "$STL/stations_and_bridge/fenway_bridge_deck.stl"
export_stl "stations_and_bridge.scad" "fenway_catenary_gantry"  "$STL/stations_and_bridge/fenway_bridge_catenary_gantry.stl"

echo "=== Rendering v4.0 1:87 HO Visual Inspection Previews ==="
xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=14,0,22,68,0,38,360 -D 'view_mode="assembled"' \
    -o "$RENDERS/01_train_assembled_iso.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,22,88,0,0,375 -D 'view_mode="assembled"' \
    -o "$RENDERS/02_train_side_profile.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1400,900 --colorscheme=Tomorrow \
    --camera=98,0,24,76,0,66,155 -D 'view_mode="assembled"' \
    -o "$RENDERS/03_train_front_nose_wreath.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=8,0,32,64,0,36,415 -D 'view_mode="exploded"' \
    -o "$RENDERS/04_train_exploded_multicolor.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=0,0,22,84,0,3,355 -D 'view_mode="cutaway"' \
    -o "$RENDERS/05_train_mechanical_cutaway.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=14,0,22,68,0,38,360 -D 'view_mode="decorated"' \
    -o "$RENDERS/08_train_decorated_cad.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1800,820 --colorscheme=Tomorrow \
    --camera=470,15,32,66,0,18,1240 -D 'view_mode="diorama"' \
    -o "$RENDERS/11_d_branch_full_diorama_cad.png" "$CAD/assembly_preview.scad"

echo "=== Build Complete! ==="
