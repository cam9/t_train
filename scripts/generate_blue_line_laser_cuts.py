#!/usr/bin/env python3
"""
Generate exact 1:1 millimeter laser-cut clear/smoked acrylic glazing SVG & DXF sheets
for all 3 historical MBTA Blue Line eras in 1:87 HO scale:
  - Era 1: 0500 Series (St. Louis #3 / Pullman, 1924-1980, #0557)
  - Era 2: 0600 Series (Hawker Siddeley #4, 1978-2009, #0610)
  - Era 3: 0700 Series (Siemens #5, 2008-Present, #0700)

Output directory: laser_cuts/11_Blue_Line_All_Eras/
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

FOLDER = "11_Blue_Line_All_Eras"


def add_era1_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 1: 0500 Series (#0557) clear/smoked 1.0-1.5mm acrylic glazing (v2 taller windows)."""
    sheet.add_text(ox, oy - 2.0, "ERA 1: 0500 SERIES (#0557, 1951-1980)", 3.0)
    # 2x Full-length side glazing strips (160.6 x 11.2 mm)
    for i in range(2):
        y = oy + i * 13.8
        sheet.add_rect(ox, y, 160.6, 11.2, "CUT", r=0.6)
        for dx in [80.3 - 43.0, 80.3 - 36.5, 80.3 - 30.0, 80.3 + 30.0, 80.3 + 36.5, 80.3 + 43.0]:
            sheet.add_line(ox + dx, y + 0.5, ox + dx, y + 10.7, "SCORE")
        sheet.add_text(ox + 3.0, y + 6.8, f"E1 Side Strip #{i+1} (160.6x11.2)", 2.2)

    # Front & Rear cab windows (4x 7.4 x 10.4 mm) + Center storm doors (2x 5.4 x 10.2 mm) + REVERE transoms
    y_cab = oy + 28.5
    for i in range(4):
        x = ox + i * 10.5
        sheet.add_rect(x, y_cab, 7.4, 10.4, "CUT", r=0.8)
        sheet.add_text(x + 0.8, y_cab + 6.2, f"C{i+1}", 2.0)
    for i in range(2):
        x = ox + 46.0 + i * 8.5
        sheet.add_rect(x, y_cab, 5.4, 10.2, "CUT", r=0.7)
        sheet.add_text(x + 0.8, y_cab + 6.1, f"D{i+1}", 1.8)
    for i in range(2):
        x = ox + 66.0 + i * 14.5
        sheet.add_rect(x, y_cab + 2.8, 11.4, 2.6, "CUT", r=0.35)
        sheet.add_text(x + 0.6, y_cab + 8.5, f"REVERE #{i+1}", 1.8)


