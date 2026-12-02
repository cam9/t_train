#!/usr/bin/env python3
"""
Compose a crisp 4-row side-by-side comparison poster putting all 4 real MBTA
Mattapan High-Speed Line reference photos (Era 1 #3003, Era 2 #3268, Era 3 #3263,
and Butler/Capen St Raised Timber Boarding Platform) on the left against our
4 photorealistic multi-color 1:87 HO CAD renders on the right!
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
    """Scale and center-crop image cleanly to target_w x target_h."""
    iw, ih = img.size
    scale = max(target_w / iw, target_h / ih)
    nw, nh = int(round(iw * scale)), int(round(ih * scale))
    resized = img.resize((nw, nh), Image.Resampling.LANCZOS)
    x0 = (nw - target_w) // 2
    y0 = (nh - target_h) // 2
    return resized.crop((x0, y0, x0 + target_w, y0 + target_h))


def fit_contain(img: Image.Image, target_w: int, target_h: int, bg=(255, 255, 255)) -> Image.Image:
    """Scale image to fit cleanly inside target_w x target_h without cropping."""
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
            "ERA 1: MTA WARTIME PCC (#3003) — 1945–1968  |  Single-Tier Windows  |  162.7 × 29.2 × 37.0 mm HO",
            os.path.join(REFS, "mattapan_pcc_era1_mta.jpg"),
            os.path.join(RENDERS, "mattapan_era1_v2_iso.png"),
            "Real Reference: #3003 (Tall single-tier windows, NO standee, dark rear blower box, white (T), silver trim)",
            "1:87 HO CAD v2: Smooth bullet nose, panoramic windshields, tall single-tier windows, rear blower box, white (T)",
        ),
        (
            "ERA 2: MBTA GREEN/WHITE PCC (#3268) — 1968–1999  |  Classic MBTA Pine Green  |  162.7 × 29.2 × 36.8 mm HO",
            os.path.join(REFS, "mattapan_pcc_era2_green.jpg"),
            os.path.join(RENDERS, "mattapan_era2_v2_iso.png"),
            "Real Reference: #3268 (Forest-green lower, silver 3-rib skirt, white 3268 & (T), symmetrical roof louvers)",
            "1:87 HO CAD v2: Panoramic windshields, rounded standee windows, symmetrical dark louver pads, white 3268 & (T)",
        ),
        (
            "ERA 3: HERITAGE REFURB PCC (#3263) — 2000–Present  |  Mattapan-Ashmont  |  162.7 × 29.2 × 40.5 mm HO",
            os.path.join(REFS, "mattapan_pcc_era3_heritage.jpg"),
            os.path.join(RENDERS, "mattapan_era3_v2_iso.png"),
            "Real Reference: #3263 at Capen St (Silver forehead wrapping MATTAPAN-ASHMONT, fuller white HVAC, cream seal)",
            "1:87 HO CAD v2: Silver forehead mask + maroon pinstripe, forward-shifted fuller white HVAC, black anti-climber",
        ),
        (
            "MATTAPAN LINE RAISED BOARDING PLATFORM (Butler / Capen St)  |  176.0 × 44.0 × 44.0 mm HO (Prusa MINI+!)",
            os.path.join(REFS, "mattapan_raised_platform.jpg"),
            os.path.join(RENDERS, "mattapan_platform_v2_hero.png"),
            "Real Reference: Mini-high dark timber boarding ramp, diamond lattice skirt, aluminum bridge plate & silver canopy",
            "1:87 HO CAD v2: Concrete deck, yellow strip, timber ramp + lattice, portrait bridge plate, slim canopy & CAPEN ST",
        ),
    ]

    cell_w, cell_h = 920, 520
    pad_x, pad_y = 32, 22
    header_h = 96
    row_hdr_h = 44
    cap_h = 32
    row_total_h = row_hdr_h + cell_h + cap_h + pad_y

    W = pad_x * 3 + cell_w * 2
    H = header_h + pad_y + row_total_h * len(rows) + 16

    canvas = Image.new("RGB", (W, H), (247, 245, 244))
    draw = ImageDraw.Draw(canvas)

    f_title = load_font(33, True)
    f_sub = load_font(19, False)
    f_row = load_font(21, True)
    f_cap = load_font(15, False)

    # Top MBTA Red Line / Mattapan High-Speed Line Banner
    draw.rectangle([0, 0, W, header_h], fill=(186, 26, 26))
    draw.text((pad_x, 15), "MBTA MATTAPAN HIGH-SPEED LINE v2 — ALL 3 PCC ERAS + RAISED PLATFORM (1:87 HO)", fill=(255, 255, 255), font=f_title)
    draw.text(
        (pad_x, 58),
        "Left: Authentic Real Prototype Reference Photos    |    Right: Zero-Support Multi-Color Prusa MINI+ Printable CAD Renders (v2)",
        fill=(255, 226, 220),
        font=f_sub,
    )

    y_cur = header_h + pad_y
    for row_title, ref_path, cad_path, ref_cap, cad_cap in rows:
        draw.rounded_rectangle([pad_x, y_cur, W - pad_x, y_cur + row_hdr_h - 6], radius=8, fill=(58, 22, 20))
        draw.text((pad_x + 16, y_cur + 8), row_title, fill=(255, 255, 255), font=f_row)

        img_y = y_cur + row_hdr_h
        ref_img = fit_cover(Image.open(ref_path).convert("RGB"), cell_w, cell_h)
        cad_img = fit_contain(Image.open(cad_path).convert("RGB"), cell_w, cell_h, bg=(255, 255, 255))

        x_left = pad_x
        x_right = pad_x * 2 + cell_w

        canvas.paste(ref_img, (x_left, img_y))
        canvas.paste(cad_img, (x_right, img_y))

        draw.rectangle([x_left, img_y, x_left + cell_w, img_y + cell_h], outline=(175, 168, 164), width=2)
        draw.rectangle([x_right, img_y, x_right + cell_w, img_y + cell_h], outline=(186, 26, 26), width=2)

        cap_y = img_y + cell_h + 6
        draw.text((x_left + 4, cap_y), ref_cap, fill=(52, 46, 44), font=f_cap)
        draw.text((x_right + 4, cap_y), cad_cap, fill=(140, 22, 22), font=f_cap)

        y_cur += row_total_h

    out_path = os.path.join(RENDERS, "mattapan_all_real_vs_cad_v2.png")
    canvas.save(out_path, quality=95)
    print(f"Saved side-by-side comparison: {out_path} ({W}x{H})")


if __name__ == "__main__":
    main()
