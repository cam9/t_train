#!/usr/bin/env python3
"""
Compose a crisp 6-row side-by-side comparison poster putting ALL 6 real MBTA Commuter Rail
Wikimedia reference photos on the left directly beside our 6 multi-color 1:87 HO CAD renders
on the right (3 Locomotives + 3 Matching Coaches across all 3 historical eras!).
"""

import os
from PIL import Image, ImageDraw, ImageFont

BRAIN = "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/581d37e2-9a30-4c32-bfa8-92bece2f07f3"
REFS = os.path.join(BRAIN, "refs")
RENDERS = os.path.join(BRAIN, "renders")


def load_font(size: int, bold: bool = True):
    candidates = [
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf",
    ]
    for p in candidates:
        if os.path.exists(p):
            return ImageFont.truetype(p, size)
    return ImageFont.load_default()


def fit_cover(img: Image.Image, target_w: int, target_h: int) -> Image.Image:
    iw, ih = img.size
    scale = max(target_w / iw, target_h / ih)
    nw, nh = int(round(iw * scale)), int(round(ih * scale))
    resized = img.resize((nw, nh), Image.Resampling.LANCZOS)
    x0 = (nw - target_w) // 2
    y0 = (nh - target_h) // 2
    return resized.crop((x0, y0, x0 + target_w, y0 + target_h))


