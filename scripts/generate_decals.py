#!/usr/bin/env python3
"""
Generates a Print-Ready 300-DPI 1:64 Scale MBTA Type 7 (#3656) Decal & Backlit Sign Sheet!
Matched directly to real car #3656 in Riverside Yard:
  - Backlit Destination Signs: 21.0 x 4.2 mm cut (17.8 x 2.8 mm curved pod window!)
  - MBTA 'T' Side Roundels: Ø5.8 mm (fits embossed green flank medallions!)
  - Type 7 Fleet Numbers: 3656 (white-on-green for front nose + tiny white-on-glass / black-on-white!)
  - Blue Accessibility Icons (just like #3656's lower left nose & side!)
"""
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_PATH = os.path.join(ROOT, "renders", "mbta_green_line_decal_sheet_300dpi.png")

DPI = 300
MM_TO_PX = DPI / 25.4

def mm(val):
    return int(round(val * MM_TO_PX))

def load_font(size_px, bold=True):
    candidates = [
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf",
    ]
    for path in candidates:
        if os.path.exists(path):
            return ImageFont.truetype(path, max(8, size_px))
    return ImageFont.load_default()

def main():
    W, H = mm(150), mm(108)
    img = Image.new("RGB", (W, H), (255, 255, 255))
    d = ImageDraw.Draw(img)

    MBTA_GREEN = (10, 125, 64)
    SIGN_BG    = (18, 22, 24)
    AMBER_LED  = (245, 210, 58)
    WHITE      = (255, 255, 255)
    RED        = (205, 28, 36)
    BLUE       = (15, 92, 178)
    BLACK      = (20, 20, 20)
    CUT_GRAY   = (185, 185, 185)

    def fit_font(text, max_w_px, start_mm):
        sz = start_mm
        while sz > 1.0:
            f = load_font(mm(sz), True)
            bb = d.textbbox((0, 0), text, font=f)
            if (bb[2] - bb[0]) <= max_w_px:
                return f, bb
            sz -= 0.1
        f = load_font(mm(1.0), True)
        return f, d.textbbox((0, 0), text, font=f)

    # Header & 50mm Calibration Bar
    d.text((mm(6), mm(4)), "MBTA GREEN LINE TYPE 7 (#3656) 1:64 SCALE — PRINT AT 100% ACTUAL SIZE (300 DPI)",
           fill=MBTA_GREEN, font=load_font(mm(2.75), True))
    d.rectangle([mm(6), mm(9.5), mm(56), mm(11.5)], fill=BLACK)
    d.text((mm(58), mm(8.8)), "<-- SCALE CHECK BAR: MUST MEASURE EXACTLY 50.0 mm",
           fill=BLACK, font=load_font(mm(2.2), True))

    # --- SECTION 1: BACKLIT DESTINATION SIGNS (23.5 x 4.6 mm cut, 19.2mm active text!) ---
    d.text((mm(6), mm(15)), "1. SLIP-IN BACKLIT DESTINATION SIGNS (Cut on gray border, slide behind silver roof brow!)",
           fill=BLACK, font=load_font(mm(2.25), True))

    signs = [
        ("D  RIVERSIDE",       AMBER_LED, SIGN_BG),
        ("E  HEATH ST",        AMBER_LED, SIGN_BG),
        ("B  BOSTON COLL",     AMBER_LED, SIGN_BG),
        ("C  CLEVELAND CIR",   AMBER_LED, SIGN_BG),
        ("PARK STREET",        AMBER_LED, SIGN_BG),
        ("GOVT CENTER",        AMBER_LED, SIGN_BG),
        ("NORTH POLE EXP",     (255, 235, 120), (140, 15, 22)),
        ("SANTA EXPRESS",      (255, 240, 150), MBTA_GREEN),
    ]

    sx0, sy0 = mm(6), mm(20)
    sw, sh = mm(23.5), mm(4.6)
    gap_x, gap_y = mm(6.0), mm(4.0)

    for idx, (label, fg, bg) in enumerate(signs):
        col = idx % 4
        row = idx // 4
        x = sx0 + col * (sw + gap_x)
        y = sy0 + row * (sh + gap_y)
        d.rectangle([x, y, x + sw, y + sh], fill=bg, outline=CUT_GRAY, width=2)
        fnt, bbox = fit_font(label, mm(19.2), 2.3)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (sw - tw)/2, y + (sh - th)/2 - bbox[1]), label, fill=fg, font=fnt)

    # --- SECTION 2: MBTA 'T' ROUNDELS (Ø5.8 mm, matches #3656 side medallions!) ---
    d.text((mm(6), mm(39.5)), "2. MBTA 'T' SIDE ROUNDELS (Ø5.8 mm — Stick onto embossed green medallions above louver grille)",
           fill=BLACK, font=load_font(mm(2.2), True))

    ry = mm(48)
    r_px = mm(2.9)
    for i in range(10):
        cx = mm(10) + i * mm(11.0)
        d.ellipse([cx - r_px, ry - r_px, cx + r_px, ry + r_px], fill=WHITE, outline=BLACK, width=mm(0.5))
        d.rectangle([cx - mm(1.8), ry - mm(1.8), cx + mm(1.8), ry - mm(0.9)], fill=BLACK)
        d.rectangle([cx - mm(0.5), ry - mm(1.1), cx + mm(0.5), ry + mm(2.1)], fill=BLACK)

    # --- SECTION 3: AUTHENTIC #3656 TYPE 7 FLEET NUMBERS (Green nose + White side!) ---
    d.text((mm(6), mm(56.5)), "3. TYPE 7 FLEET NUMBERS (8.8 x 3.6 mm — Front Green Nose + Small Bellows-End Side Numbers)",
           fill=BLACK, font=load_font(mm(2.2), True))

    fleet_nums = ["3656", "3656", "3618", "3618", "3625", "3699", "1225", "1225"]
    fy = mm(61.5)
    fw, fh = mm(9.2), mm(3.8)
    for idx, num in enumerate(fleet_nums):
        x = mm(6) + idx * (fw + mm(2.2))
        d.rectangle([x, fy, x + fw, fy + fh], fill=MBTA_GREEN, outline=CUT_GRAY, width=1)
        fnt, bbox = fit_font(num, mm(7.8), 2.6)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (fw - tw)/2, fy + (fh - th)/2 - bbox[1]), num, fill=WHITE, font=fnt)

    # Tiny black-on-white side numbers near bellows (just like '3656' next to bellows in photo!)
    fy2 = mm(67.2)
    for idx, num in enumerate(["3656", "3656", "3656", "3656", "1225", "1225"]):
        x = mm(6) + idx * mm(9.5)
        d.rectangle([x, fy2, x + mm(7.5), fy2 + mm(2.8)], fill=WHITE, outline=CUT_GRAY, width=1)
        fnt, bbox = fit_font(num, mm(6.2), 1.8)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (mm(7.5) - tw)/2, fy2 + (mm(2.8) - th)/2 - bbox[1]), num, fill=BLACK, font=fnt)

    # --- SECTION 4: ACCESSIBILITY BADGES & OPTIONAL HOLIDAY PLACARDS ---
    d.text((mm(6), mm(73.5)), "4. BLUE ACCESSIBILITY BADGES (3.5 x 4.2 mm, Front Nose) & HOLIDAY PLACARDS",
           fill=BLACK, font=load_font(mm(2.2), True))

    for i in range(6):
        x = mm(6) + i * mm(6.0)
        y = mm(78.5)
        d.rectangle([x, y, x + mm(3.6), y + mm(4.2)], fill=BLUE, outline=WHITE, width=2)
        # Clean stylized accessibility circle/dot emblem
        d.ellipse([x + mm(1.3), y + mm(0.7), x + mm(2.3), y + mm(1.7)], fill=WHITE)
        d.arc([x + mm(0.7), y + mm(1.7), x + mm(2.7), y + mm(3.7)], 20, 260, fill=WHITE, width=mm(0.45))

    placards = [
        ("MBTA GREEN LINE", WHITE, MBTA_GREEN),
        ("BOSTON HOLIDAY TROLLEY", WHITE, RED),
    ]
    pw, ph = mm(36.0), mm(4.8)
    for idx, (txt, fg, bg) in enumerate(placards):
        x = mm(48) + idx * (pw + mm(6))
        y = mm(78.2)
        d.rectangle([x, y, x + pw, y + ph], fill=bg, outline=CUT_GRAY, width=1)
        fnt, bbox = fit_font(txt, mm(33.0), 2.4)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (pw - tw)/2, y + (ph - th)/2 - bbox[1]), txt, fill=fg, font=fnt)

    d.text((mm(6), mm(91.5)),
           "TIP: Print destination signs on regular 20lb printer paper — warm cabin LEDs shine straight through 'D RIVERSIDE'!",
           fill=(45, 45, 45), font=load_font(mm(2.1), False))
    d.text((mm(6), mm(96.5)),
           "Print 'T' roundels, '3656' numbers, and blue accessibility badges on matte sticker paper for photo-exact #3656 realism.",
           fill=(55, 55, 55), font=load_font(mm(2.05), False))

    img.save(OUT_PATH, dpi=(DPI, DPI))
    print(f"Generated {OUT_PATH} ({W}x{H} px @ {DPI} DPI)")

if __name__ == "__main__":
    main()
