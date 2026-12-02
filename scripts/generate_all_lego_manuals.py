#!/usr/bin/env python3
"""
LEGO-Grade Visual Step-by-Step Build Manual Generator (Objects 01 through 09)
=============================================================================
Generates print-ready 1800x2400px (300-DPI-style) PNG + PDF instruction booklets
for all 9 objects in the 1:87 HO MBTA Train Diorama:
  docs/manuals/01_Green_Line_3656_LEGO_Manual.{png,pdf}
  docs/manuals/02_Red_Line_Train_LEGO_Manual.{png,pdf}
  docs/manuals/03_BC_Shuttle_Bus_LEGO_Manual.{png,pdf}
  docs/manuals/04_MBTA_Yellow_Bus_2085_LEGO_Manual.{png,pdf}
  docs/manuals/05_Reservoir_Station_Busway_LEGO_Manual.{png,pdf}
  docs/manuals/06_Longwood_Station_LEGO_Manual.{png,pdf}
  docs/manuals/07_Fenway_Station_and_Bridge_LEGO_Manual.{png,pdf}
  docs/manuals/08_Longfellow_Bridge_LEGO_Manual.{png,pdf}
  docs/manuals/09_Track_and_Baseplate_LEGO_Manual.{png,pdf}

Features:
  - Renders true progressive & exploded isometric 3D step views via OpenSCAD
  - Classic bright LEGO blue/white header with MBTA (T) emblem & object accent
  - Giant bold step numbers (1, 2, 3...)
  - Grey parts-inventory callout boxes with [Nx] quantity pills & filament swatches
  - Crisp orange/green directional snap-fit & glue arrows + wire-routing callouts
  - Zero-overlap auto-wrapped instructions + Pro-Tip/Wiring callout strip + footer
"""

import concurrent.futures
import math
import os
import subprocess
import sys
from PIL import Image, ImageDraw, ImageFont, ImageChops

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAD_DIR = os.path.join(ROOT, "cad")
RENDERS_DIR = os.path.join(ROOT, "renders")
OUT_DIR = os.path.join(ROOT, "docs", "manuals")
STEP_CACHE = "/tmp/mbta_lego_steps"
SCAD_SCENE = os.path.join(STEP_CACHE, "lego_step_scenes.scad")

os.makedirs(OUT_DIR, exist_ok=True)
os.makedirs(STEP_CACHE, exist_ok=True)

# -----------------------------------------------------------------------------
# Font Loader (DejaVu Sans — Crisp, Bold, Clean Unicode Arrows/Symbols)
# -----------------------------------------------------------------------------
FONT_BOLD = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
FONT_REG = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONT_MONO = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"


def get_font(size, bold=False, mono=False):
    path = FONT_MONO if mono else (FONT_BOLD if bold else FONT_REG)
    return ImageFont.truetype(path, size)


# -----------------------------------------------------------------------------
# Color Palette (Classic LEGO Instruction Booklet + MBTA Transit Accents)
# -----------------------------------------------------------------------------
LEGO_BLUE = "#0055BF"
LEGO_BLUE_LIGHT = "#1B75D0"
LEGO_SKY_BG = "#EDF4FB"
PAGE_BG = "#F3F7FB"
CARD_BG = "#FFFFFF"
CARD_BORDER = "#BDD0E4"
PARTS_BG = "#EAEFF5"
PARTS_BORDER = "#9FB4C9"
INK_DARK = "#122030"
INK_BODY = "#1E293B"
INK_MUTED = "#51647A"
ARROW_ORANGE = "#F97316"
ARROW_GREEN = "#00843D"
ARROW_BLUE = "#0284C7"
TIP_BG = "#FFFBEB"
TIP_BORDER = "#F59E0B"
TIP_TEXT = "#78350F"
WIRE_BG = "#EFF6FF"
WIRE_BORDER = "#2563EB"
WIRE_TEXT = "#1E3A8A"

SWATCH = {
    "green": "#00843D",
    "red": "#DA291C",
    "maroon": "#8A100B",
    "yellow": "#FFC72C",
    "white": "#F8FAFC",
    "silver": "#94A3B8",
    "stone": "#B8B2A6",
    "brick": "#8C4A3E",
    "black": "#1F2937",
    "sage": "#5E7B6E",
    "acrylic": "#475569",
    "amber": "#D97706",
    "wood": "#C69C6D",
    "elec": "#2563EB",
    "brass": "#CA8A04",
}