def add_era2_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 2: 0600 Series (#0610) clear/smoked 1.0-1.5mm acrylic glazing (v2 taller windows)."""
    sheet.add_text(ox, oy - 2.0, "ERA 2: 0600 SERIES (#0610, 1978-2009)", 3.0)
    # 2x Full-length side glazing strips (160.4 x 11.4 mm)
    for i in range(2):
        y = oy + i * 14.0
        sheet.add_rect(ox, y, 160.4, 11.4, "CUT", r=0.6)
        for dx in [80.2 - 42.8, 80.2 - 35.5, 80.2 - 28.2, 80.2 + 28.2, 80.2 + 35.5, 80.2 + 42.8]:
            sheet.add_line(ox + dx, y + 0.5, ox + dx, y + 10.9, "SCORE")
        sheet.add_text(ox + 3.0, y + 6.9, f"E2 Side Strip #{i+1} (160.4x11.4)", 2.2)

    # Tall cab windshields (4x 8.8 x 10.4 mm) + Center end doors (2x 5.4 x 10.4 mm) + BOWDOIN brow lenses
    y_cab = oy + 29.0
    for i in range(4):
        x = ox + i * 11.5
        sheet.add_rect(x, y_cab, 8.8, 10.4, "CUT", r=1.1)
        sheet.add_text(x + 1.0, y_cab + 6.2, f"C{i+1}", 2.0)
    for i in range(2):
        x = ox + 50.0 + i * 8.5
        sheet.add_rect(x, y_cab, 5.4, 10.4, "CUT", r=0.75)
        sheet.add_text(x + 0.8, y_cab + 6.2, f"D{i+1}", 1.8)
    for i in range(2):
        x = ox + 70.0 + i * 16.0
        sheet.add_rect(x, y_cab + 2.8, 12.8, 2.8, "CUT", r=0.35)
        sheet.add_text(x + 0.5, y_cab + 8.6, f"BOWDOIN #{i+1}", 1.8)


def add_era3_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 3: 0700 Series (#0700) clear/smoked 1.0-1.5mm acrylic glazing (v2 taller windows)."""
    sheet.add_text(ox, oy - 2.0, "ERA 3: 0700 SERIES (#0700, 2008-PRESENT)", 3.0)
    # 2x Full-length panoramic side glazing strips (156.6 x 11.6 mm)
    for i in range(2):
        y = oy + i * 14.2
        sheet.add_rect(ox, y, 156.6, 11.6, "CUT", r=0.6)
        for dx in [78.3 - 43.0, 78.3 - 35.0, 78.3 - 27.0, 78.3 + 27.0, 78.3 + 35.0, 78.3 + 43.0]:
            sheet.add_line(ox + dx, y + 0.5, ox + dx, y + 11.1, "SCORE")
        sheet.add_text(ox + 3.0, y + 7.0, f"E3 Side Strip #{i+1} (156.6x11.6)", 2.2)

    # Sculpted Siemens cab windows (4x 7.8 x 11.0 mm) + Flush storm doors (2x 6.2 x 11.0 mm) + WONDERLAND LED lenses
    y_cab = oy + 29.4
    for i in range(4):
        x = ox + i * 10.8
        sheet.add_rect(x, y_cab, 7.8, 11.0, "CUT", r=1.0)
        sheet.add_text(x + 1.0, y_cab + 6.5, f"C{i+1}", 2.0)
    for i in range(2):
        x = ox + 47.0 + i * 9.2
        sheet.add_rect(x, y_cab, 6.2, 11.0, "CUT", r=0.8)
        sheet.add_text(x + 0.9, y_cab + 6.5, f"D{i+1}", 1.8)
    for i in range(2):
        x = ox + 68.0 + i * 18.5
        sheet.add_rect(x, y_cab + 2.8, 15.4, 2.8, "CUT", r=0.35)
        sheet.add_text(x + 0.4, y_cab + 8.8, f"WONDERLAND #{i+1}", 1.7)


def main():
    created = []

    # Individual Era Sheets
    s1 = LaserSheet(180, 62, "11A Blue Line Era 1 — 0500 Series (#0557) Glazing (v2)", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era1_parts(s1, 6.0, 16.0)
    created.append(s1.save(FOLDER, "blue_era1_0500_windows_1_5mm_acrylic"))

    s2 = LaserSheet(180, 64, "11B Blue Line Era 2 — 0600 Series (#0610) Glazing (v2)", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era2_parts(s2, 6.0, 16.0)
    created.append(s2.save(FOLDER, "blue_era2_0600_windows_1_5mm_acrylic"))

    s3 = LaserSheet(180, 66, "11C Blue Line Era 3 — 0700 Series (#0700) Glazing (v2)", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era3_parts(s3, 6.0, 16.0)
    created.append(s3.save(FOLDER, "blue_era3_0700_windows_1_5mm_acrylic"))

    # Combined All-3-Eras Master Acrylic Sheet
    sm = LaserSheet(180, 166, "11 Blue Line ALL 3 ERAS (0500 / 0600 / 0700) Master Glazing Sheet (v2)", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era1_parts(sm, 6.0, 16.0)
    add_era2_parts(sm, 6.0, 66.0)
    add_era3_parts(sm, 6.0, 117.0)
    created.append(sm.save(FOLDER, "blue_line_all_3_eras_master_glazing_sheet"))

    print(f"Generated {len(created)} Blue Line laser-cut glazing sets (SVG + DXF):")
    for svg_p, dxf_p in created:
        print(f"  - {os.path.relpath(svg_p)}")
        print(f"  - {os.path.relpath(dxf_p)}")


if __name__ == "__main__":
    main()
