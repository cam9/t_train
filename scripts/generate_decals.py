#!/usr/bin/env python3
"""
Generates a Print-Ready 300-DPI 1:64 Scale MBTA Green Line Decal & Destination Sign Sheet!
Print at 100% scale (NO fit-to-page scaling) on standard matte paper or sticker paper.
  - Destination signs: 25.0 x 5.2 mm outer trim (23.0 x 4.0 mm visible backlit window)
  - MBTA 'T' roundels: 6.5 mm diameter (fits embossed side medallions!)
  - Type 7 Fleet numbers: 10.5 x 4.0 mm (fits front nose plaque!)
"""
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_PATH = os.path.join(ROOT, "renders", "mbta_green_line_decal_sheet_300dpi.png")

DPI = 300
MM_TO_PX = DPI / 25.4  # 11.811 px/mm

def mm(val):
    return int(round(val * MM_TO_PX))

def load_font(size_px, bold=True):
    candidates = [
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf",
        "/usr/share/fonts/truetype/freefont/FreeSansBold.ttf",
    ]
    for path in candidates:
        if os.path.exists(path):
            return ImageFont.truetype(path, size_px)
    return ImageFont.load_default()

def main():
    # Sheet size: 150mm x 110mm (easily prints centered at 100% on US Letter or 4x6 photo paper!)
    W, H = mm(150), mm(110)
    img = Image.new("RGB", (W, H), (255, 255, 255))
    d = ImageDraw.Draw(img)

    MBTA_GREEN = (0, 132, 61)
    SIGN_BG    = (18, 22, 24)
    AMBER_LED  = (255, 198, 52)
    WHITE      = (255, 255, 255)
    RED        = (205, 28, 36)
    BLACK      = (20, 20, 20)
    CUT_GRAY   = (185, 185, 185)

    # Header & 50mm Scale Calibration Bar (so user can verify 100% print scale with a ruler!)
    d.text((mm(6), mm(4)), "MBTA GREEN LINE (1:64 SCALE) — PRINT AT 100% ACTUAL SIZE (300 DPI)",
           fill=MBTA_GREEN, font=load_font(mm(3.0), True))
    d.rectangle([mm(6), mm(9.5), mm(56), mm(11.5)], fill=BLACK)
    d.text((mm(58), mm(8.8)), "<-- SCALE CHECK BAR: MUST MEASURE EXACTLY 50.0 mm",
           fill=BLACK, font=load_font(mm(2.2), True))

    # --- SECTION 1: BACKLIT DESTINATION SIGNS (25.0 x 5.2 mm cut, 23.0 x 4.0 mm active) ---
    d.text((mm(6), mm(15)), "1. SLIP-IN FRONT/REAR DESTINATION SIGNS (Cut on gray border, slide behind windshield brow)",
           fill=BLACK, font=load_font(mm(2.3), True))

    signs = [
        ("E  HEATH ST",        AMBER_LED, SIGN_BG),
        ("D  RIVERSIDE",       AMBER_LED, SIGN_BG),
        ("B  BOSTON COLLEGE",  AMBER_LED, SIGN_BG),
        ("C  CLEVELAND CIR",   AMBER_LED, SIGN_BG),
        ("PARK STREET",        AMBER_LED, SIGN_BG),
        ("GOVT CENTER",        AMBER_LED, SIGN_BG),
        ("NORTH POLE EXP",     (255, 235, 120), (140, 15, 22)),
        ("SANTA EXPRESS",      (255, 240, 150), MBTA_GREEN),
    ]

    sx0, sy0 = mm(6), mm(20)
    sw, sh = mm(25.0), mm(5.2)
    gap_x, gap_y = mm(6), mm(4)

    def fit_font(text, max_w_px, start_mm):
        sz = start_mm
        while sz > 1.2:
            f = load_font(mm(sz), True)
            bb = d.textbbox((0, 0), text, font=f)
            if (bb[2] - bb[0]) <= max_w_px:
                return f, bb
            sz -= 0.1
        f = load_font(mm(1.2), True)
        return f, d.textbbox((0, 0), text, font=f)

    for idx, (label, fg, bg) in enumerate(signs):
        col = idx % 4
        row = idx // 4
        x = sx0 + col * (sw + gap_x)
        y = sy0 + row * (sh + gap_y)
        # Outer cut box (25 x 5.2 mm)
        d.rectangle([x, y, x + sw, y + sh], fill=bg, outline=CUT_GRAY, width=2)
        # Active text auto-fitted inside 22.0mm inner window!
        fnt, bbox = fit_font(label, mm(22.0), 2.35)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (sw - tw)/2, y + (sh - th)/2 - bbox[1]), label, fill=fg, font=fnt)

    # --- SECTION 2: MBTA 'T' ROUNDELS (Ø6.5 mm, fits side green band medallions!) ---
    d.text((mm(6), mm(41)), "2. MBTA 'T' SIDE ROUNDELS (Ø6.5 mm — Print 2 spares! Stick onto embossed side medallions)",
           fill=BLACK, font=load_font(mm(2.3), True))

    ry = mm(50)
    r_px = mm(3.25)
    for i in range(10):
        cx = mm(10) + i * mm(11.5)
        # White circle with crisp black ring + bold 'T'
        d.ellipse([cx - r_px, ry - r_px, cx + r_px, ry + r_px], fill=WHITE, outline=BLACK, width=mm(0.55))
        # Draw crisp geometric T
        bar_w = mm(4.0)
        bar_h = mm(1.0)
        stem_w = mm(1.1)
        stem_h = mm(3.6)
        d.rectangle([cx - bar_w/2, ry - mm(2.0), cx + bar_w/2, ry - mm(2.0) + bar_h], fill=BLACK)
        d.rectangle([cx - stem_w/2, ry - mm(1.2), cx + stem_w/2, ry - mm(1.2) + stem_h], fill=BLACK)

    # --- SECTION 3: TYPE 7 FLEET NUMBERS (10.5 x 4.0 mm, fits front nose plaque!) ---
    d.text((mm(6), mm(59)), "3. TYPE 7 FLEET NUMBERS (10.5 x 4.0 mm — Front & Rear Green Nose Plaque)",
           fill=BLACK, font=load_font(mm(2.3), True))

    fleet_nums = ["3618", "3625", "3656", "3688", "1225", "2026"]
    fy = mm(64)
    fw, fh = mm(10.5), mm(4.0)
    for idx, num in enumerate(fleet_nums):
        for copy in range(2):
            x = mm(6) + (idx * 2 + copy) * (fw + mm(1.6))
            if x + fw > W - mm(4):
                continue
            d.rectangle([x, fy, x + fw, fy + fh], fill=MBTA_GREEN, outline=CUT_GRAY, width=1)
            fnt = load_font(mm(2.6), True)
            bbox = d.textbbox((0, 0), num, font=fnt)
            tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
            d.text((x + (fw - tw)/2, fy + (fh - th)/2 - bbox[1]), num, fill=WHITE, font=fnt)

    # --- SECTION 4: SIDE 'GREEN LINE' ROUTE STRIP DECALS (Optional) ---
    d.text((mm(6), mm(74)), "4. OPTIONAL SIDE ROUTE & HOLIDAY PLACARDS (36 x 4.8 mm)",
           fill=BLACK, font=load_font(mm(2.3), True))

    placards = [
        ("MBTA GREEN LINE", WHITE, MBTA_GREEN),
        ("MBTA GREEN LINE", WHITE, MBTA_GREEN),
        ("BOSTON HOLIDAY TROLLEY", WHITE, RED),
        ("BOSTON HOLIDAY TROLLEY", WHITE, RED),
    ]
    pw, ph = mm(36.0), mm(4.8)
    for idx, (txt, fg, bg) in enumerate(placards):
        col = idx % 2
        row = idx // 2
        x = mm(6) + col * (pw + mm(8))
        y = mm(79.5) + row * (ph + mm(3.5))
        d.rectangle([x, y, x + pw, y + ph], fill=bg, outline=CUT_GRAY, width=1)
        fnt, bbox = fit_font(txt, mm(33.0), 2.4)
        tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
        d.text((x + (pw - tw)/2, y + (ph - th)/2 - bbox[1]), txt, fill=fg, font=fnt)

    # Footer tip
    d.text((mm(6), mm(98)),
           "TIP: Print destination signs on regular 20lb printer paper — light shines RIGHT THROUGH the white/amber text!",
           fill=DARK_GRAY if 'DARK_GRAY' in globals() else (50, 50, 50), font=load_font(mm(2.2), False))
    d.text((mm(6), mm(102.5)),
           "Print T roundels & fleet numbers on matte sticker paper (or glue-stick regular paper + coat with clear nail polish/Mod Podge).",
           fill=(60, 60, 60), font=load_font(mm(2.1), False))

    img.save(OUT_PATH, dpi=(DPI, DPI))
    print(f"Generated {OUT_PATH} ({W}x{H} px @ {DPI} DPI)")

if __name__ == "__main__":
    main()