# -----------------------------------------------------------------------------
# Progressive OpenSCAD Scene Library (Imports actual CAD modules directly!)
# -----------------------------------------------------------------------------
SCAD_TEMPLATE = f"""
include <{CAD_DIR}/params.scad>;
use <{CAD_DIR}/track.scad>;
use <{CAD_DIR}/chassis_and_bogies.scad>;
use <{CAD_DIR}/train_body.scad>;
use <{CAD_DIR}/red_line_train.scad>;
use <{CAD_DIR}/bc_bus.scad>;
use <{CAD_DIR}/mbta_bus.scad>;
use <{CAD_DIR}/stations_and_bridge.scad>;
use <{CAD_DIR}/longfellow_bridge.scad>;

scene = "gl_step1";

c_green   = [0.04, 0.49, 0.25];
c_white   = [0.95, 0.96, 0.97];
c_silver  = [0.68, 0.72, 0.77];
c_dark    = [0.20, 0.22, 0.25];
c_bellows = [0.35, 0.37, 0.41];
c_track   = [0.26, 0.27, 0.30];
c_stone   = [0.71, 0.69, 0.64];
c_conc    = [0.78, 0.79, 0.78];
c_brick   = [0.56, 0.31, 0.25];
c_asphalt = [0.28, 0.30, 0.33];
c_girder  = [0.38, 0.50, 0.44];
c_red     = [0.85, 0.14, 0.14];
c_maroon  = [0.54, 0.08, 0.11];
c_yellow  = [0.97, 0.75, 0.07];
c_led     = [1.00, 0.86, 0.35];
c_pcb     = [0.10, 0.38, 0.76];
c_drv     = [0.10, 0.54, 0.30];
c_lipo    = [0.80, 0.83, 0.88];
c_motor   = [0.82, 0.83, 0.86];
c_brass   = [0.90, 0.72, 0.20];
c_acrylic = [0.22, 0.32, 0.40, 0.58];
c_amber   = [0.88, 0.78, 0.44, 0.78];
c_wood    = [0.78, 0.62, 0.42];
c_mag     = [0.76, 0.78, 0.82];

// Local Red Line & Longfellow constants (OpenSCAD use<> excludes vars)
rl_half_l = 108.0; rl_w = 34.0; rl_z_bot = 7.5; rl_z_red_bot = 14.5;
rl_z_red_top = 20.0; rl_z_win_top = 32.8; rl_bogie_x = 66.0;
lf_deck_z = 20.4; lf_deck_t = 5.8; lf_track_z = 22.0; lf_w = 78.0;
lf_span_l = 162.0; lf_pier_l = 72.0; lf_ramp_half = 170.0;

module w_idler(ax_x) {{
    for (sy = [-1, 1])
        color(c_dark) translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
            rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    color([0.85, 0.85, 0.88]) translate([ax_x, 0, axle_z]) rotate([90, 0, 0])
        cylinder(d=idler_axle_d, h=idler_axle_len, center=true, $fn=16);
}}

module w_drive(ax_x, ex_y=0) {{
    for (sy = [-1, 1]) {{
        color(c_dark) translate([ax_x, sy * (6.0 + ex_y), axle_z])
            rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
        color([0.07, 0.07, 0.07]) translate([ax_x, sy * (rail_center_half + ex_y), axle_z])
            rotate([90, 0, 0]) rotate_extrude($fn=24) translate([wheel_tread_d/2, 0]) circle(r=0.65, $fn=14);
    }}
}}

// === 01 GREEN LINE #3656 ===
if (scene == "gl_step1") {{
    // Exploded Powered Bogie (right) + Trailing Bogie (left)
    translate([36, 0, 0]) {{
        color(c_dark) translate([0, -7, 0]) bogie_powered_half(side=-1);
        color(c_dark) translate([0,  7, 0]) bogie_powered_half(side=1);
        color(c_motor) n20_worm_envelope(clearance=0);
        w_drive(drive_axle_dx, ex_y=8);
        w_idler(trail_axle_dx);
    }}
    translate([-36, 0, 0]) {{
        color(c_dark) bogie_trailing();
        w_idler(-bogie_wb_trail/2);
        w_idler( bogie_wb_trail/2);
    }}
}}

if (scene == "gl_step2") {{
    // Chassis A + B + 3 Bogies + Articulated Bellows dropping onto Center Jacobs Bogie
    translate([bogie_pivot_x, 0, 0]) {{
        color(c_dark) bogie_powered_half(side=-1);
        color(c_dark) bogie_powered_half(side=1);
        w_drive(drive_axle_dx); w_idler(trail_axle_dx);
    }}
    for (bx = [0, -bogie_pivot_x]) translate([bx, 0, 0]) {{
        color(c_dark) bogie_trailing();
        w_idler(-bogie_wb_trail/2); w_idler(bogie_wb_trail/2);
    }}
    color([0.34, 0.36, 0.39]) {{
        translate([4, 0, 8]) chassis_car_a();
        translate([-4, 0, 8]) chassis_car_b();
    }}
    color(c_bellows) translate([0, 0, 26]) articulation_bellows();
}}

if (scene == "gl_step3") {{
    // Electronics Drop-In on Assembled Chassis (LiPo, QT Py+BFF, DRV8833, Reed, Brass Bell)
    for (bx = [bogie_pivot_x, 0, -bogie_pivot_x]) translate([bx, 0, 0]) {{
        color(c_dark) if (bx > 0) {{ bogie_powered_half(side=-1); bogie_powered_half(side=1); }} else bogie_trailing();
        if (bx > 0) {{ w_drive(drive_axle_dx); w_idler(trail_axle_dx); color(c_motor) n20_worm_envelope(0); }}
        else {{ w_idler(-bogie_wb_trail/2); w_idler(bogie_wb_trail/2); }}
    }}
    color([0.34, 0.36, 0.39]) {{ chassis_car_a(); chassis_car_b(); }}
    color(c_bellows) articulation_bellows();
    // LiPo (Car A)
    color(c_lipo) translate([15, -8.5, z_deck_top + 6.0]) cube([36, 17, 7.8]);
    // Reed switch highlight under Car A
    color(c_led) translate([28, -2, z_deck_top - 4.5]) cube([14, 4, 2.5]);
    // QT Py + Charger BFF (Car B front)
    color(c_pcb) translate([qtpy_x - 11, -9, z_deck_top + 8.0]) cube([22, 18, 9.5]);
    // DRV8833 (Car B mid)
    color(c_drv) translate([drv_x - 13, -9, z_deck_top + 6.0]) cube([26, 18, 4.0]);
    // Brass Bell & Solenoid (Car B rear)
    color([0.45, 0.47, 0.50]) translate([-88, 0, z_deck_top + 10.0]) bell_solenoid_mount_car_b();
    color(c_brass) translate([-76.2, 0, z_deck_top + 18.0]) cylinder(d=22, h=8, $fn=32);
    // Flexible wire bundle visual through bellows
    color([0.92, 0.20, 0.18]) translate([-30, -2.5, z_deck_top + 3.0]) cube([60, 1.5, 1.5]);
    color([0.12, 0.12, 0.14]) translate([-30,  1.0, z_deck_top + 3.0]) cube([60, 1.5, 1.5]);
}}

if (scene == "gl_step4") {{
    // Green Lower + Smoked Acrylic Glazing + White Upper clicking down (Car A single section close-up!)
    s = ho_scale;
    color(c_green) body_green_lower(is_car_b=false);
    color(c_dark) translate([sec_len - 2.2*s + 10, 0, z_skirt_bot + 1.8*s]) rotate([90, 0, 90]) bumper_dark_gray();
    // Smoked acrylic glazing strips sliding in
    for (sy = [-1, 1]) color(c_acrylic)
        translate([6*s, sy * (car_w/2 + 6), z_green_top + 10]) cube([94.9, 1.5, 9.2]);
    color(c_white) translate([0, 0, 16]) body_white_upper();
}}

if (scene == "gl_step5") {{
    // Complete lower+white body + Cabin LED glow + Silver Roof & Z-Pantograph snapping on!
    s = ho_scale;
    l_base = sec_len - nose_rake_x;
    color(c_green) body_green_lower(is_car_b=false);
    color(c_white) body_white_upper();
    color(c_led) translate([24, -6, z_white_top - 2]) cube([56, 12, 2.2]);
    color(c_silver) translate([0, 0, 15]) roof_silver_type7(is_car_b=false);
    color(c_dark) translate([l_base - 3.3*s + 9, 0, z_white_top + 2.5*s + 15]) rotate([90, 0, 90]) sign_bezel_dark_gray();
    color(c_dark) translate([96*s, 0, z_roof_top + 25]) {{
        rotate([90, 0, 0]) translate([0, 0, -3.5*s]) pantograph_z_arm();
        translate([14*s, 0, 21.8*s + 4]) rotate([0, 0, 90]) pantograph_shoe();
    }}
}}

// === 02 RED LINE TRAIN ===
if (scene == "rl_step1") {{
    // 2 HO Bogies (Powered + Trailing)
    translate([34, 0, 0]) {{
        color(c_dark) translate([0, -5, 0]) bogie_powered_half(side=-1);
        color(c_dark) translate([0,  5, 0]) bogie_powered_half(side=1);
        color(c_motor) n20_worm_envelope(0);
        w_drive(drive_axle_dx, ex_y=6); w_idler(trail_axle_dx);
    }}
    translate([-34, 0, 0]) {{
        color(c_dark) bogie_trailing();
        w_idler(-bogie_wb_trail/2); w_idler(bogie_wb_trail/2);
    }}
}}

if (scene == "rl_step2") {{
    // Chassis A + Chassis B interlocking over bogies
    translate([rl_bogie_x, 0, 0]) {{ color(c_dark) bogie_trailing(); w_idler(-bogie_wb_trail/2); w_idler(bogie_wb_trail/2); }}
    translate([-rl_bogie_x, 0, 0]) {{ color(c_dark) bogie_trailing(); w_idler(-bogie_wb_trail/2); w_idler(bogie_wb_trail/2); }}
    color([0.34, 0.36, 0.39]) {{
        translate([12, 0, 8]) red_line_chassis_a();
        translate([-12, 0, 8]) red_line_chassis_b();
    }}
}}

if (scene == "rl_step3") {{
    // Silver Lower + MBTA Red Stripe + Black Window Band exploded (1 half close-up)
    color(c_silver) red_line_lower_silver();
    color(c_red)    translate([0, 0, 12]) red_line_stripe_red();
    color(c_dark)   translate([0, 0, 26]) red_line_upper_black();
}}

if (scene == "rl_step4") {{
    // Assembled lower+red+black + White Diffusers / Smoked Acrylic Glazing + Warm Cabin LED
    color(c_silver) red_line_lower_silver();
    color(c_red)    red_line_stripe_red();
    color(c_dark)   red_line_upper_black();
    for (sy = [-1, 1]) color(c_acrylic)
        translate([4, sy * (rl_w/2 + 7), rl_z_red_top + 2]) cube([96, 1.5, 9.2]);
    color(c_led) translate([18, -7, rl_z_win_top - 4]) cube([68, 14, 2.2]);
}}

if (scene == "rl_step5") {{
    // Both halves joining at center seam + Silver Arched Roofs clicking down!
    for (rot = [0, 180]) rotate([0, 0, rot]) translate([8, 0, 0]) {{
        color(c_silver) red_line_lower_silver();
        color(c_red)    red_line_stripe_red();
        color(c_dark)   red_line_upper_black();
        color(c_silver) translate([0, 0, 16]) red_line_roof_silver();
        color(c_dark)   translate([rl_half_l + 8, 0, rl_z_bot + 0.2]) red_line_bumper_black();
    }}
}}

// === 03 BC SHUTTLE BUS ===
if (scene == "bc_step1") {{
    color(c_dark) bc_bus_chassis_black();
    color(c_led) translate([-30, -5, 11]) cube([60, 10, 2.5]);
}}
if (scene == "bc_step2") {{
    color(c_dark) bc_bus_chassis_black();
    color(c_white) translate([0, 0, 10]) bc_bus_lower_white();
    color(c_maroon) translate([0, 0, 24]) bc_bus_stripe_maroon();
}}
if (scene == "bc_step3") {{
    color(c_dark) bc_bus_chassis_black();
    color(c_white) bc_bus_lower_white();
    color(c_maroon) bc_bus_stripe_maroon();
    color(c_led) translate([0, 0, 22]) bc_bus_diffuser_white();
    color(c_dark) translate([0, 0, 32]) bc_bus_upper_black();
}}
if (scene == "bc_step4") {{
    color(c_dark) bc_bus_chassis_black();
    color(c_white) bc_bus_lower_white();
    color(c_maroon) bc_bus_stripe_maroon();
    color(c_dark) bc_bus_upper_black();
    color(c_white) translate([0, 0, 14]) bc_bus_roof_white();
    color(c_maroon) translate([82, 0, 0]) rotate([90, 0, 0]) bc_bus_stop_sign();
}}

// === 04 MBTA YELLOW BUS #2085 ===
if (scene == "yb_step1") {{
    color(c_dark) mbta_bus_chassis_black();
    color(c_led) translate([-30, -5, 11]) cube([60, 10, 2.5]);
}}
if (scene == "yb_step2") {{
    color(c_dark) mbta_bus_chassis_black();
    color(c_white) translate([0, 0, 10]) mbta_bus_lower_white();
    color(c_yellow) translate([0, 0, 24]) mbta_bus_stripe_yellow();
}}
if (scene == "yb_step3") {{
    color(c_dark) mbta_bus_chassis_black();
    color(c_white) mbta_bus_lower_white();
    color(c_yellow) mbta_bus_stripe_yellow();
    color(c_led) translate([0, 0, 18]) mbta_bus_diffuser_white();
    color(c_dark) translate([0, 0, 30]) mbta_bus_upper_black();
}}
if (scene == "yb_step4") {{
    color(c_dark) mbta_bus_chassis_black();
    color(c_white) mbta_bus_lower_white();
    color(c_yellow) mbta_bus_stripe_yellow();
    color(c_dark) mbta_bus_upper_black();
    color(c_white) translate([0, 0, 14]) mbta_bus_roof_white();
}}

// === 05 RESERVOIR STATION & BUSWAY ===
if (scene == "res_step1") {{
    color(c_track) {{ track_bumper_male(); track_straight(straight_len); translate([straight_len, 0, 0]) track_straight(straight_len); }}
    color(c_brick) {{
        translate([-14, 0, 0]) station_reservoir_tunnel_cave();
        translate([172, 0, 0]) station_reservoir_brick_wing_pier();
    }}
}}
if (scene == "res_step2") {{
    color(c_brick) {{
        translate([-14, 0, 0]) station_reservoir_tunnel_cave();
        translate([158, 0, 0]) station_reservoir_brick_wing_pier();
    }}
    // Highlighted 5V warm-white LED ceiling strip + vertical chimney wire!
    color(c_led) {{
        translate([-2, -4.5, 53.0]) cube([188, 9.0, 2.6]);
        translate([50, 28, 0]) cylinder(d=5.0, h=64, $fn=16);
    }}
}}
if (scene == "res_step3") {{
    color(c_brick) {{
        translate([-14, 0, 0]) station_reservoir_tunnel_cave();
        translate([158, 0, 0]) station_reservoir_brick_wing_pier();
    }}
    color(c_asphalt) translate([-14, 0, 70]) station_reservoir_bus_loop();
    color(c_conc) translate([170, 0, 70]) station_reservoir_plaza_overpass();
}}
if (scene == "res_step4") {{
    color(c_brick) {{
        translate([-14, 0, 0]) station_reservoir_tunnel_cave();
        translate([158, 0, 0]) station_reservoir_brick_wing_pier();
    }}
    color(c_asphalt) translate([-14, 0, 52]) station_reservoir_bus_loop();
    color(c_conc) translate([158, 0, 52]) station_reservoir_plaza_overpass();
    color(c_conc) translate([168, 32, 0]) station_reservoir_busway_base();
    color(c_dark) translate([168, 32, 22]) station_reservoir_stair_canopy();
}}
if (scene == "res_step5") {{
    color(c_brick) {{
        translate([-14, 0, 0]) station_reservoir_tunnel_cave();
        translate([158, 0, 0]) station_reservoir_brick_wing_pier();
    }}
    color(c_asphalt) translate([-14, 0, 52]) station_reservoir_bus_loop();
    color(c_conc) translate([158, 0, 52]) station_reservoir_plaza_overpass();
    color(c_conc) translate([158, 32, 0]) station_reservoir_busway_base();
    color(c_dark) translate([158, 32, 0]) station_reservoir_stair_canopy();
    color(c_dark) translate([160, 35, 76]) station_reservoir_plaza_shelter();
    color(c_acrylic) translate([162.5, 71.8, 79]) cube([29, 0.8, 11.4]);
    color(c_conc) translate([210, 18, 0]) mbta_platform_base(plat_l=125, plat_w=14, has_lollipop_socket=false, has_shelter_sockets=false);
}}

// === 06 LONGWOOD STATION ===
if (scene == "lw_step1") {{
    color(c_track) translate([-20, 0, 0]) track_straight(straight_len);
    color(c_conc) translate([0, 18, 0])
        mbta_platform_base(plat_l=105, plat_w=28, has_lollipop_socket=true, lollipop_x=95,
                           has_shelter_sockets=true, shelter_x0=18, shelter_l=68, shelter_posts=2);
    color(c_stone) translate([-8, 56, 0]) station_longwood_stone_wall();
}}
if (scene == "lw_step2") {{
    color(c_silver) mbta_curved_shelter(shel_l=68, post_count=2);
    color(c_led) translate([4, -6.5, 22]) shelter_led_diffuser_white(shel_l=68);
}}
if (scene == "lw_step3") {{
    d_plat_h = rail_top_z + 2.8;
    color(c_conc) translate([0, 18, 0])
        mbta_platform_base(plat_l=105, plat_w=28, has_lollipop_socket=true, lollipop_x=95,
                           has_shelter_sockets=true, shelter_x0=18, shelter_l=68, shelter_posts=2);
    color(c_stone) translate([-8, 48, 0]) station_longwood_stone_wall();
    color(c_silver) translate([18, 36.5, d_plat_h + 18]) mbta_curved_shelter(shel_l=68, post_count=2);
    color(c_acrylic) translate([23, 39.5, d_plat_h + 6]) cube([57, 1.5, 17.8]);
}}
if (scene == "lw_step4") {{
    d_plat_h = rail_top_z + 2.8;
    color(c_track) translate([-15, 0, 0]) track_straight(straight_len);
    color(c_conc) translate([0, 18, 0])
        mbta_platform_base(plat_l=105, plat_w=28, has_lollipop_socket=true, lollipop_x=95,
                           has_shelter_sockets=true, shelter_x0=18, shelter_l=68, shelter_posts=2);
    color(c_stone) translate([-8, 48, 0]) station_longwood_stone_wall();
    color(c_silver) translate([18, 36.5, d_plat_h]) mbta_curved_shelter(shel_l=68, post_count=2);
    color(c_led) translate([22, 30.0, d_plat_h + 31.6]) shelter_led_diffuser_white(shel_l=68);
    color(c_white) translate([95, 27.8, d_plat_h + 12]) rotate([90, 0, 0]) mbta_t_lollipop_sign();
}}

// === 07 FENWAY STATION & BRIDGE ===
if (scene == "fw_step1") {{
    color(c_track) {{ track_straight(straight_len); translate([straight_len, 0, 0]) track_straight(straight_len); }}
    color(c_conc) translate([52, 18, 0])
        mbta_platform_base(plat_l=164, plat_w=30, has_lollipop_socket=true, lollipop_x=92,
                           has_shelter_sockets=true, shelter_x0=12, shelter_l=72, shelter_posts=3, has_east_ramp=false);
    color(c_dark) translate([16, 0, 14]) rotate([90, 0, 90]) fenway_bridge_catenary_gantry();
}}
if (scene == "fw_step2") {{
    d_plat_h = rail_top_z + 2.8;
    color(c_conc) translate([0, 18, 0])
        mbta_platform_base(plat_l=164, plat_w=30, has_lollipop_socket=true, lollipop_x=92,
                           has_shelter_sockets=true, shelter_x0=12, shelter_l=72, shelter_posts=3, has_east_ramp=false);
    color(c_silver) translate([12, 37.8, d_plat_h + 16]) mbta_curved_shelter(shel_l=72, post_count=3);
    color(c_led) translate([16, 31.3, d_plat_h + 12]) shelter_led_diffuser_white(shel_l=72);
    color(c_white) translate([92, 28.5, d_plat_h + 16]) rotate([90, 0, 0]) mbta_t_lollipop_sign();
}}
if (scene == "fw_step3") {{
    color(c_track) translate([-40, 0, 0]) {{ track_straight(straight_len); translate([straight_len, 0, 0]) track_straight(straight_len); }}
    color(c_conc) translate([-20, 18, 0])
        mbta_platform_base(plat_l=164, plat_w=30, has_lollipop_socket=true, lollipop_x=92,
                           has_shelter_sockets=true, shelter_x0=12, shelter_l=72, shelter_posts=3, has_east_ramp=false);
    color(c_stone) {{
        translate([82, -52, 0]) fenway_bridge_pier();
        translate([82,  56, 0]) fenway_bridge_pier();
    }}
}}
if (scene == "fw_step4") {{
    color(c_track) translate([-40, 0, 0]) {{ track_straight(straight_len); translate([straight_len, 0, 0]) track_straight(straight_len); }}
    color(c_stone) {{
        translate([82, -44, 0]) fenway_bridge_pier();
        translate([82,  48.5, 0]) fenway_bridge_pier();
    }}
    color(c_led) translate([106.5, -19.5, 58]) cube([9, 66, 2.2]);
    color(c_girder) translate([82, -62, 74]) fenway_bridge_deck();
}}
if (scene == "fw_step5") {{
    color([0.32, 0.34, 0.36]) fenway_bridge_stairs();
    color(c_amber) translate([0, -10, 0]) fenway_stairs_plastic_panels_preview();
    color(c_silver) translate([0, 0, 18]) fenway_stairs_canopy_roof();
}}

// === 08 LONGFELLOW BRIDGE ===
if (scene == "lf_step1") {{
    color([0.30, 0.34, 0.38]) {{
        translate([0, 0, 0]) longfellow_ramp_up_lower();
        translate([lf_ramp_half + 14, 0, 14]) longfellow_ramp_up_upper();
    }}
}}
if (scene == "lf_step2") {{
    color([0.30, 0.34, 0.38]) {{
        translate([0, 0, 14]) longfellow_ramp_down_upper();
        translate([lf_ramp_half + 14, 0, 0]) longfellow_ramp_down_lower();
    }}
}}
if (scene == "lf_step3") {{
    color([0.30, 0.34, 0.38]) translate([0, 0, 0]) longfellow_ramp_up_upper();
    color(c_stone) translate([lf_ramp_half + 16, 0, 0]) longfellow_bridge_pier();
    color([0.30, 0.34, 0.38]) translate([lf_ramp_half + lf_pier_l + 32, 0, 0]) longfellow_bridge_span();
}}
if (scene == "lf_step4") {{
    color([0.30, 0.34, 0.38]) translate([0, 0, 0]) longfellow_bridge_span();
    color(c_stone) translate([lf_span_l + 14, 0, 0]) longfellow_bridge_pier();
    color([0.30, 0.34, 0.38]) translate([lf_span_l + lf_pier_l + 28, 0, 0]) longfellow_ramp_down_upper();
}}
if (scene == "lf_step5") {{
    color([0.30, 0.34, 0.38]) translate([lf_pier_l, 0, 0]) longfellow_bridge_span();
    color(c_stone) {{
        for (xp = [0, lf_pier_l + lf_span_l]) {{
            translate([xp, 0, 0]) longfellow_bridge_pier();
            for (sy = [-1, 1])
                translate([xp + lf_pier_l/2, sy * 49.0, lf_deck_z + lf_deck_t + 28])
                    longfellow_salt_pepper_tower();
        }}
    }}
}}

// === 09 TRACK & BASEPLATE ===
if (scene == "tr_step1") {{
    // 3 Laser-Cut 3mm Plywood Credenza Baseplate Tiles with Puzzle Tabs!
    for (i = [0 : 2]) {{
        ox = i * 345;
        color(c_wood) translate([ox, 0, 0]) {{
            cube([325, 180, 4.0]);
            if (i < 2) translate([325, 65, 0]) cube([10, 50, 4.0]);
        }}
        color([0.32, 0.24, 0.16]) translate([ox + 10, 88, 4.1]) cube([305, 4, 0.6]);
    }}
}}
if (scene == "tr_step2") {{
    // 7x Straight HO Track + Reservoir & Fenway Bumpers snapping together!
    color(c_track) {{
        translate([-18, 0, 0]) track_bumper_male();
        for (i = [0 : 6])
            translate([i * (straight_len + 10), 0, 0]) track_straight(straight_len);
        translate([7 * (straight_len + 10) + 6, 0, 0]) track_bumper_female();
    }}
}}
if (scene == "tr_step3") {{
    // Underside Magnet Pocket Installation (flipped upside down to show 6x2mm neodymium magnets!)
    translate([0, 0, 12]) rotate([180, 0, 0]) {{
        color(c_track) {{
            track_straight(straight_len);
            translate([straight_len, 0, 0]) track_straight(straight_len);
            translate([2 * straight_len, 0, 0]) track_straight(straight_len);
        }}
    }}
    // 3 Bright Silver Neodymium Magnets hovering above underside pockets!
    for (mx = [24, straight_len + 67.5, 2 * straight_len + 111]) {{
        color(c_mag) translate([mx, 0, 22]) cylinder(d=8.0, h=3.2, $fn=28);
        color(c_red) translate([mx, 0, 14]) cylinder(d=2.2, h=7.5, $fn=16);
    }}
}}
"""

