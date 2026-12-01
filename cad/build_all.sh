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
mkdir -p "$STL"/{track,drivetrain_and_chassis,body_green,body_white,body_silver_roof,body_dark_charcoal,holiday_accessories,stations_and_bridge,bc_shuttle_bus,red_line_train,longfellow_bridge}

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

echo "=== 8. Boston D-Branch Landmarks v5.2: Reservoir Above-Grade Busway, Longwood, & Fenway West Waiting Area! ==="
export_stl "stations_and_bridge.scad" "reservoir_tunnel_cave"     "$STL/stations_and_bridge/station_reservoir_tunnel_cave.stl"
export_stl "stations_and_bridge.scad" "reservoir_brick_wing_pier" "$STL/stations_and_bridge/station_reservoir_brick_wing_pier.stl"
export_stl "stations_and_bridge.scad" "reservoir_platform"        "$STL/stations_and_bridge/station_reservoir_platform.stl"
export_stl "stations_and_bridge.scad" "longwood_platform"         "$STL/stations_and_bridge/station_longwood_platform.stl"
export_stl "stations_and_bridge.scad" "longwood_shelter"          "$STL/stations_and_bridge/station_longwood_shelter.stl"
export_stl "stations_and_bridge.scad" "longwood_shelter_diffuser" "$STL/stations_and_bridge/shelter_led_diffuser_longwood_white.stl"
export_stl "stations_and_bridge.scad" "longwood_stone_wall"       "$STL/stations_and_bridge/station_longwood_stone_wall.stl"
export_stl "stations_and_bridge.scad" "mbta_t_lollipop_sign"      "$STL/stations_and_bridge/mbta_t_lollipop_sign_x2.stl"
export_stl "stations_and_bridge.scad" "fenway_platform"           "$STL/stations_and_bridge/station_fenway_platform.stl"
export_stl "stations_and_bridge.scad" "fenway_shelter"            "$STL/stations_and_bridge/station_fenway_shelter.stl"
export_stl "stations_and_bridge.scad" "fenway_shelter_diffuser"   "$STL/stations_and_bridge/shelter_led_diffuser_fenway_white.stl"
export_stl "stations_and_bridge.scad" "fenway_bridge_pier"        "$STL/stations_and_bridge/fenway_bridge_pier_x2.stl"
export_stl "stations_and_bridge.scad" "fenway_bridge_deck"          "$STL/stations_and_bridge/fenway_bridge_deck.stl"
export_stl "stations_and_bridge.scad" "fenway_bridge_stairs"        "$STL/stations_and_bridge/fenway_bridge_stairs.stl"
export_stl "stations_and_bridge.scad" "fenway_stairs_plastic_cover" "$STL/stations_and_bridge/fenway_stairs_plastic_cover_clear.stl"
export_stl "stations_and_bridge.scad" "fenway_catenary_gantry"      "$STL/stations_and_bridge/fenway_bridge_catenary_gantry.stl"

echo "=== 8b. Bonus Credit: 1:87 HO Boston College (BC) Shuttle Bus & Reservoir Rooftop Bus Zone + Over-Track Plaza! ==="
export_stl "bc_bus.scad" "reservoir_busway_base"    "$STL/stations_and_bridge/station_reservoir_busway_base.stl"
export_stl "bc_bus.scad" "reservoir_stair_canopy"   "$STL/stations_and_bridge/station_reservoir_stair_canopy.stl"
export_stl "bc_bus.scad" "reservoir_plaza_shelter"  "$STL/stations_and_bridge/station_reservoir_plaza_shelter.stl"
export_stl "bc_bus.scad" "reservoir_bus_loop"       "$STL/stations_and_bridge/station_reservoir_bus_loop.stl"
export_stl "bc_bus.scad" "reservoir_plaza_overpass" "$STL/stations_and_bridge/station_reservoir_plaza_overpass.stl"
export_stl "bc_bus.scad" "bc_bus_stop_sign"         "$STL/stations_and_bridge/bc_bus_stop_sign.stl"
export_stl "bc_bus.scad" "bc_bus_chassis"        "$STL/bc_shuttle_bus/bc_bus_chassis_black.stl"
export_stl "bc_bus.scad" "bc_bus_lower_white"    "$STL/bc_shuttle_bus/bc_bus_lower_white.stl"
export_stl "bc_bus.scad" "bc_bus_stripe_maroon"  "$STL/bc_shuttle_bus/bc_bus_stripe_maroon.stl"
export_stl "bc_bus.scad" "bc_bus_upper_black"    "$STL/bc_shuttle_bus/bc_bus_upper_black.stl"
export_stl "bc_bus.scad" "bc_bus_roof_white"     "$STL/bc_shuttle_bus/bc_bus_roof_white.stl"
export_stl "bc_bus.scad" "bc_bus_diffuser"       "$STL/bc_shuttle_bus/bc_bus_diffuser_white.stl"

echo "=== 8c. 1:87 HO Yellow MBTA New Flyer Xcelsior XDE40 Bus (#2085 — Sits Atop Fenway Bridge!) ==="
mkdir -p "$STL/mbta_yellow_bus"
export_stl "mbta_bus.scad" "mbta_bus_chassis"       "$STL/mbta_yellow_bus/mbta_bus_chassis_black.stl"
export_stl "mbta_bus.scad" "mbta_bus_lower_white"   "$STL/mbta_yellow_bus/mbta_bus_lower_white.stl"
export_stl "mbta_bus.scad" "mbta_bus_stripe_yellow" "$STL/mbta_yellow_bus/mbta_bus_stripe_yellow.stl"
export_stl "mbta_bus.scad" "mbta_bus_upper_black"   "$STL/mbta_yellow_bus/mbta_bus_upper_black.stl"
export_stl "mbta_bus.scad" "mbta_bus_roof_white"    "$STL/mbta_yellow_bus/mbta_bus_roof_white.stl"
export_stl "mbta_bus.scad" "mbta_bus_diffuser"      "$STL/mbta_yellow_bus/mbta_bus_diffuser_white.stl"

