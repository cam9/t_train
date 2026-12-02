#!/usr/bin/env python3
"""
LEGO-Grade Visual Step-by-Step Build Manual Generator — Phase 4: Commuter Rail
==============================================================================
Generates the print-ready 1800x2400px (300-DPI-style) PNG + PDF instruction
booklet matching the exact visual language of docs/manuals/01_Green_Line_3656_LEGO_Manual.png:
  - docs/manuals/14_Commuter_Rail_All_3_Eras_LEGO_Manual.png
  - docs/manuals/14_Commuter_Rail_All_3_Eras_LEGO_Manual.pdf

Combines true exploded isometric OpenSCAD step renders (Step 1 Chassis + Bogies
and Step 6 3-Era M600 Plaques & Consist Lineup) with certified v2 Commuter Rail
renders from renders/cr_era*_v2_consist.png and renders/cr_hero_*_v2.png!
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
STEP_CACHE = "/tmp/mbta_lego_steps_cr14"
SCAD_SCENE = os.path.join(STEP_CACHE, "cr_lego_step_scenes.scad")

os.makedirs(OUT_DIR, exist_ok=True)
os.makedirs(STEP_CACHE, exist_ok=True)

# -----------------------------------------------------------------------------
# Font Loader (DejaVu Sans — Exact Parity w/ Core Booklets 01–13)
# -----------------------------------------------------------------------------
FONT_BOLD = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
FONT_REG = "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
FONT_MONO = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"


def get_font(size, bold=False, mono=False):
    path = FONT_MONO if mono else (FONT_BOLD if bold else FONT_REG)
    return ImageFont.truetype(path, size)


# -----------------------------------------------------------------------------
# Color Palette (Classic LEGO Instruction Booklet + MBTA Commuter Rail Purple)
# -----------------------------------------------------------------------------
CR_PURPLE = "#80276C"        # Official MBTA Commuter Rail Purple
CR_PURPLE_LIGHT = "#9C3484"  # Bright diagonal slash in header
CR_PURPLE_DARK = "#5A184C"   # Deep purple badge accent
CR_YELLOW = "#F7CE14"        # MBTA Commuter Rail safety yellow accent
PAGE_BG = "#F6F3F9"
CARD_BG = "#FFFFFF"
CARD_BORDER = "#CFC0D8"
CARD_SHADOW = "#DFD4E6"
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
    "purple": "#80276C",
    "burgundy": "#782457",
    "magenta": "#B2308F",
    "yellow": "#F7CE14",
    "white": "#F8FAFC",
    "silver": "#94A3B8",
    "grey": "#64748B",
    "black": "#1F2937",
    "acrylic": "#334155",
    "elec": "#2563EB",
    "brass": "#CA8A04",
}

# -----------------------------------------------------------------------------
# OpenSCAD Step Scenes (Step 1 Exploded Heavy-Rail Chassis & Step 6 3-Era Lineup)
# -----------------------------------------------------------------------------
SCAD_TEMPLATE = f"""
include <{CAD_DIR}/params.scad>;
use <{CAD_DIR}/track.scad>;
use <{CAD_DIR}/chassis_and_bogies.scad>;
use <{CAD_DIR}/commuter_rail_common.scad>;
use <{CAD_DIR}/commuter_rail_era1.scad>;
use <{CAD_DIR}/commuter_rail_era2.scad>;
use <{CAD_DIR}/commuter_rail_era3.scad>;

scene = "cr_step1_chassis_bogies";
$fn = 36;

c_silver      = [0.81, 0.83, 0.85];
c_e1_purple   = [0.47, 0.14, 0.34];
c_e2_purple   = [0.56, 0.17, 0.46];
c_e3_purple   = [0.70, 0.19, 0.56];
c_e3_rt_purp  = [0.54, 0.15, 0.44];
c_yellow      = [0.98, 0.82, 0.06];
c_black       = [0.14, 0.15, 0.17];
c_glass       = [0.07, 0.09, 0.12];
c_white       = [0.99, 0.99, 1.00];
c_motor       = [0.80, 0.82, 0.86];
c_plaque_bg   = [0.46, 0.13, 0.39];
c_track       = [0.22, 0.23, 0.25];
c_brass       = [0.88, 0.74, 0.34];
c_hl          = [1.00, 0.96, 0.82];
c_red         = [0.95, 0.12, 0.10];

