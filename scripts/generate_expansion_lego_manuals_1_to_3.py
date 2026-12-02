#!/usr/bin/env python3
"""
LEGO-Grade Visual Step-by-Step Build Manual Generator — Expansion Phases 1, 2 & 3
=================================================================================
Generates print-ready 1800x2400px (300-DPI-style) PNG + PDF instruction booklets
matching the exact visual language of docs/manuals/01_Green_Line_3656_LEGO_Manual.png:
  - docs/manuals/11A_Blue_Line_All_3_Eras_LEGO_Manual.{png,pdf}
  - docs/manuals/11B_Aquarium_Station_LEGO_Manual.{png,pdf}
  - docs/manuals/12_Orange_Line_All_3_Eras_LEGO_Manual.{png,pdf}
  - docs/manuals/13_Mattapan_Trolley_and_Platform_LEGO_Manual.{png,pdf}

Combines true exploded isometric OpenSCAD step views with our certified v2 renders!
"""

import concurrent.futures
import math
import os
import subprocess
from PIL import Image, ImageDraw, ImageFont, ImageChops

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAD_DIR = os.path.join(ROOT, "cad")
OUT_DIR = os.path.join(ROOT, "docs", "manuals")
ARTIFACT_RENDERS = (
    "/home/antigravity/.gemini/jetski/brain/v1/default/"
    "jetski_remote_agents_3p_devbox/581d37e2-9a30-4c32-bfa8-92bece2f07f3/renders"
)
STEP_CACHE = "/tmp/mbta_lego_steps_exp13"
SCAD_SCENE = os.path.join(STEP_CACHE, "expansion_lego_step_scenes.scad")

os.makedirs(OUT_DIR, exist_ok=True)
os.makedirs(STEP_CACHE, exist_ok=True)

# -----------------------------------------------------------------------------
# Font Loader (DejaVu Sans — Exact Parity w/ Core Booklets 01–09)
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
    "blue": "#003DA5",
    "orange": "#ED8B00",
    "green": "#00843D",
    "red": "#DA291C",
    "maroon": "#8A100B",
    "yellow": "#FFC72C",
    "white": "#F8FAFC",
    "cream": "#F3EAD3",
    "silver": "#94A3B8",
    "grey": "#64748B",
    "stone": "#B8B2A6",
    "brick": "#8C4A3E",
    "black": "#1F2937",
    "walnut": "#5C3A21",
    "acrylic": "#475569",
    "amber": "#D97706",
    "wood": "#C69C6D",
    "elec": "#2563EB",
}

