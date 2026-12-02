#!/usr/bin/env python3
"""
Generate exact 1:1 millimeter laser-cut sheets (SVG + AutoCAD R12 DXF) for Phase 3:
MBTA Mattapan High-Speed Line — All 3 Historical PCC Trolley Eras (#3003, #3268, #3263)
PLUS Authentic Raised Boarding Platform (Butler / Capen St) in 1:87 HO scale!

Output directory: laser_cuts/13_Mattapan_Trolley_and_Platform/
  1. mattapan_pcc_all_3_eras_glazing_1_5mm_acrylic.{svg,dxf}
     - Clear/smoked 1.0-1.5mm acrylic glazing for ALL 3 PCC eras:
       side passenger + standee window strips, V-split twin windshields,
       front/rear corner wrap windows, rear stern windows, eyebrow lenses
     - PLUS optional clear acrylic overhead canopy roof panel (44.0 x 39.0 mm)!
  2. mattapan_platform_lattice_1_5mm_wood.{svg,dxf}
     - Optional 1.5mm basswood / birch plywood upgrade kit for the Mattapan
       mini-high timber boarding ramp: criss-cross diamond lattice skirt panels
       (front, back, left-end) + scored plank deck overlays!

Conventions (Glowforge / LightBurn / Epilog / Trotec):
  - Units: millimeters (exact 1:1 scale)
  - CUT layer:     #FF0000 (Red in SVG; DXF layer 'CUT', color 1)
  - SCORE layer:   #0000FF (Blue in SVG; DXF layer 'SCORE', color 5)
  - ENGRAVE layer: #008000 (Green in SVG; DXF layer 'ENGRAVE', color 3)
"""

import math
import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, SCRIPT_DIR)
from generate_laser_cuts import LaserSheet  # noqa: E402

FOLDER = "13_Mattapan_Trolley_and_Platform"


def add_pcc_era_glazing(
    sheet: LaserSheet, ox: float, oy: float, title: str, dest: str, strip_h: float, has_standee: bool = True
) -> None:
    """Add complete 1-car PCC v2 acrylic glazing set (side strips, panoramic V-windshields, corners, stern, capsule eyebrow)."""
    sheet.add_text(ox, oy - 2.2, title, 2.7)

    # 2x Full-length side glazing strips (128.0 x strip_h mm)
    strip_l = 128.0
    for i, side_lbl in enumerate(["RIGHT (CURB) SIDE", "LEFT (SUBWAY) SIDE"]):
        y = oy + i * (strip_h + 2.8)
        sheet.add_rect(ox, y, strip_l, strip_h, "CUT", r=0.75)
        # Era 2 & 3 ONLY: Horizontal SCORE line marking the upper standee window divider rail!
        # Era 1 (#3003) has tall single-tier rounded windows with NO standee windows!
        if has_standee:
            sheet.add_line(ox + 0.6, y + 3.0, ox + strip_l - 0.6, y + 3.0, "SCORE")
        # Vertical SCORE lines marking Center Bi-Fold Door & Front Right Door / Driver bays
        for dx in [64.0, 69.2, 74.5, 116.5, 121.5]:
            sheet.add_line(ox + dx, y + 0.5, ox + dx, y + strip_h - 0.5, "SCORE")
        kind = "Main+Standee" if has_standee else "Tall Single-Tier (No Standee)"
        sheet.add_text(ox + 2.5, y + strip_h * 0.66, f"{side_lbl} ({strip_l:.0f}x{strip_h:.1f}mm — {kind})", 1.95)

    # Row of individual curved-nose & curved-stern glazing panes below the 2 side strips
    y_panes = oy + 2 * (strip_h + 2.8) + 1.0
    x_cur = ox

    # 2x Panoramic Sloped V-Split Front Windshields (9.5 x 6.8 mm, rounded corners r=1.0 mm!)
    for lbl in ["V-WS L", "V-WS R"]:
        sheet.add_rect(x_cur, y_panes, 9.5, 6.8, "CUT", r=1.0)
        sheet.add_text(x_cur + 0.8, y_panes + 4.2, lbl, 1.7)
        x_cur += 11.6

    # 2x Front Curved Corner Wrap Windows (5.6 x 6.8 mm, r=0.95)
    for lbl in ["FC L", "FC R"]:
        sheet.add_rect(x_cur, y_panes, 5.6, 6.8, "CUT", r=0.95)
        sheet.add_text(x_cur + 0.6, y_panes + 4.2, lbl, 1.5)
        x_cur += 7.8

    # 1x Rear Center Stern Window (8.2 x 6.8 mm, r=0.85)
    sheet.add_rect(x_cur, y_panes, 8.2, 6.8, "CUT", r=0.85)
    sheet.add_text(x_cur + 0.8, y_panes + 4.2, "STERN", 1.5)
    x_cur += 10.6

    # 2x Rear Corner Curved Stern Windows (5.0 x 6.0 mm, r=0.80)
    for lbl in ["RC L", "RC R"]:
        sheet.add_rect(x_cur, y_panes + 0.4, 5.0, 6.0, "CUT", r=0.80)
        sheet.add_text(x_cur + 0.5, y_panes + 4.1, lbl, 1.4)
        x_cur += 7.2

    # 1x Wide Rounded Capsule Eyebrow Destination Sign Glazing Lens (13.8 x 2.05 mm, r=0.95!)
    sheet.add_rect(x_cur + 0.8, y_panes + 2.2, 13.8, 2.05, "CUT", r=0.95)
    sheet.add_text(x_cur + 0.8, y_panes + 6.5, f"CAPSULE: {dest}", 1.5)