echo "=== 9. MBTA Red Line #1900 Subway Car (1:87 HO — Click-Together Multi-Color!) ==="
export_stl "red_line_train.scad" "red_line_lower_silver"   "$STL/red_line_train/red_line_lower_silver_x2.stl"
export_stl "red_line_train.scad" "red_line_stripe_red"     "$STL/red_line_train/red_line_stripe_red_x2.stl"
export_stl "red_line_train.scad" "red_line_upper_black"    "$STL/red_line_train/red_line_upper_black_x2.stl"
export_stl "red_line_train.scad" "red_line_roof_silver"    "$STL/red_line_train/red_line_roof_silver_x2.stl"
export_stl "red_line_train.scad" "red_line_bumper_black"   "$STL/red_line_train/red_line_bumper_black_x2.stl"
export_stl "red_line_train.scad" "red_line_chassis_a"      "$STL/red_line_train/red_line_chassis_a.stl"
export_stl "red_line_train.scad" "red_line_chassis_b"      "$STL/red_line_train/red_line_chassis_b.stl"
export_stl "red_line_train.scad" "red_line_diffuser_white" "$STL/red_line_train/red_line_diffuser_white_x4.stl"

echo "=== 10. Iconic Boston Longfellow ('Salt-and-Pepper') Bridge v7.0 (ALL 4 Pylons + Ramps!) ==="
export_stl "longfellow_bridge.scad" "longfellow_span"            "$STL/longfellow_bridge/longfellow_bridge_span.stl"
export_stl "longfellow_bridge.scad" "longfellow_pier"            "$STL/longfellow_bridge/longfellow_bridge_pier_x2.stl"
export_stl "longfellow_bridge.scad" "longfellow_tower"           "$STL/longfellow_bridge/longfellow_salt_pepper_tower_x4.stl"
export_stl "longfellow_bridge.scad" "longfellow_railing"         "$STL/longfellow_bridge/longfellow_bridge_railing_x2.stl"
export_stl "longfellow_bridge.scad" "longfellow_ramp_up_lower"   "$STL/longfellow_bridge/longfellow_ramp_up_lower.stl"
export_stl "longfellow_bridge.scad" "longfellow_ramp_up_upper"   "$STL/longfellow_bridge/longfellow_ramp_up_upper.stl"
export_stl "longfellow_bridge.scad" "longfellow_ramp_down_upper" "$STL/longfellow_bridge/longfellow_ramp_down_upper.stl"
export_stl "longfellow_bridge.scad" "longfellow_ramp_down_lower" "$STL/longfellow_bridge/longfellow_ramp_down_lower.stl"
export_stl "longfellow_bridge.scad" "longfellow_abutment"        "$STL/longfellow_bridge/longfellow_end_abutment_optional_x2.stl"

echo "=== Rendering 1:87 HO Visual Inspection Previews ==="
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

xvfb-run -a openscad -q --imgsize=2400,1050 --colorscheme=Tomorrow \
    --camera=470,22,36,64,0,16,1240 -D 'view_mode="diorama"' \
    -o "$RENDERS/11_d_branch_full_diorama_cad.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1800,1150 --colorscheme=Tomorrow \
    --camera=128,22,46,62,0,322,460 -D 'view_mode="diorama"' \
    -o "$RENDERS/18_reservoir_portal_and_bc_bus_closeup.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1800,1150 --colorscheme=Tomorrow \
    --camera=800,24,36,66,0,336,385 -D 'view_mode="diorama"' \
    -o "$RENDERS/19_fenway_bridge_and_longwood_closeup.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=5,0,18,70,0,38,235 -D 'view_mode="bc_bus_iso"' \
    -o "$RENDERS/20_bc_shuttle_bus_iso.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=5,0,30,64,0,36,295 -D 'view_mode="bc_bus_exploded"' \
    -o "$RENDERS/21_bc_shuttle_bus_exploded.png" "$CAD/assembly_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=10,0,22,68,0,36,345 -D 'view_mode="assembled"' \
    -o "$RENDERS/12_red_line_assembled_iso.png" "$CAD/red_line_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,900 --colorscheme=Tomorrow \
    --camera=8,0,34,64,0,36,410 -D 'view_mode="exploded"' \
    -o "$RENDERS/13_red_line_exploded_multicolor.png" "$CAD/red_line_preview.scad"

xvfb-run -a openscad -q --imgsize=1920,880 --colorscheme=Tomorrow \
    --camera=493,0,58,68,0,22,1260 -D 'view_mode="diorama"' \
    -o "$RENDERS/14_longfellow_bridge_red_line_diorama.png" "$CAD/red_line_preview.scad"

xvfb-run -a openscad -q --imgsize=1920,700 --colorscheme=Tomorrow \
    --camera=493,0,54,88,0,4,1200 -D 'view_mode="diorama"' \
    -o "$RENDERS/15_longfellow_bridge_side_elevation.png" "$CAD/red_line_preview.scad"

xvfb-run -a openscad -q --imgsize=1600,1150 --colorscheme=Tomorrow \
    --camera=610,-46,56,48,0,18,320 -D 'view_mode="pylon_closeup"' \
    -o "$RENDERS/16_longfellow_pylon_closeup.png" "$CAD/red_line_preview.scad"

echo "=== Build Complete! ==="
