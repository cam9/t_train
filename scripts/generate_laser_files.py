#!/usr/bin/env python3
"""
Generates 1:1 mm Laser-Cutter Files (SVG + DXF) for v4.0 1:87 HO MBTA Type 7 (#3656)
Windows & Fenway/Longwood Station Shelter Glass Windscreens!
Recommended material: 1/16" (1.5 mm) Dark Smoked Translucent Gray Cast Acrylic
  - Side Window Glazing Strips (x4): 94.9 x 9.2 mm (rests cleanly on interior ledges of body_white_upper)
  - Front Raked Windshield Glazing (x2): 25.1 x 9.5 mm (slips behind raked split windshields)
  - Backlit Destination Sign Lenses (x2): 14.8 x 2.2 mm
  - BONUS: Longwood Shelter Windscreen (56.0 x 17.5 mm) & Fenway Shelter Windscreen (70.0 x 17.5 mm)!
    (Note: Because our GW1812-N20 worm motor sits 100% BELOW the window sill, cab bulkheads are optional!)

Color convention (universal for Glowforge, Epilog, Universal, LightBurn):
  - RED (#FF0000, 0.1 mm stroke): VECTOR CUT THROUGH
  - BLUE (#0000FF, 0.1 mm stroke): LIGHT ETCH / LABELS (set to ignore if desired)
"""
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LASER_DIR = os.path.join(ROOT, "laser")
os.makedirs(LASER_DIR, exist_ok=True)

SVG_PATH = os.path.join(LASER_DIR, "mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg")
DXF_PATH = os.path.join(LASER_DIR, "mbta_t7_ho_windows_1.5mm_smoked_acrylic.dxf")

# Compact sheet dimensions (mm) — fits easily on a 5" x 4.5" (127 x 114 mm) acrylic scrap!
SHEET_W = 122.0
SHEET_H = 104.0

RECT_PARTS = [
    ("SIDE GLAZING 1 (CAR A -Y)", 5.0,  7.0, 94.9,  9.2),
    ("SIDE GLAZING 2 (CAR A +Y)", 5.0, 19.0, 94.9,  9.2),
    ("SIDE GLAZING 3 (CAR B -Y)", 5.0, 31.0, 94.9,  9.2),
    ("SIDE GLAZING 4 (CAR B +Y)", 5.0, 43.0, 94.9,  9.2),
    ("FRONT WINDSHIELD A",        5.0, 56.0, 25.1,  9.5),
    ("FRONT WINDSHIELD B",       34.0, 56.0, 25.1,  9.5),
    ("SIGN LENS A",              64.0, 56.0, 14.8,  2.2),
    ("SIGN LENS B",              64.0, 61.5, 14.8,  2.2),
    ("LONGWOOD SHELTER GLASS",    5.0, 70.0, 56.0, 17.5),
    ("FENWAY SHELTER GLASS",     65.0, 70.0, 52.0, 17.5),
]


def write_svg():
    lines = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{SHEET_W}mm" height="{SHEET_H}mm" viewBox="0 0 {SHEET_W} {SHEET_H}">',
        '  <!-- MBTA Type 7 (#3656) 1:87 HO Laser-Cut Glazing & Station Shelter Glass (1:1 mm) -->',
        '  <!-- RED = CUT THROUGH (1.5mm / 1/16" Smoked Gray Cast Acrylic) | BLUE = LABEL/IGNORE -->',
        '  <g id="labels_etch" fill="none" stroke="#0000FF" stroke-width="0.1">',
        f'    <rect x="0.5" y="0.5" width="{SHEET_W-1:.1f}" height="{SHEET_H-1:.1f}" stroke-dasharray="2,2"/>',
        '    <text x="5" y="4.5" fill="#0000FF" stroke="none" font-family="DejaVu Sans, Arial" font-size="2.3">'
        'MBTA TYPE 7 (#3656) 1:87 HO WINDOWS &amp; SHELTERS — 1.5mm SMOKED ACRYLIC — 1:1 mm (RED=CUT)</text>',
        '    <line x1="85" y1="59" x2="115" y2="59" stroke="#0000FF" stroke-width="0.3"/>',
        '    <text x="85" y="63" fill="#0000FF" stroke="none" font-family="DejaVu Sans, Arial" font-size="2.0">30.0 mm CHECK BAR</text>',
    ]
    for label, x, y, w, h in RECT_PARTS:
        lines.append(
            f'    <text x="{x + 1.2:.1f}" y="{y + h/2 + 0.7:.1f}" fill="#0000FF" stroke="none" '
            f'font-family="DejaVu Sans, Arial" font-size="1.7">{label} ({w:.1f}x{h:.1f}mm)</text>'
        )
    lines.append('  </g>')

    lines.append('  <g id="cut_lines" fill="none" stroke="#FF0000" stroke-width="0.1">')
    for _, x, y, w, h in RECT_PARTS:
        lines.append(f'    <rect x="{x:.2f}" y="{y:.2f}" width="{w:.2f}" height="{h:.2f}" rx="0.3" ry="0.3"/>')
    lines.append('  </g>')
    lines.append('</svg>')

    with open(SVG_PATH, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    print(f"Generated {SVG_PATH}")


def dxf_line(x1, y1, x2, y2, layer="CUT"):
    return (
        "0\nLINE\n"
        f"8\n{layer}\n"
        "62\n1\n"
        f"10\n{x1:.3f}\n20\n{SHEET_H - y1:.3f}\n30\n0.0\n"
        f"11\n{x2:.3f}\n21\n{SHEET_H - y2:.3f}\n31\n0.0\n"
    )


def write_dxf():
    out = [
        "0\nSECTION\n2\nHEADER\n"
        "9\n$INSUNITS\n70\n4\n"
        "0\nENDSEC\n"
        "0\nSECTION\n2\nENTITIES\n"
    ]
    for _, x, y, w, h in RECT_PARTS:
        pts = [(x, y), (x + w, y), (x + w, y + h), (x, y + h)]
        for i in range(4):
            p1, p2 = pts[i], pts[(i + 1) % 4]
            out.append(dxf_line(p1[0], p1[1], p2[0], p2[1]))
    out.append("0\nENDSEC\n0\nEOF\n")
    with open(DXF_PATH, "w", encoding="utf-8") as f:
        f.write("".join(out))
    print(f"Generated {DXF_PATH}")


if __name__ == "__main__":
    write_svg()
    write_dxf()
