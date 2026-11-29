#!/usr/bin/env python3
"""
Generates a Print-Ready 300-DPI 1:64 Scale MBTA AnsaldoBreda Type 8 (Pininfarina) Decal Sheet!
Print at 100% scale (NO fit-to-page scaling) on standard matte paper or sticker paper.
  - Backlit Destination Signs: 21.5 x 5.2 mm cut (19.6 x 4.4 mm curved window on Type 8!)
  - MBTA 'T' Roundels: Ø6.5 mm (fits embossed side medallions!)
  - Authentic Type 8 Fleet Numbers (3800-3894): white-on-MBTA-green for the Pininfarina nose prow!
  - Mini 'pininfarina' side coachbuilder badges + optional holiday placards!
"""
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_PATH = os.path.join(ROOT, "renders", "mbta_green_line_decal_sheet_300dpi.png")

DPI = 300
MM_TO_PX = DPI / 25.4  # 11.811 px/mm

def mm(val):
    return int(round(val * MM_TO_PX))

def load_font(size_px, bold=True, italic=False):
    if italic:
        candidates = [
            "/usr/share/fonts/truetype/dejavu/DejaVuSerif-BoldItalic.ttf",
            "/usr/share/fonts/truetype/dejavu/DejaVuSans-BoldOblique.ttf",
            "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
        ]
    else:
        candidates = [
            "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
            "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf",
            "/usr/share/fonts/truetype/freefont/FreeSansBold.ttf",
        ]
    for path in candidates:
        if os.path.exists(path):
            return ImageFont.truetype(path, max(8, size_px))
    return ImageFont.load_default()