# OpenSCAD Camera Specs: scene_name -> (cx, cy, cz, rx, ry, rz, dist)
SCAD_CAMERAS = {
    # 01 Green Line
    "gl_step1": (0, 0, 8, 62, 0, 35, 175),
    "gl_step2": (0, 0, 16, 62, 0, 35, 340),
    "gl_step3": (-4, 0, 18, 56, 0, 35, 340),
    "gl_step4": (52, 0, 28, 64, 0, 38, 220),
    "gl_step5": (56, 0, 36, 64, 0, 38, 235),
    # 02 Red Line
    "rl_step1": (0, 0, 8, 62, 0, 35, 165),
    "rl_step2": (0, 0, 12, 60, 0, 35, 325),
    "rl_step3": (54, 0, 28, 64, 0, 38, 220),
    "rl_step4": (54, 0, 24, 62, 0, 38, 220),
    "rl_step5": (0, 0, 28, 62, 0, 36, 360),
    # 03 BC Shuttle Bus
    "bc_step1": (0, 0, 10, 66, 0, 38, 225),
    "bc_step2": (0, 0, 20, 64, 0, 38, 250),
    "bc_step3": (0, 0, 26, 64, 0, 38, 265),
    "bc_step4": (10, 0, 22, 66, 0, 38, 265),
    # 04 MBTA Yellow Bus
    "yb_step1": (0, 0, 10, 66, 0, 38, 225),
    "yb_step2": (0, 0, 20, 64, 0, 38, 250),
    "yb_step3": (0, 0, 26, 64, 0, 38, 265),
    "yb_step4": (0, 0, 24, 66, 0, 38, 255),
    # 05 Reservoir Station
    "res_step1": (95, 18, 26, 58, 0, 328, 430),
    "res_step2": (85, 18, 30, 56, 0, 325, 420),
    "res_step3": (95, 22, 46, 58, 0, 326, 480),
    "res_step4": (130, 26, 42, 60, 0, 325, 530),
    "res_step5": (135, 28, 48, 60, 0, 325, 540),
    # 06 Longwood Station
    "lw_step1": (52, 32, 18, 58, 0, 332, 265),
    "lw_step2": (34, 0, 18, 66, 0, 328, 140),
    "lw_step3": (52, 32, 28, 60, 0, 330, 270),
    "lw_step4": (52, 28, 24, 60, 0, 330, 260),
    # 07 Fenway Station & Bridge
    "fw_step1": (120, 18, 26, 60, 0, 332, 410),
    "fw_step2": (78, 28, 26, 62, 0, 332, 290),
    "fw_step3": (80, 12, 28, 58, 0, 332, 380),
    "fw_step4": (110, 6, 44, 60, 0, 330, 360),
    "fw_step5": (26, -6, 42, 64, 0, 328, 195),
    # 08 Longfellow Bridge
    "lf_step1": (180, 0, 20, 62, 0, 28, 520),
    "lf_step2": (180, 0, 20, 62, 0, 332, 520),
    "lf_step3": (210, 0, 20, 58, 0, 26, 620),
    "lf_step4": (210, 0, 20, 58, 0, 334, 620),
    "lf_step5": (153, 0, 64, 64, 0, 24, 540),
    # 09 Track & Baseplate
    "tr_step1": (500, 90, 10, 50, 0, 22, 1380),
    "tr_step2": (480, 0, 10, 58, 0, 18, 1250),
    "tr_step3": (200, 0, 12, 56, 0, 24, 540),
}


