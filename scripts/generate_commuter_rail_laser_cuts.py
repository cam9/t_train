#!/usr/bin/env python3
"""
Generate exact 1:1 millimeter laser-cut clear/smoked acrylic glazing SVG & DXF sheets
for all 3 historical MBTA Commuter Rail eras in 1:87 HO scale:
  - Era 1 (1978-1990s):   EMD F40PH (#1011) + Single-Level Fluted Coach (#354 BTC-1)
  - Era 2 (1997-2014):    GMD GP40MC (#1138) + Kawasaki Bi-Level Coach (#746 BTC-4)
  - Era 3 (2014-Present): MPI HSP46 (#2034) + Hyundai Rotem Bi-Level Cab Car (#1803 CTC-5)

Output directory: laser_cuts/14_Commuter_Rail_All_Eras/
Conventions (Glowforge / LightBurn / Epilog / Trotec):
  - Units: millimeters (exact 1:1 scale)
  - CUT layer:     #FF0000 (Red in SVG; DXF layer 'CUT', color 1)
  - SCORE layer:   #0000FF (Blue in SVG; DXF layer 'SCORE', color 5)
  - ENGRAVE layer: #008000 (Green in SVG; DXF layer 'ENGRAVE', color 3)
"""

import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, SCRIPT_DIR)
from generate_laser_cuts import LaserSheet  # noqa: E402

FOLDER = "14_Commuter_Rail_All_Eras"