# -----------------------------------------------------------------------------
# Exploded OpenSCAD Step Scene Library (Imports actual v2 CAD modules directly!)
# -----------------------------------------------------------------------------
SCAD_TEMPLATE = f"""
include <{CAD_DIR}/params.scad>;
use <{CAD_DIR}/track.scad>;
use <{CAD_DIR}/chassis_and_bogies.scad>;
use <{CAD_DIR}/blue_line_fleet.scad>;
use <{CAD_DIR}/aquarium_station.scad>;
use <{CAD_DIR}/orange_line_fleet.scad>;
use <{CAD_DIR}/mattapan_pcc_and_platform.scad>;

scene = "bl_step1_chassis";
$fn = 36;

c_blue     = [0.00, 0.28, 0.72];
c_orange   = [0.93, 0.50, 0.04];
c_red      = [0.84, 0.16, 0.14];
c_maroon   = [0.46, 0.08, 0.10];
c_cream    = [0.94, 0.91, 0.82];
c_white    = [0.95, 0.96, 0.97];
c_silver   = [0.76, 0.79, 0.83];
c_grey     = [0.56, 0.59, 0.63];
c_dark     = [0.17, 0.19, 0.22];
c_brick    = [0.56, 0.25, 0.19];
c_walnut   = [0.36, 0.22, 0.12];
c_wood     = [0.68, 0.48, 0.28];
c_yellow   = [0.96, 0.78, 0.12];
c_concrete = [0.74, 0.73, 0.70];
c_led      = [1.00, 0.88, 0.36];
c_motor    = [0.80, 0.82, 0.86];
c_acrylic  = [0.22, 0.42, 0.58, 0.52];
c_tank     = [0.16, 0.58, 0.82, 0.65];

module w_idler(ax_x) {{
    for (sy = [-1, 1])
        color(c_dark) translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
            rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    color([0.85, 0.85, 0.88]) translate([ax_x, 0, axle_z]) rotate([90, 0, 0])
        cylinder(d=idler_axle_d, h=idler_axle_len, center=true, $fn=16);
}}

module w_drive(ax_x) {{
    for (sy = [-1, 1]) {{
        color(c_dark) translate([ax_x, sy * 6.0, axle_z])
            rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
        color([0.07, 0.07, 0.07]) translate([ax_x, sy * rail_center_half, axle_z])
            rotate([90, 0, 0]) rotate_extrude($fn=24) translate([wheel_tread_d/2, 0]) circle(r=0.65, $fn=14);
    }}
}}

module bogie_pow_assy() {{
    color(c_dark) {{ bogie_powered_half(side=-1); bogie_powered_half(side=1); }}
    color(c_motor) n20_worm_envelope(clearance=0);
    w_drive(drive_axle_dx);
    w_idler(trail_axle_dx);
}}

module bogie_trl_assy() {{
    color(c_dark) bogie_trailing();
    w_idler(-bogie_wb_trail/2);
    w_idler( bogie_wb_trail/2);
}}

// === 11A BLUE LINE STEP 1: Chassis + Bogies + Underbody Box & Couplers ===
if (scene == "bl_step1_chassis") {{
    translate([50, 0, 0]) bogie_pow_assy();
    translate([-50, 0, 0]) bogie_trl_assy();
    color(c_dark) translate([0, 0, 14]) blue_era3_chassis_black();
    color(c_dark) translate([0, 0, 4]) blue_era3_underbody_box();
    color(c_dark) translate([89, 0, 14]) blue_era3_coupler_head();
    color(c_dark) translate([-89, 0, 14]) rotate([0, 0, 180]) blue_era3_coupler_head();
    // M3 kingpin indicator cylinders
    for (bx = [-50, 50])
        color(c_silver) translate([bx, 0, 26]) cylinder(d=3.0, h=8.0, $fn=18);
}}

// === 11A BLUE LINE STEP 2: Exploded 5-Color Snap Stack + Laser Acrylic + Panto ===
if (scene == "bl_step2_stack") {{
    color(c_silver) translate([0, 0, 0])  blue_era3_lower_silver();
    color(c_blue)   translate([0, 0, 10]) blue_era3_stripe_blue();
    color(c_silver) translate([0, 0, 21]) blue_era3_upper_silver();
    // Laser-cut 1.5mm smoked acrylic side glazing strips sliding in
    for (sy = [-1, 1])
        color(c_acrylic) translate([0, sy * 23, 47]) cube([156.6, 1.5, 11.6], center=true);
    // Front & rear snap-in black cab masks sliding in
    color(c_dark) translate([ 96, 0, 46]) blue_era3_single_cab_mask();
    color(c_dark) translate([-96, 0, 46]) rotate([0, 0, 180]) blue_era3_single_cab_mask();
    color(c_white)  translate([0, 0, 36]) blue_era3_roof_silver();
    color(c_dark)   translate([36, 0, 90]) blue_era3_single_panto_black();
}}

// === 11B AQUARIUM STEP 1: West + East Dovetail Subway Podium + 5V Vault LED ===
if (scene == "aq_step1_podium") {{
    translate([-14, 0, 0]) aquarium_subway_half_colored(side="west");
    translate([ 14, 0, 0]) aquarium_subway_half_colored(side="east");
    // Glowing 5V warm-white vault ceiling LED bar hovering above subway bore
    color(c_led) translate([-155, -4, 68]) cube([310, 8, 2.8]);
    // HO track entering front bore
    color(c_dark) translate([-155, 0, 0]) track_straight(135);
}}

// === 11B AQUARIUM STEP 2: Slim Brick Spine + Cantilevered LED Sign + Blue Signs ===
if (scene == "aq_step2_spine") {{
    // Brick spine blade upright
    color(c_brick) aquarium_headhouse_brick_spine_blade();
    // Cantilevered landscape LED sign sliding into LEFT (+Y) mortise socket!
    translate([2.0, 16.0, 22.8]) {{
        color(c_dark) translate([-10.8, 0, 0]) cube([14.5, 2.5, 9.5]);
        color(c_silver) translate([-10.8, -0.1, 0]) cube([1.4, 2.7, 9.5]);
        color(c_led) translate([-8.8, -0.15, 4.1]) cube([10.5, 2.8, 1.2]);
    }}
    // Twin MBTA Blue AQUARIUM signs hovering in front
    for (sy = [-16, 16]) {{
        color(c_dark) translate([-18, sy - 9.5, 19.5]) cube([1.4, 19.0, 4.8]);
        color(c_blue) translate([-18.4, sy - 9.0, 21.6]) cube([1.2, 18.0, 2.2]);
        color(c_white) translate([-18.4, sy - 9.0, 19.9]) cube([1.2, 18.0, 1.6]);
    }}
}}

// === 11B AQUARIUM STEP 4: East Stair Pavilion + 3-Post Truss + Glazed Elevator ===
if (scene == "aq_step4_east") {{
    // Subtle plaza floor reference pad
    color([0.64, 0.34, 0.27]) translate([-48, 8, 56.5]) cube([185, 86, 1.5]);
    aquarium_headhouse_east_and_elevator_colored();
    // Laser-cut acrylic roof skylight & elevator glazing hovering cleanly into place
    color(c_acrylic) translate([76, 35, 96]) rotate([0, 5.6, 0]) cube([71.5, 17.5, 1.5], center=true);
    color(c_acrylic) translate([77, 92, 76]) cube([29.0, 1.5, 32.8], center=true);
    color(c_acrylic) translate([104, 67, 76]) cube([1.5, 25.2, 32.8], center=true);
}}

// === 11B AQUARIUM STEP 5: Optional 1:174 NEAq Backdrop + Giant Ocean Tank Skylight ===
if (scene == "aq_step5_neaq") {{
    // Rear strip of Long Wharf plaza
    color([0.64, 0.34, 0.27]) translate([-110, 72, 55.5]) cube([220, 82, 2.5]);
    // 1:174 Brutalist concrete New England Aquarium backdrop dropping onto plaza
    translate([0, 98, 66]) aquarium_neaq_backdrop_colored();
    // Circular D34mm laser-cut Giant Ocean Tank acrylic skylight hovering above drum!
    color(c_tank) translate([0, 98 + 24, 192]) cylinder(d=34.0, h=1.8, $fn=48);
    // Ground lobby arcade acrylic strip sliding into front arcade
    color(c_acrylic) translate([0, 84, 75]) cube([152.0, 1.5, 17.4], center=true);
}}

// === 12 ORANGE LINE STEP 1: Interlocking 3rd-Rail Chassis A + B + Bogies ===
if (scene == "ol_step1_chassis") {{
    translate([72, 0, 0]) bogie_pow_assy();
    translate([-72, 0, 0]) bogie_trl_assy();
    color(c_dark) translate([ 10, 0, 14]) orange_era3_chassis_a_black();
    color(c_dark) translate([-10, 0, 14]) orange_era3_chassis_b_black();
    // Center M3 lock bolt + bogie kingpins
    for (bx = [-72, 0, 72])
        color(c_silver) translate([bx, 0, 26]) cylinder(d=3.0, h=8.0, $fn=18);
}}

// === 12 ORANGE LINE STEP 2: 2-Half Bulkhead Stack + Glazing + Flush HVAC ===
if (scene == "ol_step2_halves") {{
    for (sx = [-1, 1]) {{
        translate([sx * 8, 0, 0])
            rotate([0, 0, sx > 0 ? 0 : 180]) {{
                color(c_silver) translate([0, 0, 0])  orange_era3_lower_silver_half();
                color(c_orange) translate([0, 0, 8])  orange_era3_stripe_orange_half();
                color(c_dark)   translate([0, 0, 18]) orange_era3_upper_black_half();
                color(c_dark)   translate([12, 0, 18]) orange_era3_front_mask_black();
                color(c_orange) translate([20, 0, 18]) orange_era3_front_arch_orange();
                color(c_silver) translate([0, 0, 32]) orange_era3_roof_silver_half();
                color(c_dark)   translate([0, 0, 44]) orange_era3_roof_hvac_black_half();
                for (sy = [-1, 1])
                    color(c_acrylic) translate([55, sy * 23, 44]) cube([107.6, 1.5, 12.2], center=true);
            }}
    }}
}}

// === 13 MATTAPAN STEP 1: Exploded 1-Piece Art Deco PCC Bullet Stack ===
if (scene == "mp_step1_pcc") {{
    translate([43, 0, 0]) bogie_pow_assy();
    translate([-43, 0, 0]) bogie_trl_assy();
    color(c_dark)   translate([0, 0, 5])  mattapan_era3_chassis_black();
    color(c_orange) translate([0, 0, 13]) mattapan_era3_lower_orange();
    color(c_maroon) translate([0, 0, 23]) mattapan_era3_belt_maroon();
    color(c_cream)  translate([0, 0, 31]) mattapan_era3_upper_cream();
    for (sy = [-1, 1])
        color(c_acrylic) translate([0, sy * 21, 56]) cube([128.0, 1.5, 8.8], center=true);
    color(c_silver) translate([0, 0, 44]) mattapan_era3_roof_silver();
    color(c_white)  translate([0, 0, 56]) mattapan_era3_hvac_white();
    color(c_dark)   translate([-50, 0, 102]) mattapan_trolley_pole_black();
}}

// === 13 MATTAPAN STEP 4: Platform Base + Yellow Tactile + Raised Timber Ramp ===
if (scene == "mp_step4_plat_ramp") {{
    color(c_dark) translate([-67.5, 0, 0]) track_straight(135);
    color(c_dark) translate([ 67.5, 0, 0]) track_straight(135);
    color(c_concrete) mattapan_platform_base();
    color(c_yellow)   translate([0, 0, 10]) mattapan_platform_tactile_yellow();
    color(c_walnut)   translate([0, 0, 20]) mattapan_raised_timber_ramp();
}}

// === 13 MATTAPAN STEP 5: Wood Lattice + Bridge Plate + Tubular Canopy + CAPEN ST ===
if (scene == "mp_step5_plat_finish") {{
    color(c_concrete) mattapan_platform_base();
    color(c_yellow)   mattapan_platform_tactile_yellow();
    color(c_walnut)   mattapan_raised_timber_ramp();
    // Portrait silver diamond-plate bridge plate dropping onto crest edge
    color(c_silver) translate([0, 0, 16]) mattapan_bridge_plate_silver();
    // Slim 1.85mm tubular silver canopy dropping into 4 base sockets
    color(c_silver) translate([0, 0, 18]) mattapan_platform_canopy_silver();
    // Red Line CAPEN ST sign dropping into twin right-side sockets
    color(c_red)    translate([0, 0, 14]) mattapan_station_sign();
    // Optional 1.5mm laser-cut walnut-stained wood diamond lattice sliding onto front skirt
    color(c_wood) translate([24, 2.0, 12]) cube([107.2, 1.5, 10.6], center=true);
}}
"""

