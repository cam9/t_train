#!/usr/bin/env python3
"""
Generate exact 1:1 millimeter laser-cut clear/smoked acrylic glazing SVG & DXF sheets
for all 3 historical MBTA Orange Line eras in 1:87 HO scale (v2.0 exact door & window bays):
  - Era 1: 01100 Series (Pullman-Standard #11, 1957-1981, #01100) — Doors at X=0, +-65mm + standee transoms
  - Era 2: 01200 Series (Hawker Siddeley #12, 1980-2022, #01200)  — Exact 1-D-2-D-2-D-1 (Doors at X=0, +-86mm)
  - Era 3: 01400 Series (CRRC #14, 2019-Present, #1458)           — Exact 1-D-2-D-2-D-1 (Doors at X=0, +-86mm)

Output directory: laser_cuts/12_Orange_Line_All_Eras/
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

FOLDER = "12_Orange_Line_All_Eras"


def add_era1_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 1: 01100 Series (#01100, Pullman #11 v2) clear/smoked 1.0-1.5mm acrylic glazing."""
    sheet.add_text(ox, oy - 2.0, "ERA 1: 01100 SERIES (#01100, 1957-1981 PULLMAN) — DOORS X=0,+-65mm + STANDEE TRANSOMS", 2.9)
    # 4x Half-car side glazing strips (91.0 x 10.2 mm -> 2 strips/side joining at X=0 center door!)
    for row in range(2):
        for col in range(2):
            idx = row * 2 + col + 1
            x = ox + col * 94.5
            y = oy + row * 13.0
            sheet.add_rect(x, y, 91.0, 10.2, "CUT", r=0.5)
            # Score lines marking center door leaf (6.8) and outer double door bay (58.2, 65.0, 71.8)
            for dx in [6.8, 58.2, 65.0, 71.8]:
                sheet.add_line(x + dx, y + 0.5, x + dx, y + 9.7, "SCORE")
            # Horizontal standee transom reference score line (2.6mm below top edge)
            sheet.add_line(x + 7.5, y + 2.7, x + 57.5, y + 2.7, "SCORE")
            sheet.add_text(x + 10.0, y + 7.0, f"E1 Side Half #{idx} (91.0x10.2)", 2.1)

    # Widened Front & Rear cab windows (4x 7.8 x 7.1 mm) + Center storm doors (2x 5.4 x 9.4 mm)
    y_cab = oy + 27.2
    for i in range(4):
        x = ox + i * 10.8
        sheet.add_rect(x, y_cab, 7.8, 7.1, "CUT", r=0.80)
        sheet.add_text(x + 1.0, y_cab + 4.4, f"C{i+1}", 2.0)
    for i in range(2):
        x = ox + 47.0 + i * 8.6
        sheet.add_rect(x, y_cab, 5.4, 9.4, "CUT", r=0.65)
        sheet.add_text(x + 0.8, y_cab + 5.6, f"D{i+1}", 1.8)
    sheet.add_text(ox + 68.0, y_cab + 5.2, "C1-C4: Widened Cab (7.8x7.1) | D1-D2: Storm Doors", 2.0)