module w_idler(ax_x) {{
    for (sy = [-1, 1])
        color(c_black) translate([ax_x, sy * (wheel_y_flange + wheel_flange_w + wheel_tread_w), axle_z])
            rotate([sy > 0 ? 90 : -90, 0, 0]) idler_wheel();
    color([0.82, 0.84, 0.87]) translate([ax_x, 0, axle_z]) rotate([90, 0, 0])
        cylinder(d=idler_axle_d, h=idler_axle_len, center=true, $fn=16);
}}

module w_drive(ax_x) {{
    for (sy = [-1, 1]) {{
        color(c_black) translate([ax_x, sy * 6.0, axle_z])
            rotate([sy > 0 ? -90 : 90, 0, 0]) drive_wheel();
        color([0.06, 0.06, 0.07]) translate([ax_x, sy * rail_center_half, axle_z])
            rotate([90, 0, 0]) rotate_extrude($fn=24) translate([wheel_tread_d/2, 0]) circle(r=0.65, $fn=14);
    }}
}}

module bogie_pow_assy() {{
    color(c_black) {{ bogie_powered_half(side=-1); bogie_powered_half(side=1); }}
    color(c_motor) n20_worm_envelope(clearance=0);
    w_drive(drive_axle_dx);
    w_idler(trail_axle_dx);
}}

module bogie_trl_assy() {{
    color(c_black) bogie_trailing();
    w_idler(-bogie_wb_trail/2);
    w_idler( bogie_wb_trail/2);
}}

// === STEP 1: Exploded Interlocking Front + Rear Heavy-Rail Chassis & HO Bogies ===
if (scene == "cr_step1_chassis_bogies") {{
    translate([ 76, 0, 0]) bogie_pow_assy();
    translate([-76, 0, 0]) bogie_trl_assy();

    // Front & rear interlocking HSP46 heavy-rail chassis halves hovering apart at X = +/-11 mm
    color([0.20, 0.22, 0.25]) translate([ 11, 0, 16]) cr_era3_hsp46_chassis_front_black();
    color([0.20, 0.22, 0.25]) translate([-11, 0, 16]) cr_era3_hsp46_chassis_rear_black();

    // Highlight yellow M3 kingpin & center-lock bolt indicators
    for (bx = [-76, 76])
        color(c_silver) translate([bx, 0, 34]) cylinder(d=3.2, h=9.0, $fn=18);
    color(c_yellow) translate([0, 0, 32]) cylinder(d=3.2, h=9.0, $fn=18);

    // Reference HO track underneath
    color(c_track) translate([-145, 0, -rail_top_z]) {{
        track_straight(135);
        translate([135, 0, 0]) track_straight(135);
    }}
}}

// === STEP 6: 3-Era M600 Purple/White Museum Plaques & Coupled Consist Lineup ===
module mini_era1_loco() {{
    for (bx = [-56, 56]) translate([bx, 0, 0]) bogie_trl_assy();
    color(c_black)     {{ cr_era1_f40ph_chassis_front_black(); cr_era1_f40ph_chassis_rear_black(); }}
    color(c_silver)    {{ cr_era1_f40ph_lower_front_silver(); cr_era1_f40ph_lower_rear_silver(); }}
    color(c_e1_purple) {{ cr_era1_f40ph_band_front_purple(); cr_era1_f40ph_band_rear_purple(); }}
    color(c_silver)    {{ cr_era1_f40ph_upper_front_silver(); cr_era1_f40ph_upper_rear_silver(); }}
    color(c_yellow)    cr_era1_f40ph_trim_yellow_assembled();
    color(c_black)     cr_era1_f40ph_details_black_assembled();
    color(c_white)     cr_era1_f40ph_accents_white_assembled();
    color(c_glass)     translate([74, 0, 43]) cube([27, 34.4, 6.8], center=true);
    color(c_brass)     translate([88.2, 0, 49.4]) rotate([0, 90, 0]) cylinder(d1=3.9, d2=2.3, h=3.2, $fn=18);
}}