def add_lattice_trapezoid(sheet: LaserSheet, ox: float, oy: float, label: str) -> None:
    """
    Add a 1:1 mm laser-cut wooden diamond lattice skirt panel matching the Mattapan
    mini-high timber boarding ramp (X = -26.2 .. +81.0 = 107.2 mm long,
    crest height = 10.6 mm for 34.2 mm, tapering to 0.8 mm over 73.0 mm ramp!).
    """
    L_crest = 34.2
    L_tot = 107.2
    H_crest = 10.6
    H_tip = 0.8

    # Bottom baseline at oy + H_crest, top crest at oy
    y_bot = oy + H_crest
    poly = [
        (ox, y_bot),
        (ox + L_tot, y_bot),
        (ox + L_tot, y_bot - H_tip),
        (ox + L_crest, oy),
        (ox, oy),
    ]
    sheet.add_poly(poly, "CUT", closed=True)

    # Interior diagonal criss-cross lattice score/engrave guide grid (4.6 mm pitch, 45 deg)
    # Clipped cleanly inside the trapezoid boundary with 1.1 mm border frame!
    margin = 1.1
    def top_y_at(dx: float) -> float:
        if dx <= L_crest:
            return oy + margin
        t = (dx - L_crest) / (L_tot - L_crest)
        h_here = H_crest - (H_crest - H_tip) * t
        return (y_bot - h_here) + margin

    # Generate clipped 45-degree criss-cross lattice lines on SCORE layer
    for pitch_x in [x * 4.6 for x in range(-3, 27)]:
        for slope in (1.0, -1.0):
            pts_in = []
            for step in range(0, 120):
                dx = margin + (L_tot - 2 * margin) * (step / 119.0)
                yy = (y_bot - margin) - slope * (dx - pitch_x)
                if top_y_at(dx) <= yy <= (y_bot - margin):
                    pts_in.append((ox + dx, yy))
            if len(pts_in) >= 2:
                sheet.add_line(pts_in[0][0], pts_in[0][1], pts_in[-1][0], pts_in[-1][1], "SCORE")

    sheet.add_text(ox + 2.0, y_bot + 3.4, label, 2.2)


