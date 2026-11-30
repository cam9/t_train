#!/usr/bin/env python3
"""
Generates a Print-Ready 300-DPI 1:87 HO-Scale MBTA Red Line (#1900) & Longfellow Bridge Decal Sheet!
  - Backlit Destination Signs (16.2 x 2.2 mm): ALEWIFE, ASHMONT, BRAINTREE, HARVARD, PARK ST, SANTA EXP
  - MBTA 'T' Side Roundels (Ø4.4 mm — fits embossed medallions on red_line_stripe_red!)
  - Red Line Fleet Numbers (#1900, #1901, #1812, #1864)
  - Iconic Boston Red Line Station Nameplates: Charles/MGH, Kendall/MIT, Harvard, Park Street!
"""
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_PATH = os.path.join(ROOT, "renders", "mbta_red_line_decal_sheet_300dpi.png")

DPI = 300
MM_TO_PX = DPI / 25.4

def mm(val):
    return int(round(val * MM_TO_PX))

def load_font(size_px, bold=True):
    for path in [
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf",
    ]:
        if os.path.exists(path):
            return ImageFont.truetype(path, max(7, size_px))
    return ImageFont.load_default()

def main():
    W, H = mm(150), mm(104)
    img = Image.new("RGB", (W, H), (255, 255, 255))
    d = ImageDraw.Draw(img)

    MBTA_RED = (218, 41, 28)
    SIGN_BG  = (18, 20, 22)
    AMBER    = (248, 212, 62)
    WHITE    = (255, 255, 255)
    BLACK    = (20, 20, 20)
    CUT_GRAY = (185, 185, 185)

    def fit_font(text, max_w_px, start_mm):
        sz = start_mm
        while sz > 0.8:
            f = load_font(mm(sz), True)
            bb = d.textbbox((0, 0), text, font=f)
            if (bb[2] - bb[0]) <= max_w_px:
                return f, bb
            sz -= 0.1
        f = load_font(mm(0.8), True)
        return f, d.textbbox((0, 0), text, font=f)

    d.text((mm(6), mm(4)), "MBTA RED LINE (#1900) 1:87 HO + LONGFELLOW BRIDGE — PRINT AT 100% (300 DPI)",
           fill=MBTA_RED, font=load_font(mm(2.5), True))
    d.rectangle([mm(6), mm(9.2), mm(56), mm(11.2)], fill=BLACK)
    d.text((mm(58), mm(8.5)), "<-- SCALE CHECK BAR: MUST MEASURE EXACTLY 50.0 mm",
           fill=BLACK, font=load_font(mm(2.1), True))

    # 1. Backlit Destination Signs (16.4 x 2.6 mm cut)
    d.text((mm(6), mm(14.5)), "1. SLIP-IN BACKLIT DESTINATION SIGNS (16.4 x 2.6 mm — slip behind roof brow!)",
           fill=BLACK, font=load_font(mm(2.1), True))
    signs = [
        ("ALEWIFE",       AMBER, SIGN_BG),
        ("ASHMONT",       AMBER, SIGN_BG),
        ("BRAINTREE",     AMBER, SIGN_BG),
        ("KENDALL / MIT", AMBER, SIGN_BG),
        ("CHARLES / MGH", AMBER, SIGN_BG),
        ("HARVARD",       AMBER, SIGN_BG),
        ("PARK STREET",   AMBER, SIGN_BG),
        ("NORTH POLE",    (255, 240, 150), MBTA_RED),
    ]
    sx0, sy0 = mm(6), mm(19)
    sw, sh = mm(16.4), mm(2.6)
    for idx, (label, fg, bg) in enumerate(signs):
        x = sx0 + (idx % 4) * (sw + mm(5.0))
        y = sy0 + (idx // 4) * (sh + mm(3.2))
        d.rectangle([x, y, x + sw, y + sh], fill=bg, outline=CUT_GRAY, width=2)
        fnt, bb = fit_font(label, mm(13.8), 1.65)
        d.text((x + (sw - (bb[2]-bb[0]))/2, y + (sh - (bb[3]-bb[1]))/2 - bb[1]), label, fill=fg, font=fnt)

    # 2. MBTA 'T' Roundels (Ø4.4 mm) + Red Line Car Numbers
    d.text((mm(6), mm(33.5)), "2. MBTA 'T' SIDE ROUNDELS (Ø4.4 mm) & RED LINE FLEET NUMBERS (#1900 / #1812)",
           fill=BLACK, font=load_font(mm(2.1), True))
    ry = mm(41.0)
    r_px = mm(2.2)
    for i in range(8):
        cx = mm(9.5) + i * mm(8.5)
        d.ellipse([cx - r_px, ry - r_px, cx + r_px, ry + r_px], fill=WHITE, outline=BLACK, width=mm(0.4))
        d.rectangle([cx - mm(1.3), ry - mm(1.3), cx + mm(1.3), ry - mm(0.65)], fill=BLACK)
        d.rectangle([cx - mm(0.38), ry - mm(0.8), cx + mm(0.38), ry + mm(1.5)], fill=BLACK)

    for idx, num in enumerate(["1900", "1900", "1901", "1901", "1812", "1812"]):
        x = mm(80) + idx * mm(9.8)
        d.rectangle([x, mm(39.4), x + mm(7.8), mm(42.6)], fill=MBTA_RED, outline=CUT_GRAY, width=1)
        fnt, bb = fit_font(num, mm(6.5), 2.0)
        d.text((x + (mm(7.8)-(bb[2]-bb[0]))/2, mm(39.4)+(mm(3.2)-(bb[3]-bb[1]))/2 - bb[1]), num, fill=WHITE, font=fnt)

    # 3. Red Line Station Nameplates (Charles/MGH, Kendall/MIT, Harvard, Park St!)
    d.text((mm(6), mm(49.5)), "3. BOSTON RED LINE STATION NAMEPLATES (34.4 x 4.4 mm — Flanking Longfellow Bridge!)",
           fill=BLACK, font=load_font(mm(2.1), True))
    st_list = ["Charles/MGH", "Kendall/MIT", "Harvard", "Park Street", "Alewife", "Ashmont"]
    pw, ph = mm(34.4), mm(4.4)
    for idx, name in enumerate(st_list):
        x = mm(6) + (idx % 3) * (pw + mm(6.0))
        y = mm(55.0) + (idx // 3) * (ph + mm(4.5))
        d.rectangle([x, y, x + pw, y + ph], fill=WHITE, outline=BLACK, width=2)
        d.rectangle([x + 2, y + 2, x + pw - 2, y + mm(1.1)], fill=MBTA_RED)
        # Red RL bullet
        bcx, bcy = x + mm(3.4), y + mm(2.7)
        d.ellipse([bcx - mm(1.2), bcy - mm(1.2), bcx + mm(1.2), bcy + mm(1.2)], fill=MBTA_RED)
        bf, bb = fit_font("R", mm(1.6), 1.4)
        d.text((bcx - (bb[2]-bb[0])/2, bcy - (bb[3]-bb[1])/2 - bb[1]), "R", fill=WHITE, font=bf)
        nf, nb = fit_font(name, mm(25.0), 2.3)
        d.text((x + mm(6.2), y + mm(2.7) - (nb[3]-nb[1])/2 - nb[1]), name, fill=BLACK, font=nf)

    # 4. Longfellow Bridge Commemorative Plaque!
    d.rectangle([mm(6), mm(75.5), mm(62), mm(82.5)], fill=BLACK, outline=AMBER, width=3)
    pf, pb = fit_font("LONGFELLOW BRIDGE • EST. 1906", mm(52.0), 2.4)
    d.text((mm(6) + (mm(56)-(pb[2]-pb[0]))/2, mm(75.5)+(mm(7.0)-(pb[3]-pb[1]))/2 - pb[1]),
           "LONGFELLOW BRIDGE • EST. 1906", fill=AMBER, font=pf)

    d.text((mm(6), mm(89.5)),
           "TIP: Print 'ALEWIFE' / 'ASHMONT' on regular 20lb white paper so warm interior LEDs shine straight through!",
           fill=(45, 45, 45), font=load_font(mm(1.95), False))

    img.save(OUT_PATH, dpi=(DPI, DPI))
    print(f"Generated {OUT_PATH} ({W}x{H} px @ {DPI} DPI)")


if __name__ == "__main__":
    main()
