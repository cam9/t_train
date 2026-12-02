#!/usr/bin/env python3
"""
Compose a crisp side-by-side comparison poster putting the 3 real MBTA Blue Line
reference photos (Era 1 #0557, Era 2 #0610, Era 3 #0700) on the left and our
3 multi-color 1:87 HO CAD renders on the right!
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


def fit_contain(img: Image.Image, target_w: int, target_h: int, bg=(248, 250, 252)) -> Image.Image:
    """Scale image to fit cleanly inside target_w x target_h with soft padding."""
    iw, ih = img.size
    scale = min(target_w / iw, target_h / ih)
    nw, nh = int(round(iw * scale)), int(round(ih * scale))
    resized = img.resize((nw, nh), Image.Resampling.LANCZOS)
    canvas = Image.new("RGB", (target_w, target_h), bg)
    canvas.paste(resized, ((target_w - nw) // 2, (target_h - nh) // 2))
    return canvas


def main():
    ver = "v2"
    rows = [
        (
            "ERA 1: 0500 SERIES (#0557) — 1951–1980  |  St. Louis #3 / Pullman  |  169.9 × 30.1 × 40.4 mm HO",
            os.path.join(REFS, "blue_era1_0500.jpg"),
            os.path.join(RENDERS, f"blue_era1_{ver}_iso.png"),
            "Real Reference: #0557 (Barrel-arch dome roof, dark slatted grids, REVERE, diamond panto)",
            "1:87 HO CAD v2: Barrel-arch roof + dark slatted grids + taller windows + black REVERE + white/black (T)",
        ),
        (
            "ERA 2: 0600 SERIES (#0610) — 1978–2009  |  Hawker Siddeley #4  |  171.1 × 32.4 × 40.9 mm HO",
            os.path.join(REFS, "blue_era2_0600.jpg"),
            os.path.join(RENDERS, f"blue_era2_{ver}_iso.png"),
            "Real Reference: #0610 at Airport (Silver bumper cages & lower sill, BOWDOIN brow, black (T))",
            "1:87 HO CAD v2: Silver lower sill & slim tubular cages + gasketed windows + black (T) + red 0610",
        ),
        (
            "ERA 3: 0700 SERIES (#0700) — 2008–Present  |  Siemens #5  |  168.2 × 32.4 × 42.2 mm HO",
            os.path.join(REFS, "blue_era3_0700.jpg"),
            os.path.join(RENDERS, f"blue_era3_{ver}_iso.png"),
            "Real Reference: #0700 Siemens (Brushed stainless sides, blue nose stripe, black cab mask, Z-panto)",
            "1:87 HO CAD v2: Brushed stainless upper body + 2.3mm silver belt + blue storm door + domed WONDERLAND brow",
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

    canvas = Image.new("RGB", (W, H), (244, 247, 251))
    draw = ImageDraw.Draw(canvas)

    f_title = load_font(34, True)
    f_sub = load_font(19, False)
    f_row = load_font(22, True)
    f_cap = load_font(16, False)

    # Top MBTA Blue Line Banner
    draw.rectangle([0, 0, W, header_h], fill=(0, 61, 165))
    draw.text((pad_x, 16), "MBTA BLUE LINE — ALL 3 HISTORICAL ERAS (1:87 HO SCALE — v2)", fill=(255, 255, 255), font=f_title)
    draw.text(
        (pad_x, 58),
        "Left: Authentic Real Prototype Reference Photos    |    Right: Zero-Support Multi-Color Prusa MINI+ Printable CAD Renders (v2)",
        fill=(210, 228, 255),
        font=f_sub,
    )

    y_cur = header_h + pad_y
    for row_title, ref_path, cad_path, ref_cap, cad_cap in rows:
        draw.rounded_rectangle([pad_x, y_cur, W - pad_x, y_cur + row_hdr_h - 6], radius=8, fill=(22, 46, 84))
        draw.text((pad_x + 16, y_cur + 8), row_title, fill=(255, 255, 255), font=f_row)

        img_y = y_cur + row_hdr_h
        ref_img = fit_cover(Image.open(ref_path).convert("RGB"), cell_w, cell_h)
        cad_img = fit_contain(Image.open(cad_path).convert("RGB"), cell_w, cell_h, bg=(255, 255, 255))

        x_left = pad_x
        x_right = pad_x * 2 + cell_w

        canvas.paste(ref_img, (x_left, img_y))
        canvas.paste(cad_img, (x_right, img_y))

        draw.rectangle([x_left, img_y, x_left + cell_w, img_y + cell_h], outline=(170, 182, 198), width=2)
        draw.rectangle([x_right, img_y, x_right + cell_w, img_y + cell_h], outline=(0, 90, 180), width=2)

        cap_y = img_y + cell_h + 6
        draw.text((x_left + 4, cap_y), ref_cap, fill=(45, 55, 72), font=f_cap)
        draw.text((x_right + 4, cap_y), cad_cap, fill=(10, 62, 130), font=f_cap)

        y_cur += row_total_h

    out_path = os.path.join(RENDERS, f"blue_all_3_eras_real_vs_cad_{ver}.png")
    canvas.save(out_path, quality=95)
    print(f"Saved side-by-side comparison: {out_path} ({W}x{H})")


if __name__ == "__main__":
    main()