module mini_era2_loco() {{
    for (bx = [-62, 62]) translate([bx, 0, 0]) bogie_trl_assy();
    color(c_black)     {{ cr_era2_gp40mc_chassis_front_black(); cr_era2_gp40mc_chassis_rear_black(); }}
    color(c_e2_purple) {{ cr_era2_gp40mc_hood_front_purple(); cr_era2_gp40mc_hood_rear_purple(); }}
    color(c_silver)    {{ cr_era2_gp40mc_mid_front_silver(); cr_era2_gp40mc_mid_rear_silver(); }}
    color(c_black)     cr_era2_gp40mc_radiator_rear_black_assembled();
    color(c_yellow)    cr_era2_gp40mc_trim_yellow_assembled();
    color(c_white)     cr_era2_gp40mc_accents_white_assembled();
    color(c_glass)     translate([58, 0, 43.2]) cube([20, 32, 6.5], center=true);
}}

module mini_era3_loco() {{
    for (bx = [-76, 76]) translate([bx, 0, 0]) bogie_trl_assy();
    color(c_black)     {{ cr_era3_hsp46_chassis_front_black(); cr_era3_hsp46_chassis_rear_black(); }}
    color(c_e3_purple) {{ cr_era3_hsp46_nose_front_purple(); cr_era3_hsp46_band_rear_purple(); }}
    color(c_silver)    {{ cr_era3_hsp46_body_front_silver(); cr_era3_hsp46_body_rear_silver(); }}
    color(c_black)     cr_era3_hsp46_details_black_assembled();
    color(c_yellow)    cr_era3_hsp46_trim_yellow_assembled();
    color(c_white)     cr_era3_hsp46_roundels_white_assembled();
    color(c_glass)     translate([96, 0, 42.8]) cube([42, 32, 7.0], center=true);
}}

module mini_era3_rotem_front_half() {{
    translate([84, 0, 0]) bogie_trl_assy();
    color(c_black)      cr_era3_rotem_chassis_front_black();
    color(c_silver)     cr_era3_rotem_lower_front_silver();
    color(c_e3_rt_purp) cr_era3_rotem_band_front_purple();
    color(c_silver)     cr_era3_rotem_upper_front_silver();
    color(c_black)      cr_era3_rotem_cab_brow_black_assembled();
    color(c_glass)      translate([46, 0, 31.8]) cube([82, 32.8, 24.0], center=true);
}}