def fit_contain(img: Image.Image, target_w: int, target_h: int, bg=(255, 255, 255)) -> Image.Image:
    iw, ih = img.size
    scale = min(target_w / iw, target_h / ih)
    nw, nh = int(round(iw * scale)), int(round(ih * scale))
    resized = img.resize((nw, nh), Image.Resampling.LANCZOS)
    canvas = Image.new("RGB", (target_w, target_h), bg)
    canvas.paste(resized, ((target_w - nw) // 2, (target_h - nh) // 2))
    return canvas


def main():
    rows = [
        (
            "ERA 1 LOCO (1978–1990s): EMD F40PH (#1011)  |  196.8 × 37.1 × 54.8 mm HO (2 halves <= 105 mm)",
            os.path.join(REFS, "cr_era1_f40ph.jpg"),
            os.path.join(RENDERS, "cr_hero_f40ph_v2.png"),
            "Real Reference: F40PH #1011 (Boxy stainless cowl, V-nose, stacked headlights, bell + white 1011 boards)",
            "1:87 HO CAD v2: Multi-color cowl, brass bell, white-bg/black 1011 boards, (T) between grab pairs & plow",
        ),
        (
            "ERA 1 COACH (1978–1990s): Single-Level Fluted Coach (#354 BTC-1)  |  228.0 × 35.0 × 47.3 mm HO",
            os.path.join(REFS, "cr_era1_single_coach.jpg"),
            os.path.join(RENDERS, "cr_hero_single_coach_v2.png"),
            "Real Reference: Coach #354 (Noticeably LOWER 47.3mm roof, fluted roof & skirt, single window row)",
            "1:87 HO CAD v2: 7.5mm lower roof vs F40PH, fluted stainless roof + lugs, skirt (T) & 12 dark windows",
        ),
        (
            "ERA 2 LOCO (1997–2014): GMD GP40MC (#1138)  |  219.6 × 36.2 × 54.0 mm HO (2 halves <= 122 mm)",
            os.path.join(REFS, "cr_era2_gp40mc.jpg"),
            os.path.join(RENDERS, "cr_hero_gp40mc_v2.png"),
            "Real Reference: GP40MC #1138 (Chamfered Canadian cab, 4-pane glass, silver rails, stepped rear radiator)",
            "1:87 HO CAD v2: Beveled cab + 4-pane windshields, V-sloped nose, silver cage/side rails & stepped flare",
        ),
        (
            "ERA 2 COACH (1997–2014): Kawasaki Bi-Level (#746 BTC-4)  |  240.0 × 35.0 × 54.3 mm HO",
            os.path.join(REFS, "cr_era2_kawasaki_bilevel.jpg"),
            os.path.join(RENDERS, "cr_hero_kawasaki_v2.png"),
            "Real Reference: Kawasaki #746 (8 wide windows/deck, tall ADA window, 45° eave, drop-belly skirt)",
            "1:87 HO CAD v2: 8 wide 14.5x7.2mm windows/deck, ADA window, stepped purple band & 2.5mm drop-belly skirt",
        ),
        (
            "ERA 3 LOCO (2014–Present): MPI HSP46 (#2034)  |  248.7 × 35.0 × 53.9 mm HO (2 halves <= 133 mm)",
            os.path.join(REFS, "cr_era3_hsp46.jpg"),
            os.path.join(RENDERS, "cr_hero_hsp46_v2.png"),
            "Real Reference: HSP46 #2034 (Broad faceted purple nose, wide glass, stadium 2034 pods, louvered grilles)",
            "1:87 HO CAD v2: Broad 30mm shallow-V nose, wide windshields, stadium 2034 pods, louvered band & 26.5mm (T)",
        ),
        (
            "ERA 3 COACH (2014–Present): Hyundai Rotem Bi-Level Cab (#1803 CTC-5)  |  240.0 × 35.0 × 54.3 mm HO",
            os.path.join(REFS, "cr_era3_rotem_bilevel.jpg"),
            os.path.join(RENDERS, "cr_hero_rotem_v2.png"),
            "Real Reference: Rotem #1803 (Bright silver CTC-5 cab, dark roof brow + boot, 8 wide windows, slit, plow)",
            "1:87 HO CAD v2: Bright stainless CTC-5 cab + silver plow, 8 wide windows/deck, slit, curved eaves & belly",
        ),
    ]

    cell_w, cell_h = 840, 480
    pad_x, pad_y = 28, 18
    header_h = 92
    row_hdr_h = 42
    cap_h = 30
    row_total_h = row_hdr_h + cell_h + cap_h + pad_y

    W = pad_x * 3 + cell_w * 2
    H = header_h + pad_y + row_total_h * len(rows) + 14

    canvas = Image.new("RGB", (W, H), (245, 243, 248))
    draw = ImageDraw.Draw(canvas)

    f_title = load_font(32, True)
    f_sub = load_font(18, False)
    f_row = load_font(20, True)
    f_cap = load_font(15, False)

    # Top MBTA Commuter Rail Purple Banner
    draw.rectangle([0, 0, W, header_h], fill=(128, 39, 108))
    draw.rectangle([0, header_h - 6, W, header_h], fill=(247, 206, 20))
    draw.text((pad_x, 14), "MBTA COMMUTER RAIL — ALL 3 HISTORICAL ERAS (v2.0, 1:87 HO SCALE)", fill=(255, 255, 255), font=f_title)
    draw.text(
        (pad_x, 54),
        "Left: Authentic Real Wikimedia Prototype Photos (6 Vehicles)    |    Right: Zero-Support Multi-Color Prusa MINI+ CAD Renders (v2)",
        fill=(248, 228, 244),
        font=f_sub,
    )

    y_cur = header_h + pad_y
    for row_title, ref_path, cad_path, ref_cap, cad_cap in rows:
        draw.rounded_rectangle([pad_x, y_cur, W - pad_x, y_cur + row_hdr_h - 6], radius=7, fill=(68, 22, 60))
        draw.text((pad_x + 14, y_cur + 7), row_title, fill=(255, 255, 255), font=f_row)

        img_y = y_cur + row_hdr_h
        ref_img = fit_cover(Image.open(ref_path).convert("RGB"), cell_w, cell_h)
        cad_img = fit_contain(Image.open(cad_path).convert("RGB"), cell_w, cell_h, bg=(255, 255, 255))

        x_left = pad_x
        x_right = pad_x * 2 + cell_w

        canvas.paste(ref_img, (x_left, img_y))
        canvas.paste(cad_img, (x_right, img_y))

        draw.rectangle([x_left, img_y, x_left + cell_w, img_y + cell_h], outline=(168, 160, 178), width=2)
        draw.rectangle([x_right, img_y, x_right + cell_w, img_y + cell_h], outline=(128, 39, 108), width=2)

        cap_y = img_y + cell_h + 5
        draw.text((x_left + 4, cap_y), ref_cap, fill=(52, 48, 58), font=f_cap)
        draw.text((x_right + 4, cap_y), cad_cap, fill=(96, 26, 82), font=f_cap)

        y_cur += row_total_h

    out_path = os.path.join(RENDERS, "cr_all_3_eras_real_vs_cad_v2.png")
    canvas.save(out_path, quality=95)
    print(f"Saved 6-row Real-vs-CAD v2 comparison: {out_path} ({W}x{H})")


if __name__ == "__main__":
    main()