def render_one_scad(scene_name, cam):
    out_png = os.path.join(STEP_CACHE, f"{scene_name}.png")
    cam_str = ",".join(str(v) for v in cam)
    cmd = [
        "xvfb-run", "-a", "openscad", "-q",
        "--imgsize=960,720",
        "--colorscheme=Tomorrow",
        f"--camera={cam_str}",
        "-D", f'scene="{scene_name}"',
        "-o", out_png,
        SCAD_SCENE,
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        raise RuntimeError(f"OpenSCAD failed on {scene_name}: {res.stderr}")
    return scene_name, out_png


def render_all_step_scenes(force=False):
    with open(SCAD_SCENE, "w", encoding="utf-8") as f:
        f.write(SCAD_TEMPLATE)
    todo = [
        (name, cam)
        for name, cam in SCAD_CAMERAS.items()
        if force or not os.path.exists(os.path.join(STEP_CACHE, f"{name}.png"))
    ]
    if not todo:
        print(f"Using {len(SCAD_CAMERAS)} cached OpenSCAD step renders in {STEP_CACHE}")
        return
    print(f"Rendering {len(todo)} progressive OpenSCAD step diagrams across 4 workers...")
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
        futs = {ex.submit(render_one_scad, name, cam): name for name, cam in todo}
        for fut in concurrent.futures.as_completed(futs):
            name, _ = fut.result()
            done += 1
            if done % 10 == 0 or done == len(todo):
                print(f"  Rendered {done}/{len(todo)} OpenSCAD steps")


# -----------------------------------------------------------------------------
# Image Cropping, Drawing Helpers & Vector Arrows
# -----------------------------------------------------------------------------
def crop_studio_image(path, pad_frac=0.05):
    im = Image.open(path).convert("RGB")
    bg = Image.new("RGB", im.size, (255, 255, 255))
    diff = ImageChops.difference(im, bg).convert("L")
    mask = diff.point(lambda p: 255 if p > 8 else 0)
    bbox = mask.getbbox()
    if bbox:
        w, h = im.size
        bw, bh = bbox[2] - bbox[0], bbox[3] - bbox[1]
        px = int(bw * pad_frac)
        py = int(bh * pad_frac)
        box = (
            max(0, bbox[0] - px),
            max(0, bbox[1] - py),
            min(w, bbox[2] + px),
            min(h, bbox[3] + py),
        )
        im = im.crop(box)
    return im


def _split_long_token(draw, token, font, max_width):
    """Split a long underscore filename or token so it never overflows max_width."""
    if draw.textbbox((0, 0), token, font=font)[2] <= max_width:
        return [token]
    if "_" in token:
        parts = token.split("_")
        out = []
        cur = ""
        for idx, p in enumerate(parts):
            seg = p + ("_" if idx < len(parts) - 1 else "")
            test = cur + seg
            if draw.textbbox((0, 0), test, font=font)[2] <= max_width or not cur:
                cur = test
            else:
                out.append(cur)
                cur = seg
        if cur:
            out.append(cur)
        return out
    # Fallback character break
    out, cur = [], ""
    for ch in token:
        if draw.textbbox((0, 0), cur + ch, font=font)[2] <= max_width or not cur:
            cur += ch
        else:
            out.append(cur)
            cur = ch
    if cur:
        out.append(cur)
    return out


def wrap_text(draw, text, font, max_width):
    raw_words = text.split()
    words = []
    for w in raw_words:
        words.extend(_split_long_token(draw, w, font, max_width))
    lines = []
    cur = ""
    for w in words:
        sep = "" if (cur.endswith("_") or not cur) else " "
        test = f"{cur}{sep}{w}"
        bbox = draw.textbbox((0, 0), test, font=font)
        if bbox[2] - bbox[0] <= max_width or not cur:
            cur = test
        else:
            lines.append(cur)
            cur = w
    if cur:
        lines.append(cur)
    return lines


def fit_single_line_font(draw, text, max_width, start_size, min_size=12, bold=False):
    for sz in range(start_size, min_size - 1, -1):
        f = get_font(sz, bold=bold)
        if draw.textbbox((0, 0), text, font=f)[2] <= max_width:
            return f
    return get_font(min_size, bold=bold)


def draw_arrow(draw, x1, y1, x2, y2, color=ARROW_ORANGE, width=6, head_len=18, label=None, label_pos="top"):
    draw.line([(x1, y1), (x2, y2)], fill="#FFFFFF", width=width + 5)
    draw.line([(x1, y1), (x2, y2)], fill=color, width=width)
    ang = math.atan2(y2 - y1, x2 - x1)
    left = (x2 - head_len * math.cos(ang - 0.52), y2 - head_len * math.sin(ang - 0.52))
    right = (x2 - head_len * math.cos(ang + 0.52), y2 - head_len * math.sin(ang + 0.52))
    tip_ext = (x2 + 3 * math.cos(ang), y2 + 3 * math.sin(ang))
    draw.polygon([tip_ext, left, right], fill=color, outline="#FFFFFF")
    if label:
        f = get_font(14, bold=True)
        bb = draw.textbbox((0, 0), label, font=f)
        tw, th = bb[2] - bb[0], bb[3] - bb[1]
        lx = int((x1 + x2) / 2 - tw / 2)
        if label_pos == "bottom":
            ly = int(max(y1, y2) + 8)
        else:
            ly = int(min(y1, y2) - th - 12)
        pad_x, pad_y = 7, 4
        draw.rounded_rectangle(
            [lx - pad_x, ly - pad_y, lx + tw + pad_x, ly + th + pad_y],
            radius=8, fill=color, outline="#FFFFFF", width=2,
        )
        draw.text((lx, ly - 1), label, font=f, fill="#FFFFFF")


def draw_callout_pill(draw, x, y, text, bg_color, text_color="#FFFFFF"):
    f = get_font(14, bold=True)
    bb = draw.textbbox((0, 0), text, font=f)
    tw, th = bb[2] - bb[0], bb[3] - bb[1]
    draw.rounded_rectangle([x, y, x + tw + 16, y + th + 9], radius=9, fill=bg_color, outline="#FFFFFF", width=2)
    draw.text((x + 8, y + 4), text, font=f, fill=text_color)


# -----------------------------------------------------------------------------
# Page Renderer (1800 x 2400 px LEGO Booklet Page -> PNG + PDF)
# -----------------------------------------------------------------------------
def render_manual_page(manual_spec):
    W, H = 1800, 2400
    img = Image.new("RGB", (W, H), PAGE_BG)
    draw = ImageDraw.Draw(img)

    accent = manual_spec["accent"]
    booklet_num = manual_spec["num"]
    title = manual_spec["title"]
    subtitle = manual_spec["subtitle"]
    badges = manual_spec["badges"]
    steps = manual_spec["steps"]

    # --- 1. TOP CLASSIC LEGO BLUE HEADER BAND (y = 0 .. 214) ---
    draw.rectangle([0, 0, W, 196], fill=LEGO_BLUE)
    draw.polygon([(1260, 0), (W, 0), (W, 196), (1180, 196)], fill=LEGO_BLUE_LIGHT)
    draw.rectangle([0, 196, W, 204], fill="#FFFFFF")
    draw.rectangle([0, 204, W, 214], fill=accent)

    # Iconic MBTA (T) Roundel on far left
    cx, cy, r = 98, 98, 58
    draw.ellipse([cx - r, cy - r, cx + r, cy + r], fill="#FFFFFF", outline="#111111", width=7)
    f_t = get_font(76, bold=True)
    tb = draw.textbbox((0, 0), "T", font=f_t)
    draw.text((cx - (tb[2] - tb[0]) // 2, cy - (tb[3] - tb[1]) // 2 - 8), "T", font=f_t, fill="#111111")

    # Top-Right Spec Badges FIRST so we know exact remaining header width!
    bx = W - 44
    for b_lbl, b_val in reversed(badges):
        f_bl = get_font(15, bold=True)
        f_bv = get_font(22, bold=True)
        w1 = draw.textbbox((0, 0), b_lbl, font=f_bl)[2]
        w2 = draw.textbbox((0, 0), b_val, font=f_bv)[2]
        bw = max(w1, w2) + 32
        bx -= bw
        draw.rounded_rectangle([bx, 42, bx + bw, 152], radius=14, fill="#FFFFFF")
        draw.rounded_rectangle([bx, 42, bx + bw, 74], radius=14, fill="#E2EEFA")
        draw.rectangle([bx, 60, bx + bw, 76], fill="#E2EEFA")
        draw.text((bx + (bw - w1) // 2, 49), b_lbl, font=f_bl, fill=LEGO_BLUE)
        draw.text((bx + (bw - w2) // 2, 96), b_val, font=f_bv, fill=INK_DARK)
        bx -= 14

    max_hdr_w = bx - 182 - 14

    # Booklet Number Pill
    pill_f = get_font(21, bold=True)
    pill_txt = f"BOOKLET {booklet_num}  •  1:87 HO SCALE"
    pbb = draw.textbbox((0, 0), pill_txt, font=pill_f)
    draw.rounded_rectangle([182, 24, 182 + (pbb[2] - pbb[0]) + 32, 62], radius=16, fill=accent)
    draw.text((198, 30), pill_txt, font=pill_f, fill="#FFFFFF")

    # Auto-fitted Main Title & Subtitle (NEVER touches top-right badges!)
    f_title = fit_single_line_font(draw, title, max_hdr_w, start_size=42, min_size=28, bold=True)
    f_sub = fit_single_line_font(draw, subtitle, max_hdr_w, start_size=21, min_size=15, bold=False)
    draw.text((182, 76), title, font=f_title, fill="#FFFFFF")
    draw.text((182, 136), subtitle, font=f_sub, fill="#DBEAFE")

    # --- 2. STEP GRID (2 cols x 2 rows for 4 steps, or 2 cols x 3 rows for 6 steps) ---
    n_steps = len(steps)
    rows = 2 if n_steps <= 4 else 3
    cols = 2
    mx = 42
    gx = 28
    top_y = 236
    bot_y = 2314
    gy = 26
    card_w = (W - 2 * mx - gx) // cols
    card_h = (bot_y - top_y - (rows - 1) * gy) // rows

    for idx, step in enumerate(steps):
        row = idx // cols
        col = idx % cols
        x0 = mx + col * (card_w + gx)
        y0 = top_y + row * (card_h + gy)
        x1 = x0 + card_w
        y1 = y0 + card_h

        # Soft drop shadow + crisp white LEGO step card
        draw.rounded_rectangle([x0 + 5, y0 + 6, x1 + 5, y1 + 6], radius=20, fill="#D4E2F0")
        draw.rounded_rectangle([x0, y0, x1, y1], radius=20, fill=CARD_BG, outline=CARD_BORDER, width=3)

        # Card Header Strip
        hdr_h = 74
        draw.rounded_rectangle([x0 + 3, y0 + 3, x1 - 3, y0 + hdr_h], radius=17, fill="#F1F6FC")
        draw.rectangle([x0 + 3, y0 + hdr_h - 18, x1 - 3, y0 + hdr_h], fill="#F1F6FC")
        draw.line([(x0 + 3, y0 + hdr_h), (x1 - 3, y0 + hdr_h)], fill="#D5E3F0", width=2)

        # Giant LEGO Step Number Badge
        num_str = str(step["num"])
        draw.rounded_rectangle([x0 + 16, y0 + 10, x0 + 80, y0 + 65], radius=14, fill=LEGO_BLUE)
        f_num = get_font(42, bold=True)
        nbb = draw.textbbox((0, 0), num_str, font=f_num)
        draw.text((x0 + 48 - (nbb[2] - nbb[0]) // 2, y0 + 13), num_str, font=f_num, fill="#FFFFFF")

        # Step Tag Pill
        tag = step.get("tag", "SNAP-FIT")
        tag_col = ARROW_BLUE if ("WIRE" in tag or "LED" in tag) else (ARROW_ORANGE if "GLUE" in tag else accent)
        f_tag = get_font(15, bold=True)
        tbb = draw.textbbox((0, 0), tag, font=f_tag)
        tag_w = (tbb[2] - tbb[0]) + 22
        draw.rounded_rectangle([x1 - 16 - tag_w, y0 + 20, x1 - 16, y0 + 52], radius=12, fill=tag_col)
        draw.text((x1 - 16 - tag_w + 11, y0 + 27), tag, font=f_tag, fill="#FFFFFF")

        max_title_w = (x1 - 16 - tag_w - 14) - (x0 + 94)
        f_st = fit_single_line_font(draw, step["title"], max_title_w, start_size=23, min_size=17, bold=True)
        draw.text((x0 + 94, y0 + 24), step["title"], font=f_st, fill=INK_DARK)

        # Layout split inside card
        body_top = y0 + hdr_h + 12
        tip_h = 54
        inst_h = (206 if rows == 3 else 252)
        stage_h = card_h - hdr_h - inst_h - 24

        # --- LEFT: CLASSIC LEGO GREY PARTS INVENTORY CALLOUT BOX ---
        px0 = x0 + 16
        py0 = body_top
        px1 = x0 + 308
        py1 = body_top + stage_h
        draw.rounded_rectangle([px0, py0, px1, py1], radius=14, fill=PARTS_BG, outline=PARTS_BORDER, width=2)
        draw.rounded_rectangle([px0, py0, px1, py0 + 34], radius=14, fill="#D9E4EF")
        draw.rectangle([px0, py0 + 20, px1, py0 + 34], fill="#D9E4EF")
        draw.text((px0 + 12, py0 + 8), "PARTS FOR THIS STEP", font=get_font(15, bold=True), fill=INK_DARK)

        cur_y = py0 + 42
        f_qty = get_font(15, bold=True, mono=True)
        f_part = get_font(15, bold=False)
        for qty, pname, col_key in step["parts"]:
            if cur_y > py1 - 26:
                break
            sc = SWATCH.get(col_key, "#64748B")
            draw.ellipse([px0 + 10, cur_y + 4, px0 + 24, cur_y + 18], fill=sc, outline="#334155", width=1)
            qtxt = f"[{qty}]"
            qbb = draw.textbbox((0, 0), qtxt, font=f_qty)
            qw = qbb[2] - qbb[0] + 9
            draw.rounded_rectangle([px0 + 30, cur_y, px0 + 30 + qw, cur_y + 22], radius=6, fill="#FFFFFF", outline="#94A3B8", width=1)
            draw.text((px0 + 34, cur_y + 2), qtxt, font=f_qty, fill=LEGO_BLUE)
            tx = px0 + 36 + qw
            lines = wrap_text(draw, pname, f_part, px1 - tx - 10)
            for li, ln in enumerate(lines[:2]):
                draw.text((tx, cur_y + 2 + li * 18), ln, font=f_part, fill=INK_BODY)
            cur_y += max(27, len(lines[:2]) * 18 + 10)

        # --- RIGHT: 3D OPENSCAD EXPLODED / PROGRESSIVE RENDER STAGE ---
        sx0 = px1 + 14
        sy0 = body_top
        sx1 = x1 - 16
        sy1 = body_top + stage_h
        sw = sx1 - sx0
        sh = sy1 - sy0
        draw.rounded_rectangle([sx0, sy0, sx1, sy1], radius=14, fill="#FFFFFF", outline="#CBD5E1", width=2)

        img_src = step["image"]
        if not os.path.isabs(img_src):
            cand1 = os.path.join(STEP_CACHE, img_src)
            cand2 = os.path.join(RENDERS_DIR, img_src)
            img_src = cand1 if os.path.exists(cand1) else cand2

        if os.path.exists(img_src):
            src_im = crop_studio_image(img_src, pad_frac=0.04)
            avail_w = sw - 20
            avail_h = sh - 24
            scale = min(avail_w / src_im.width, avail_h / src_im.height)
            nw = max(1, int(src_im.width * scale))
            nh = max(1, int(src_im.height * scale))
            resized = src_im.resize((nw, nh), Image.Resampling.LANCZOS)
            ox = sx0 + (sw - nw) // 2
            oy = sy0 + (sh - nh) // 2
            img.paste(resized, (ox, oy))

        # Overlay directional orange/green snap-fit & wiring arrows
        for arr in step.get("arrows", []):
            ax1 = sx0 + int(arr[0] * sw)
            ay1 = sy0 + int(arr[1] * sh)
            ax2 = sx0 + int(arr[2] * sw)
            ay2 = sy0 + int(arr[3] * sh)
            acol = arr[4]
            albl = arr[5] if len(arr) > 5 else None
            lpos = arr[6] if len(arr) > 6 else "top"
            draw_arrow(draw, ax1, ay1, ax2, ay2, color=acol, width=5, head_len=15, label=albl, label_pos=lpos)

        # Stage callout badge anchored cleanly at BOTTOM-LEFT of stage (never collides with top arrows!)
        if step.get("stage_badge"):
            sb_txt, sb_col = step["stage_badge"]
            draw_callout_pill(draw, sx0 + 10, sy1 - 36, sb_txt, sb_col)

        # --- BOTTOM: NUMBERED MINI-STEPS & AUTO-WRAPPED PRO-TIP / WIRING BAR ---
        iy = sy1 + 10
        f_inst = get_font(16, bold=False) if rows == 3 else get_font(19, bold=False)
        line_h = 20 if rows == 3 else 24
        for bi, bullet in enumerate(step["bullets"], 1):
            draw.ellipse([x0 + 18, iy + 1, x0 + 39, iy + 22], fill=accent)
            draw.text((x0 + 24, iy + 2), str(bi), font=get_font(14, bold=True), fill="#FFFFFF")
            blines = wrap_text(draw, bullet, f_inst, (x1 - 20) - (x0 + 47))
            for li, bln in enumerate(blines[:2]):
                draw.text((x0 + 47, iy + li * line_h), bln, font=f_inst, fill=INK_BODY)
            iy += len(blines[:2]) * line_h + (5 if rows == 3 else 9)

        # Bottom Pro-Tip / Wire-Routing Callout Box (auto-wraps cleanly up to 2 lines!)
        tip_is_wire = step.get("tip_type") == "wire"
        t_bg = WIRE_BG if tip_is_wire else TIP_BG
        t_bd = WIRE_BORDER if tip_is_wire else TIP_BORDER
        t_tx = WIRE_TEXT if tip_is_wire else TIP_TEXT
        t_lbl = "WIRING / LED:" if tip_is_wire else "PRO TIP:"
        ty0 = y1 - tip_h - 10
        ty1 = y1 - 10
        draw.rounded_rectangle([x0 + 16, ty0, x1 - 16, ty1], radius=10, fill=t_bg, outline=t_bd, width=2)
        f_tl = get_font(14, bold=True)
        f_tb = get_font(14, bold=False)
        lw = draw.textbbox((0, 0), t_lbl, font=f_tl)[2]
        avail_tw = (x1 - 28) - (x0 + 34 + lw)
        tlines = wrap_text(draw, step["tip"], f_tb, avail_tw)
        if len(tlines) == 1:
            draw.text((x0 + 26, ty0 + 18), t_lbl, font=f_tl, fill=t_bd)
            draw.text((x0 + 34 + lw, ty0 + 18), tlines[0], font=f_tb, fill=t_tx)
        else:
            draw.text((x0 + 26, ty0 + 8), t_lbl, font=f_tl, fill=t_bd)
            for li, tln in enumerate(tlines[:2]):
                draw.text((x0 + 34 + lw, ty0 + 8 + li * 19), tln, font=f_tb, fill=t_tx)

    # --- 3. BOTTOM LEGO PAGE FOOTER (y = 2328 .. 2400) ---
    draw.line([(42, 2332), (W - 42, 2332)], fill="#C5D6E8", width=2)
    f_ft = get_font(18, bold=False)
    f_ftb = get_font(20, bold=True)
    draw.text((44, 2348), f"MBTA Train Diorama (1:87 HO)  •  {title}  •  Prusa MINI+ Zero-Support Build", font=f_ft, fill=INK_MUTED)
    pg_str = f"PAGE {booklet_num}"
    pgbb = draw.textbbox((0, 0), pg_str, font=f_ftb)
    pgw = pgbb[2] - pgbb[0] + 34
    draw.rounded_rectangle([W - 44 - pgw, 2342, W - 44, 2382], radius=12, fill=LEGO_BLUE)
    draw.text((W - 44 - pgw + 17, 2350), pg_str, font=f_ftb, fill="#FFFFFF")

    stem = manual_spec["stem"]
    png_path = os.path.join(OUT_DIR, f"{stem}.png")
    pdf_path = os.path.join(OUT_DIR, f"{stem}.pdf")
    img.save(png_path, "PNG", optimize=True)
    img.convert("RGB").save(pdf_path, "PDF", resolution=150.0)
    print(f"  Saved {os.path.relpath(png_path, ROOT)} + .pdf")
    return png_path, pdf_path


# -----------------------------------------------------------------------------
# Complete Specifications for All 9 Manuals (01 through 09)
# -----------------------------------------------------------------------------
MANUALS = [
    # 01 GREEN LINE TRAIN #3656
    {
        "num": "01",
        "stem": "01_Green_Line_3656_LEGO_Manual",
        "title": "MBTA GREEN LINE TYPE 7 (#3656)",
        "subtitle": "Motorized Auto-Shuttle Trolley  •  Click-Together 4-Color Shells  •  QT Py + GW1812-N20 Worm Drive",
        "accent": "#00843D",
        "badges": [("FILAMENT", "~65 g PLA"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "BUILD ALL 3 HO BOGIES & WORM MOTOR", "tag": "DRIVETRAIN",
                "image": "gl_step1.png",
                "parts": [
                    ("1x", "bogie_powered_L + R", "black"),
                    ("2x", "bogie_trailing_x2", "black"),
                    ("2x", "drive_wheel_x2 + O-rings", "black"),
                    ("10x", "idler_wheel + 5x Ø2×25 pins", "black"),
                    ("1x", "GW1812-N20 Worm Motor", "elec"),
                ],
                "arrows": [(0.62, 0.25, 0.62, 0.44, ARROW_ORANGE, "CLAMP N20"), (0.85, 0.60, 0.72, 0.56, ARROW_GREEN, "PRESS WHEELS")],
                "bullets": [
                    "Stretch 8×1.5mm silicone O-rings into both drive wheel grooves.",
                    "Clamp GW1812-N20 lengthwise between bogie_powered_L & R (2x M2.5 screws); press drive wheels onto dual Ø3mm D-shafts.",
                    "Press 5x Ø2×25mm steel pins + 10x idler wheels into rear powered hole & both trailing bogies (flanges facing INWARD!).",
                ],
                "tip": "Spin-test all 12 wheels on track now — they must roll freely before chassis mounting!",
            },
            {
                "num": 2, "title": "LINK CHASSIS A + B & BELLOWS", "tag": "SNAP-FIT",
                "image": "gl_step2.png",
                "parts": [
                    ("1x", "chassis_car_a (LiPo/Reed)", "black"),
                    ("1x", "chassis_car_b (QT Py/Bell)", "black"),
                    ("1x", "articulation_bellows", "black"),
                    ("3x", "M3×12mm Kingpin Screws", "silver"),
                    ("3x", "M3 Nuts / Washers", "silver"),
                ],
                "arrows": [(0.50, 0.16, 0.50, 0.36, ARROW_ORANGE, "DROP BELLOWS"), (0.50, 0.78, 0.50, 0.58, ARROW_GREEN, "M3 KINGPIN")],
                "bullets": [
                    "Bolt Front Powered Bogie under Car A pivot arch with M3×12mm screw — back off 1/4 turn so it swivels freely!",
                    "Stack Center Jacobs Bogie + Car A tongue + Car B tongue + articulation_bellows with one M3×12mm kingpin.",
                    "Mount Rear Trailing Bogie under Car B (leave 1/4-turn play) and push-roll the bare train on track.",
                ],
                "tip": "Never over-tighten kingpins! 1/4-turn play lets #3656 glide smoothly over every track joint.",
            },
            {
                "num": 3, "title": "DROP IN ELECTRONICS & OPTIONAL BELL", "tag": "WIRING",
                "image": "gl_step3.png",
                "stage_badge": ("ALL < 19mm HIGH", ARROW_BLUE),
                "parts": [
                    ("1x", "QT Py #4600 + Charger BFF", "elec"),
                    ("1x", "DRV8833 #3297 H-Bridge", "elec"),
                    ("1x", "Slim 3.7V 400mAh LiPo", "silver"),
                    ("1x", "14mm Glass Reed (A1/GND)", "amber"),
                    ("Opt", "Brass Bell + #2776 Solenoid", "brass"),
                ],
                "arrows": [(0.26, 0.28, 0.36, 0.44, ARROW_BLUE, "QT PY + DRV"), (0.72, 0.25, 0.65, 0.44, ARROW_ORANGE, "400mAh LiPo")],
                "bullets": [
                    "Car A: Seat #3898 slim LiPo flat on floor; tuck 14mm reed switch into Car A recessed belly channel (dot of hot glue).",
                    "Car B: Seat stacked QT Py + Charger BFF over belly USB-C hatch, DRV8833 in mid bay, and optional brass bell mount in rear.",
                    "Route flexible 28 AWG silicone wires through hollow bellows; flip BFF switch ON and test shuttle auto-reverse!",
                ],
                "tip_type": "wire",
                "tip": "QT Py A2/A3->DRV8833 AIN1/2, SLP->3V, A1->Reed, TX/RX->Directional LEDs (220Ω), MOSI->Bell MOSFET.",
            },
            {
                "num": 4, "title": "GREEN LOWER, LASER GLASS & WHITE UPPER", "tag": "ELMER'S GLUE",
                "image": "gl_step4.png",
                "stage_badge": ("NO CA GLUE ON ACRYLIC!", "#DC2626"),
                "parts": [
                    ("1x", "body_green_car_a + car_b", "green"),
                    ("2x", "body_white_upper_x2", "white"),
                    ("2x", "bumper_dark_gray_x2", "black"),
                    ("4x", "1.5mm Smoked Acrylic Strips", "acrylic"),
                    ("8x", "3mm White + 1.8mm Red LEDs", "amber"),
                ],
                "arrows": [(0.52, 0.16, 0.52, 0.34, ARROW_ORANGE, "CLICK DOWN"), (0.78, 0.52, 0.62, 0.52, ARROW_GREEN, "SLIDE GLASS")],
                "bullets": [
                    "Press 3mm warm-white headlights into lower nose pods & 1.8mm red markers into upper pods; snap in dark bumpers.",
                    "Rest laser-cut 1.5mm smoked acrylic side strips (94.9×9.2mm) & windshields inside white upper ledges (tiny dot of Elmer's!).",
                    "Click White Upper cleanly onto Green Lower for both Car A and Car B; verify zero wire pinching.",
                ],
                "tip": "Use PVA/Elmer's white glue (never CA super glue) near smoked acrylic windows so they stay crystal clear!",
            },
            {
                "num": 5, "title": "SILVER ROOFS, SIGNS & Z-PANTOGRAPH", "tag": "SNAP-FIT",
                "image": "gl_step5.png",
                "stage_badge": ("DO NOT GLUE ROOFS!", ARROW_GREEN),
                "parts": [
                    ("1x", "roof_silver_car_a + car_b", "silver"),
                    ("2x", "sign_bezel + roof_panel_x2", "black"),
                    ("1x", "pantograph_z_arm + shoe", "black"),
                    ("4x", "mirror_dark_gray_x4 (opt)", "black"),
                    ("4x", "3mm Warm Cabin LEDs", "amber"),
                ],
                "arrows": [(0.48, 0.14, 0.48, 0.30, ARROW_ORANGE, "SNAP ROOF"), (0.76, 0.18, 0.64, 0.28, ARROW_GREEN, "GLUE PANTO")],
                "bullets": [
                    "Tuck 2x warm-white cabin LEDs (3V via 220Ω) inside each roof; slide 20lb paper 'D RESERVOIR' / 'D FENWAY' behind bezels.",
                    "Glue pantograph_z_arm + pantograph_shoe onto Car A roof socket; snap dark roof louver panels on Car A & B.",
                    "Fasten body shells to chassis with M2.5×8mm underside screws, then click Silver Roofs on by hand (removable!).",
                ],
                "tip": "Keep both Silver Roofs friction-fit (un-glued) for effortless battery & LED service anytime!",
            },
            {
                "num": 6, "title": "DECALS, HOLIDAY WREATH & LAUNCH!", "tag": "FINAL TOUCH",
                "image": "08_train_decorated_cad.png",
                "parts": [
                    ("1x", "christmas_wreath_green", "green"),
                    ("1x", "christmas_wreath_bow_red", "red"),
                    ("1x", "Green Line 300-DPI Decals", "white"),
                    ("1x", "USB-C Cable (Charging)", "elec"),
                ],
                "arrows": [(0.74, 0.48, 0.65, 0.54, ARROW_GREEN, "WREATH + BOW"), (0.42, 0.62, 0.46, 0.56, ARROW_ORANGE, "'T' & 3656")],
                "bullets": [
                    "Print mbta_green_line_decal_sheet_300dpi.png at 100% scale (check 50.0mm bar!); apply 'T' roundels & '3656' numbers.",
                    "Color tiny bow red (or use Red PLA), glue onto green wreath, and mount onto Car A nose with museum putty or CA gel.",
                    "Charge via Car B belly USB-C hatch, copy firmware/green_line_shuttle/code.py to CIRCUITPY, flip ON & enjoy!",
                ],
                "tip_type": "wire",
                "tip": "Edit CRUISE_SPEED (0.58) or BELL_ENABLED in CIRCUITPY/code.py anytime via USB-C — zero IDE needed!",
            },
        ],
    },

    # 02 RED LINE TRAIN #1900
    {
        "num": "02",
        "stem": "02_Red_Line_Train_LEGO_Manual",
        "title": "MBTA RED LINE SUBWAY CAR (#1900)",
        "subtitle": "1:87 HO 4-Color Click-Together Heavy-Rail Car  •  Static Push OR Motorized Longfellow Climber",
        "accent": "#DA291C",
        "badges": [("FILAMENT", "~61 g PLA"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "ASSEMBLE 2 HO BOGIES (STATIC OR N20)", "tag": "DRIVETRAIN",
                "image": "rl_step1.png",
                "parts": [
                    ("2x", "bogie_trailing (from 01)", "black"),
                    ("Opt", "bogie_powered L+R + N20", "elec"),
                    ("8x", "idler_wheel (or 6 + 2 drive)", "black"),
                    ("4x", "Ø2×25mm Steel Dowel Pins", "silver"),
                    ("Opt", "2x 8×1.5mm O-Rings", "black"),
                ],
                "arrows": [(0.62, 0.25, 0.62, 0.44, ARROW_ORANGE, "CLAMP N20"), (0.30, 0.28, 0.30, 0.46, ARROW_GREEN, "TRAILING")],
                "bullets": [
                    "Static Push Build ($0 electronics): Print 2x bogie_trailing_x2 + 8x idler_wheel_x10 + 4x Ø2×25mm pins.",
                    "Motorized Longfellow Climber: Build 1x powered bogie w/ GW1812-N20 worm motor + silicone O-ring tires + 1x trailing bogie.",
                    "Verify all 8 wheel flanges face INWARD and spin smoothly on HO track before attaching to chassis.",
                ],
                "tip": "Worm gear + silicone O-rings climb Longfellow Bridge's 7.9% grade with 4x traction margin & zero coasting!",
            },
            {
                "num": 2, "title": "INTERLOCK CHASSIS HALVES A & B", "tag": "SNAP-FIT",
                "image": "rl_step2.png",
                "parts": [
                    ("1x", "red_line_chassis_a", "black"),
                    ("1x", "red_line_chassis_b", "black"),
                    ("1x", "M3×8mm Center Join Bolt", "silver"),
                    ("2x", "M3×12mm Bogie Kingpins", "silver"),
                    ("Opt", "QT Py + DRV8833 + LiPo", "elec"),
                ],
                "arrows": [(0.40, 0.32, 0.48, 0.44, ARROW_ORANGE, "SLIDE TAB"), (0.62, 0.32, 0.54, 0.44, ARROW_ORANGE, "LOCK M3")],
                "bullets": [
                    "Slide red_line_chassis_a's center interlocking tab straight into red_line_chassis_b's pocket; lock with 1x M3×8mm bolt.",
                    "Attach front & rear bogies at X = ±66 mm with M3×12mm kingpins (back off 1/4 turn for smooth curves & ramp crests).",
                    "If motorized, seat #3898 slim LiPo in Half A and stacked QT Py + Charger BFF + DRV8833 in Half B (same as #3656!).",
                ],
                "tip_type": "wire",
                "tip": "Motorized Red Line uses the EXACT same QT Py pinout & firmware/green_line_shuttle/code.py as Green Line #3656!",
            },
            {
                "num": 3, "title": "STACK SILVER SKIRT, RED STRIPE & WINDOWS", "tag": "CLICK STACK",
                "image": "rl_step3.png",
                "parts": [
                    ("2x", "red_line_lower_silver_x2", "silver"),
                    ("2x", "red_line_stripe_red_x2", "red"),
                    ("2x", "red_line_upper_black_x2", "black"),
                    ("1x", "CA Gel Glue (tiny dabs)", "amber"),
                ],
                "arrows": [(0.52, 0.14, 0.52, 0.30, ARROW_ORANGE, "CLICK BLACK"), (0.52, 0.40, 0.52, 0.55, ARROW_ORANGE, "CLICK RED")],
                "bullets": [
                    "Repeat for BOTH car halves: seat the bold MBTA Red stripe onto the corrugated stainless-steel silver lower skirt.",
                    "Click the Matte Black 3-door wrap-around window band down into the integrated registration lip on the Red stripe.",
                    "Tack the interior seam corners with tiny dots of CA gel glue (keep exterior flutes & embossed 'T' roundels clean!).",
                ],
                "tip": "Zero painting required! The 4-color horizontal split hides layer seams cleanly along real MBTA stripe lines.",
            },
            {
                "num": 4, "title": "INSERT LASER GLAZING & CABIN LEDs", "tag": "ELMER'S GLUE",
                "image": "rl_step4.png",
                "stage_badge": ("NO CA GLUE ON ACRYLIC!", "#DC2626"),
                "parts": [
                    ("4x", "red_line_diffuser_white_x4", "white"),
                    ("OR", "1.5mm Laser Acrylic Strips", "acrylic"),
                    ("4x", "3mm Warm-White Cabin LEDs", "amber"),
                    ("4x", "3mm White/Red End LEDs", "red"),
                ],
                "arrows": [(0.74, 0.58, 0.60, 0.52, ARROW_GREEN, "SLIDE STRIPS"), (0.48, 0.22, 0.48, 0.36, ARROW_BLUE, "WARM LEDs")],
                "bullets": [
                    "Slip laser-cut 1.5mm clear/frosted acrylic side strips (96.0×9.2mm) OR printed white diffusers behind window cutouts.",
                    "Install cab front (10.6×8.2mm) and end-door (7.6×8.2mm) acrylic glazing using tiny corner dots of PVA white glue.",
                    "If lit, press headlight/taillight LEDs into nose pods and tape 2x warm-white cabin LEDs (via 220Ω) inside each half.",
                ],
                "tip": "Printed white diffusers (0.5mm thin) give a cozy frosted winter glow even without a laser cutter!",
            },
            {
                "num": 5, "title": "SNAP SILVER ROOFS & MATE CAR HALVES", "tag": "SNAP-FIT",
                "image": "rl_step5.png",
                "stage_badge": ("ROOFS STAY REMOVABLE", ARROW_GREEN),
                "parts": [
                    ("2x", "red_line_roof_silver_x2", "silver"),
                    ("2x", "red_line_bumper_black_x2", "black"),
                    ("4x", "M2.5×8mm Body Screws", "silver"),
                ],
                "arrows": [(0.34, 0.16, 0.34, 0.32, ARROW_ORANGE, "SNAP ROOFS"), (0.50, 0.64, 0.45, 0.54, ARROW_GREEN, "MEET AT DOOR")],
                "bullets": [
                    "Join both assembled body halves cleanly at the center subway door seam and align onto the chassis deck.",
                    "Fasten both halves to the chassis from underneath using M2.5×8mm screws; snap red_line_bumper_black_x2 into both noses.",
                    "Slide backlit paper 'ALEWIFE' & 'ASHMONT' signs behind the end brows, then snap both Silver Arched Roofs on!",
                ],
                "tip": "Keep the silver roofs snap-fit (un-glued) so you can pop them off anytime for battery or LED access.",
            },
            {
                "num": 6, "title": "APPLY #1900 DECALS & ROLL ON LONGFELLOW!", "tag": "FINAL TOUCH",
                "image": "12_red_line_assembled_iso.png",
                "parts": [
                    ("1x", "Red Line 300-DPI Decals", "red"),
                    ("1x", "Hobby Knife + Tweezers", "silver"),
                    ("1x", "Completed #1900 Car!", "red"),
                ],
                "arrows": [(0.52, 0.54, 0.56, 0.48, ARROW_GREEN, "'T' & #1900"), (0.76, 0.30, 0.68, 0.36, ARROW_ORANGE, "ALEWIFE SIGN")],
                "bullets": [
                    "Print mbta_red_line_decal_sheet_300dpi.png at 100% scale (verify 50.0mm calibration bar!).",
                    "Apply crisp MBTA 'T' roundels onto the red beltline medallions, '#1900' fleet numbers, and end door stripes.",
                    "Place #1900 on Longfellow Bridge (Booklet 08) or D-Branch HO track — 100% track-gauge compatible with #3656!",
                ],
                "tip": "Pair with Booklet 08 (4-Pylon Longfellow Bridge) for an iconic Charles/MGH <-> Kendall/MIT Charles River scene!",
            },
        ],
    },

    # 03 BC SHUTTLE BUS
    {
        "num": "03",
        "stem": "03_BC_Shuttle_Bus_LEGO_Manual",
        "title": "BOSTON COLLEGE ('BC SHUTTLE') BUS",
        "subtitle": "1:87 HO 40-ft Gillig Low-Floor Transit Coach  •  5-Part Click Stack + 5V Diorama Glow",
        "accent": "#8A100B",
        "badges": [("FILAMENT", "~41 g PLA"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "PREP BLACK CHASSIS & 5V LED WIRE PORT", "tag": "LED READY",
                "image": "bc_step1.png",
                "stage_badge": ("Ø5.8mm FLOOR PORT", ARROW_BLUE),
                "parts": [
                    ("1x", "bc_bus_chassis_black.stl", "black"),
                    ("Opt", "5V Warm-White LED (2–3x)", "amber"),
                    ("Opt", "28 AWG Wire / Fairy LED", "elec"),
                ],
                "arrows": [(0.50, 0.25, 0.50, 0.44, ARROW_BLUE, "5V LED STRIP"), (0.78, 0.60, 0.70, 0.56, ARROW_GREEN, "BIKE RACK")],
                "bullets": [
                    "Inspect all 4 integrated deep-dish tires (wide rear duals!) and the slim front bike rack — zero assembly needed on chassis.",
                    "For glowing cabin windows, thread 2–3 LEDs from your 5V USB fairy string (or 5mm COB strip) up through the Ø5.8mm belly port.",
                    "Tape the LED strip flat down the center floor spine facing UPWARD so light spreads evenly through the entire cabin.",
                ],
                "tip_type": "wire",
                "tip": "The Ø5.8mm chassis port aligns directly over Reservoir Busway's Ø7.0mm vertical chimney for zero visible wires!",
            },
            {
                "num": 2, "title": "CLICK WHITE SKIRT & BC MAROON STRIPE", "tag": "CLICK STACK",
                "image": "bc_step2.png",
                "parts": [
                    ("1x", "bc_bus_lower_white.stl", "white"),
                    ("1x", "bc_bus_stripe_maroon.stl", "maroon"),
                    ("1x", "CA Gel (tiny inner dabs)", "amber"),
                ],
                "arrows": [(0.50, 0.14, 0.50, 0.28, ARROW_ORANGE, "BC MAROON"), (0.50, 0.40, 0.50, 0.54, ARROW_ORANGE, "WHITE SKIRT")],
                "bullets": [
                    "Align the front headlight nose (+X) of bc_bus_lower_white with the bike-rack nose of bc_bus_chassis_black and press flat.",
                    "Click bc_bus_stripe_maroon (print in BC Maroon or pooled MBTA Red!) squarely onto the white skirt's recessed lip.",
                    "Check wheel-well arch clearances on all 4 tires, then tack the inner lip corners with tiny dots of CA gel glue.",
                ],
                "tip": "No Maroon spool? Pooled MBTA Red PLA looks crisp & bold right next to Reservoir's brick tunnel wall!",
            },
            {
                "num": 3, "title": "INSERT DIFFUSER / LASER GLASS & WINDOWS", "tag": "GLAZING",
                "image": "bc_step3.png",
                "parts": [
                    ("1x", "bc_bus_diffuser_white.stl", "white"),
                    ("1x", "bc_bus_upper_black.stl", "black"),
                    ("Opt", "1.5mm Laser Smoked Strips", "acrylic"),
                ],
                "arrows": [(0.50, 0.12, 0.50, 0.26, ARROW_ORANGE, "BLACK BAND"), (0.50, 0.36, 0.50, 0.48, ARROW_GREEN, "DIFFUSER")],
                "bullets": [
                    "Drop bc_bus_diffuser_white straight inside the hollow cabin (or tack laser-cut 1.5mm acrylic glazing inside upper_black with PVA).",
                    "Slide a tiny paper strip 'BC SHUTTLE' (from the decal sheet) behind the front destination headsign notch.",
                    "Click bc_bus_upper_black cleanly onto the maroon beltline stripe — check that both side mirrors stay crisp and unbent.",
                ],
                "tip": "The 0.5mm white diffuser makes both side windows AND the amber 'BC SHUTTLE' front sign glow warmly at night!",
            },
            {
                "num": 4, "title": "SNAP CROWNED ROOF, DECALS & BUS STOP!", "tag": "FINAL TOUCH",
                "image": "bc_step4.png",
                "parts": [
                    ("1x", "bc_bus_roof_white.stl", "white"),
                    ("1x", "bc_bus_stop_sign.stl", "maroon"),
                    ("1x", "BC Bus 300-DPI Decals", "white"),
                ],
                "arrows": [(0.45, 0.14, 0.45, 0.28, ARROW_ORANGE, "SNAP ROOF"), (0.84, 0.44, 0.80, 0.56, ARROW_GREEN, "STOP SIGN")],
                "bullets": [
                    "Click bc_bus_roof_white (with Thermo King HVAC pod & escape hatches) onto the black window band — leave un-glued for LED access!",
                    "Apply 'BOSTON COLLEGE • EAGLE TRANSIT' maroon/gold flank stripes & 'BC SHUTTLE / 51·86' plaque from bc_bus_and_d_branch_decals_300dpi.png.",
                    "Park angled +10° atop Reservoir's curved rooftop bus loop right beside the snapped-in bc_bus_stop_sign!",
                ],
                "tip": "Leave the white roof friction-fit so you can swap or adjust interior 5V LEDs anytime in 5 seconds!",
            },
        ],
    },

    # 04 MBTA YELLOW BUS #2085
    {
        "num": "04",
        "stem": "04_MBTA_Yellow_Bus_2085_LEGO_Manual",
        "title": "MBTA YELLOW XCELSIOR BUS (#2085)",
        "subtitle": "1:87 HO New Flyer Xcelsior XDE40 Hybrid (Route 47)  •  Parks Atop Fenway Park Drive Bridge",
        "accent": "#D99B00",
        "badges": [("FILAMENT", "~43 g PLA"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "PREP XCELSIOR CHASSIS & 5V LED PORT", "tag": "LED READY",
                "image": "yb_step1.png",
                "stage_badge": ("BRIDGE LED PASS-THRU", ARROW_BLUE),
                "parts": [
                    ("1x", "mbta_bus_chassis_black.stl", "black"),
                    ("Opt", "5V Warm-White LED Strip", "amber"),
                    ("Opt", "28 AWG Silicone Wire", "elec"),
                ],
                "arrows": [(0.50, 0.25, 0.50, 0.44, ARROW_BLUE, "5V LED STRIP"), (0.78, 0.58, 0.70, 0.54, ARROW_GREEN, "BIKE RACK")],
                "bullets": [
                    "Check the notched Xcelsior chassis pan, 4 deep-dish transit tires, and Sportworks 2-bike front rack — prints in 1 piece!",
                    "For nighttime illumination on Fenway Bridge, feed a 5V warm-white fairy LED loop or short COB strip up through the floor port.",
                    "Secure the LEDs flat along the chassis center spine so light shines evenly out the panoramic windows & destination sign.",
                ],
                "tip_type": "wire",
                "tip": "Route the bus LED pigtail straight through the matching pass-through slot in fenway_bridge_deck.stl!",
            },
            {
                "num": 2, "title": "CLICK WHITE SKIRT & MBTA YELLOW WRAP", "tag": "CLICK STACK",
                "image": "yb_step2.png",
                "parts": [
                    ("1x", "mbta_bus_lower_white.stl", "white"),
                    ("1x", "mbta_bus_stripe_yellow.stl", "yellow"),
                    ("1x", "CA Gel (tiny inner dabs)", "amber"),
                ],
                "arrows": [(0.50, 0.14, 0.50, 0.28, ARROW_ORANGE, "MBTA YELLOW"), (0.50, 0.40, 0.50, 0.54, ARROW_ORANGE, "WHITE SKIRT")],
                "bullets": [
                    "Match the rounded aerodynamic front nose (+X) of mbta_bus_lower_white to the chassis bike rack end and press down.",
                    "Click mbta_bus_stripe_yellow (with slanted Xcelsior headlight pockets & embossed front 'T' boss!) onto the white skirt lip.",
                    "Optionally touch a tiny dot of silver/white paint pen into the slanted headlight pockets for crisp daytime realism.",
                ],
                "tip": "Classic MBTA Bus Yellow (#FFC72C — eSUN/Overture Yellow PLA) pops dramatically against Fenway's sage-green bridge!",
            },
            {
                "num": 3, "title": "INSERT DIFFUSER / LASER GLASS & WINDOWS", "tag": "GLAZING",
                "image": "yb_step3.png",
                "parts": [
                    ("1x", "mbta_bus_diffuser_white.stl", "white"),
                    ("1x", "mbta_bus_upper_black.stl", "black"),
                    ("Opt", "1.5mm Laser Smoked Strips", "acrylic"),
                ],
                "arrows": [(0.50, 0.12, 0.50, 0.26, ARROW_ORANGE, "XCELSIOR BAND"), (0.50, 0.36, 0.50, 0.48, ARROW_GREEN, "DIFFUSER")],
                "bullets": [
                    "Seat mbta_bus_diffuser_white inside the body (OR glue laser-cut 1.5mm side strips 124×10.4mm + split windshields w/ PVA!).",
                    "Slip a cut paper '47 CENTRAL SQ' amber headsign strip cleanly behind the front destination bezel.",
                    "Click mbta_bus_upper_black straight down onto the yellow wrap's registration lip until flush all around.",
                ],
                "tip": "Never use CA super glue near laser-cut smoked acrylic — a tiny dab of Elmer's white glue keeps glazing crystal clear!",
            },
            {
                "num": 4, "title": "SNAP HYBRID ROOF, #2085 DECALS & PARK!", "tag": "FINAL TOUCH",
                "image": "yb_step4.png",
                "parts": [
                    ("1x", "mbta_bus_roof_white.stl", "white"),
                    ("1x", "MBTA 'T' + 2085 Decals", "yellow"),
                    ("1x", "Black/Blue Pinstripe (opt)", "black"),
                ],
                "arrows": [(0.48, 0.14, 0.48, 0.28, ARROW_ORANGE, "HYBRID ROOF"), (0.72, 0.52, 0.62, 0.54, ARROW_GREEN, "'T' & 2085")],
                "bullets": [
                    "Snap mbta_bus_roof_white (featuring the sculpted full-length XDE40 hybrid battery shroud) cleanly onto the window band.",
                    "Apply MBTA '(T)' roundels on nose & flanks plus '#2085' on the white upper frieze (optional fine black/blue hairline stripes).",
                    "Park #2085 directly atop Fenway's Park Drive Overpass Bridge (Booklet 07) crossing right over Green Line #3656!",
                ],
                "tip": "Leave the white XDE40 hybrid roof friction-fit (un-glued) so you can access interior LEDs anytime!",
            },
        ],
    },

    # 05 RESERVOIR STATION & BUSWAY
    {
        "num": "05",
        "stem": "05_Reservoir_Station_Busway_LEGO_Manual",
        "title": "RESERVOIR STATION & ROOFTOP BUSWAY",
        "subtitle": "West Credenza Bookend  •  Brick Tunnel Cave + Curved Rooftop Bus Loop + Plaza Shelter & Stairs",
        "accent": "#8C4A3E",
        "badges": [("FILAMENT", "~263 g PLA"), ("LAYER", "0.20 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "SET BRICK TUNNEL CAVE & WING PIER", "tag": "TRACK #1",
                "image": "res_step1.png",
                "parts": [
                    ("1x", "station_reservoir_tunnel_cave", "brick"),
                    ("1x", "station_reservoir_brick_wing_pier", "brick"),
                    ("2x", "HO Track #1–#2 + Bumper", "black"),
                ],
                "arrows": [(0.74, 0.50, 0.62, 0.52, ARROW_ORANGE, "MATE PIER"), (0.36, 0.72, 0.44, 0.60, ARROW_GREEN, "CENTER ON TRACK")],
                "bullets": [
                    "Center station_reservoir_tunnel_cave squarely over Track #1 (with Reservoir end bumper tucked safely inside west wall).",
                    "Align station_reservoir_brick_wing_pier flush against the east mouth of the south brick wall (supports the over-track plaza!).",
                    "Verify #3656 rolls cleanly through the 46mm bore with generous 7.6mm clearance on both sides.",
                ],
                "tip": "Print tunnel & wing pier in Terracotta/Brick Red or Marble PLA at 0.20mm / 2 perimeters / 10% gyroid infill!",
            },
            {
                "num": 2, "title": "THREAD 5V TUNNEL & BUSWAY CHIMNEY LEDs", "tag": "WIRING",
                "image": "res_step2.png",
                "stage_badge": ("ZERO VISIBLE WIRES", ARROW_BLUE),
                "parts": [
                    ("1x", "5V Warm-White LED Strip", "amber"),
                    ("1x", "5V USB Power Feed / Bus", "elec"),
                    ("1x", "Electrical Tape (hold-down)", "black"),
                ],
                "arrows": [(0.45, 0.20, 0.45, 0.36, ARROW_BLUE, "BUS CHIMNEY"), (0.68, 0.38, 0.55, 0.44, ARROW_ORANGE, "CEILING STRIP")],
                "bullets": [
                    "Feed 5V USB power in through the west rear cable notch (or Tile 1 baseplate wire slot) along the flat underside chase.",
                    "Thread one LED branch straight UP the Ø7.2mm vertical chimney (emerges directly under the rooftop BC Shuttle Bus!).",
                    "Run a 180mm warm-white 5V COB/fairy strip along the top tunnel ceiling groove so #3656 glows dramatically inside!",
                ],
                "tip_type": "wire",
                "tip": "Test all 5V LEDs lit BEFORE locking the rooftop bus loop deck on top — saves disassembly later!",
            },
            {
                "num": 3, "title": "LOCK CURVED BUS LOOP & PLAZA OVERPASS", "tag": "SNAP-FIT",
                "image": "res_step3.png",
                "parts": [
                    ("1x", "station_reservoir_bus_loop", "black"),
                    ("1x", "station_reservoir_plaza_overpass", "stone"),
                ],
                "arrows": [(0.42, 0.16, 0.42, 0.34, ARROW_ORANGE, "LOCK ON BOSSES"), (0.76, 0.22, 0.68, 0.38, ARROW_GREEN, "FLUSH OVERPASS")],
                "bullets": [
                    "Pass the BC Shuttle Bus LED pigtail up through the matching hole in station_reservoir_bus_loop.",
                    "Lower station_reservoir_bus_loop squarely onto the 4 top registration bosses of the tunnel cave (Z = 52.0mm).",
                    "Seat station_reservoir_plaza_overpass flush onto the brick wing pier & east tunnel lip (creating the over-track plaza & bench!).",
                ],
                "tip": "Paint the curved sidewalk & crosswalk white/concrete (or leave clean dark-asphalt contrast) — zero glue needed!",
            },
            {
                "num": 4, "title": "MATE STEPPED STAIRS & STAIR CANOPY", "tag": "SNAP-FIT",
                "image": "res_step4.png",
                "parts": [
                    ("1x", "station_reservoir_busway_base", "stone"),
                    ("1x", "station_reservoir_stair_canopy", "black"),
                ],
                "arrows": [(0.74, 0.18, 0.68, 0.36, ARROW_ORANGE, "DROP CANOPY"), (0.58, 0.68, 0.64, 0.56, ARROW_GREEN, "BUTT TO TUNNEL")],
                "bullets": [
                    "Slide station_reservoir_busway_base (13 concrete steps + upper landing) flush against the north-east face of the tunnel.",
                    "Lower the open-sided dark slate station_reservoir_stair_canopy cleanly onto the stair post sockets.",
                    "Check that the upper concrete landing sits flush at Z = 58.2mm with the busway plaza & overpass.",
                ],
                "tip": "Stair canopy has slim posts — add a 5mm brim in PrusaSlicer for rock-solid bed adhesion!",
            },
            {
                "num": 5, "title": "GLAZE & SNAP 'T RESERVOIR' SHELTER", "tag": "ELMER'S GLUE",
                "image": "res_step5.png",
                "parts": [
                    ("1x", "station_reservoir_plaza_shelter", "black"),
                    ("7x", "1.5mm Clear Acrylic Panes", "acrylic"),
                    ("1x", "station_reservoir_platform", "stone"),
                ],
                "arrows": [(0.62, 0.14, 0.60, 0.30, ARROW_ORANGE, "SNAP SHELTER"), (0.76, 0.68, 0.68, 0.64, ARROW_GREEN, "PLATFORM")],
                "bullets": [
                    "Tack laser-cut 1.5mm clear acrylic panes (3x back, 3x east, 1x west) inside the barrel-vaulted shelter using PVA white glue.",
                    "Snap station_reservoir_plaza_shelter onto the Z = 58.2mm concrete plaza facing south (-Y open front toward the tracks!).",
                    "Set station_reservoir_platform below grade beside Track #2 (color front tactile edge yellow with a paint pen!).",
                ],
                "tip": "Apply the 'T Reservoir' header plaque & Reservoir platform MBTA system map decal from bc_bus_and_d_branch_decals_300dpi.png!",
            },
            {
                "num": 6, "title": "PLACE BC SHUTTLE BUS & FINAL CHECK!", "tag": "FINAL TOUCH",
                "image": "18_reservoir_portal_and_bc_bus_closeup.png",
                "parts": [
                    ("1x", "Completed BC Shuttle Bus (03)", "maroon"),
                    ("1x", "bc_bus_stop_sign.stl", "maroon"),
                    ("1x", "Reservoir Station Decals", "white"),
                ],
                "arrows": [(0.38, 0.30, 0.46, 0.42, ARROW_GREEN, "PARK +10°"), (0.72, 0.24, 0.64, 0.36, ARROW_ORANGE, "STOP SIGN")],
                "bullets": [
                    "Snap bc_bus_stop_sign into the rooftop curb island socket and apply the 'BC SHUTTLE / 51·86' plaque.",
                    "Connect the rooftop chimney 5V LED into the BC Shuttle Bus belly port and park it angled +10° along the bus loop.",
                    "Run #3656 into the tunnel — verify it stops automatically over Track #1's magnet right beneath the busway!",
                ],
                "tip": "Optional tiny clump foliage or dark brown paint in the SE corner planter bed adds museum-grade Brookline charm!",
            },
        ],
    },

    # 06 LONGWOOD STATION
    {
        "num": "06",
        "stem": "06_Longwood_Station_LEGO_Manual",
        "title": "LONGWOOD STATION & STONE WALL",
        "subtitle": "Center Credenza Mid-Line Stop  •  Glowing Curved Canopy Shelter + Brookline Olmsted Granite Wall",
        "accent": "#00843D",
        "badges": [("FILAMENT", "~34 g PLA"), ("LAYER", "0.20 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "PREP PLATFORM & OLMSTED STONE WALL", "tag": "TRACK #4",
                "image": "lw_step1.png",
                "parts": [
                    ("1x", "station_longwood_platform", "stone"),
                    ("1x", "station_longwood_stone_wall", "stone"),
                    ("1x", "Yellow Paint Pen / Sharpie", "yellow"),
                ],
                "arrows": [(0.52, 0.20, 0.52, 0.36, ARROW_ORANGE, "BACKDROP WALL"), (0.48, 0.72, 0.48, 0.60, ARROW_GREEN, "YELLOW EDGE")],
                "bullets": [
                    "Run a yellow paint pen or yellow Sharpie neatly along the raised 4.2mm front tactile safety strip of station_longwood_platform.",
                    "Position the platform beside Track #4 (aligned cleanly over the Tile 2 baseplate engraved rectangle & 5V wire slot).",
                    "Set station_longwood_stone_wall (Brookline's dressed granite wall + park fence) directly behind the platform at Y = +48mm.",
                ],
                "tip": "Printing both parts in Marble PLA makes the carved ashlar masonry & granite wall look like real Brookline stone!",
            },
            {
                "num": 2, "title": "INSTALL 5V CANOPY LEDs & DIFFUSER", "tag": "WIRING",
                "image": "lw_step2.png",
                "stage_badge": ("HIDDEN COLUMN CHASE", ARROW_BLUE),
                "parts": [
                    ("1x", "station_longwood_shelter", "silver"),
                    ("1x", "shelter_led_diffuser_longwood", "white"),
                    ("1x", "5V Warm-White LED (55mm)", "amber"),
                ],
                "arrows": [(0.52, 0.62, 0.52, 0.44, ARROW_ORANGE, "CLICK DIFFUSER"), (0.76, 0.46, 0.66, 0.52, ARROW_BLUE, "REAR WIRE GROOVE")],
                "bullets": [
                    "Press a 55mm section of 5V warm-white 5mm COB LED strip (or 3–4 fairy LEDs) into the 6.0×2.4mm recessed canopy channel.",
                    "Click shelter_led_diffuser_longwood_white cleanly underneath the LEDs to create a smooth architectural ceiling light bar!",
                    "Tuck the two thin 28 AWG power leads down the 2.2mm rear vertical wire groove built into the back shelter column.",
                ],
                "tip_type": "wire",
                "tip": "Print the 0.7mm white diffuser at 0.15mm layer height / 100% infill so it glows warm & even with zero hotspots!",
            },
            {
                "num": 3, "title": "GLAZE WINDSCREEN & SNAP SHELTER ON", "tag": "SNAP-FIT",
                "image": "lw_step3.png",
                "stage_badge": ("NO CA GLUE ON ACRYLIC!", "#DC2626"),
                "parts": [
                    ("1x", "1.5mm Clear Acrylic (57×17.8)", "acrylic"),
                    ("1x", "LONGWOOD Nameboard Lens", "acrylic"),
                    ("1x", "PVA / Elmer's White Glue", "white"),
                ],
                "arrows": [(0.52, 0.16, 0.52, 0.34, ARROW_ORANGE, "SNAP POSTS"), (0.34, 0.54, 0.46, 0.50, ARROW_GREEN, "SLIP GLASS")],
                "bullets": [
                    "Slip the laser-cut 1.5mm clear acrylic windscreen (57.0×17.8mm, scored vertical mullions!) behind the rear shelter pickets.",
                    "Thread the shelter's 5V LED wires straight down through the platform's Ø4.4mm wire hole into the underside chase.",
                    "Press both shelter posts firmly into the recessed platform sockets until flush — add a tiny dot of CA gel if desired.",
                ],
                "tip": "Use PVA white glue (not super glue) on the clear acrylic windscreen so it stays glass-clear without frosting!",
            },
            {
                "num": 4, "title": "SNAP 'T' LOLLIPOP SIGN & DECALS!", "tag": "FINAL TOUCH",
                "image": "lw_step4.png",
                "parts": [
                    ("1x", "mbta_t_lollipop_sign_x2 (1 of 2)", "white"),
                    ("1x", "LONGWOOD + 'T' Decals", "green"),
                ],
                "arrows": [(0.74, 0.24, 0.72, 0.40, ARROW_ORANGE, "SNAP 'T' SIGN"), (0.48, 0.36, 0.52, 0.44, ARROW_GREEN, "NAMEBOARD")],
                "bullets": [
                    "Apply front & back Ø10.4mm MBTA '(T)' roundel decals onto 1x mbta_t_lollipop_sign_x2 (second sign goes to Fenway!).",
                    "Press the lollipop sign pole cleanly into the square socket on the east end of Longwood platform.",
                    "Apply the 'D Longwood' station nameboard decal onto the shelter header (and optionally cover w/ the laser acrylic lens).",
                ],
                "tip": "With HAS_MID_MAGNET = True in code.py, #3656 pauses 3.2s right beside Longwood's glowing shelter + rings 1x 'DING!'",
            },
        ],
    },

    # 07 FENWAY STATION & BRIDGE
    {
        "num": "07",
        "stem": "07_Fenway_Station_and_Bridge_LEGO_Manual",
        "title": "FENWAY STATION & PARK DRIVE BRIDGE",
        "subtitle": "East Credenza Bookend  •  West Waiting Shelter + Granite Overpass Bridge + SE Switchback Stairs",
        "accent": "#3A6B5C",
        "badges": [("FILAMENT", "~119 g PLA"), ("LAYER", "0.20 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "SET FENWAY PLATFORM & CATENARY GANTRY", "tag": "TRACK #6–7",
                "image": "fw_step1.png",
                "parts": [
                    ("1x", "station_fenway_platform", "stone"),
                    ("1x", "fenway_bridge_catenary_gantry", "black"),
                    ("1x", "Yellow Paint Pen / Sharpie", "yellow"),
                ],
                "arrows": [(0.24, 0.20, 0.24, 0.36, ARROW_ORANGE, "STRADDLE TRACK"), (0.58, 0.66, 0.56, 0.56, ARROW_GREEN, "YELLOW EDGE")],
                "bullets": [
                    "Color the raised tactile edge of station_fenway_platform bright yellow and position beside Tracks #6–#7 (Y = +18mm).",
                    "Stand fenway_bridge_catenary_gantry straddling the track just west of Fenway platform (X = 696mm) — clear of the train!",
                    "Confirm the east half of the 176mm platform extends smoothly toward the Park Drive Bridge zone.",
                ],
                "tip": "Platform sits WEST of Park Drive Bridge & runs underneath the overpass — matching real Boston Fenway geography!",
            },
            {
                "num": 2, "title": "BUILD GLOWING FENWAY SHELTER & 'T' SIGN", "tag": "WIRING",
                "image": "fw_step2.png",
                "parts": [
                    ("1x", "station_fenway_shelter", "silver"),
                    ("1x", "shelter_led_diffuser_fenway", "white"),
                    ("1x", "mbta_t_lollipop_sign_x2 (2 of 2)", "white"),
                    ("1x", "1.5mm Clear Acrylic (61×17.8)", "acrylic"),
                ],
                "arrows": [(0.42, 0.16, 0.42, 0.34, ARROW_ORANGE, "SNAP 3 POSTS"), (0.74, 0.22, 0.72, 0.40, ARROW_GREEN, "'T' LOLLIPOP")],
                "bullets": [
                    "Seat a 60mm 5V warm-white LED strip + shelter_led_diffuser_fenway_white inside the 3-post Fenway shelter canopy.",
                    "Slip laser-cut 1.5mm clear acrylic windscreen (61.0×17.8mm) behind pickets (PVA glue) & route wire down rear column.",
                    "Snap Fenway shelter & 2nd MBTA 'T' lollipop sign into platform sockets; route wire down platform hole into Tile 3 slot.",
                ],
                "tip_type": "wire",
                "tip": "Tie Fenway Shelter LED + Under-Bridge LED + Yellow Bus LED together in parallel under Tile 3's wire slots!",
            },
            {
                "num": 3, "title": "STRADDLE GRANITE PIERS ACROSS TRACK #6", "tag": "ALIGNMENT",
                "image": "fw_step3.png",
                "parts": [
                    ("2x", "fenway_bridge_pier_x2", "stone"),
                ],
                "arrows": [(0.68, 0.66, 0.68, 0.56, ARROW_ORANGE, "FRONT PIER"), (0.68, 0.20, 0.68, 0.32, ARROW_ORANGE, "REAR PIER")],
                "bullets": [
                    "Place 1x fenway_bridge_pier_x2 in front of Track #6 (Y = -44mm) and 1x behind the Fenway platform (Y = +48.5mm).",
                    "Align both piers cleanly inside the Tile 3 laser-engraved pier boxes so the overpass spans squarely over track + platform.",
                    "Orient the rear pier's built-in 4.8mm vertical wire chase facing away from the viewer so front granite stays 100% solid!",
                ],
                "tip": "Print both piers in Marble PLA at 0.20mm / 2 perimeters / 10% gyroid infill — zero supports needed!",
            },
            {
                "num": 4, "title": "ROUTE UNDER-BRIDGE LEDs & LOCK DECK", "tag": "WIRING",
                "image": "fw_step4.png",
                "stage_badge": ("68mm UNDERPASS POCKET", ARROW_BLUE),
                "parts": [
                    ("1x", "fenway_bridge_deck.stl", "sage"),
                    ("1x", "5V Warm-White LED (65mm)", "amber"),
                ],
                "arrows": [(0.52, 0.14, 0.52, 0.30, ARROW_ORANGE, "LOCK DECK"), (0.52, 0.44, 0.52, 0.54, ARROW_BLUE, "UNDERPASS LED")],
                "bullets": [
                    "Press a 65mm warm-white 5V LED strip into the 10.4×68×2.6mm recessed pocket underneath fenway_bridge_deck.",
                    "Route its power lead down the rear pier's 4.8mm vertical wire chase into the under-table 5V LED bus.",
                    "Lower fenway_bridge_deck squarely onto both granite pier seats (print deck in MBTA Green, Sage Gray, or Marble!).",
                ],
                "tip_type": "wire",
                "tip": "Test-roll #3656 underneath the bridge deck — it has 54mm clear headroom (well above #3656's Z-pantograph)!",
            },
            {
                "num": 5, "title": "BUILD SE STAIRCASE & CORRUGATED PANELS", "tag": "LASER + SNAP",
                "image": "fw_step5.png",
                "stage_badge": ("SCORE CORRUGATIONS!", ARROW_ORANGE),
                "parts": [
                    ("1x", "fenway_bridge_stairs.stl", "black"),
                    ("1x", "fenway_stairs_canopy_roof", "silver"),
                    ("3x", "1.5mm Amber Acrylic Panels", "amber"),
                ],
                "arrows": [(0.52, 0.14, 0.52, 0.28, ARROW_ORANGE, "SNAP ROOF"), (0.46, 0.72, 0.46, 0.56, ARROW_GREEN, "AMBER PANELS")],
                "bullets": [
                    "Laser-cut 3x translucent amber/yellowed acrylic panels (South Wrap, East Turnaround, North Trackside w/ 2.2mm scored flutes!).",
                    "Attach panels cleanly onto the outer staircase parapets using small dabs of PVA white glue (keep flutes vertical!).",
                    "Snap fenway_stairs_canopy_roof onto the stair posts and tuck the stair tower snugly against the SE corner of Park Drive Bridge!",
                ],
                "tip": "Add a 5mm brim when printing fenway_bridge_stairs (80.4mm tall) for crisp, warp-free vertical posts!",
            },
            {
                "num": 6, "title": "PARK MBTA BUS #2085 & FINAL LIGHT CHECK!", "tag": "FINAL TOUCH",
                "image": "19_fenway_bridge_and_longwood_closeup.png",
                "parts": [
                    ("1x", "MBTA Yellow Bus #2085 (04)", "yellow"),
                    ("1x", "FENWAY Station Decals", "green"),
                ],
                "arrows": [(0.68, 0.20, 0.66, 0.34, ARROW_ORANGE, "PARK #2085"), (0.28, 0.44, 0.36, 0.50, ARROW_GREEN, "FENWAY SIGN")],
                "bullets": [
                    "Apply the 'D Fenway' station nameboard decal onto the west shelter header & confirm Fenway end bumper sits on Track #7.",
                    "Park Yellow MBTA New Flyer Xcelsior Bus #2085 directly atop Park Drive Bridge (optional 5V wire routed through deck!).",
                    "Power up the 5V USB diorama bus — watch Fenway shelter, Park Drive underpass, and #2085 glow over #3656!",
                ],
                "tip": "Run #3656 across Track #7's magnet — it brakes cleanly under the bridge & west shelter, rings DING-DING, and reverses!",
            },
        ],
    },

    # 08 LONGFELLOW BRIDGE
    {
        "num": "08",
        "stem": "08_Longfellow_Bridge_LEGO_Manual",
        "title": "LONGFELLOW ('SALT-AND-PEPPER') BRIDGE",
        "subtitle": "38.8\" Photo-Calibrated 4-Pylon Charles River Crossing  •  Graded Approach Ramps + Built-In HO Track",
        "accent": "#475569",
        "badges": [("FILAMENT", "~504 g PLA"), ("LAYER", "0.20 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "SLIDE LEFT APPROACH RAMP TOGETHER", "tag": "DOVETAIL",
                "image": "lf_step1.png",
                "parts": [
                    ("1x", "longfellow_ramp_up_lower", "black"),
                    ("1x", "longfellow_ramp_up_upper", "black"),
                    ("Opt", "Baseplate West + East 3mm", "wood"),
                ],
                "arrows": [(0.54, 0.22, 0.54, 0.44, ARROW_ORANGE, "SLIDE VERTICAL")],
                "bullets": [
                    "Optional: Lock the 2 laser-cut 3mm plywood/blue acrylic Charles River baseplate halves (West + East) via their puzzle tab.",
                    "Slide longfellow_ramp_up_upper straight DOWN vertically into longfellow_ramp_up_lower's full-height dovetail seam.",
                    "Run a fingertip across the built-in 16.5mm HO rails at the seam — it self-aligns dead flush with zero stair-step!",
                ],
                "tip": "Every Longfellow piece has a female dovetail on the left (-X) and male dovetail on the right (+X) — foolproof!",
            },
            {
                "num": 2, "title": "SLIDE RIGHT APPROACH RAMP TOGETHER", "tag": "DOVETAIL",
                "image": "lf_step2.png",
                "parts": [
                    ("1x", "longfellow_ramp_down_upper", "black"),
                    ("1x", "longfellow_ramp_down_lower", "black"),
                ],
                "arrows": [(0.46, 0.22, 0.46, 0.44, ARROW_ORANGE, "SLIDE VERTICAL")],
                "bullets": [
                    "Slide longfellow_ramp_down_upper vertically into longfellow_ramp_down_lower via the full-height locking dovetail.",
                    "Verify the 45mm parabolic vertical easement at the Z=0 toe sits flat on your tabletop with zero rocking.",
                    "Optionally press a 6×2mm neodymium magnet under the flat outer ramp toe if running an automated Red Line shuttle!",
                ],
                "tip": "Compact shelf mode? Skip all 4 ramp pieces & snap 2x longfellow_end_abutment_optional_x2 directly to the piers!",
            },
            {
                "num": 3, "title": "MATE LEFT RAMP, PIER 1 & CENTER ARCH", "tag": "CLICK + GLUE",
                "image": "lf_step3.png",
                "parts": [
                    ("1x", "Assembled Left Ramp", "black"),
                    ("1x", "longfellow_bridge_pier (1 of 2)", "stone"),
                    ("1x", "longfellow_bridge_span", "black"),
                ],
                "arrows": [(0.34, 0.48, 0.44, 0.48, ARROW_ORANGE, "SNAP RAMP", "top"), (0.66, 0.52, 0.56, 0.52, ARROW_GREEN, "SNAP ARCH", "bottom")],
                "bullets": [
                    "Align Pier 1 (5-faceted half-octagon granite bastion w/ Boston/Cambridge City Seal & Viking prow) right of the Left Ramp.",
                    "Snap Left Ramp -> Granite Pier 1 -> Center Ribbed Steel Arch Span cleanly via their recessed deck dovetails.",
                    "Add 2 tiny drops of CA gel on the pier/span seams if you want the bridge rigid enough to lift as one unit.",
                ],
                "tip": "Print piers & pylons in Marble PLA at 0.20mm / 2 perimeters / 10% gyroid infill for realistic Boston granite!",
            },
            {
                "num": 4, "title": "LOCK PIER 2 & RIGHT RAMP (38.8\" TOTAL!)", "tag": "SNAP-FIT",
                "image": "lf_step4.png",
                "parts": [
                    ("1x", "longfellow_bridge_pier (2 of 2)", "stone"),
                    ("1x", "Assembled Right Ramp", "black"),
                ],
                "arrows": [(0.36, 0.46, 0.46, 0.46, ARROW_ORANGE, "LOCK PIER 2", "top"), (0.68, 0.52, 0.58, 0.52, ARROW_GREEN, "LOCK RAMP", "bottom")],
                "bullets": [
                    "Snap Granite Pier 2 onto the right (+X) male dovetail of the center steel arch span.",
                    "Snap the assembled Right Ramp onto Pier 2's right dovetail — the complete span measures 986 mm (38.8\" credenza fit!).",
                    "Test-roll your Red Line #1900 (or Green Line #3656!) all the way up, across the center arch, and back down to Z=0.",
                ],
                "tip": "Check that all 4 rail transitions (Ramp->Pier1->Span->Pier2->Ramp) glide smoothly under your fingertip!",
            },
            {
                "num": 5, "title": "DROP ALL 4 SALT-AND-PEPPER PYLONS!", "tag": "DROP-IN",
                "image": "lf_step5.png",
                "stage_badge": ("4x ICONIC TOWERS", ARROW_GREEN),
                "parts": [
                    ("4x", "longfellow_salt_pepper_tower", "stone"),
                ],
                "arrows": [(0.24, 0.14, 0.24, 0.34, ARROW_ORANGE, "DROP IN"), (0.76, 0.14, 0.76, 0.34, ARROW_ORANGE, "DROP IN")],
                "bullets": [
                    "Orient each 99.2mm octagonal granite pylon so its classical doorway pavilion faces outward toward the pier's flat front facet.",
                    "Drop all 4 Salt-and-Pepper pylons squarely into the recessed plinth sockets on both sides of Pier 1 and Pier 2.",
                    "Friction-fit holds them upright cleanly; add a dot of PVA or CA glue underneath if transporting to the office.",
                ],
                "tip": "Use a 5mm brim when printing the 99.2mm tall pylons on Prusa MINI+ for ultra-crisp octagonal plinth bases!",
            },
            {
                "num": 6, "title": "SNAP CAST-IRON RAILINGS & LAUNCH RED LINE!", "tag": "FINAL TOUCH",
                "image": "14_longfellow_bridge_red_line_diorama.png",
                "parts": [
                    ("2x", "longfellow_bridge_railing_x2", "black"),
                    ("OR", "1.5mm Laser Black Railings", "acrylic"),
                    ("Opt", "End Bumpers OR HO Track", "black"),
                ],
                "arrows": [(0.50, 0.58, 0.50, 0.46, ARROW_GREEN, "SNAP RAILINGS"), (0.52, 0.32, 0.52, 0.40, ARROW_ORANGE, "RED LINE #1900")],
                "bullets": [
                    "Press 2x ornate cast-iron railings (3D-printed at 0.15mm OR ultra-crisp 1.5mm laser-cut black acrylic!) into the center span slots.",
                    "Snap track_bumper_reservoir / fenway directly onto both ramp ends for a standalone 38.8\" shuttle — OR click straight into HO track!",
                    "Place Red Line #1900 between the 4 Salt-and-Pepper pylons and watch Boston's Charles River crossing come alive!",
                ],
                "tip": "Both Green Line #3656 and Red Line #1900 share the exact 16.5mm HO gauge & dovetails — swap trains anytime!",
            },
        ],
    },

    # 09 TRACK & BASEPLATE
    {
        "num": "09",
        "stem": "09_Track_and_Baseplate_LEGO_Manual",
        "title": "HO TRACK SYSTEM & CREDENZA BASEPLATE",
        "subtitle": "38.2\" Snap-Fit 1:87 HO Plastic Track  •  3-Tile Laser Baseplate + Hidden Station Magnets + 5V LED Bus",
        "accent": "#1E293B",
        "badges": [("FILAMENT", "~78 g PLA"), ("LAYER", "0.20 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "LOCK 3 LASER-CUT CREDENZA BASEPLATE TILES", "tag": "LASER 3mm",
                "image": "tr_step1.png",
                "stage_badge": ("975 × 180 mm TOTAL", ARROW_GREEN),
                "parts": [
                    ("1x", "Tile 1: West Reservoir (3mm)", "wood"),
                    ("1x", "Tile 2: Center Longwood (3mm)", "wood"),
                    ("1x", "Tile 3: East Fenway (3mm)", "wood"),
                    ("1x", "Wood Glue / Painter's Tape", "amber"),
                ],
                "arrows": [(0.36, 0.44, 0.42, 0.44, ARROW_ORANGE, "PUZZLE TAB"), (0.64, 0.44, 0.70, 0.44, ARROW_ORANGE, "PUZZLE TAB")],
                "bullets": [
                    "Laser-cut all 3 interlocking 325×180mm tiles from 3.0mm Baltic birch plywood or MDF (Red=Cut, Blue=Score, Green=Engrave).",
                    "Interlock Tile 1 (West Reservoir) -> Tile 2 (Center Longwood) -> Tile 3 (East Fenway) flat on your 39\" credenza.",
                    "Tape underside seams with blue painter's tape (for modular storage) OR wood-glue permanently; add 4mm stick-on rubber feet!",
                ],
                "tip": "4–6mm stick-on silicone feet under the baseplate create a clean hidden channel for your entire 5V USB LED wiring harness!",
            },
            {
                "num": 2, "title": "SNAP 7x HO STRAIGHTS & END BUMPERS (38.2\")", "tag": "SNAP-FIT",
                "image": "tr_step2.png",
                "parts": [
                    ("7x", "track_straight_135mm_x7", "black"),
                    ("1x", "track_bumper_reservoir", "black"),
                    ("1x", "track_bumper_fenway", "black"),
                    ("Opt", "track_curve_R175_30deg", "black"),
                ],
                "arrows": [(0.26, 0.46, 0.36, 0.46, ARROW_ORANGE, "DOVETAIL CLICK"), (0.84, 0.46, 0.78, 0.46, ARROW_GREEN, "BUMPERS")],
                "bullets": [
                    "Print a 1-piece test track first (0.20mm, 3 perimeters, 15% gyroid) — lightly deburr any elephant-foot lip on dovetails.",
                    "Snap all 7x 135mm straight tracks end-to-end (945 mm / 37.2\") and click Reservoir (west) & Fenway (east) bumpers onto the ends.",
                    "Center the 38.2\" track cleanly between the laser-engraved Y = ±14.25mm roadbed lines on the baseplate.",
                ],
                "tip": "Run your fingertip across every rail joint — sand any tiny vertical step flush with 220-grit sandpaper for silent rolling!",
            },
            {
                "num": 3, "title": "PRESS 3x HIDDEN STATION STOP MAGNETS!", "tag": "REED SENSOR",
                "image": "tr_step3.png",
                "stage_badge": ("UNDERSIDE POCKETS", ARROW_ORANGE),
                "parts": [
                    ("3x", "6×2mm Neodymium Magnets", "silver"),
                    ("1x", "CA Super Glue (tiny drop)", "amber"),
                ],
                "arrows": [(0.22, 0.24, 0.22, 0.44, ARROW_ORANGE, "TRACK #1 RES"), (0.50, 0.24, 0.50, 0.44, ARROW_GREEN, "TRACK #4 LW"), (0.78, 0.24, 0.78, 0.44, ARROW_ORANGE, "TRACK #7 FEN")],
                "bullets": [
                    "Flip the snapped track upside down and press 6×2mm (or 5×2mm) neodymium disc magnets with a tiny drop of CA glue into:",
                    "1) Track #1 (X = 111mm -> Reservoir Tunnel stop); 2) Track #4 (X = 67.5mm -> optional Longwood mid-line stop); 3) Track #7 (X = 24mm -> Fenway stop)!",
                    "Check magnet polarity isn't critical — glass reed switches trigger identically on BOTH North and South poles!",
                ],
                "tip_type": "wire",
                "tip": "Want express Reservoir <-> Fenway nonstop? Simply omit the Track #4 magnet & set HAS_MID_MAGNET = False in code.py!",
            },
            {
                "num": 4, "title": "ROUTE 5V DIORAMA LED BUS & FULL TEST!", "tag": "WIRING",
                "image": "11_d_branch_full_diorama_cad.png",
                "stage_badge": ("1-PLUG 5V USB!", ARROW_BLUE),
                "parts": [
                    ("1x", "5V USB Fairy String OR COB", "amber"),
                    ("1x", "5V 2A USB Wall Adapter", "elec"),
                    ("1x", "All Landmarks (05–07)", "stone"),
                ],
                "arrows": [(0.16, 0.62, 0.16, 0.44, ARROW_BLUE, "TILE 1 HOLE"), (0.48, 0.62, 0.48, 0.44, ARROW_BLUE, "TILE 2 HOLE"), (0.82, 0.62, 0.82, 0.44, ARROW_BLUE, "TILE 3 HOLES")],
                "bullets": [
                    "Thread 5V warm-white LED branches UP through all 4 baseplate wire slots (Reservoir, Longwood, Fenway Shelter & Fenway Bridge).",
                    "Bring the single USB-A plug out the rear of Tile 1 into any 5V USB wall brick or smart holiday timer outlet!",
                    "Place all landmarks onto their engraved baseplate footprints, set #3656 on Track #1, flip ON & enjoy Boston's D-Branch!",
                ],
                "tip_type": "wire",
                "tip": "All diorama building lights run on 5V USB (~250mA total); #3656 runs independently on its onboard 3.7V rechargeable LiPo!",
            },
        ],
    },
]


def main():
    render_all_step_scenes()
    print(f"Generating {len(MANUALS)} LEGO-grade visual build manuals (PNG + PDF)...")
    for m in MANUALS:
        render_manual_page(m)
    print(f"\nALL {len(MANUALS)} LEGO manuals created in {OUT_DIR}!")


if __name__ == "__main__":
    main()