if (scene == "cr_step6_3era_plaques") {{
    // 3 parallel tracks showcasing all 3 Commuter Rail eras + M600 Purple/White plaques!
    for (ty = [0, 66, 132]) {{
        color(c_track) translate([-145, ty, -rail_top_z]) {{
            track_straight(135);
            translate([135, 0, 0]) track_straight(135);
        }}
    }}

    // Front track (Y=0): Era 3 HSP46 #2034 + Era 3 M600 Plaque
    translate([0, 0, 0]) mini_era3_loco();
    translate([8, -33, -rail_top_z]) {{
        color(c_plaque_bg) cr_era3_plaque("base");
        color(c_white)     cr_era3_plaque("letters");
    }}

    // Middle track (Y=66): Era 2 GP40MC #1138 + Era 2 M600 Plaque
    translate([10, 66, 0]) mini_era2_loco();
    translate([22, 66 - 31, -rail_top_z]) {{
        color(c_plaque_bg) cr_era2_plaque("base");
        color(c_white)     cr_era2_plaque("letters");
    }}

    // Rear track (Y=132): Era 1 F40PH #1011 + Era 1 M600 Plaque
    translate([20, 132, 0]) mini_era1_loco();
    translate([34, 132 - 31, -rail_top_z]) {{
        color(c_plaque_bg) cr_era1_plaque("base");
        color(c_white)     cr_era1_plaque("letters");
    }}
}}
"""

SCAD_CAMERAS = {
    "cr_step1_chassis_bogies": (0, 0, 18, 62, 0, 322, 460),
    "cr_step6_3era_plaques":   (8, 54, 18, 58, 0, 322, 600),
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
    print(f"Rendering {len(todo)} OpenSCAD Commuter Rail step diagrams...")
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as ex:
        futs = {ex.submit(render_one_scad, name, cam): name for name, cam in todo}
        for fut in concurrent.futures.as_completed(futs):
            name, _ = fut.result()
            print(f"  Rendered {name}")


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
    # Normalize near-white OpenSCAD background to pure white for seamless blend
    if min(bg_rgb) >= 242 and bg_rgb != (255, 255, 255):
        bg2 = Image.new("RGB", im.size, bg_rgb)
        d2 = ImageChops.difference(im, bg2).convert("L")
        bg_mask = d2.point(lambda p: 255 if p <= 6 else 0)
        white_img = Image.new("RGB", im.size, (255, 255, 255))
        im = Image.composite(white_img, im, bg_mask)
    return im


def build_step5_glazing_trim_combo():
    """Create crisp dual hero close-up showcase of GP40MC rails/plow + Rotem acrylic/trim."""
    out_path = os.path.join(STEP_CACHE, "cr_step5_glazing_trim_combo.png")
    im1 = crop_studio_image(os.path.join(ARTIFACT_RENDERS, "cr_hero_gp40mc_v2.png"), pad_frac=0.02)
    im2 = crop_studio_image(os.path.join(ARTIFACT_RENDERS, "cr_hero_rotem_v2.png"), pad_frac=0.02)
    W, H = 960, 720
    canvas = Image.new("RGB", (W, H), (255, 255, 255))
    draw = ImageDraw.Draw(canvas)
    for idx, (im_src, lbl, badge_col) in enumerate([
        (im1, "GP40MC #1138: SILVER RAILS & V-PLOW", CR_PURPLE),
        (im2, "ROTEM #1803: 1.5mm LASER ACRYLIC", "#334155"),
    ]):
        box_y0 = 6 + idx * 358
        box_h = 346
        scale = min((W - 180) / im_src.width, (box_h - 48) / im_src.height)
        nw, nh = int(im_src.width * scale), int(im_src.height * scale)
        rs = im_src.resize((nw, nh), Image.Resampling.LANCZOS)
        # Shift slightly left so right-hand callout arrows sit in crisp open white space
        canvas.paste(rs, (24, box_y0 + 44 + (box_h - 48 - nh) // 2))
        f = get_font(19, bold=True)
        bb = draw.textbbox((0, 0), lbl, font=f)
        tw = bb[2] - bb[0]
        draw.rounded_rectangle([14, box_y0 + 6, 14 + tw + 22, box_y0 + 38], radius=9, fill=badge_col)
        draw.text((25, box_y0 + 11), lbl, font=f, fill="#FFFFFF")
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

    # --- 1. TOP BRIGHT MBTA COMMUTER PURPLE / WHITE HEADER BAND (y = 0 .. 214) ---
    draw.rectangle([0, 0, W, 196], fill=CR_PURPLE)
    draw.polygon([(1250, 0), (W, 0), (W, 196), (1170, 196)], fill=CR_PURPLE_LIGHT)
    draw.rectangle([0, 196, W, 204], fill="#FFFFFF")
    draw.rectangle([0, 204, W, 214], fill=CR_YELLOW)

    # Iconic MBTA (T) Roundel on far left
    cx, cy, r = 98, 98, 58
    draw.ellipse([cx - r, cy - r, cx + r, cy + r], fill="#FFFFFF", outline="#111111", width=7)
    f_t = get_font(76, bold=True)
    tb = draw.textbbox((0, 0), "T", font=f_t)
    draw.text((cx - (tb[2] - tb[0]) // 2, cy - (tb[3] - tb[1]) // 2 - 8), "T", font=f_t, fill="#111111")

    # Top-Right Spec Badges (FILAMENT / LAYER / SUPPORTS)
    bx = W - 44
    for b_lbl, b_val in reversed(badges):
        f_bl = get_font(15, bold=True)
        f_bv = get_font(21, bold=True)
        w1 = draw.textbbox((0, 0), b_lbl, font=f_bl)[2]
        w2 = draw.textbbox((0, 0), b_val, font=f_bv)[2]
        bw = max(w1, w2) + 30
        bx -= bw
        draw.rounded_rectangle([bx, 42, bx + bw, 152], radius=14, fill="#FFFFFF")
        draw.rounded_rectangle([bx, 42, bx + bw, 74], radius=14, fill="#F3E6F0")
        draw.rectangle([bx, 60, bx + bw, 76], fill="#F3E6F0")
        draw.text((bx + (bw - w1) // 2, 49), b_lbl, font=f_bl, fill=CR_PURPLE)
        draw.text((bx + (bw - w2) // 2, 96), b_val, font=f_bv, fill=INK_DARK)
        bx -= 14

    max_hdr_w = bx - 182 - 14

    # Booklet Number Pill (high-contrast Safety Yellow pill with crisp dark ink)
    pill_f = get_font(21, bold=True)
    pill_txt = f"BOOKLET {booklet_num}  •  1:87 HO SCALE"
    pbb = draw.textbbox((0, 0), pill_txt, font=pill_f)
    draw.rounded_rectangle([182, 24, 182 + (pbb[2] - pbb[0]) + 32, 62], radius=16, fill=CR_YELLOW)
    draw.text((198, 30), pill_txt, font=pill_f, fill=INK_DARK)

    # Auto-fitted Main Title & Subtitle
    f_title = fit_single_line_font(draw, title, max_hdr_w, start_size=42, min_size=26, bold=True)
    f_sub = fit_single_line_font(draw, subtitle, max_hdr_w, start_size=20, min_size=14, bold=False)
    draw.text((182, 76), title, font=f_title, fill="#FFFFFF")
    draw.text((182, 136), subtitle, font=f_sub, fill="#F8E2F4")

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
        draw.rounded_rectangle([x0 + 5, y0 + 6, x1 + 5, y1 + 6], radius=20, fill=CARD_SHADOW)
        draw.rounded_rectangle([x0, y0, x1, y1], radius=20, fill=CARD_BG, outline=CARD_BORDER, width=3)

        # Card Header Strip
        hdr_h = 74
        draw.rounded_rectangle([x0 + 3, y0 + 3, x1 - 3, y0 + hdr_h], radius=17, fill="#F8F3FA")
        draw.rectangle([x0 + 3, y0 + hdr_h - 18, x1 - 3, y0 + hdr_h], fill="#F8F3FA")
        draw.line([(x0 + 3, y0 + hdr_h), (x1 - 3, y0 + hdr_h)], fill="#DFCFE6", width=2)

        # Giant LEGO Step Number Badge
        num_str = str(step["num"])
        draw.rounded_rectangle([x0 + 16, y0 + 10, x0 + 80, y0 + 65], radius=14, fill=CR_PURPLE)
        f_num = get_font(42, bold=True)
        nbb = draw.textbbox((0, 0), num_str, font=f_num)
        draw.text((x0 + 48 - (nbb[2] - nbb[0]) // 2, y0 + 13), num_str, font=f_num, fill="#FFFFFF")

        # Step Tag Pill
        tag = step.get("tag", "SNAP-FIT")
        tag_col = (
            ARROW_BLUE if ("WIRE" in tag or "LED" in tag)
            else (ARROW_ORANGE if ("GLUE" in tag or "LASER" in tag)
                  else (ARROW_GREEN if "FINAL" in tag else accent))
        )
        f_tag = get_font(15, bold=True)
        tbb = draw.textbbox((0, 0), tag, font=f_tag)
        tag_w = (tbb[2] - tbb[0]) + 22
        draw.rounded_rectangle([x1 - 16 - tag_w, y0 + 20, x1 - 16, y0 + 52], radius=12, fill=tag_col)
        draw.text((x1 - 16 - tag_w + 11, y0 + 27), tag, font=f_tag, fill="#FFFFFF")

        max_title_w = (x1 - 16 - tag_w - 14) - (x0 + 94)
        f_st = fit_single_line_font(draw, step["title"], max_title_w, start_size=22, min_size=15, bold=True)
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
            draw.text((px0 + 33, cur_y + 2), qtxt, font=f_qty, fill=CR_PURPLE)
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
            src_im = crop_studio_image(img_src, pad_frac=step.get("pad_frac", 0.03))
            avail_w, avail_h = sw - 16, sh - 22
            scale = min(avail_w / src_im.width, avail_h / src_im.height)
            nw, nh = max(1, int(src_im.width * scale)), max(1, int(src_im.height * scale))
            resized = src_im.resize((nw, nh), Image.Resampling.LANCZOS)
            ox = sx0 + (sw - nw) // 2
            oy = sy0 + (sh - nh) // 2 + step.get("img_y_offset", 0)
            img.paste(resized, (ox, oy))
        else:
            raise FileNotFoundError(f"Missing render image for step {step['num']}: {img_src}")

        # Directional arrows (clamped strictly inside stage box)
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
            draw.ellipse([x0 + 18, iy + 1, x0 + 38, iy + 21], fill=CR_PURPLE)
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
    draw.line([(42, 2332), (W - 42, 2332)], fill="#D4C2DC", width=2)
    f_ft = get_font(18, bold=False)
    f_ftb = get_font(20, bold=True)
    draw.text(
        (44, 2348),
        f"MBTA Train Diorama (1:87 HO)  •  {title}  •  Prusa MINI+ Zero-Support Build (55 STLs)",
        font=f_ft,
        fill=INK_MUTED,
    )
    pg_str = f"PAGE {booklet_num}"
    pgbb = draw.textbbox((0, 0), pg_str, font=f_ftb)
    pgw = pgbb[2] - pgbb[0] + 34
    draw.rounded_rectangle([W - 44 - pgw, 2342, W - 44, 2382], radius=12, fill=CR_PURPLE)
    draw.text((W - 44 - pgw + 17, 2350), pg_str, font=f_ftb, fill="#FFFFFF")

    stem = manual_spec["stem"]
    png_path = os.path.join(OUT_DIR, f"{stem}.png")
    pdf_path = os.path.join(OUT_DIR, f"{stem}.pdf")
    img.save(png_path, "PNG", optimize=True)
    img.convert("RGB").save(pdf_path, "PDF", resolution=150.0)
    print(f"  Saved {os.path.relpath(png_path, ROOT)} + .pdf")
    return png_path, pdf_path


# -----------------------------------------------------------------------------
# Specification for Booklet 14: MBTA Commuter Rail Fleet (All 3 Eras — 55 STLs)
# -----------------------------------------------------------------------------
COMMUTER_RAIL_MANUAL = {
    "num": "14",
    "stem": "14_Commuter_Rail_All_3_Eras_LEGO_Manual",
    "title": "MBTA COMMUTER RAIL FLEET (ALL 3 ERAS)",
    "subtitle": "55 STLs • Era 1 F40PH+Single [89.5%] • Era 2 GP40MC+Kawasaki [90.3%] • Era 3 HSP46+Rotem [91.8%]",
    "accent": CR_PURPLE,
    "badges": [("FILAMENT", "~165–190 g/era"), ("LAYER", "0.15 mm"), ("SUPPORTS", "NONE 0%")],
    "steps": [
        {
            "num": 1,
            "title": "CHASSIS, INTERLOCK HALVES & HO BOGIES",
            "tag": "DRIVETRAIN",
            "image": "cr_step1_chassis_bogies.png",
            "stage_badge": ("ALL 55 STLs <= 133.8 mm!", CR_PURPLE),
            "parts": [
                ("2x", "*_chassis_front + rear_black", "black"),
                ("2x", "bogie_trailing (or 1x N20)", "black"),
                ("8x", "idler_wheel + 4x Ø2×25 pins", "silver"),
                ("3x", "M3×12mm Kingpins + Lock", "silver"),
                ("4x", "M2.5×8mm Body Screws", "silver"),
            ],
            "arrows": [
                (0.50, 0.15, 0.50, 0.34, ARROW_ORANGE, "JOIN FRONT + REAR"),
                (0.74, 0.80, 0.66, 0.60, ARROW_GREEN, "BOLT HO BOGIES", "bottom"),
            ],
            "bullets": [
                "Join each locomotive or coach front + rear black chassis half cleanly at X = 0 (symmetric *_half_ STLs print Qty 2!).",
                "Bolt front Powered (GW1812-N20) or Trailing bogie + rear Trailing bogie into bolsters w/ M3×12 mm kingpins.",
                "Back M3 nuts off 1/4 turn so bogies swivel freely; verify integral V-snowplows & diesel tanks clear HO rails!",
            ],
            "tip": "All 55 STLs fit Prusa MINI+ (<= 133.8 mm) with 0% supports — every chassis prints inverted flat on Z = 0!",
        },
        {
            "num": 2,
            "title": "ERA 1: F40PH #1011 + SINGLE COACH #354",
            "tag": "ERA 1 • 89.5%",
            "image": "cr_era1_v2_consist.png",
            "pad_frac": 0.02,
            "stage_badge": ("1978–1990s • 18 STLs (165.4g)", "#782457"),
            "parts": [
                ("6x", "f40ph lower/band/upper (F+R)", "burgundy"),
                ("3x", "f40ph details + trim + white", "yellow"),
                ("6x", "coach lower/band/roof (x2)", "silver"),
                ("3x", "coach trim (x2) + white", "white"),
                ("1x", "cr_era1_plaque_purple (13.5g)", "purple"),
            ],
            "arrows": [
                (0.78, 0.18, 0.74, 0.36, ARROW_ORANGE, "F40PH #1011 (V-NOSE)"),
                (0.26, 0.18, 0.30, 0.34, ARROW_GREEN, "COACH #354 (-7.5mm)"),
            ],
            "bullets": [
                "Stack F40PH #1011 front + rear halves: Silver lower → Burgundy-Purple band → Silver cab/roof (4 roof fan blisters!).",
                "Print Qty 2 of symmetric Single-Level Coach #354 *_half_ STLs; join at X = 0 & snap flat-packed end diaphragms.",
                "Verify authentic Era 1 step: Coach #354 sits 7.5 mm lower (47.3 mm) than F40PH #1011 (54.8 mm) w/ fluted skirts!",
            ],
            "tip": "Touch up F40PH #1011's nose bell brass, upper brow markers red, and white '1011' / '354' boards w/ fine paint pens!",
        },
        {
            "num": 3,
            "title": "ERA 2: GP40MC #1138 + KAWASAKI #746",
            "tag": "ERA 2 • 90.3%",
            "image": "cr_era2_v2_consist.png",
            "pad_frac": 0.02,
            "stage_badge": ("1997–2014 • 16 STLs (185.2g)", CR_PURPLE),
            "parts": [
                ("4x", "gp40mc hood_purple + mid_silv", "purple"),
                ("1x", "gp40mc_radiator_rear_black", "black"),
                ("2x", "gp40mc trim_yellow + white", "yellow"),
                ("6x", "kawasaki lower/band/upper x2", "silver"),
                ("1x", "cr_era2_plaque_purple (13.5g)", "purple"),
            ],
            "arrows": [
                (0.72, 0.18, 0.68, 0.36, ARROW_ORANGE, "FLARED RADIATOR & CAB"),
                (0.26, 0.16, 0.32, 0.32, ARROW_GREEN, "KAWASAKI BI-LEVEL"),
            ],
            "bullets": [
                "Stack GP40MC #1138: Purple Canadian Safety Cab & narrow hood → Silver chevron/mid-hood → Flared Black radiator cap!",
                "Print Qty 2 of symmetric Kawasaki #746 *_half_ STLs: Drop-belly silver lower → Stepped purple band → 45°-eave upper.",
                "Mount GP40MC's silver wrap-around walkway rails, 4-pane Canadian cab glass & yellow end-stair grab irons onto deck!",
            ],
            "tip": "Kawasaki #746's purple band steps DOWN 2.4 mm at each vestibule for the tall ADA window — orient both halves identically!",
        },
        {
            "num": 4,
            "title": "ERA 3: HSP46 #2034 + ROTEM CAB #1803",
            "tag": "ERA 3 • 91.8%",
            "image": "cr_era3_v2_consist.png",
            "pad_frac": 0.02,
            "stage_badge": ("2014–NOW • 21 STLs (190.2g)", "#9B287B"),
            "parts": [
                ("4x", "hsp46 nose/band + body_silver", "magenta"),
                ("3x", "hsp46 details + trim + (T)", "white"),
                ("6x", "rotem lower/band/upper (F+R)", "silver"),
                ("3x", "rotem cab_brow + trim + white", "black"),
                ("1x", "cr_era3_plaque_purple (13.6g)", "purple"),
            ],
            "arrows": [
                (0.76, 0.18, 0.72, 0.36, ARROW_ORANGE, "BROAD NOSE + 26.5mm (T)"),
                (0.22, 0.18, 0.24, 0.32, ARROW_GREEN, "ROTEM CTC-5 CAB"),
            ],
            "bullets": [
                "Join HSP46 #2034: Sculpted broad Magenta-Purple nose + stepped rear band → Brushed Silver cowl w/ radiator louvers!",
                "Join asymmetric Rotem #1803 Front Cab + Rear halves: Stainless drop-belly lower → Purple band → Curved-eave upper.",
                "Snap rotem_cab_brow_black (arched dark brow + center diaphragm) onto #1803's stainless CTC-5 front & silver V-plow!",
            ],
            "tip_type": "wire",
            "tip": "Keep locomotive upper shells removable (M2.5 belly screws) to add warm-white 3 mm headlights, ditch LEDs & QT Py shuttle!",
        },
        {
            "num": 5,
            "title": "LASER GLAZING, TRIM, HANDRAILS & PLOWS",
            "tag": "LASER + GLUE",
            "image": "cr_step5_glazing_trim_combo.png",
            "pad_frac": 0.01,
            "stage_badge": ("NO CA GLUE ON ACRYLIC!", "#DC2626"),
            "parts": [
                ("1x", "Master Acrylic Sheet (210×198)", "acrylic"),
                ("6x", "*_trim_yellow Plates (1–2x)", "yellow"),
                ("6x", "*_accents / roundels_white", "white"),
                ("3x", "*_details / cab_brow_black", "black"),
                ("1x", "PVA White Glue + CA Gel", "white"),
            ],
            "arrows": [
                (0.84, 0.24, 0.59, 0.37, ARROW_ORANGE, "RAILS & V-PLOW"),
                (0.84, 0.64, 0.52, 0.75, ARROW_GREEN, "1.5mm ACRYLIC"),
            ],
            "bullets": [
                "Laser-cut 1.0–1.5 mm smoked acrylic from commuter_rail_all_3_eras_master_glazing_sheet.{svg,dxf} (all 6 vehicles!).",
                "Tack acrylic side strips (96×9.8 mm Era 1; 72×8.6 mm Bi-Level) & cab windshields inside shells using PVA glue ONLY!",
                "Glue flat-printed yellow pinstripes, grab irons, 3-/5-chime roof horns, stadium #2034 pods & white (T) roundels w/ CA gel.",
            ],
            "tip": "NEVER use CA super glue near acrylic (fumes fog windows milky white) — leave protective paper masking ON while cutting!",
        },
        {
            "num": 6,
            "title": "M600 PURPLE/WHITE PLAQUES & COUPLING",
            "tag": "FINAL TOUCH",
            "image": "cr_step6_3era_plaques.png",
            "pad_frac": 0.03,
            "stage_badge": ("89.5% / 90.3% / 91.8% PASS!", ARROW_GREEN),
            "parts": [
                ("3x", "cr_era1/2/3_plaque_purple", "purple"),
                ("1x", "White PLA (M600 Swap)", "white"),
                ("6x", "Integral HO Knuckle Couplers", "black"),
                ("1x", "16.5mm HO Track (Booklet 09)", "black"),
            ],
            "arrows": [
                (0.24, 0.14, 0.36, 0.26, ARROW_ORANGE, "3-ERA HO LINEUP"),
                (0.84, 0.80, 0.70, 0.72, ARROW_GREEN, "M600 WHITE SWAP", "bottom"),
            ],
            "bullets": [
                "Print all 3 trackside plaques (112×24×15.5 mm) in MBTA Commuter Purple PLA — add 1 PrusaSlicer M600 swap to White!",
                "Couple each locomotive's rear HO coupler cleanly to its matching coach on 16.5 mm track (push-pull or lead loco!).",
                "Showcase all 3 Commuter Rail eras side-by-side (1978 F40PH → 1997 GP40MC → 2014 HSP46) — 540.8 g total PLA!",
            ],
            "tip_type": "wire",
            "tip": "Drop Booklet 01's QT Py + DRV8833 + GW1812-N20 powered bogie into any locomotive for automated push-pull Commuter Rail runs!",
        },
    ],
}


def main():
    render_all_step_scenes(force=False)
    build_step5_glazing_trim_combo()
    print("Generating Booklet 14 — MBTA Commuter Rail Fleet (All 3 Eras) LEGO Manual...")
    render_manual_page(COMMUTER_RAIL_MANUAL)
    print("Done!")


if __name__ == "__main__":
    main()