# Camera framing (tx, ty, tz, rx, ry, rz, dist) tuned for crisp zero-clip fills
SCAD_CAMERAS = {
    "bl_step1_chassis":   (0, 0, 14, 62, 0, 324, 340),
    "bl_step2_stack":     (0, 0, 44, 64, 0, 322, 395),
    "aq_step1_podium":    (0, 56, 36, 62, 0, 326, 660),
    "aq_step2_spine":     (28, 2, 22, 68, 0, 316, 205),
    "aq_step4_east":      (48, 52, 76, 62, 0, 324, 385),
    "aq_step5_neaq":      (0, 112, 128, 66, 0, 336, 440),
    "ol_step1_chassis":   (0, 0, 14, 62, 0, 324, 420),
    "ol_step2_halves":    (0, 0, 44, 64, 0, 322, 485),
    "mp_step1_pcc":       (-6, 0, 52, 66, 0, 322, 390),
    "mp_step4_plat_ramp": (0, 26, 18, 64, 0, 338, 345),
    "mp_step5_plat_finish": (4, 32, 28, 66, 0, 336, 360),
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
    print(f"Rendering {len(todo)} exploded OpenSCAD step diagrams across 4 workers...")
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
        futs = {ex.submit(render_one_scad, name, cam): name for name, cam in todo}
        for fut in concurrent.futures.as_completed(futs):
            name, _ = fut.result()
            done += 1
            print(f"  [{done}/{len(todo)}] Rendered {name}")


# -----------------------------------------------------------------------------
# Image Cropping, Composite Helper, Drawing Primitives & Vector Arrows
# -----------------------------------------------------------------------------
def crop_studio_image(path, pad_frac=0.04):
    im = Image.open(path).convert("RGB")
    bg_rgb = im.getpixel((2, 2))
    bg = Image.new("RGB", im.size, bg_rgb)
    diff = ImageChops.difference(im, bg).convert("L")
    mask = diff.point(lambda p: 255 if p > 10 else 0)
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
    # Normalize near-white OpenSCAD background (e.g. 249,249,249) to pure white for seamless stage blend
    if min(bg_rgb) >= 242 and bg_rgb != (255, 255, 255):
        bg2 = Image.new("RGB", im.size, bg_rgb)
        d2 = ImageChops.difference(im, bg2).convert("L")
        bg_mask = d2.point(lambda p: 255 if p <= 6 else 0)
        white_img = Image.new("RGB", im.size, (255, 255, 255))
        im = Image.composite(white_img, im, bg_mask)
    return im


def build_mattapan_era1_era2_combo():
    """Create a crisp dual-car showcase composite of verified Era 1 #3003 + Era 2 #3268."""
    out_path = os.path.join(STEP_CACHE, "mp_step2_era1_era2_combo.png")
    im1 = crop_studio_image(os.path.join(ARTIFACT_RENDERS, "mattapan_era1_v2_iso.png"), pad_frac=0.02)
    im2 = crop_studio_image(os.path.join(ARTIFACT_RENDERS, "mattapan_era2_v2_iso.png"), pad_frac=0.02)
    W, H = 960, 720
    canvas = Image.new("RGB", (W, H), (255, 255, 255))
    draw = ImageDraw.Draw(canvas)
    for idx, (im_src, lbl, badge_col) in enumerate([
        (im1, "ERA 1: #3003 (1945–68 • NO STANDEE)", "#B45309"),
        (im2, "ERA 2: #3268 (1968–99 • GREEN/WHITE)", "#00843D"),
    ]):
        box_y0 = 6 + idx * 358
        box_h = 346
        scale = min((W - 24) / im_src.width, (box_h - 14) / im_src.height)
        nw, nh = int(im_src.width * scale), int(im_src.height * scale)
        rs = im_src.resize((nw, nh), Image.Resampling.LANCZOS)
        canvas.paste(rs, (W - nw - 18, box_y0 + (box_h - nh) // 2))
        f = get_font(20, bold=True)
        bb = draw.textbbox((0, 0), lbl, font=f)
        tw = bb[2] - bb[0]
        draw.rounded_rectangle([14, box_y0 + 10, 14 + tw + 22, box_y0 + 42], radius=9, fill=badge_col)
        draw.text((25, box_y0 + 15), lbl, font=f, fill="#FFFFFF")
    draw.line([(16, 358), (W - 16, 358)], fill="#CBD5E1", width=2)
    canvas.save(out_path, "PNG")
    return out_path


def _split_long_token(draw, token, font, max_width):
    if draw.textbbox((0, 0), token, font=font)[2] <= max_width:
        return [token]
    if "_" in token:
        parts = token.split("_")
        out, cur = [], ""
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
    words = []
    for w in text.split():
        words.extend(_split_long_token(draw, w, font, max_width))
    lines, cur = [], ""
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


def draw_arrow(draw, x1, y1, x2, y2, color=ARROW_ORANGE, width=5, head_len=15,
               label=None, label_pos="top", bounds=None):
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
        pad_x, pad_y = 7, 4
        lx = int((x1 + x2) / 2 - tw / 2)
        if label_pos == "bottom":
            ly = int(max(y1, y2) + 8)
        else:
            ly = int(min(y1, y2) - th - 12)
        # Clamp label pill strictly inside stage box so it NEVER clips outside card border!
        if bounds is not None:
            bx0, by0, bx1, by1 = bounds
            lx = max(bx0 + pad_x + 4, min(lx, bx1 - tw - pad_x - 4))
            ly = max(by0 + pad_y + 4, min(ly, by1 - th - pad_y - 4))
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

    # Top-Right Spec Badges FIRST so header title auto-fits cleanly
    bx = W - 44
    for b_lbl, b_val in reversed(badges):
        f_bl = get_font(15, bold=True)
        f_bv = get_font(21, bold=True)
        w1 = draw.textbbox((0, 0), b_lbl, font=f_bl)[2]
        w2 = draw.textbbox((0, 0), b_val, font=f_bv)[2]
        bw = max(w1, w2) + 30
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

    # Auto-fitted Main Title & Subtitle
    f_title = fit_single_line_font(draw, title, max_hdr_w, start_size=42, min_size=26, bold=True)
    f_sub = fit_single_line_font(draw, subtitle, max_hdr_w, start_size=21, min_size=14, bold=False)
    draw.text((182, 76), title, font=f_title, fill="#FFFFFF")
    draw.text((182, 136), subtitle, font=f_sub, fill="#DBEAFE")

    # --- 2. STEP GRID (2 cols x 3 rows) ---
    rows, cols = 3, 2
    mx, gx = 42, 28
    top_y, bot_y, gy = 236, 2314, 26
    card_w = (W - 2 * mx - gx) // cols
    card_h = (bot_y - top_y - (rows - 1) * gy) // rows

    for idx, step in enumerate(steps):
        row, col = idx // cols, idx % cols
        x0 = mx + col * (card_w + gx)
        y0 = top_y + row * (card_h + gy)
        x1, y1 = x0 + card_w, y0 + card_h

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
        tag_col = (
            ARROW_BLUE if ("WIRE" in tag or "LED" in tag)
            else (ARROW_ORANGE if ("GLUE" in tag or "LASER" in tag) else accent)
        )
        f_tag = get_font(15, bold=True)
        tbb = draw.textbbox((0, 0), tag, font=f_tag)
        tag_w = (tbb[2] - tbb[0]) + 22
        draw.rounded_rectangle([x1 - 16 - tag_w, y0 + 20, x1 - 16, y0 + 52], radius=12, fill=tag_col)
        draw.text((x1 - 16 - tag_w + 11, y0 + 27), tag, font=f_tag, fill="#FFFFFF")

        max_title_w = (x1 - 16 - tag_w - 14) - (x0 + 94)
        f_st = fit_single_line_font(draw, step["title"], max_title_w, start_size=22, min_size=16, bold=True)
        draw.text((x0 + 94, y0 + 24), step["title"], font=f_st, fill=INK_DARK)

        # Layout split inside card
        body_top = y0 + hdr_h + 12
        tip_h = 54
        inst_h = 208
        stage_h = card_h - hdr_h - inst_h - 24

        # --- LEFT: CLASSIC LEGO GREY PARTS INVENTORY CALLOUT BOX ---
        px0, py0 = x0 + 16, body_top
        px1, py1 = x0 + 312, body_top + stage_h
        draw.rounded_rectangle([px0, py0, px1, py1], radius=14, fill=PARTS_BG, outline=PARTS_BORDER, width=2)
        draw.rounded_rectangle([px0, py0, px1, py0 + 34], radius=14, fill="#D9E4EF")
        draw.rectangle([px0, py0 + 20, px1, py0 + 34], fill="#D9E4EF")
        draw.text((px0 + 12, py0 + 8), "PARTS FOR THIS STEP", font=get_font(15, bold=True), fill=INK_DARK)

        cur_y = py0 + 42
        f_qty = get_font(14, bold=True, mono=True)
        f_part = get_font(14, bold=False)
        for qty, pname, col_key in step["parts"]:
            if cur_y > py1 - 24:
                break
            sc = SWATCH.get(col_key, "#64748B")
            draw.ellipse([px0 + 10, cur_y + 3, px0 + 24, cur_y + 17], fill=sc, outline="#334155", width=1)
            qtxt = f"[{qty}]"
            qbb = draw.textbbox((0, 0), qtxt, font=f_qty)
            qw = qbb[2] - qbb[0] + 8
            draw.rounded_rectangle([px0 + 29, cur_y, px0 + 29 + qw, cur_y + 21], radius=6, fill="#FFFFFF", outline="#94A3B8", width=1)
            draw.text((px0 + 33, cur_y + 2), qtxt, font=f_qty, fill=LEGO_BLUE)
            tx = px0 + 35 + qw
            lines = wrap_text(draw, pname, f_part, px1 - tx - 8)
            for li, ln in enumerate(lines[:2]):
                draw.text((tx, cur_y + 2 + li * 17), ln, font=f_part, fill=INK_BODY)
            cur_y += max(26, len(lines[:2]) * 17 + 9)

        # --- RIGHT: 3D RENDER STAGE ---
        sx0, sy0 = px1 + 14, body_top
        sx1, sy1 = x1 - 16, body_top + stage_h
        sw, sh = sx1 - sx0, sy1 - sy0
        draw.rounded_rectangle([sx0, sy0, sx1, sy1], radius=14, fill="#FFFFFF", outline="#CBD5E1", width=2)

        img_src = step["image"]
        if not os.path.isabs(img_src):
            cand1 = os.path.join(STEP_CACHE, img_src)
            cand2 = os.path.join(ARTIFACT_RENDERS, img_src)
            img_src = cand1 if os.path.exists(cand1) else cand2

        if os.path.exists(img_src):
            src_im = crop_studio_image(img_src, pad_frac=0.04)
            avail_w, avail_h = sw - 18, sh - 22
            scale = min(avail_w / src_im.width, avail_h / src_im.height)
            nw, nh = max(1, int(src_im.width * scale)), max(1, int(src_im.height * scale))
            resized = src_im.resize((nw, nh), Image.Resampling.LANCZOS)
            ox = sx0 + (sw - nw) // 2
            oy = sy0 + (sh - nh) // 2
            img.paste(resized, (ox, oy))
        else:
            raise FileNotFoundError(f"Missing render image for booklet {booklet_num} step {step['num']}: {img_src}")

        # Directional arrows (clamped cleanly inside stage box)
        stage_bounds = (sx0 + 4, sy0 + 4, sx1 - 4, sy1 - 4)
        for arr in step.get("arrows", []):
            ax1 = sx0 + int(arr[0] * sw)
            ay1 = sy0 + int(arr[1] * sh)
            ax2 = sx0 + int(arr[2] * sw)
            ay2 = sy0 + int(arr[3] * sh)
            acol = arr[4]
            albl = arr[5] if len(arr) > 5 else None
            lpos = arr[6] if len(arr) > 6 else "top"
            draw_arrow(draw, ax1, ay1, ax2, ay2, color=acol, width=5, head_len=14,
                       label=albl, label_pos=lpos, bounds=stage_bounds)

        # Stage callout badge anchored cleanly at BOTTOM-LEFT of stage
        if step.get("stage_badge"):
            sb_txt, sb_col = step["stage_badge"]
            draw_callout_pill(draw, sx0 + 10, sy1 - 36, sb_txt, sb_col)

        # --- BOTTOM: NUMBERED MINI-STEPS & PRO-TIP / WIRING BAR ---
        iy = sy1 + 10
        f_inst = get_font(15, bold=False)
        line_h = 19
        for bi, bullet in enumerate(step["bullets"], 1):
            draw.ellipse([x0 + 18, iy + 1, x0 + 38, iy + 21], fill=accent)
            draw.text((x0 + 24, iy + 2), str(bi), font=get_font(13, bold=True), fill="#FFFFFF")
            blines = wrap_text(draw, bullet, f_inst, (x1 - 20) - (x0 + 46))
            for li, bln in enumerate(blines[:2]):
                draw.text((x0 + 46, iy + li * line_h), bln, font=f_inst, fill=INK_BODY)
            iy += len(blines[:2]) * line_h + 5

        tip_is_wire = step.get("tip_type") == "wire"
        t_bg = WIRE_BG if tip_is_wire else TIP_BG
        t_bd = WIRE_BORDER if tip_is_wire else TIP_BORDER
        t_tx = WIRE_TEXT if tip_is_wire else TIP_TEXT
        t_lbl = "WIRING / LED:" if tip_is_wire else "PRO TIP:"
        ty0, ty1 = y1 - tip_h - 10, y1 - 10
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
# Specifications for All 4 Certified Expansion Manuals (Phases 1, 2 & 3)
# -----------------------------------------------------------------------------
MANUALS = [
    # 11A BLUE LINE — ALL 3 ERAS
    {
        "num": "11A",
        "stem": "11A_Blue_Line_All_3_Eras_LEGO_Manual",
        "title": "MBTA BLUE LINE FLEET (ALL 3 ERAS)",
        "subtitle": "Era 1 0500 (#0557) [94% PASS]  •  Era 2 0600 (#0610) [95% PASS]  •  Era 3 0700 (#0700) [93% PASS]",
        "accent": "#003DA5",
        "badges": [("FILAMENT", "~49–51 g/car"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "BUILD HO BOGIES & 1-PIECE CHASSIS", "tag": "DRIVETRAIN",
                "image": "bl_step1_chassis.png",
                "stage_badge": ("SINGLE-PIECE <= 172 mm!", "#003DA5"),
                "parts": [
                    ("1x", "blue_era*_chassis_black", "black"),
                    ("2x", "bogie_trailing (or 1x N20)", "black"),
                    ("8x", "idler_wheel + 4x Ø2×25 pins", "silver"),
                    ("2x", "M3×12mm Kingpins + Nuts", "silver"),
                    ("4x", "M2.5×8mm Body Screws", "silver"),
                ],
                "arrows": [
                    (0.32, 0.18, 0.36, 0.36, ARROW_ORANGE, "M3 KINGPINS"),
                    (0.74, 0.72, 0.66, 0.58, ARROW_GREEN, "GLUE BOX & COUPLERS", "bottom"),
                ],
                "bullets": [
                    "Glue the flat-packed underbody equipment box & 2x front/rear couplers cleanly onto the chassis underside.",
                    "Bolt front Powered (GW1812-N20) or Trailing bogie + rear Trailing bogie at X = ±50/51 mm w/ M3×12 mm kingpins.",
                    "Back each M3 nut off 1/4 turn so both bogies swivel smoothly over HO curves & Aquarium Station's track.",
                ],
                "tip": "Every Blue Line car fits ONE seamless piece per color on Prusa MINI+ (<= 175.3 mm) — zero body seams!",
            },
            {
                "num": 2, "title": "SNAP COLOR BANDS & LASER GLAZING", "tag": "ELMER'S GLUE",
                "image": "bl_step2_stack.png",
                "stage_badge": ("NO CA GLUE ON ACRYLIC!", "#DC2626"),
                "parts": [
                    ("1x", "Lower Skirt + Blue Stripe", "blue"),
                    ("1x", "Upper Window Band", "silver"),
                    ("1x", "1.5mm Acrylic Glazing Set", "acrylic"),
                    ("1x", "Roof Shell + Pantograph", "white"),
                    ("1x", "PVA / Elmer's White Glue", "white"),
                ],
                "arrows": [
                    (0.50, 0.14, 0.50, 0.30, ARROW_ORANGE, "SNAP COLOR STACK"),
                    (0.84, 0.46, 0.68, 0.50, ARROW_GREEN, "SLIDE ACRYLIC"),
                ],
                "bullets": [
                    "Click each era's horizontal color bands together along the 0.25 mm interlocking lips (tiny CA dot inside corners).",
                    "Rest laser-cut 1.5 mm smoked/clear acrylic side strips & cab panes onto interior ledges using PVA white glue only!",
                    "Fasten body to chassis with 4x M2.5×8 mm screws from underneath; keep the roof friction-fit for easy LED service.",
                ],
                "tip": "Use blue_line_all_3_eras_master_glazing_sheet.{svg,dxf} (180×166 mm) to laser-cut all 3 eras in one pass!",
            },
            {
                "num": 3, "title": "ERA 1 (0500 #0557): DIAMOND PANTO", "tag": "ERA 1 • 94%",
                "image": "blue_era1_v2_iso.png",
                "stage_badge": ("1951–1980 • ST. LOUIS", "#003DA5"),
                "parts": [
                    ("1x", "blue_era1_lower_blue", "blue"),
                    ("1x", "blue_era1_upper_white", "white"),
                    ("1x", "blue_era1_roof_silver", "silver"),
                    ("1x", "blue_era1_diamond_panto", "black"),
                    ("1x", "blue_era1_plaque (7.5g)", "blue"),
                ],
                "arrows": [
                    (0.42, 0.14, 0.34, 0.26, ARROW_ORANGE, "DIAMOND PANTO"),
                    (0.84, 0.34, 0.80, 0.46, ARROW_GREEN, "'REVERE' BROW"),
                ],
                "bullets": [
                    "Stack Dark Royal Blue lower (w/ full riveted end bulkheads) → Warm White upper → Barrel-Arch Silver roof.",
                    "Glue blue_era1_diamond_panto_black cleanly into the rear roof socket; paint slatted resistor grids charcoal.",
                    "Drop 160.6×11.2 mm side glazing, 4x cab panes, 2x storm doors & 'REVERE' transom lenses behind openings.",
                ],
                "tip": "Era 1 cars ran third-rail in the East Boston tunnel & switched to overhead diamond pantograph at Maverick!",
            },
            {
                "num": 4, "title": "ERA 2 (0600 #0610): FRONT CAGES", "tag": "ERA 2 • 95%",
                "image": "blue_era2_v2_iso.png",
                "stage_badge": ("1978–2009 • HAWKER", "#003DA5"),
                "parts": [
                    ("1x", "blue_era2_front_cages_silver", "silver"),
                    ("1x", "blue_era2_lower_blue", "blue"),
                    ("1x", "blue_era2_upper_white", "white"),
                    ("1x", "blue_era2_roof_grey + panto", "grey"),
                    ("1x", "blue_era2_plaque (7.6g)", "blue"),
                ],
                "arrows": [
                    (0.38, 0.14, 0.32, 0.24, ARROW_ORANGE, "GLUE PANTO"),
                    (0.88, 0.56, 0.82, 0.64, ARROW_GREEN, "TUBULAR CAGES", "bottom"),
                ],
                "bullets": [
                    "Start with blue_era2_front_cages_silver (2.2 mm brushed sill skirt + 0.9 mm tubular headlight bumper cages!).",
                    "Click fluted Cerulean Blue lower → Crisp White upper (160.4×11.4 mm glazing) → Rounded Grey 'BOWDOIN' roof.",
                    "Glue blue_era2_panto_black onto the rear roof mount and verify both front tubular cages sit flush & straight.",
                ],
                "tip": "Print blue_era2_front_cages_silver at 0.15 mm / 3 perimeters — zero supports required for the slim tubular cages!",
            },
            {
                "num": 5, "title": "ERA 3 (0700 #0700): CAB MASK & Z-PANTO", "tag": "ERA 3 • 93%",
                "image": "blue_era3_v2_iso.png",
                "stage_badge": ("2008–NOW • SIEMENS", "#003DA5"),
                "parts": [
                    ("1x", "blue_era3_lower + upper_silver", "silver"),
                    ("1x", "blue_era3_stripe_blue", "blue"),
                    ("1x", "blue_era3_upper_black_mask", "black"),
                    ("1x", "blue_era3_roof_silver + panto", "white"),
                    ("1x", "blue_era3_plaque (7.5g)", "blue"),
                ],
                "arrows": [
                    (0.66, 0.16, 0.60, 0.28, ARROW_ORANGE, "Z-PANTO + HVAC"),
                    (0.86, 0.44, 0.78, 0.54, ARROW_GREEN, "SNAP CAB MASK"),
                ],
                "bullets": [
                    "Stack Brushed Silver lower → Royal Blue waist stripe → Brushed Silver upper (w/ 2.3 mm white/silver belt!).",
                    "Snap both flat-printed sculpted Matte Black cab masks into front & rear nose pockets; add 156.6×11.6 mm glass.",
                    "Click tall domed Silver/White 'WONDERLAND' roof + low-profile HVAC pods on top; glue single-arm Z-pantograph.",
                ],
                "tip_type": "wire",
                "tip": "Optional cabin lighting: drop 2–3 warm-white 5V/3V LEDs under the removable roof — same QT Py pinout as #3656!",
            },
            {
                "num": 6, "title": "TRACKSIDE ERA PLAQUES & LAUNCH!", "tag": "FINAL TOUCH",
                "image": "blue_all_3_eras_lineup_v2.png",
                "stage_badge": ("ALL 3 ERAS • 149.4 g PLA", ARROW_GREEN),
                "parts": [
                    ("3x", "blue_era1/2/3_plaque.stl", "blue"),
                    ("1x", "White/Silver M600 Swap", "white"),
                    ("Opt", "Aquarium Station (11B)", "brick"),
                ],
                "arrows": [
                    (0.14, 0.56, 0.24, 0.68, ARROW_ORANGE, "M600 WHITE TEXT"),
                    (0.62, 0.20, 0.56, 0.32, ARROW_GREEN, "3-ERA LINEUP"),
                ],
                "bullets": [
                    "Slice all 3 trackside plaques in MBTA Royal Blue PLA with a 1-click PrusaSlicer M600 filament swap to White at top!",
                    "Place each plaque snugly beside its era on 16.5 mm HO track — every chassis is also recessed-stamped underneath.",
                    "Roll Era 3 #0700 straight through Aquarium Station's cutaway vault (Booklet 11B) for museum-grade Boston display!",
                ],
                "tip": "Want dual-car Blue Line consists? Print 2x of any era and link with a tiny 2 mm dark-wire drawbar between couplers!",
            },
        ],
    },

    # 11B AQUARIUM STATION (LONG WHARF)
    {
        "num": "11B",
        "stem": "11B_Aquarium_Station_LEGO_Manual",
        "title": "MBTA AQUARIUM STATION (LONG WHARF)",
        "subtitle": "Certified 92% PASS  •  Cutaway Blue Line Subway + 12° Glazed Headhouses + Optional 1:174 NEAq Backdrop",
        "accent": "#003DA5",
        "badges": [("FILAMENT", "765g (+204g)"), ("LAYER", "0.20 / 0.15mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "LOCK WEST/EAST PODIUM & 5V LED", "tag": "DOVETAIL + LED",
                "image": "aq_step1_podium.png",
                "stage_badge": ("350 × 175 × 58 mm PODIUM", ARROW_BLUE),
                "parts": [
                    ("1x", "aquarium_subway_west (355g)", "stone"),
                    ("1x", "aquarium_subway_east (357g)", "stone"),
                    ("1x", "310mm 5V Warm-White LED", "amber"),
                    ("3x", "track_straight_135mm (HO)", "black"),
                ],
                "arrows": [
                    (0.50, 0.14, 0.50, 0.32, ARROW_BLUE, "5V VAULT LED"),
                    (0.50, 0.66, 0.50, 0.54, ARROW_ORANGE, "DOVETAIL LOCK", "bottom"),
                ],
                "bullets": [
                    "Slide aquarium_subway_east's full-height dovetail keys cleanly into aquarium_subway_west (350 mm total length!).",
                    "Press a 310 mm 5V warm-white COB/fairy LED strip into the recessed vault crown channel (Z = 50–53.2 mm); route out underside chase.",
                    "Slide snapped 16.5 mm HO straight track through the cutaway subway arches — test-roll Blue Line #0700 underneath!",
                ],
                "tip_type": "wire",
                "tip": "Print both podium halves at 0.20 mm / 2 perimeters / 10% gyroid (Marble/Concrete PLA); test 5V LEDs before adding headhouses!",
            },
            {
                "num": 2, "title": "BRICK SPINE & CANTILEVERED LED SIGN", "tag": "SNAP-FIT",
                "image": "aq_step2_spine.png",
                "stage_badge": ("SLIM 6.2 mm BRICK FIN", "#8C4A3E"),
                "parts": [
                    ("1x", "aquarium_headhouse_brick_spine", "brick"),
                    ("1x", "Landscape LED Sign (on plate)", "black"),
                    ("1x", "aquarium_blue_signs (M600)", "blue"),
                ],
                "arrows": [
                    (0.58, 0.22, 0.46, 0.38, ARROW_ORANGE, "SNAP LED SIGN"),
                    (0.24, 0.42, 0.36, 0.48, ARROW_BLUE, "AQUARIUM SIGNS"),
                ],
                "bullets": [
                    "Print aquarium_headhouse_brick_spine (0.15 mm Terracotta Brick PLA) — the cantilevered LED sign prints flat beside it!",
                    "Snap the cantilevered landscape LED departure sign into the LEFT (+Y) mortise socket of the brick spine (tiny CA dot).",
                    "Print aquarium_blue_signs flat on Z=0 in Royal Blue PLA with M600 swap to White for crisp 'AQUARIUM / TO TRAINS' text!",
                ],
                "tip": "Touch the top coping cap silver & LED display bezel silver/black with fine paint pens for photorealistic Long Wharf detail!",
            },
            {
                "num": 3, "title": "WEST 12° PORTAL & ACRYLIC SKYLIGHTS", "tag": "ELMER'S GLUE",
                "image": "aquarium_v2_headhouse_front.png",
                "stage_badge": ("NO CA GLUE ON ACRYLIC!", "#DC2626"),
                "parts": [
                    ("1x", "aquarium_headhouse_west_frame", "silver"),
                    ("2x", "West Sloped Side Walls (1.5mm)", "acrylic"),
                    ("2x", "West Skylight Roofs (80.8mm)", "acrylic"),
                    ("8x", "Transoms, Doors & Sidelights", "acrylic"),
                ],
                "arrows": [
                    (0.46, 0.14, 0.46, 0.28, ARROW_ORANGE, "RECESS SPINE 1.8mm"),
                    (0.76, 0.30, 0.66, 0.42, ARROW_GREEN, "12° PORTAL + GLASS"),
                ],
                "bullets": [
                    "Tack laser-cut 1.5 mm clear acrylic side walls, sloped skylights, 2x2 transoms, 4x doors & sidelights inside west_frame (PVA glue!).",
                    "Seat the brick spine recessed 1.8 mm behind the 12° silver portal plane, then drop West Headhouse over the sunken stairwell.",
                    "Press both dark-bezeled West 'AQUARIUM' sign boxes into the recessed vestibule brackets above the zero-threshold double doors.",
                ],
                "tip": "All 19 Aquarium acrylic panes cut on ONE 290×200 mm sheet (aquarium_station_glass_curtain_walls_1_5mm_acrylic.{svg,dxf})!",
            },
            {
                "num": 4, "title": "EAST PAVILION, 3-POST TRUSS & ELEVATOR", "tag": "SNAP + GLAZE",
                "image": "aq_step4_east.png",
                "stage_badge": ("EAST STAIRS + ELEVATOR", "#003DA5"),
                "parts": [
                    ("1x", "aquarium_headhouse_east_and_elev", "silver"),
                    ("1x", "East Side + Skylight (1.5mm)", "acrylic"),
                    ("3x", "Elevator Shaft Glass (N/W/E)", "acrylic"),
                    ("1x", "East Sign + (T) Lollipop + Bollards", "black"),
                ],
                "arrows": [
                    (0.56, 0.18, 0.56, 0.34, ARROW_ORANGE, "GLAZE SKYLIGHT"),
                    (0.84, 0.46, 0.72, 0.48, ARROW_GREEN, "3x ELEVATOR WALLS"),
                ],
                "bullets": [
                    "Glaze the East sloped stair pavilion (71.2 mm side + 71.5 mm skylight) & 3-sided Elevator Tower (N/W/E panes) with PVA glue.",
                    "Seat the East brick spine, sloped pavilion, glazed elevator, and 3-post connecting truss cleanly into plaza sockets.",
                    "Snap the refined Ø8 mm MBTA (T) lollipop pylon & domed granite bollards into the West Long Wharf apron sockets!",
                ],
                "tip": "Add a 5 mm brim when slicing aquarium_headhouse_east_and_elevator (0.15 mm) for rock-solid adhesion on slim truss posts!",
            },
            {
                "num": 5, "title": "OPTIONAL 1:174 NEAq BACKDROP", "tag": "WATERFRONT",
                "image": "aq_step5_neaq.png",
                "stage_badge": ("OPTIONAL +204.2 g PLA", "#0284C7"),
                "parts": [
                    ("1x", "aquarium_neaq_backdrop_1_174", "stone"),
                    ("1x", "Giant Ocean Tank Glass (Ø34)", "acrylic"),
                    ("1x", "Lobby Arcade Glass (152×17.4)", "acrylic"),
                ],
                "arrows": [
                    (0.50, 0.14, 0.50, 0.28, ARROW_BLUE, "Ø34mm TANK SKYLIGHT"),
                    (0.52, 0.76, 0.52, 0.62, ARROW_GREEN, "LOBBY ARCADE GLASS", "bottom"),
                ],
                "bullets": [
                    "Print the optional 1:174 forced-perspective Brutalist concrete New England Aquarium backdrop (0.20 mm, Marble/Concrete PLA).",
                    "Drop the laser-cut Ø34 mm circular acrylic Giant Ocean Tank skylight into the top drum & tack the 152×17.4 mm lobby glass.",
                    "Seat the backdrop cleanly along the rear North plaza edge (Y = +98 mm) — flush with Kendall Square's 58 mm deck height!",
                ],
                "tip": "Paint the recessed 'NEW ENGLAND AQUARIUM' frieze lettering royal blue (or M600 swap) & tuck a blue 5V LED under the tank drum!",
            },
            {
                "num": 6, "title": "POWER 5V VAULT & RUN BLUE LINE!", "tag": "FINAL TOUCH",
                "image": "aquarium_v2_full_cutaway_hero.png",
                "stage_badge": ("92% CERTIFIED PASS!", ARROW_GREEN),
                "parts": [
                    ("1x", "5V USB Power Brick / Bus", "elec"),
                    ("1x", "Blue Line Fleet (Booklet 11A)", "blue"),
                    ("Opt", "Yellow Paint Pen (Tactile)", "yellow"),
                ],
                "arrows": [
                    (0.50, 0.72, 0.50, 0.60, ARROW_BLUE, "LIT SUBWAY VAULT", "bottom"),
                    (0.16, 0.30, 0.24, 0.46, ARROW_ORANGE, "LONG WHARF PLAZA"),
                ],
                "bullets": [
                    "Detail the underground platform's yellow tactile edge & Jun Kaneko 'Currents' blue/ivory/teal ceramic tile mural!",
                    "Connect the 5V vault LED leads to your diorama's 5V USB bus (~90 mA) and watch the cutaway subway arch glow.",
                    "Glide Era 1 #0557, Era 2 #0610, or Era 3 #0700 straight through Aquarium Station beneath Long Wharf plaza!",
                ],
                "tip_type": "wire",
                "tip": "Aquarium's 58.0 mm deck_z & Y = -26 mm front wall match Kendall Square & D-Branch track gauge for modular display!",
            },
        ],
    },

    # 12 ORANGE LINE — ALL 3 ERAS
    {
        "num": "12",
        "stem": "12_Orange_Line_All_3_Eras_LEGO_Manual",
        "title": "MBTA ORANGE LINE FLEET (ALL 3 ERAS)",
        "subtitle": "3rd-Rail Only (NO Pantos!)  •  Era 1 01100 [96%]  •  Era 2 01200 [96%]  •  Era 3 01400 #1458 [97%]",
        "accent": "#ED8B00",
        "badges": [("FILAMENT", "~57–69 g/car"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "INTERLOCK 3RD-RAIL CHASSIS & BOGIES", "tag": "DRIVETRAIN",
                "image": "ol_step1_chassis.png",
                "stage_badge": ("ALL HALVES <= 126.5 mm!", "#ED8B00"),
                "parts": [
                    ("1x", "orange_era*_chassis_a_black", "black"),
                    ("1x", "orange_era*_chassis_b_black", "black"),
                    ("2x", "bogie_trailing (or 1x N20)", "black"),
                    ("3x", "M3×12mm (Center + Kingpins)", "silver"),
                    ("4x", "M2.5×8mm Body Screws", "silver"),
                ],
                "arrows": [
                    (0.50, 0.16, 0.50, 0.36, ARROW_ORANGE, "M3 CENTER LOCK"),
                    (0.26, 0.72, 0.32, 0.58, ARROW_GREEN, "HO BOGIES", "bottom"),
                ],
                "bullets": [
                    "Slide chassis_a_black's center male dovetail tab squarely into chassis_b_black's female pocket & lock w/ 1x M3 bolt.",
                    "Bolt front Powered/Trailing & rear Trailing HO bogies at X = ±58 mm (Era 1) or ±72 mm (Era 2 & 3) w/ M3 kingpins.",
                    "Back kingpin nuts off 1/4 turn and roll-test the rigid 2-piece heavy-rail chassis smoothly across HO track!",
                ],
                "tip": "Orange Line is 100% 3rd-rail heavy rail (NO overhead pantographs!) — low clean roofline clears every bridge & tunnel!",
            },
            {
                "num": 2, "title": "2-HALF BULKHEAD STACK & GLAZING", "tag": "ELMER'S GLUE",
                "image": "ol_step2_halves.png",
                "stage_badge": ("PRINT QTY x2 PER HALF!", "#DC2626"),
                "parts": [
                    ("2x", "Lower + Stripe/Upper Halves", "orange"),
                    ("2x", "Nose Front / Mask Pieces", "black"),
                    ("2x", "Roof Halves (+2x E3 HVAC)", "silver"),
                    ("4x", "1.5mm Acrylic Side Halves", "acrylic"),
                    ("1x", "PVA Glue (Acrylic) + CA Gel", "white"),
                ],
                "arrows": [
                    (0.50, 0.14, 0.50, 0.30, ARROW_ORANGE, "JOIN AT CENTER DOOR"),
                    (0.84, 0.44, 0.68, 0.50, ARROW_GREEN, "SLIDE 4x ACRYLIC"),
                ],
                "bullets": [
                    "Print Qty 2 of every *_half_x2 STL — both symmetrical car halves meet invisibly inside the center double-door seam!",
                    "Click each half's horizontal color bands together along 0.25 mm snap lips, then glue the 2 halves cleanly at X = 0.",
                    "Tack 4x laser-cut 1.5 mm acrylic side strips & cab windshields inside using PVA white glue (NEVER CA super glue!).",
                ],
                "tip": "Cut all 3 Orange Line eras in one shot using orange_line_all_3_eras_master_glazing_sheet.{svg,dxf} (236×174 mm)!",
            },
            {
                "num": 3, "title": "ERA 1 (01100): STANDEE & GREY FRONTS", "tag": "ERA 1 • 96%",
                "image": "orange_era1_v2_iso.png",
                "stage_badge": ("1957–1981 • PULLMAN", "#ED8B00"),
                "parts": [
                    ("2x", "orange_era1_lower_orange_half", "orange"),
                    ("2x", "orange_era1_upper_grey_half", "grey"),
                    ("2x", "orange_era1_front_grey_x2", "grey"),
                    ("2x", "orange_era1_roof_silver_half", "silver"),
                    ("1x", "orange_era1_plaque (7.7g)", "orange"),
                ],
                "arrows": [
                    (0.84, 0.42, 0.78, 0.54, ARROW_ORANGE, "SNAP GREY NOSE"),
                    (0.48, 0.18, 0.44, 0.30, ARROW_GREEN, "5x VENT COWLS"),
                ],
                "bullets": [
                    "Stack Burnt-Orange lower halves → Medium Grey upper halves (featuring authentic standee transom bars & 3-bay windows!).",
                    "Snap 2x orange_era1_front_grey_x2 bulkheads onto both ends; tack 4x side strips (91.0×10.2 mm) + widened cab panes.",
                    "Click 2x semicircular arched silver roof halves on top (5 centerline vent cowls + drip rails — zero glue for access!).",
                ],
                "tip": "Era 1 01100 cars are shorter (192.7 mm = 55 ft prototype) than Era 2 & 3 (227.7 mm = 65 ft) — true HO length!",
            },
            {
                "num": 4, "title": "ERA 2 (01200): 1-D-2-D-2-D-1 & BROW", "tag": "ERA 2 • 96%",
                "image": "orange_era2_v2_iso.png",
                "stage_badge": ("1980–2022 • HAWKER", "#ED8B00"),
                "parts": [
                    ("2x", "orange_era2_skirt_silver_half", "silver"),
                    ("2x", "orange_era2_lower_orange_half", "orange"),
                    ("2x", "orange_era2_upper_white_half", "white"),
                    ("2x", "orange_era2_roof_grey_half", "grey"),
                    ("1x", "orange_era2_plaque (7.7g)", "orange"),
                ],
                "arrows": [
                    (0.82, 0.24, 0.78, 0.36, ARROW_ORANGE, "OAK GROVE BROW"),
                    (0.76, 0.70, 0.72, 0.60, ARROW_GREEN, "FLUTED SKIRT", "bottom"),
                ],
                "bullets": [
                    "Click corrugated Silver skirt halves (w/ stainless front bumper cages!) → Bright Orange lower → Tall White upper halves.",
                    "Verify exact 1-D-2-D-2-D-1 panoramic window rhythm; tack 4x 109.2×12.2 mm acrylic strips + tall 8.6×12.1 mm cab panes.",
                    "Click deepened arched Grey roof halves on top — features centered 'OAK GROVE' sign, red brow markers & air-horn port!",
                ],
                "tip": "Highlight the Ø2.6 mm recessed brow markers red & 'OAK GROVE' destination sign amber with fine paint pens!",
            },
            {
                "num": 5, "title": "ERA 3 (01400 #1458): FLUSH HVAC ROOF", "tag": "ERA 3 • 97%",
                "image": "orange_era3_v2_iso.png",
                "stage_badge": ("2019–NOW • CRRC #1458", "#ED8B00"),
                "parts": [
                    ("2x", "lower_silver + stripe_orange", "orange"),
                    ("2x", "upper_black + front_mask_black", "black"),
                    ("2x", "orange_era3_front_arch_orange", "orange"),
                    ("2x", "roof_silver + roof_hvac_black", "silver"),
                    ("1x", "orange_era3_plaque (7.7g)", "orange"),
                ],
                "arrows": [
                    (0.42, 0.14, 0.36, 0.24, ARROW_ORANGE, "DROP 2x FLUSH HVAC"),
                    (0.90, 0.44, 0.86, 0.56, ARROW_GREEN, "SNAP U-ARCH"),
                ],
                "bullets": [
                    "Stack Brushed Silver skirt → Vibrant Orange stripe → Sleek Matte Black upper halves + 4x 107.6×12.2 mm glazing.",
                    "Snap 2x Matte Black sculpted front masks & 2x Orange U-arch trim frames cleanly onto front & rear CRRC noses!",
                    "Drop 2x flat-printed orange_era3_roof_hvac_black_x2 cassettes into the corrugated stainless roof pockets (tiny CA dot).",
                ],
                "tip_type": "wire",
                "tip": "Fasten finished car shell to chassis w/ 4x M2.5×8 mm screws; keep roofs friction-fit for optional QT Py + LEDs!",
            },
            {
                "num": 6, "title": "TRACKSIDE PLAQUES & 3-ERA LINEUP!", "tag": "FINAL TOUCH",
                "image": "orange_all_3_eras_lineup_v2.png",
                "stage_badge": ("ALL 3 ERAS • 190.9 g PLA", ARROW_GREEN),
                "parts": [
                    ("3x", "orange_era1/2/3_plaque.stl", "orange"),
                    ("1x", "White/Silver M600 Swap", "white"),
                    ("Opt", "Longfellow / HO Track (08/09)", "black"),
                ],
                "arrows": [
                    (0.30, 0.68, 0.32, 0.78, ARROW_ORANGE, "M600 WHITE TEXT", "bottom"),
                    (0.68, 0.20, 0.60, 0.30, ARROW_GREEN, "96–97% CERTIFIED!"),
                ],
                "bullets": [
                    "Print all 3 Orange Line trackside plaques (74×26×14.8 mm) in MBTA Orange PLA with a 1-click M600 swap to White!",
                    "Inspect the crisp 3-era progression side-by-side: 01100 Pullman → 01200 Hawker Siddeley → 01400 CRRC #1458.",
                    "Set on standard 16.5 mm HO track or motorized shuttle layout — shares exact bogies & electronics with #3656!",
                ],
                "tip": "All 3 Orange Line eras certified 96%–97% PASS with 0% supports — every STL <= 126.5 mm prints effortlessly on MINI+!",
            },
        ],
    },

    # 13 MATTAPAN PCC TROLLEYS & RAISED TIMBER PLATFORM
    {
        "num": "13",
        "stem": "13_Mattapan_Trolley_and_Platform_LEGO_Manual",
        "title": "MATTAPAN PCC TROLLEYS & PLATFORM",
        "subtitle": "3 Art Deco PCC Eras (#3003 [93%] • #3268 [93%] • #3263 [94%])  +  Raised Timber Platform [93%]",
        "accent": "#DA291C",
        "badges": [("FILAMENT", "39–44g + 35g"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
        "steps": [
            {
                "num": 1, "title": "1-PIECE ART DECO SHELLS & GLAZING", "tag": "ELMER'S GLUE",
                "image": "mp_step1_pcc.png",
                "stage_badge": ("NO CA GLUE ON ACRYLIC!", "#DC2626"),
                "parts": [
                    ("1x", "mattapan_era*_chassis_black", "black"),
                    ("1x", "Lower + Belt + Upper Shells", "orange"),
                    ("1x", "Roof (+E3 White HVAC)", "silver"),
                    ("1x", "1.5mm PCC Acrylic Glazing", "acrylic"),
                    ("2x", "HO Bogies + M3 Kingpins", "black"),
                ],
                "arrows": [
                    (0.50, 0.14, 0.50, 0.30, ARROW_ORANGE, "1-PIECE BULLET STACK"),
                    (0.84, 0.44, 0.68, 0.50, ARROW_GREEN, "SLIDE ACRYLIC"),
                ],
                "bullets": [
                    "Mount front Powered/Trailing & rear Trailing HO bogies at X = ±43.0 mm on the 1-piece chassis (back M3 off 1/4 turn).",
                    "Click each era's seamless 1-piece bullet shell (162.7 mm!) together — Era 1 & 3 include the crisp 0.95 mm Maroon beltline!",
                    "Tack laser-cut 1.5 mm acrylic side strips (128 mm), V-split windshields, corner wraps & stern glass using PVA white glue.",
                ],
                "tip": "All 3 PCC eras + canopy glazing cut from ONE sheet: mattapan_pcc_all_3_eras_glazing_1_5mm_acrylic.{svg,dxf}!",
            },
            {
                "num": 2, "title": "ERA 1 (#3003) & ERA 2 (#3268) PCCs", "tag": "ERA 1–2 • 93%",
                "image": "mp_step2_era1_era2_combo.png",
                "stage_badge": ("1945–1999 • PULLMAN PCC", "#DA291C"),
                "parts": [
                    ("1x", "Era 1: Orange/Maroon/Cream", "cream"),
                    ("1x", "Era 2: Green/White/Grey", "green"),
                    ("2x", "mattapan_trolley_pole_black", "black"),
                    ("2x", "mattapan_era1 & era2_plaque", "red"),
                ],
                "arrows": [
                    (0.18, 0.30, 0.38, 0.30, ARROW_ORANGE, "SINGLE-TIER", "bottom"),
                    (0.18, 0.72, 0.38, 0.72, ARROW_GREEN, "ROOF LOUVERS", "bottom"),
                ],
                "bullets": [
                    "Era 1 (#3003, 1945–1968): Orange lower → Maroon pinstripe → Cream tall single-tier windows (NO standees!) → Cream roof.",
                    "Era 2 (#3268, 1968–1999): Forest Green lower → White main+standee windows → Grey roof w/ symmetrical dark louver pads!",
                    "Press 1x flat-printed mattapan_trolley_pole_black into each rear roof swivel socket (X = -50 mm, angled rearward).",
                ],
                "tip": "Print mattapan_trolley_pole_black at 0.15 mm / 100% infill (only 0.3 g each — print 1–2 extra spares on the plate!).",
            },
            {
                "num": 3, "title": "ERA 3 (#3263): WHITE HVAC & POLE", "tag": "ERA 3 • 94%",
                "image": "mattapan_era3_v2_iso.png",
                "stage_badge": ("2000–NOW • HERITAGE #3263", "#DA291C"),
                "parts": [
                    ("1x", "era3_lower_orange + belt_maroon", "orange"),
                    ("1x", "era3_upper_cream + roof_silver", "cream"),
                    ("1x", "mattapan_era3_hvac_white (5.4g)", "white"),
                    ("1x", "mattapan_trolley_pole_black", "black"),
                    ("1x", "mattapan_era3_plaque (7.5g)", "red"),
                ],
                "arrows": [
                    (0.76, 0.16, 0.62, 0.30, ARROW_ORANGE, "SNAP WHITE HVAC"),
                    (0.16, 0.28, 0.29, 0.20, ARROW_GREEN, "TROLLEY POLE", "bottom"),
                ],
                "bullets": [
                    "Stack Tangerine Orange lower → Maroon pinstripe → Cream standee upper → Silver roof (w/ silver forehead capsule mask!).",
                    "Snap the bulky rounded White mattapan_era3_hvac_white fairing pod cleanly onto the roof crown (102.4 mm long!).",
                    "Press mattapan_trolley_pole_black into rear socket & fasten shell to chassis w/ 4x M2.5×8 mm screws (keep roof removable!).",
                ],
                "tip_type": "wire",
                "tip": "Add a warm-white 3 mm cyclops headlight LED + 2x cabin LEDs inside the removable roof for glowing evening runs!",
            },
            {
                "num": 4, "title": "PLATFORM BASE, TACTILE & TIMBER RAMP", "tag": "PLATFORM",
                "image": "mp_step4_plat_ramp.png",
                "stage_badge": ("176 × 44 × 44 mm PLATFORM", "#5C3A21"),
                "parts": [
                    ("1x", "mattapan_platform_base (15.8g)", "stone"),
                    ("1x", "mattapan_platform_tactile (0.8g)", "yellow"),
                    ("1x", "mattapan_raised_timber_ramp", "walnut"),
                ],
                "arrows": [
                    (0.54, 0.16, 0.54, 0.34, ARROW_ORANGE, "DROP TIMBER RAMP"),
                    (0.46, 0.72, 0.46, 0.58, ARROW_GREEN, "SNAP YELLOW TACTILE", "bottom"),
                ],
                "bullets": [
                    "Print mattapan_platform_base (Concrete/Marble PLA) & snap bright yellow mattapan_platform_tactile_yellow into front groove.",
                    "Print mattapan_raised_timber_ramp in Dark Walnut / Chocolate Brown PLA (0.15 mm) — includes built-in lattice & ADA rails!",
                    "Drop the timber ramp squarely into the twin 14×14 mm registration sockets on the concrete pad (tiny dot of CA underneath).",
                ],
                "tip": "Paint the raised tubular steel ADA handrail along the inner ramp wall metallic silver for instant Capen St realism!",
            },
            {
                "num": 5, "title": "LATTICE, BRIDGE PLATE, CANOPY & SIGN", "tag": "LASER + SNAP",
                "image": "mp_step5_plat_finish.png",
                "stage_badge": ("OPTIONAL 1.5mm WOOD KIT", "#C69C6D"),
                "parts": [
                    ("1x", "mattapan_bridge_plate_silver", "silver"),
                    ("1x", "mattapan_platform_canopy_silver", "silver"),
                    ("1x", "mattapan_station_sign (0.7g)", "red"),
                    ("Opt", "1.5mm Wood Lattice & Planks", "wood"),
                ],
                "arrows": [
                    (0.54, 0.14, 0.46, 0.28, ARROW_ORANGE, "SNAP 4-POST CANOPY"),
                    (0.18, 0.22, 0.22, 0.36, ARROW_GREEN, "CAPEN ST SIGN"),
                    (0.78, 0.78, 0.68, 0.66, ARROW_BLUE, "WOOD LATTICE", "bottom"),
                ],
                "bullets": [
                    "Optional laser upgrade: glue walnut-stained 1.5 mm basswood diamond lattice skirts & scored plank deck overlays onto ramp!",
                    "Snap portrait silver diamond-plate mattapan_bridge_plate_silver (15.2×17.6 mm) into the mini-high crest trackside slot.",
                    "Drop slim 1.85 mm tubular mattapan_platform_canopy_silver into its 4 round sockets & press 'CAPEN ST' sign into right sockets!",
                ],
                "tip": "Print mattapan_platform_canopy_silver upside-down (pre-oriented!) w/ 5 mm brim — optional 44×39 mm clear acrylic roof fits on top!",
            },
            {
                "num": 6, "title": "BOARD AT CAPEN ST & RUN PCC FLEET!", "tag": "FINAL TOUCH",
                "image": "mattapan_platform_v2_hero.png",
                "stage_badge": ("93–94% CERTIFIED PASS!", ARROW_GREEN),
                "parts": [
                    ("3x", "mattapan_era1/2/3_plaque.stl", "red"),
                    ("1x", "Completed Platform + PCCs", "walnut"),
                    ("1x", "16.5mm HO Track (Booklet 09)", "black"),
                ],
                "arrows": [
                    (0.18, 0.26, 0.16, 0.38, ARROW_ORANGE, "RED CAPEN ST"),
                    (0.46, 0.42, 0.44, 0.52, ARROW_GREEN, "PORTRAIT BRIDGE"),
                ],
                "bullets": [
                    "Print all 3 Mattapan era plaques in MBTA Red PLA (M600 swap to White) & highlight 'CAPEN ST' sign red bar / white text!",
                    "Set the raised platform right beside 16.5 mm HO track (Y = +14.5 mm) — clears every 29.2 mm PCC trolley cleanly.",
                    "Line up #3003, #3268, or #3263's center door squarely beside the silver bridge plate for authentic Mattapan boarding!",
                ],
                "tip": "All 25 Mattapan PCC + Platform STLs fit Prusa MINI+ (<= 176 mm) with 0% supports (157.8 g total for all 3 cars + platform)!",
            },
        ],
    },
]


def main():
    render_all_step_scenes(force=False)
    build_mattapan_era1_era2_combo()
    print(f"Generating {len(MANUALS)} LEGO-grade expansion build manuals (PNG + PDF)...")
    for m in MANUALS:
        render_manual_page(m)
    print(f"\nALL {len(MANUALS)} Expansion LEGO manuals created in {OUT_DIR}!")


if __name__ == "__main__":
    main()
