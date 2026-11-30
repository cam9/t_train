#!/usr/bin/env python3
"""
Generates a Print-Ready 300-DPI 1:87 HO-Scale MBTA Type 7 (#3656) & D-Branch Station Decal Sheet!
  - Backlit Destination Signs (17.2 x 3.4 mm): D RESERVOIR, D FENWAY, D RIVERSIDE, PARK ST, SANTA EXP
  - MBTA 'T' Train Side Roundels (Ø4.3 mm) + Platform Lollipop 'T' Medallions (Ø10.4 mm!)
  - Type 7 Fleet Numbers (#3656) & Accessibility Badges
  - Boston D-Branch Station Sign Plaques: RESERVOIR (fits tunnel portal!), LONGWOOD, FENWAY!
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
            return ImageFont.truetype(path, max(7, size_px))
    return ImageFont.load_default()

def main():
    W, H = mm(150), mm(118)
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
        while sz > 0.8:
            f = load_font(mm(sz), True)
            bb = d.textbbox((0, 0), text, font=f)
            if (bb[2] - bb[0]) <= max_w_px:
                return f, bb
            sz -= 0.1
        f = load_font(mm(0.8), True)
        return f, d.textbbox((0, 0), text, font=f)

    # Header & 50mm Calibration Bar
    d.text((mm(6), mm(4)), "MBTA GREEN LINE TYPE 7 (#3656) 1:87 HO + D-BRANCH STATIONS — PRINT AT 100% (300 DPI)",
           fill=MBTA_GREEN, font=load_font(mm(2.5), True))
    d.rectangle([mm(6), mm(9.2), mm(56), mm(11.2)], fill=BLACK)
    d.text((mm(58), mm(8.5)), "<-- SCALE CHECK BAR: MUST MEASURE EXACTLY 50.0 mm",
           fill=BLACK, font=load_font(mm(2.1), True))

    # --- SECTION 1: 1:87 HO BACKLIT DESTINATION SIGNS (17.2 x 3.4 mm cut!) ---
    d.text((mm(6), mm(14.5)), "1. SLIP-IN BACKLIT DESTINATION SIGNS (17.2 x 3.4 mm — slide behind silver roof brow!)",
           fill=BLACK, font=load_font(mm(2.1), True))

    signs = [
        ("D  RESERVOIR",       AMBER_LED, SIGN_BG),
        ("D  FENWAY",          AMBER_LED, SIGN_BG),
        ("D  RIVERSIDE",       AMBER_LED, SIGN_BG),
        ("PARK STREET",        AMBER_LED, SIGN_BG),
        ("LONGWOOD",           AMBER_LED, SIGN_BG),
        ("GOVT CENTER",        AMBER_LED, SIGN_BG),
        ("NORTH POLE EXP",     (255, 235, 120), (140, 15, 22)),
        ("SANTA EXPRESS",      (255, 240, 150), MBTA_GREEN),
    ]
    sx0, sy0 = mm(6), mm(19)
    sw, sh = mm(17.2), mm(3.4)
    gap_x, gap_y = mm(4.5), mm(3.2)

    for idx, (label, fg, bg) in enumerate(signs):
        col = idx % 4
        row = idx // 4
        x = sx0 + col * (sw + gap_x)
        y = sy0 + row * (sh + gap_y)
        d.rectangle([x, y, x + sw, y + sh], fill=bg, outline=CUT_GRAY, width=2)
        fnt, bbox = fit_font(label, mm(14.0), 1.8)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (sw - tw)/2, y + (sh - th)/2 - bbox[1]), label, fill=fg, font=fnt)

    # --- SECTION 2: MBTA 'T' SIDE ROUNDELS (Ø4.3 mm) + PLATFORM LOLLIPOP 'T' SIGNS (Ø10.4 mm!) ---
    d.text((mm(6), mm(34.5)), "2. TRAIN 'T' SIDE ROUNDELS (Ø4.3 mm)   &   STATION LOLLIPOP 'T' MEDALLIONS (Ø10.4 mm)",
           fill=BLACK, font=load_font(mm(2.1), True))

    ry = mm(42.5)
    r_px = mm(2.15)
    for i in range(8):
        cx = mm(9.5) + i * mm(8.5)
        d.ellipse([cx - r_px, ry - r_px, cx + r_px, ry + r_px], fill=WHITE, outline=BLACK, width=mm(0.38))
        d.rectangle([cx - mm(1.3), ry - mm(1.3), cx + mm(1.3), ry - mm(0.65)], fill=BLACK)
        d.rectangle([cx - mm(0.38), ry - mm(0.8), cx + mm(0.38), ry + mm(1.5)], fill=BLACK)

    # 4x Large Station Lollipop 'T' Medallions (front & back of 2 platform poles!)
    r_big = mm(5.2)
    for i in range(4):
        cx = mm(86) + i * mm(14.5)
        d.ellipse([cx - r_big, ry - r_big, cx + r_big, ry + r_big], fill=WHITE, outline=BLACK, width=mm(0.85))
        d.rectangle([cx - mm(3.2), ry - mm(3.2), cx + mm(3.2), ry - mm(1.6)], fill=BLACK)
        d.rectangle([cx - mm(0.9), ry - mm(2.0), cx + mm(0.9), ry + mm(3.6)], fill=BLACK)

    # --- SECTION 3: 1:87 HO TYPE 7 FLEET NUMBERS (#3656) & ACCESSIBILITY BADGES ---
    d.text((mm(6), mm(51.5)), "3. 1:87 HO FLEET NUMBERS (6.7 x 2.8 mm) & BLUE ACCESSIBILITY BADGES",
           fill=BLACK, font=load_font(mm(2.1), True))

    fleet_nums = ["3656", "3656", "3686", "3686", "3618", "3625", "1225", "1225"]
    fy = mm(56.0)
    fw, fh = mm(6.8), mm(2.8)
    for idx, num in enumerate(fleet_nums):
        x = mm(6) + idx * (fw + mm(2.0))
        d.rectangle([x, fy, x + fw, fy + fh], fill=MBTA_GREEN, outline=CUT_GRAY, width=1)
        fnt, bbox = fit_font(num, mm(5.6), 1.9)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (fw - tw)/2, fy + (fh - th)/2 - bbox[1]), num, fill=WHITE, font=fnt)

    for i in range(6):
        x = mm(82) + i * mm(5.2)
        y = mm(55.8)
        d.rectangle([x, y, x + mm(2.7), y + mm(3.1)], fill=BLUE, outline=WHITE, width=2)
        d.ellipse([x + mm(0.95), y + mm(0.5), x + mm(1.75), y + mm(1.3)], fill=WHITE)
        d.arc([x + mm(0.5), y + mm(1.25), x + mm(2.1), y + mm(2.8)], 20, 260, fill=WHITE, width=mm(0.35))

    # --- SECTION 4: BOSTON D-BRANCH STATION NAMEPLATES (Fits Tunnel Portal & Shelters!) ---
    d.text((mm(6), mm(65.0)), "4. BOSTON D-BRANCH STATION NAMEPLATES (34.4 x 4.0 mm — Reservoir Tunnel, Longwood & Fenway!)",
           fill=BLACK, font=load_font(mm(2.1), True))

    station_signs = [
        ("Reservoir",  "D"),
        ("Reservoir",  "D"),
        ("Longwood",   "D"),
        ("Longwood",   "D"),
        ("Fenway",     "D"),
        ("Fenway",     "D"),
    ]
    pw, ph = mm(34.4), mm(4.1)
    for idx, (name, branch) in enumerate(station_signs):
        col = idx % 3
        row = idx // 3
        x = mm(6) + col * (pw + mm(6.0))
        y = mm(70.5) + row * (ph + mm(4.2))
        # Classic MBTA Black-on-White station sign with iconic Green D-Line stripe!
        d.rectangle([x, y, x + pw, y + ph], fill=WHITE, outline=BLACK, width=2)
        d.rectangle([x + 2, y + 2, x + pw - 2, y + mm(1.0)], fill=MBTA_GREEN)
        # Green D bullet circle on left
        bcx, bcy = x + mm(3.2), y + mm(2.5)
        br = mm(1.2)
        d.ellipse([bcx - br, bcy - br, bcx + br, bcy + br], fill=MBTA_GREEN)
        bf, bb = fit_font(branch, mm(1.8), 1.5)
        d.text((bcx - (bb[2]-bb[0])/2, bcy - (bb[3]-bb[1])/2 - bb[1]), branch, fill=WHITE, font=bf)
        # Station Name
        nf, nb = fit_font(name, mm(25.0), 2.3)
        d.text((x + mm(6.0), y + mm(2.5) - (nb[3]-nb[1])/2 - nb[1]), name, fill=BLACK, font=nf)

    # Extra inverted white-on-MBTA-green tunnel portal signs!
    for idx, name in enumerate(["D  RESERVOIR", "D  LONGWOOD", "D  FENWAY"]):
        x = mm(6) + idx * (pw + mm(6.0))
        y = mm(88.0)
        d.rectangle([x, y, x + pw, y + ph], fill=MBTA_GREEN, outline=CUT_GRAY, width=2)
        nf, nb = fit_font(name, mm(30.0), 2.3)
        d.text((x + (pw - (nb[2]-nb[0]))/2, y + (ph - (nb[3]-nb[1]))/2 - nb[1]), name, fill=WHITE, font=nf)

    d.text((mm(6), mm(99.5)),
           "TIP: Print destination signs on regular 20lb paper so warm cabin LEDs shine right through 'D RESERVOIR' & 'D FENWAY'!",
           fill=(45, 45, 45), font=load_font(mm(1.95), False))
    d.text((mm(6), mm(104.5)),
           "Print 'T' roundels, #3656 numbers, and Station Nameplates on matte sticker paper — 'Reservoir' fits inside the tunnel portal frame!",
           fill=(55, 55, 55), font=load_font(mm(1.9), False))

    img.save(OUT_PATH, dpi=(DPI, DPI))
    print(f"Generated {OUT_PATH} ({W}x{H} px @ {DPI} DPI)")


if __name__ == "__main__":
    main()
