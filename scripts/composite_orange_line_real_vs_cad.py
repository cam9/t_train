#!/usr/bin/env python3
"""
Compose a crisp v2 side-by-side comparison poster putting the 3 real MBTA Orange Line
reference photos (Era 1 #01100, Era 2 #01200, Era 3 #1458) on the left and our
v2 multi-color 1:87 HO CAD renders on the right!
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


def fit_cover(img: Image.Image, target_w: int, target_h: int, focus_y: float = 0.5) -> Image.Image:
    """Scale and crop image cleanly to target_w x target_h with optional vertical focus (0=top, 1=bottom)."""
    iw, ih = img.size
    scale = max(target_w / iw, target_h / ih)
    nw, nh = int(round(iw * scale)), int(round(ih * scale))
    resized = img.resize((nw, nh), Image.Resampling.LANCZOS)
    x0 = (nw - target_w) // 2
    y0 = int(round((nh - target_h) * focus_y))
    y0 = max(0, min(nh - target_h, y0))
    return resized.crop((x0, y0, x0 + target_w, y0 + target_h))


def fit_contain(img: Image.Image, target_w: int, target_h: int, bg=(255, 255, 255)) -> Image.Image:
    """Scale image to fit cleanly inside target_w x target_h with soft padding."""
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
            "ERA 1: 01100 SERIES (#01100) — 1957–1981  |  Pullman-Standard #11  |  192.7 × 32.7 × 41.4 mm HO",
            os.path.join(REFS, "orange_era1_01100.jpg"),
            os.path.join(RENDERS, "orange_era1_v2_iso.png"),
            0.46,
            "Real Reference: #01100 on Main Line El (Semicircular roof, flat grey nose, standee transoms, dark gates)",
            "1:87 HO CAD v2: Doors @ +-65mm, standee transoms, widened 7.2x6.5mm cab windows, dark gates, 5 vents",
        ),
        (
            "ERA 2: 01200 SERIES (#01200) — 1980–2022  |  Hawker Siddeley #12  |  227.7 × 32.4 × 44.4 mm HO",
            os.path.join(REFS, "orange_era2_01200.jpg"),
            os.path.join(RENDERS, "orange_era2_v2_iso.png"),
            0.55,
            "Real Reference: #01200 (1-D-2-D-2-D-1 bays, deep arched OAK GROVE brow, tall cab glass, silver lamp plates)",
            "1:87 HO CAD v2: Exact 1-D-2-D-2-D-1 rhythm, +2.5mm arched brow, black gaskets, WABCO coupler + drums",
        ),
        (
            "ERA 3: 01400 SERIES (#1458) — 2019–Present  |  CRRC #14  |  227.7 × 32.4 × 42.0 mm HO",
            os.path.join(REFS, "orange_era3_01400.jpg"),
            os.path.join(RENDERS, "orange_era3_v2_iso.png"),
            0.62,
            "Real Reference: #1458 CRRC (1-D-2-D-2-D-1 unbroken black band, corrugated stainless roof + 2 HVAC bays)",
            "1:87 HO CAD v2: Exact 1-D-2-D-2-D-1 band, 0.35mm roof corrugations + 2 flush HVAC bays, tucked orange tabs",
        ),
    ]

    cell_w, cell_h = 920, 560
    pad_x, pad_y = 32, 24
    header_h = 96
    row_hdr_h = 46
    cap_h = 34
    row_total_h = row_hdr_h + cell_h + cap_h + pad_y

    W = pad_x * 3 + cell_w * 2
    H = header_h + pad_y + row_total_h * 3 + 16

    canvas = Image.new("RGB", (W, H), (252, 248, 244))
    draw = ImageDraw.Draw(canvas)

    f_title = load_font(34, True)
    f_sub = load_font(19, False)
    f_row = load_font(22, True)
    f_cap = load_font(16, False)

    # Top MBTA Orange Line Banner
    draw.rectangle([0, 0, W, header_h], fill=(214, 96, 0))
    draw.text((pad_x, 16), "MBTA ORANGE LINE — ALL 3 HISTORICAL ERAS (1:87 HO SCALE, v2)", fill=(255, 255, 255), font=f_title)
    draw.text(
        (pad_x, 58),
        "Left: Authentic Real Prototype Reference Photos    |    Right: Zero-Support Multi-Color Prusa MINI+ CAD Renders (3rd-Rail Only)",
        fill=(255, 236, 210),
        font=f_sub,
    )

    y_cur = header_h + pad_y
    for row_title, ref_path, cad_path, focus_y, ref_cap, cad_cap in rows:
        draw.rounded_rectangle([pad_x, y_cur, W - pad_x, y_cur + row_hdr_h - 6], radius=8, fill=(58, 34, 18))
        draw.text((pad_x + 16, y_cur + 8), row_title, fill=(255, 255, 255), font=f_row)

        img_y = y_cur + row_hdr_h
        ref_img = fit_cover(Image.open(ref_path).convert("RGB"), cell_w, cell_h, focus_y=focus_y)
        cad_img = fit_contain(Image.open(cad_path).convert("RGB"), cell_w, cell_h, bg=(255, 255, 255))

        x_left = pad_x
        x_right = pad_x * 2 + cell_w

        canvas.paste(ref_img, (x_left, img_y))
        canvas.paste(cad_img, (x_right, img_y))

        draw.rectangle([x_left, img_y, x_left + cell_w, img_y + cell_h], outline=(182, 168, 155), width=2)
        draw.rectangle([x_right, img_y, x_right + cell_w, img_y + cell_h], outline=(214, 96, 0), width=2)

        cap_y = img_y + cell_h + 6
        draw.text((x_left + 4, cap_y), ref_cap, fill=(58, 48, 40), font=f_cap)
        draw.text((x_right + 4, cap_y), cad_cap, fill=(168, 72, 0), font=f_cap)

        y_cur += row_total_h

    out_path = os.path.join(RENDERS, "orange_all_3_eras_real_vs_cad_v2.png")
    canvas.save(out_path, quality=95)
    print(f"Saved v2 side-by-side comparison: {out_path} ({W}x{H})")


if __name__ == "__main__":
    main()