def add_era2_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 2: 01200 Series (#01200, Hawker Siddeley #12 v2) — Exact 1-D-2-D-2-D-1 glazing."""
    sheet.add_text(ox, oy - 2.0, "ERA 2: 01200 SERIES (#01200, 1980-2022 HAWKER SIDDELEY) — 1-D-2-D-2-D-1 (DOORS X=0,+-86mm)", 2.9)
    # 4x Half-car side glazing strips (109.2 x 12.2 mm -> matches tall 10.5mm panoramic windows!)
    for row in range(2):
        for col in range(2):
            idx = row * 2 + col + 1
            x = ox + col * 112.5
            y = oy + row * 15.0
            sheet.add_rect(x, y, 109.2, 12.2, "CUT", r=0.5)
            # Score lines marking exact 1-D-2-D-2-D-1 pocket doors (7.0, 79.0, 86.0, 93.0)
            for dx in [7.0, 79.0, 86.0, 93.0]:
                sheet.add_line(x + dx, y + 0.5, x + dx, y + 11.7, "SCORE")
            sheet.add_text(x + 10.0, y + 7.2, f"E2 Side Half #{idx} (109.2x12.2)", 2.1)

    # Tall rounded cab windshields (4x 8.6 x 12.1 mm) + Center storm doors (2x 5.6 x 11.8 mm) + OAK GROVE brow lenses (2x 14.4 x 2.8 mm)
    y_cab = oy + 31.2
    for i in range(4):
        x = ox + i * 11.6
        sheet.add_rect(x, y_cab, 8.6, 12.1, "CUT", r=1.20)
        sheet.add_text(x + 1.0, y_cab + 7.0, f"C{i+1}", 2.0)
    for i in range(2):
        x = ox + 50.0 + i * 8.8
        sheet.add_rect(x, y_cab, 5.6, 11.8, "CUT", r=0.90)
        sheet.add_text(x + 0.8, y_cab + 6.9, f"D{i+1}", 1.8)
    for i in range(2):
        x = ox + 71.0 + i * 17.8
        sheet.add_rect(x, y_cab + 3.2, 14.4, 2.8, "CUT", r=0.65)
        sheet.add_text(x + 0.4, y_cab + 9.4, f"OAK GROVE #{i+1}", 1.7)


def add_era3_parts(sheet: LaserSheet, ox: float, oy: float) -> None:
    """Era 3: 01400 Series (#1458, CRRC #14 v2) — Exact 1-D-2-D-2-D-1 panoramic glazing."""
    sheet.add_text(ox, oy - 2.0, "ERA 3: 01400 SERIES (#1458, 2019-PRESENT CRRC) — 1-D-2-D-2-D-1 (DOORS X=0,+-86mm)", 2.9)
    # 4x Half-car panoramic side glazing strips (107.6 x 12.2 mm -> 2 strips/side joining at X=0!)
    for row in range(2):
        for col in range(2):
            idx = row * 2 + col + 1
            x = ox + col * 111.0
            y = oy + row * 15.0
            sheet.add_rect(x, y, 107.6, 12.2, "CUT", r=0.5)
            # Score lines marking exact 1-D-2-D-2-D-1 modern bi-parting plug doors (7.0, 79.0, 86.0, 93.0)
            for dx in [7.0, 79.0, 86.0, 93.0]:
                sheet.add_line(x + dx, y + 0.5, x + dx, y + 11.7, "SCORE")
            sheet.add_text(x + 10.0, y + 7.2, f"E3 Side Half #{idx} (107.6x12.2)", 2.1)

    # Sculpted CRRC cab windshields (4x 7.8 x 11.6 mm) + Center storm doors (2x 5.4 x 11.2 mm) + FOREST HILLS lenses (2x 15.4 x 2.4 mm)
    y_cab = oy + 31.2
    for i in range(4):
        x = ox + i * 10.8
        sheet.add_rect(x, y_cab, 7.8, 11.6, "CUT", r=1.05)
        sheet.add_text(x + 1.0, y_cab + 6.8, f"C{i+1}", 2.0)
    for i in range(2):
        x = ox + 47.0 + i * 8.6
        sheet.add_rect(x, y_cab, 5.4, 11.2, "CUT", r=0.75)
        sheet.add_text(x + 0.8, y_cab + 6.6, f"D{i+1}", 1.8)
    for i in range(2):
        x = ox + 68.0 + i * 18.8
        sheet.add_rect(x, y_cab + 3.2, 15.4, 2.4, "CUT", r=0.35)
        sheet.add_text(x + 0.2, y_cab + 9.4, f"FOREST HILLS #{i+1}", 1.6)


def main():
    created = []

    # Individual Era Sheets (exact 1:1 mm)
    s1 = LaserSheet(200, 62, "12A Orange Line Era 1 — 01100 Series (#01100) v2 Glazing", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era1_parts(s1, 6.0, 16.0)
    created.append(s1.save(FOLDER, "orange_era1_01100_windows_1_5mm_acrylic"))

    s2 = LaserSheet(236, 70, "12B Orange Line Era 2 — 01200 Series (#01200) v2 Glazing", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era2_parts(s2, 6.0, 16.0)
    created.append(s2.save(FOLDER, "orange_era2_01200_windows_1_5mm_acrylic"))

    s3 = LaserSheet(236, 70, "12C Orange Line Era 3 — 01400 Series (#1458) v2 Glazing", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era3_parts(s3, 6.0, 16.0)
    created.append(s3.save(FOLDER, "orange_era3_01400_windows_1_5mm_acrylic"))

    # Combined All-3-Eras Master Acrylic Sheet
    sm = LaserSheet(236, 174, "12 Orange Line ALL 3 ERAS (01100 / 01200 / 01400) v2 Master Glazing Sheet", "1.0-1.5mm Clear or Smoked Acrylic")
    add_era1_parts(sm, 6.0, 16.0)
    add_era2_parts(sm, 6.0, 64.0)
    add_era3_parts(sm, 6.0, 118.0)
    created.append(sm.save(FOLDER, "orange_line_all_3_eras_master_glazing_sheet"))

    print(f"Generated {len(created)} Orange Line v2 laser-cut glazing sets (SVG + DXF):")
    for svg_p, dxf_p in created:
        print(f"  - {os.path.relpath(svg_p)}")
        print(f"  - {os.path.relpath(dxf_p)}")


if __name__ == "__main__":
    main()
