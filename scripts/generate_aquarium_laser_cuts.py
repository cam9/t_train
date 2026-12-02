#!/usr/bin/env python3
"""
Generate exact 1:1 millimeter laser-cut 1.5 mm clear acrylic glazing sheets
(SVG + AutoCAD R12 DXF) for Phase 1B v2.0: MBTA Aquarium Station
(Long Wharf West Headhouse 1.89:1 + East Exit Pavilion + Glazed Elevator Tower +
1:174 New England Aquarium Giant Ocean Tank Skylight & Arcade Lobby).

Synced 1-to-1 with cad/aquarium_station.scad v2.0 dimensions (-0.35 mm slip fit).
"""
import math
import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, SCRIPT_DIR)
from generate_laser_cuts import LaserSheet, ROOT


def add_circle_cut(sheet, cx, cy, diameter, layer="CUT", steps=48):
    r = diameter / 2.0
    pts = [
        (cx + r * math.cos(2 * math.pi * i / steps),
         cy + r * math.sin(2 * math.pi * i / steps))
        for i in range(steps)
    ]
    sheet.add_poly(pts, layer=layer, closed=True)


def build_aquarium_acrylic_sheet():
    # Exact CAD v2.0 constants from cad/aquarium_station.scad
    cant_deg = 12.0
    cos_cant = math.cos(math.radians(cant_deg))

    # Sheet size: 290 x 200 mm (fits Glowforge, xTool, LightBurn, Epilog!)
    s = LaserSheet(
        290.0, 200.0,
        "11B MBTA Aquarium Station v2.0 — Sloped Skylights, Curtain Walls & Elevator Glazing",
        "1.5mm Clear Cast Acrylic"
    )

    # -------------------------------------------------------------------------
    # ROW 1 (Y = 14 .. 54): West Headhouse Sloped Side Curtain Walls (x2) + East Side (x1)
    # -------------------------------------------------------------------------
    wh_side_l = 80.2
    wh_side_h_f = (33.8 - 2.2) / cos_cant - 0.4   # 31.90 mm
    wh_side_h_r = (23.3 - 2.2) / cos_cant - 0.4   # 21.17 mm
    for idx, label in enumerate(["WEST HEADHOUSE SOUTH WALL", "WEST HEADHOUSE NORTH WALL"]):
        x0 = 10.0 + idx * 92.0
        y_bot = 14.0 + wh_side_h_f
        pts = [
            (x0, y_bot),
            (x0 + wh_side_l, y_bot),
            (x0 + wh_side_l, y_bot - wh_side_h_r),
            (x0, y_bot - wh_side_h_f),
        ]
        s.add_poly(pts, "CUT", closed=True)
        for k in range(1, 5):
            lx = x0 + wh_side_l * (k / 5.0)
            h_here = wh_side_h_f - (wh_side_h_f - wh_side_h_r) * (k / 5.0)
            s.add_line(lx, y_bot - h_here + 0.3, lx, y_bot - 0.3, "SCORE")
        s.add_line(x0 + 0.3, y_bot - 12.0, x0 + wh_side_l - 0.3, y_bot - 12.0, "SCORE")
        s.add_text(x0 + 2.0, y_bot + 4.2, f"{label} ({wh_side_l:.1f}x{wh_side_h_f:.1f}->{wh_side_h_r:.1f}mm)", 2.2)

    # East Sloped Stair Pavilion South Curtain Wall (x1)
    ep_side_l = 71.2
    ep_side_h_w = (26.8 - 2.2) / cos_cant - 0.4   # 24.75 mm
    ep_side_h_e = (19.3 - 2.2) / cos_cant - 0.4   # 17.08 mm
    ex0, ey_bot = 198.0, 14.0 + wh_side_h_f
    s.add_poly([
        (ex0, ey_bot),
        (ex0 + ep_side_l, ey_bot),
        (ex0 + ep_side_l, ey_bot - ep_side_h_e),
        (ex0, ey_bot - ep_side_h_w),
    ], "CUT", closed=True)
    for k in range(1, 5):
        lx = ex0 + ep_side_l * (k / 5.0)
        h_here = ep_side_h_w - (ep_side_h_w - ep_side_h_e) * (k / 5.0)
        s.add_line(lx, ey_bot - h_here + 0.3, lx, ey_bot - 0.3, "SCORE")
    s.add_line(ex0 + 0.3, ey_bot - 9.8, ex0 + ep_side_l - 0.3, ey_bot - 9.8, "SCORE")
    s.add_text(ex0 + 1.5, ey_bot + 4.2, f"EAST PAVILION SIDE ({ep_side_l:.1f}mm)", 2.2)

    # -------------------------------------------------------------------------
    # ROW 2 (Y = 58 .. 88): Sloped Skylight Roof Panels (West x2 widened + East x1)
    # -------------------------------------------------------------------------
    roof_slope_cos = math.cos(math.atan2(36.0 - 25.5, 86.0))
    wh_roof_l = 80.2 / roof_slope_cos  # 80.80 mm
    wh_roof_w_f = 19.2  # Widened 68 mm West Headhouse bay skylight!
    wh_roof_w_r = 21.4
    for idx, label in enumerate(["WEST SKYLIGHT SOUTH BAY", "WEST SKYLIGHT NORTH BAY"]):
        x0 = 10.0 + idx * 92.0
        y0 = 58.0
        pts = [
            (x0, y0),
            (x0 + wh_roof_l, y0),
            (x0 + wh_roof_l, y0 + wh_roof_w_r),
            (x0, y0 + wh_roof_w_f),
        ]
        s.add_poly(pts, "CUT", closed=True)
        for k in range(1, 5):
            lx = x0 + wh_roof_l * (k / 5.0)
            w_here = wh_roof_w_f + (wh_roof_w_r - wh_roof_w_f) * (k / 5.0)
            s.add_line(lx, y0 + 0.3, lx, y0 + w_here - 0.3, "SCORE")
        for frac in [0.35, 0.68]:
            s.add_line(x0 + 0.3, y0 + wh_roof_w_f * frac, x0 + wh_roof_l - 0.3, y0 + wh_roof_w_r * frac, "SCORE")
        s.add_text(x0 + 2.0, y0 + wh_roof_w_r + 4.0, f"{label} ({wh_roof_l:.1f}mm)", 2.2)

    # East Pavilion Sloped Skylight Roof (x1)
    ep_roof_l = 71.5
    ep_roof_w_w, ep_roof_w_e = 16.8, 18.4
    ex0, ey0 = 198.0, 58.0
    s.add_poly([
        (ex0, ey0),
        (ex0 + ep_roof_l, ey0),
        (ex0 + ep_roof_l, ey0 + ep_roof_w_e),
        (ex0, ey0 + ep_roof_w_w),
    ], "CUT", closed=True)
    for k in range(1, 5):
        lx = ex0 + ep_roof_l * (k / 5.0)
        w_here = ep_roof_w_w + (ep_roof_w_e - ep_roof_w_w) * (k / 5.0)
        s.add_line(lx, ey0 + 0.3, lx, ey0 + w_here - 0.3, "SCORE")
    s.add_line(ex0 + 0.3, ey0 + ep_roof_w_w * 0.5, ex0 + ep_roof_l - 0.3, ey0 + ep_roof_w_e * 0.5, "SCORE")
    s.add_text(ex0 + 1.5, ey0 + ep_roof_w_e + 4.0, f"EAST PAVILION SKYLIGHT ({ep_roof_l:.1f}mm)", 2.2)

    # -------------------------------------------------------------------------
    # ROW 3 (Y = 92 .. 136): Elevator Shaft, 2-Wide Front Transoms, Doors & Rear Walls
    # -------------------------------------------------------------------------
    elev_panels = [
        ("ELEVATOR NORTH", 29.0, 32.8),
        ("ELEVATOR WEST",  25.2, 32.8),
        ("ELEVATOR EAST",  25.2, 32.8),
    ]
    cx = 10.0
    for label, ew, eh in elev_panels:
        y0 = 92.0
        s.add_rect(cx, y0, ew, eh, "CUT", r=0.2)
        s.add_line(cx + ew / 2.0, y0 + 0.3, cx + ew / 2.0, y0 + eh - 0.3, "SCORE")
        for z_frac in [1 / 3.0, 2 / 3.0]:
            s.add_line(cx + 0.3, y0 + eh * z_frac, cx + ew - 0.3, y0 + eh * z_frac, "SCORE")
        s.add_text(cx, y0 + eh + 3.8, f"{label} ({ew:.1f}x{eh:.1f})", 2.0)
        cx += ew + 6.0

    # 2-Wide Airy Front Transom Glass Panes (x2: 1 central vertical + 1 horizontal SCORE!)
    tx = cx + 2.0
    for i in range(2):
        ty0 = 92.0 + i * 11.5
        s.add_rect(tx, ty0, 19.6, 7.8, "CUT", r=0.2)
        s.add_line(tx + 0.3, ty0 + 3.9, tx + 19.3, ty0 + 3.9, "SCORE")
        s.add_line(tx + 9.8, ty0 + 0.3, tx + 9.8, ty0 + 7.5, "SCORE")
    s.add_text(tx, 117.5, "2x2 TRANSOMS x2", 2.0)

    # 4 Slim Recessed Double-Door Glazing Leaves (7.8 x 19.8 mm, zero threshold sill!)
    dx = tx + 24.0
    for i in range(4):
        s.add_rect(dx + i * 10.2, 92.0, 7.8, 19.8, "CUT", r=0.2)
        s.add_line(dx + i * 10.2 + 0.3, 92.0 + 9.2, dx + i * 10.2 + 7.5, 92.0 + 9.2, "SCORE")
    s.add_text(dx, 115.5, "DOUBLE-DOOR LEAVES x4 (7.8x19.8mm)", 2.0)

    # West Headhouse Rear End-Wall Trapezoids (x2)
    rx = dx + 45.0
    for i in range(2):
        x0 = rx + i * 28.0
        y0 = 92.0
        s.add_poly([(x0, y0 + 21.5), (x0 + 25.0, y0 + 21.5), (x0 + 20.5, y0), (x0, y0)], "CUT", closed=True)
        s.add_line(x0 + 0.3, y0 + 10.8, x0 + 22.5, y0 + 10.8, "SCORE")
    s.add_text(rx, 117.5, "WEST REAR GLAZING x2", 2.0)

    # -------------------------------------------------------------------------
    # ROW 4 (Y = 140 .. 190): NEAq Giant Ocean Tank Skylight, Triangular Sidelights & Lobby
    # -------------------------------------------------------------------------
    tank_cx, tank_cy, tank_d = 32.0, 162.0, 34.0
    add_circle_cut(s, tank_cx, tank_cy, tank_d, "CUT", steps=48)
    add_circle_cut(s, tank_cx, tank_cy, 12.0, "SCORE", steps=32)
    for deg in [0, 45, 90, 135]:
        rad = math.radians(deg)
        r = tank_d / 2.0 - 0.5
        s.add_line(tank_cx - r * math.cos(rad), tank_cy - r * math.sin(rad),
                   tank_cx + r * math.cos(rad), tank_cy + r * math.sin(rad), "SCORE")
    s.add_text(10.0, 185.0, "1:174 NEAq GIANT OCEAN TANK SKYLIGHT (D34mm)", 2.2)

    # Crisp Front Triangular Sidelights (x2, flanking outer vertical door jambs to 12-deg portal!)
    for i in range(2):
        cx0 = 64.0 + i * 14.0
        s.add_poly([(cx0, 178.0), (cx0 + 8.0, 178.0), (cx0 + 8.0, 146.0), (cx0 + 6.5, 146.0)], "CUT", closed=True)
        s.add_line(cx0 + 4.8, 158.0, cx0 + 7.8, 158.0, "SCORE")
    s.add_text(62.0, 185.0, "SIDELIGHTS x2", 2.0)

    # 1:174 New England Aquarium Ground Lobby Arcade Glazing Strip (152 x 17.4 mm)
    lx0, ly0 = 104.0, 156.0
    s.add_rect(lx0, ly0, 152.0, 17.4, "CUT", r=0.2)
    for k in range(1, 6):
        s.add_line(lx0 + 152.0 * k / 6.0, ly0 + 0.3, lx0 + 152.0 * k / 6.0, ly0 + 17.1, "SCORE")
    s.add_text(lx0 + 2.0, ly0 + 22.0, "1:174 NEW ENGLAND AQUARIUM LOBBY ARCADE GLAZING (152.0x17.4mm)", 2.3)

    svg_path, dxf_path = s.save("11_Blue_Line_All_Eras", "aquarium_station_glass_curtain_walls_1_5mm_acrylic")
    print("Generated v2.0 1:1 mm laser-cut acrylic glazing sheets:")
    print("  SVG:", os.path.relpath(svg_path, ROOT))
    print("  DXF:", os.path.relpath(dxf_path, ROOT))


if __name__ == "__main__":
    build_aquarium_acrylic_sheet()