def add_era1_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 1: EMD F40PH (#1011) + Single-Level Fluted Coach (#354 BTC-1)."""
    sheet.add_text(ox, oy - 2.0, "ERA 1 (1978-1990s): EMD F40PH #1011 + SINGLE-LEVEL COACH #354", 3.0)

    # F40PH #1011: 2x Front Windshields (11.2 x 6.0) + 2x Side Cab Windows (15.0 x 6.2)
    y0 = oy + 1.0
    for i in range(2):
        x = ox + i * 14.0
        sheet.add_rect(x, y0, 11.2, 6.0, "CUT", r=0.8)
        sheet.add_text(x + 1.0, y0 + 4.0, f"F40 WS{i+1}", 1.8)
    for i in range(2):
        x = ox + 32.0 + i * 18.0
        sheet.add_rect(x, y0, 15.0, 6.2, "CUT", r=0.9)
        sheet.add_text(x + 1.2, y0 + 4.0, f"F40 CAB{i+1}", 1.8)
    # 2x Coach #354 Vestibule Door Windows (each side x2 ends = 4x 5.0 x 9.0)
    for i in range(4):
        x = ox + 72.0 + i * 8.0
        sheet.add_rect(x, y0 - 0.5, 5.0, 9.0, "CUT", r=0.7)
        sheet.add_text(x + 0.5, y0 + 4.5, f"V{i+1}", 1.7)

    # Coach #354: 4x Half-Car Side Window Backing Strips (96.0 x 9.8 mm — covers 6 windows per half!)
    for i in range(4):
        row = i // 2
        col = i % 2
        x = ox + col * 100.0
        y = oy + 11.5 + row * 12.2
        sheet.add_rect(x, y, 96.0, 9.8, "CUT", r=0.5)
        for wx in [8.5, 24.0, 39.5, 55.0, 70.5, 86.0]:
            sheet.add_line(x + wx, y + 0.6, x + wx, y + 9.2, "SCORE")
        sheet.add_text(x + 2.5, y + 5.8, f"Coach #354 Half-Side Strip #{i+1} (96.0x9.8)", 2.0)


def add_era2_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 2 (v2): GMD GP40MC (#1138) + Kawasaki Bi-Level Coach (#746 BTC-4)."""
    sheet.add_text(ox, oy - 2.0, "ERA 2 (1997-2014): GMD GP40MC #1138 + KAWASAKI BI-LEVEL #746 (v2)", 3.0)

    # GP40MC #1138: 2x Wide 2-Pane Canadian Windshields (11.8 x 6.5) + 2x Tall Cab Side Windows (9.2 x 7.2)
    y0 = oy + 1.0
    for i in range(2):
        x = ox + i * 14.5
        sheet.add_rect(x, y0, 11.8, 6.5, "CUT", r=0.9)
        sheet.add_line(x + 5.9, y0 + 0.4, x + 5.9, y0 + 6.1, "SCORE")
        sheet.add_text(x + 0.8, y0 + 4.2, f"GP WS{i+1}", 1.8)
    for i in range(2):
        x = ox + 32.0 + i * 12.5
        sheet.add_rect(x, y0, 9.2, 7.2, "CUT", r=0.8)
        sheet.add_text(x + 0.8, y0 + 4.4, f"GP C{i+1}", 1.7)
    # Kawasaki #746: 4x Tall Narrow ADA Vestibule Windows (4.6 x 7.6) + 4x Vestibule Door Windows (7.4 x 7.2)
    for i in range(4):
        x = ox + 60.0 + i * 7.2
        sheet.add_rect(x, y0, 4.6, 7.6, "CUT", r=0.8)
        sheet.add_text(x + 0.3, y0 + 4.6, f"A{i+1}", 1.5)
    for i in range(4):
        x = ox + 92.0 + i * 10.2
        sheet.add_rect(x, y0, 7.4, 7.2, "CUT", r=1.0)
        sheet.add_text(x + 0.8, y0 + 4.4, f"VD{i+1}", 1.6)

    # Kawasaki #746 Bi-Level: 4x Upper-Deck + 4x Lower-Deck Strips (72.0 x 8.6 mm covering 4 wide 14.5x7.2mm panes/half!)
    for deck_idx, label in enumerate(["Upper", "Lower"]):
        for i in range(4):
            x = ox + (i % 2) * 76.0
            yy = oy + 11.0 + (deck_idx * 2 + (i // 2)) * 10.8
            sheet.add_rect(x, yy, 72.0, 8.6, "CUT", r=0.6)
            for wx in [8.65, 25.95, 43.25, 60.55]:
                sheet.add_line(x + wx, yy + 0.5, x + wx, yy + 8.1, "SCORE")
            sheet.add_text(x + 2.0, yy + 5.2, f"Kawa #746 {label} #{i+1} (72x8.6, 4x14.5)", 1.8)


def add_era3_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 3 (v2): MPI HSP46 (#2034) + Hyundai Rotem Bi-Level Cab Car (#1803 CTC-5)."""
    sheet.add_text(ox, oy - 2.0, "ERA 3 (2014-PRESENT): MPI HSP46 #2034 + ROTEM CAB CAR #1803 (v2)", 3.0)

    # HSP46 #2034: 2x Wide Rounded Windshields (12.5 x 6.8) + 2x Cab Side Windows (12.8 x 6.6)
    y0 = oy + 1.0
    for i in range(2):
        x = ox + i * 15.0
        sheet.add_rect(x, y0, 12.5, 6.8, "CUT", r=1.0)
        sheet.add_text(x + 0.8, y0 + 4.4, f"HSP W{i+1}", 1.8)
    for i in range(2):
        x = ox + 32.0 + i * 15.5
        sheet.add_rect(x, y0, 12.8, 6.6, "CUT", r=0.9)
        sheet.add_text(x + 0.8, y0 + 4.3, f"HSP C{i+1}", 1.8)
    # Rotem CTC-5 Cab Front: 2x Cab Front Windows (6.8 x 7.6) + 1x Center Door Window (6.2 x 7.6) + 2x Upper Slits (7.8 x 2.3)
    for i in range(2):
        x = ox + 65.0 + i * 9.5
        sheet.add_rect(x, y0, 6.8, 7.6, "CUT", r=1.0)
        sheet.add_text(x + 0.6, y0 + 4.5, f"RC{i+1}", 1.7)
    sheet.add_rect(ox + 85.0, y0, 6.2, 7.6, "CUT", r=0.9)
    sheet.add_text(ox + 85.5, y0 + 4.5, "RCD", 1.7)
    for i in range(2):
        x = ox + 94.0 + i * 10.5
        sheet.add_rect(x, y0 + 2.5, 7.8, 2.3, "CUT", r=0.7)
        sheet.add_text(x + 0.5, y0 + 7.2, f"SLIT{i+1}", 1.4)
    # Rotem Mezzanine Windows: 4x (9.2 x 6.2)
    for i in range(4):
        x = ox + 116.5 + i * 11.2
        sheet.add_rect(x, y0, 9.2, 6.2, "CUT", r=0.9)
        sheet.add_text(x + 0.7, y0 + 4.0, f"RM{i+1}", 1.6)

    # Rotem #1803 Bi-Level: 4x Upper-Deck + 4x Lower-Deck Strips (72.0 x 8.6 mm covering 4 wide 14.5x7.2mm panes/half!)
    for deck_idx, label in enumerate(["Upper", "Lower"]):
        for i in range(4):
            x = ox + (i % 2) * 76.0
            yy = oy + 11.2 + (deck_idx * 2 + (i // 2)) * 10.8
            sheet.add_rect(x, yy, 72.0, 8.6, "CUT", r=0.6)
            for wx in [8.65, 25.95, 43.25, 60.55]:
                sheet.add_line(x + wx, yy + 0.5, x + wx, yy + 8.1, "SCORE")
            sheet.add_text(x + 2.0, yy + 5.2, f"Rotem #1803 {label} #{i+1} (72x8.6, 4x14.5)", 1.8)


def main():
    created = []

    s1 = LaserSheet(210, 56, "14A Commuter Rail Era 1 — F40PH #1011 + Single Coach #354", "1.0-1.5mm Smoked/Clear Acrylic")
    add_era1_parts(s1, 6.0, 16.0)
    created.append(s1.save(FOLDER, "cr_era1_f40ph_single_windows_1_5mm_acrylic"))

    s2 = LaserSheet(170, 74, "14B Commuter Rail Era 2 — GP40MC #1138 + Kawasaki #746", "1.0-1.5mm Smoked/Clear Acrylic")
    add_era2_parts(s2, 6.0, 16.0)
    created.append(s2.save(FOLDER, "cr_era2_gp40mc_kawasaki_windows_1_5mm_acrylic"))

    s3 = LaserSheet(170, 76, "14C Commuter Rail Era 3 — HSP46 #2034 + Rotem #1803", "1.0-1.5mm Smoked/Clear Acrylic")
    add_era3_parts(s3, 6.0, 16.0)
    created.append(s3.save(FOLDER, "cr_era3_hsp46_rotem_windows_1_5mm_acrylic"))

    # Combined All-3-Eras Master Glazing Sheet (fits standard Glowforge/LightBurn 210x195mm acrylic sheet!)
    sm = LaserSheet(210, 198, "14 MBTA Commuter Rail ALL 3 ERAS Master Glazing Sheet (1:87 HO)", "1.0-1.5mm Smoked/Clear Acrylic")
    add_era1_parts(sm, 6.0, 16.0)
    add_era2_parts(sm, 6.0, 62.0)
    add_era3_parts(sm, 6.0, 128.0)
    created.append(sm.save(FOLDER, "commuter_rail_all_3_eras_master_glazing_sheet"))

    print(f"Generated {len(created)} Commuter Rail laser-cut glazing sets (SVG + DXF):")
    for svg_p, dxf_p in created:
        print(f"  - {os.path.relpath(svg_p)}")
        print(f"  - {os.path.relpath(dxf_p)}")


if __name__ == "__main__":
    main()