def main():
    W, H = mm(150), mm(112)
    img = Image.new("RGB", (W, H), (255, 255, 255))
    d = ImageDraw.Draw(img)

    MBTA_GREEN = (0, 132, 61)
    SILVER     = (194, 199, 204)
    SIGN_BG    = (18, 22, 24)
    AMBER_LED  = (255, 198, 52)
    WHITE      = (255, 255, 255)
    RED        = (205, 28, 36)
    BLACK      = (20, 20, 20)
    CUT_GRAY   = (185, 185, 185)

    def fit_font(text, max_w_px, start_mm, italic=False):
        sz = start_mm
        while sz > 1.1:
            f = load_font(mm(sz), True, italic=italic)
            bb = d.textbbox((0, 0), text, font=f)
            if (bb[2] - bb[0]) <= max_w_px:
                return f, bb
            sz -= 0.1
        f = load_font(mm(1.1), True, italic=italic)
        return f, d.textbbox((0, 0), text, font=f)

    # Header & 50mm Scale Calibration Bar
    d.text((mm(6), mm(4)), "MBTA TYPE 8 PININFARINA (1:64 SCALE) — PRINT AT 100% ACTUAL SIZE (300 DPI)",
           fill=MBTA_GREEN, font=load_font(mm(2.85), True))
    d.rectangle([mm(6), mm(9.5), mm(56), mm(11.5)], fill=BLACK)
    d.text((mm(58), mm(8.8)), "<-- SCALE CHECK BAR: MUST MEASURE EXACTLY 50.0 mm",
           fill=BLACK, font=load_font(mm(2.2), True))

    # --- SECTION 1: BACKLIT DESTINATION SIGNS (21.5 x 5.2 mm cut, 18.4mm active text!) ---
    d.text((mm(6), mm(15)), "1. SLIP-IN FRONT/REAR DESTINATION SIGNS (Cut on gray border, slide behind Type 8 cab brow)",
           fill=BLACK, font=load_font(mm(2.25), True))

    signs = [
        ("E  HEATH ST",        AMBER_LED, SIGN_BG),
        ("D  RIVERSIDE",       AMBER_LED, SIGN_BG),
        ("B  BOSTON COLL",     AMBER_LED, SIGN_BG),
        ("C  CLEVELAND CIR",   AMBER_LED, SIGN_BG),
        ("PARK STREET",        AMBER_LED, SIGN_BG),
        ("MEDFORD/TUFTS",      AMBER_LED, SIGN_BG),
        ("NORTH POLE EXP",     (255, 235, 120), (140, 15, 22)),
        ("SANTA EXPRESS",      (255, 240, 150), MBTA_GREEN),
    ]

    sx0, sy0 = mm(6), mm(20)
    sw, sh = mm(21.5), mm(5.2)
    gap_x, gap_y = mm(8), mm(4)

    for idx, (label, fg, bg) in enumerate(signs):
        col = idx % 4
        row = idx // 4
        x = sx0 + col * (sw + gap_x)
        y = sy0 + row * (sh + gap_y)
        d.rectangle([x, y, x + sw, y + sh], fill=bg, outline=CUT_GRAY, width=2)
        fnt, bbox = fit_font(label, mm(18.2), 2.2)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (sw - tw)/2, y + (sh - th)/2 - bbox[1]), label, fill=fg, font=fnt)

    # --- SECTION 2: MBTA 'T' ROUNDELS (Ø6.5 mm) ---
    d.text((mm(6), mm(41)), "2. MBTA 'T' SIDE ROUNDELS (Ø6.5 mm — Stick onto embossed silver flank medallions)",
           fill=BLACK, font=load_font(mm(2.25), True))

    ry = mm(50)
    r_px = mm(3.25)
    for i in range(10):
        cx = mm(10) + i * mm(11.5)
        d.ellipse([cx - r_px, ry - r_px, cx + r_px, ry + r_px], fill=WHITE, outline=BLACK, width=mm(0.55))
        d.rectangle([cx - mm(2.0), ry - mm(2.0), cx + mm(2.0), ry - mm(1.0)], fill=BLACK)
        d.rectangle([cx - mm(0.55), ry - mm(1.2), cx + mm(0.55), ry + mm(2.4)], fill=BLACK)

    # --- SECTION 3: AUTHENTIC TYPE 8 FLEET NUMBERS (3800-3894) FOR GREEN TRAPEZOID PROW ---
    d.text((mm(6), mm(59)), "3. TYPE 8 FLEET NUMBERS (8.5 x 3.6 mm — Apply to upper slope of MBTA Green Nose Prow!)",
           fill=BLACK, font=load_font(mm(2.25), True))

    fleet_nums = ["3840", "3882", "3800", "3877", "3855", "1225"]
    fy = mm(64)
    fw, fh = mm(8.5), mm(3.6)
    for idx, num in enumerate(fleet_nums):
        for copy in range(2):
            x = mm(6) + (idx * 2 + copy) * (fw + mm(2.2))
            if x + fw > W - mm(4):
                continue
            d.rectangle([x, fy, x + fw, fy + fh], fill=MBTA_GREEN, outline=CUT_GRAY, width=1)
            fnt, bbox = fit_font(num, mm(7.2), 2.5)
            tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
            d.text((x + (fw - tw)/2, fy + (fh - th)/2 - bbox[1]), num, fill=WHITE, font=fnt)

    # --- SECTION 4: PININFARINA COACHBUILDER BADGES & HOLIDAY PLACARDS ---
    d.text((mm(6), mm(73.5)), "4. AUTHENTIC 'pininfarina' SIDE BADGES (14 x 3.2 mm) & OPTIONAL HOLIDAY PLACARDS",
           fill=BLACK, font=load_font(mm(2.25), True))

    # Mini Pininfarina badges (on silver background to blend seamlessly onto the silver side flanks!)
    py_pf = mm(78.5)
    pfw, pfh = mm(14.0), mm(3.2)
    for i in range(6):
        x = mm(6) + i * (pfw + mm(3.5))
        d.rectangle([x, py_pf, x + pfw, py_pf + pfh], fill=SILVER, outline=CUT_GRAY, width=1)
        fnt, bbox = fit_font("pininfarina", mm(12.2), 1.9, italic=True)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (pfw - tw)/2, py_pf + (pfh - th)/2 - bbox[1]), "pininfarina", fill=(30, 42, 65), font=fnt)

    # Holiday & Green Line placards
    placards = [
        ("MBTA GREEN LINE", WHITE, MBTA_GREEN),
        ("BOSTON HOLIDAY TROLLEY", WHITE, RED),
    ]
    pw, ph = mm(36.0), mm(4.8)
    for idx, (txt, fg, bg) in enumerate(placards):
        x = mm(6) + idx * (pw + mm(8))
        y = mm(85.5)
        d.rectangle([x, y, x + pw, y + ph], fill=bg, outline=CUT_GRAY, width=1)
        fnt, bbox = fit_font(txt, mm(33.0), 2.4)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (pw - tw)/2, y + (ph - th)/2 - bbox[1]), txt, fill=fg, font=fnt)

    # Footer tip
    d.text((mm(6), mm(97)),
           "TIP: Print destination signs on regular 20lb printer paper — cabin LED light shines right through the amber text!",
           fill=(45, 45, 45), font=load_font(mm(2.15), False))
    d.text((mm(6), mm(102)),
           "Print 'T' roundels, fleet numbers (3840/3882), and 'pininfarina' badges on matte sticker paper for museum finish.",
           fill=(55, 55, 55), font=load_font(mm(2.1), False))

    img.save(OUT_PATH, dpi=(DPI, DPI))
    print(f"Generated {OUT_PATH} ({W}x{H} px @ {DPI} DPI)")

if __name__ == "__main__":
    main()