def main():
    created = []

    # =========================================================================
    # SHEET 1: Clear / Smoked 1.0-1.5 mm Acrylic Glazing (ALL 3 PCC Eras + Canopy)
    # =========================================================================
    s_acr = LaserSheet(
        214.0, 162.0,
        "13A Mattapan High-Speed Line v2 — All 3 PCC Eras (#3003/#3268/#3263) + Canopy Glazing",
        "1.0-1.5mm Clear or Smoked Cast Acrylic"
    )
    add_pcc_era_glazing(
        s_acr, 8.0, 16.0,
        "ERA 1: MTA WARTIME PCC (#3003, 1945-1968) — Tall Single-Tier Rounded Windows (NO Standee!)",
        "ASHMONT", strip_h=8.4, has_standee=False
    )
    add_pcc_era_glazing(
        s_acr, 8.0, 56.0,
        "ERA 2: MBTA GREEN/WHITE PCC (#3268, 1968-1999) — Rounded Main + Standee Windows",
        "PARK ST.", strip_h=9.6, has_standee=True
    )
    add_pcc_era_glazing(
        s_acr, 8.0, 97.0,
        "ERA 3: HERITAGE REFURB PCC (#3263, 2000-PRESENT) — Rounded Main + Standee Windows",
        "MATTAPAN-ASHMONT", strip_h=8.8, has_standee=True
    )

    # Optional Translucent/Clear Acrylic Overhead Canopy Roof Sheet (44.0 x 39.0 mm)
    cx, cy = 152.0, 16.0
    s_acr.add_text(cx, cy - 2.2, "PLATFORM CANOPY ROOF", 2.4)
    s_acr.add_rect(cx, cy, 44.0, 39.0, "CUT", r=0.6)
    for ry in [5.5, 11.0, 16.5, 22.0, 27.5, 33.5]:
        s_acr.add_line(cx + 0.8, cy + ry, cx + 43.2, cy + ry, "SCORE")
    s_acr.add_text(cx + 2.5, cy + 43.0, "Optional Clear/Frosted Canopy (44x39mm)", 1.8)

    # Optional Clear Protective Cover for Red Line CAPEN ST Station Sign (17.4 x 8.8 mm)
    s_acr.add_rect(cx, cy + 54.0, 17.4, 8.8, "CUT", r=0.4)
    s_acr.add_line(cx + 0.4, cy + 58.8, cx + 17.0, cy + 58.8, "SCORE")
    s_acr.add_text(cx, cy + 66.2, "CAPEN ST Sign Face Lens (17.4x8.8mm)", 1.8)

    created.append(s_acr.save(FOLDER, "mattapan_pcc_all_3_eras_glazing_1_5mm_acrylic"))

    # =========================================================================
    # SHEET 2: Optional 1.5 mm Basswood / Birch Plywood Timber Lattice & Plank Kit
    # =========================================================================
    s_wood = LaserSheet(
        168.0, 108.0,
        "13B Mattapan Raised Boarding Platform — Optional Timber Lattice Skirt & Plank Deck Kit",
        "1.5mm Basswood or Birch Plywood (Stain Dark Walnut!)"
    )

    # 2x Long Trapezoidal Criss-Cross Wooden Diamond Lattice Skirt Panels (Front & Back)
    add_lattice_trapezoid(s_wood, 8.0, 16.0, "FRONT TRACKSIDE DIAMOND LATTICE SKIRT (107.2 x 10.6->0.8 mm)")
    add_lattice_trapezoid(s_wood, 8.0, 34.0, "REAR BACKSIDE DIAMOND LATTICE SKIRT (107.2 x 10.6->0.8 mm)")

    # 1x Left-End Rectangular Diamond Lattice Skirt Panel (30.8 x 10.6 mm)
    ex, ey = 124.0, 16.0
    s_wood.add_rect(ex, ey, 30.8, 10.6, "CUT", r=0.2)
    for dx in [i * 4.4 for i in range(-2, 10)]:
        for sgn in (1.0, -1.0):
            pts = []
            for st in range(50):
                px = 1.0 + 28.8 * (st / 49.0)
                py = 9.6 - sgn * (px - dx)
                if 1.0 <= py <= 9.6:
                    pts.append((ex + px, ey + py))
            if len(pts) >= 2:
                s_wood.add_line(pts[0][0], pts[0][1], pts[-1][0], pts[-1][1], "SCORE")
    s_wood.add_text(ex, ey + 14.0, "LEFT END LATTICE (30.8x10.6)", 2.0)

    # Scored Timber Plank Deck Overlays (Crest Landing + Sloped ADA Ramp)
    ramp_len = math.hypot(74.0, 11.0)  # 74.81 mm exact sloped deck length
    # Crest landing wood plank deck (34.4 x 30.6 mm)
    dx0, dy0 = 8.0, 56.0
    s_wood.add_rect(dx0, dy0, 34.4, 30.6, "CUT", r=0.3)
    x_p = 2.6
    while x_p < 33.4:
        s_wood.add_line(dx0 + x_p, dy0 + 0.5, dx0 + x_p, dy0 + 30.1, "SCORE")
        x_p += 2.6
    s_wood.add_text(dx0 + 1.0, dy0 + 34.0, "CREST LANDING PLANK DECK (34.4x30.6mm)", 2.1)

    # Sloped ramp wood plank deck (74.8 x 30.6 mm)
    rx0, ry0 = 50.0, 56.0
    s_wood.add_rect(rx0, ry0, ramp_len, 30.6, "CUT", r=0.3)
    x_p = 2.6
    while x_p < ramp_len - 1.0:
        s_wood.add_line(rx0 + x_p, ry0 + 0.5, rx0 + x_p, ry0 + 30.1, "SCORE")
        x_p += 2.6
    s_wood.add_text(rx0 + 1.0, ry0 + 34.0, f"SLOPED ADA RAMP PLANK DECK ({ramp_len:.1f}x30.6mm)", 2.1)

    created.append(s_wood.save(FOLDER, "mattapan_platform_lattice_1_5mm_wood"))

    print(f"Generated {len(created)} Mattapan laser-cut sets (SVG + DXF) in laser_cuts/{FOLDER}/:")
    for svg_p, dxf_p in created:
        print(f"  - {os.path.relpath(svg_p)}")
        print(f"  - {os.path.relpath(dxf_p)}")


if __name__ == "__main__":
    main()
