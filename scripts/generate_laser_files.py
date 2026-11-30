#!/usr/bin/env python3
"""
Generates 1:1 mm Laser-Cutter Files (SVG + DXF) for MBTA Type 7 (#3656) Windows & Cab Bulkhead!
Recommended material: 1/16" (1.5 mm) Dark Smoked Translucent Gray Cast Acrylic
  - Side Window Glazing Strips (x4): 130.0 x 12.6 mm (rests directly on interior ledges of body_white_upper)
  - Front Raked Windshield Glazing (x2): 34.4 x 13.0 mm (slips behind raked split windshields)
  - Backlit Destination Sign Lenses (x2): 20.2 x 3.0 mm (optional clear/smoked lens behind sign bezel)
  - Cab Interior Bulkhead Shields (x2): 35.0 x 24.0 mm with wire notch (cut in opaque black acrylic or
    black cardstock to completely hide the yellow TT motor behind Car A's front windshield!)

Color convention (universal for Glowforge, Epilog, Universal, LightBurn):
  - RED (#FF0000, 0.1 mm stroke): VECTOR CUT THROUGH
  - BLUE (#0000FF, 0.1 mm stroke): LIGHT ETCH / LABELS (optional — set to ignore if desired)
"""
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LASER_DIR = os.path.join(ROOT, "laser")
os.makedirs(LASER_DIR, exist_ok=True)

SVG_PATH = os.path.join(LASER_DIR, "mbta_t7_windows_1.5mm_smoked_acrylic.svg")
DXF_PATH = os.path.join(LASER_DIR, "mbta_t7_windows_1.5mm_smoked_acrylic.dxf")

# Sheet dimensions (mm) — fits easily on a 6" x 5" (152 x 127 mm) acrylic scrap!
SHEET_W = 150.0
SHEET_H = 118.0

# Define simple rectangular parts: (label, x, y, w, h)
RECT_PARTS = [
    ("SIDE GLAZING 1 (CAR A -Y)", 5.0,  6.0, 130.0, 12.6),
    ("SIDE GLAZING 2 (CAR A +Y)", 5.0, 22.0, 130.0, 12.6),
    ("SIDE GLAZING 3 (CAR B -Y)", 5.0, 38.0, 130.0, 12.6),
    ("SIDE GLAZING 4 (CAR B +Y)", 5.0, 54.0, 130.0, 12.6),
    ("FRONT WINDSHIELD A",        5.0, 72.0,  34.4, 13.0),
    ("FRONT WINDSHIELD B",       44.0, 72.0,  34.4, 13.0),
    ("SIGN LENS A",              84.0, 72.0,  20.2,  3.0),
    ("SIGN LENS B",              84.0, 79.0,  20.2,  3.0),
]

# Cab interior bulkheads (polygon with 8 x 5 mm bottom-center wire notch!)
def bulkhead_poly(x0, y0):
    # 35.0 mm wide x 23.0 mm tall, bottom wire pass-through notch centered (x0+13.5 .. x0+21.5)
    return [
        (x0,        y0),
        (x0 + 13.5, y0),
        (x0 + 13.5, y0 + 5.0),
        (x0 + 21.5, y0 + 5.0),
        (x0 + 21.5, y0),
        (x0 + 35.0, y0),
        (x0 + 35.0, y0 + 23.0),
        (x0,        y0 + 23.0),
    ]

BULKHEADS = [
    ("CAB BULKHEAD A (HIDES TT MOTOR)", 5.0,  90.0),
    ("CAB BULKHEAD B (REAR CAB)",      45.0,  90.0),
]


def write_svg():
    lines = [
        f'<?xml version="1.0" encoding="UTF-8"?>',
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{SHEET_W}mm" height="{SHEET_H}mm" viewBox="0 0 {SHEET_W} {SHEET_H}">',
        f'  <!-- MBTA Type 7 (#3656) 1:64 Laser-Cut Glazing & Cab Bulkheads (1:1 mm) -->',
        f'  <!-- RED = CUT THROUGH (1.5mm / 1/16" Smoked Gray Cast Acrylic) | BLUE = LABEL/IGNORE -->',
        f'  <g id="labels_etch" fill="none" stroke="#0000FF" stroke-width="0.1">',
        f'    <rect x="0.5" y="0.5" width="{SHEET_W-1:.1f}" height="{SHEET_H-1:.1f}" stroke-dasharray="2,2"/>',
        f'    <text x="5" y="4.2" fill="#0000FF" stroke="none" font-family="DejaVu Sans, Arial" font-size="2.6">'
        f'MBTA TYPE 7 (#3656) 1:64 WINDOWS — 1.5mm (1/16") SMOKED ACRYLIC — SCALE 1:1 mm (RED = CUT)</text>',
        f'    <line x1="112" y1="74" x2="142" y2="74" stroke="#0000FF" stroke-width="0.3"/>',
        f'    <text x="112" y="78" fill="#0000FF" stroke="none" font-family="DejaVu Sans, Arial" font-size="2.2">30.0 mm CHECK BAR</text>',
    ]
    for label, x, y, w, h in RECT_PARTS:
        lines.append(
            f'    <text x="{x + 1.5:.1f}" y="{y + h/2 + 0.8:.1f}" fill="#0000FF" stroke="none" '
            f'font-family="DejaVu Sans, Arial" font-size="2.0">{label} ({w:.1f}x{h:.1f}mm)</text>'
        )
    for label, x0, y0 in BULKHEADS:
        lines.append(
            f'    <text x="{x0 + 1.5:.1f}" y="{y0 + 14.0:.1f}" fill="#0000FF" stroke="none" '
            f'font-family="DejaVu Sans, Arial" font-size="1.8">{label}</text>'
        )
    lines.append('  </g>')

    lines.append('  <g id="cut_lines" fill="none" stroke="#FF0000" stroke-width="0.1">')
    for _, x, y, w, h in RECT_PARTS:
        lines.append(f'    <rect x="{x:.2f}" y="{y:.2f}" width="{w:.2f}" height="{h:.2f}" rx="0.4" ry="0.4"/>')
    for _, x0, y0 in BULKHEADS:
        pts = " ".join(f"{px:.2f},{py:.2f}" for px, py in bulkhead_poly(x0, y0))
        lines.append(f'    <polygon points="{pts}"/>')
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
    # Minimal, rock-solid R12 ASCII DXF in millimeters (imports cleanly in LightBurn, Corel, AutoCAD, Epilog!)
    out = [
        "0\nSECTION\n2\nHEADER\n"
        "9\n$INSUNITS\n70\n4\n"  # 4 = millimeters
        "0\nENDSEC\n"
        "0\nSECTION\n2\nENTITIES\n"
    ]
    for _, x, y, w, h in RECT_PARTS:
        pts = [(x, y), (x + w, y), (x + w, y + h), (x, y + h)]
        for i in range(4):
            p1, p2 = pts[i], pts[(i + 1) % 4]
            out.append(dxf_line(p1[0], p1[1], p2[0], p2[1]))
    for _, x0, y0 in BULKHEADS:
        pts = bulkhead_poly(x0, y0)
        for i in range(len(pts)):
            p1, p2 = pts[i], pts[(i + 1) % len(pts)]
            out.append(dxf_line(p1[0], p1[1], p2[0], p2[1]))

    out.append("0\nENDSEC\n0\nEOF\n")
    with open(DXF_PATH, "w", encoding="utf-8") as f:
        f.write("".join(out))
    print(f"Generated {DXF_PATH}")


if __name__ == "__main__":
    write_svg()
    write_dxf()
