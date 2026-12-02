#!/usr/bin/env python3
"""
Generate exact 1:1 millimeter laser-cut SVG & DXF sheets for every object
in the MBTA Green Line / Red Line / Boston D-Branch 1:87 HO Diorama.

Conventions (standard Glowforge / LightBurn / Epilog / Trotec):
  - Units: millimeters (1:1 scale)
  - CUT layer:     #FF0000 (Red, 0.1mm stroke in SVG; DXF layer 'CUT', color 1)
  - SCORE layer:   #0000FF (Blue, 0.1mm stroke in SVG; DXF layer 'SCORE', color 5)
  - ENGRAVE layer: #008000 (Green, 0.15mm stroke in SVG; DXF layer 'ENGRAVE', color 3)
"""

import math
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_DIR = os.path.join(ROOT, "laser_cuts")


class LaserSheet:
    def __init__(self, width_mm, height_mm, title, material_note):
        self.w = width_mm
        self.h = height_mm
        self.title = title
        self.material = material_note
        self.polys = []   # (layer, closed, [(x, y), ...])
        self.lines = []   # (layer, x1, y1, x2, y2)
        self.texts = []   # (layer, x, y, size_mm, text)

    def add_rect(self, x, y, w, h, layer="CUT", r=0.0):
        if r <= 0.01:
            pts = [(x, y), (x + w, y), (x + w, y + h), (x, y + h)]
        else:
            r = min(r, w / 2.0, h / 2.0)
            pts = []
            corners = [
                (x + w - r, y + r, -math.pi / 2, 0),
                (x + w - r, y + h - r, 0, math.pi / 2),
                (x + r, y + h - r, math.pi / 2, math.pi),
                (x + r, y + r, math.pi, 3 * math.pi / 2),
            ]
            steps = 6
            for cx, cy, a0, a1 in corners:
                for i in range(steps + 1):
                    a = a0 + (a1 - a0) * (i / steps)
                    pts.append((cx + r * math.cos(a), cy + r * math.sin(a)))
        self.polys.append((layer, True, pts))

    def add_poly(self, pts, layer="CUT", closed=True):
        self.polys.append((layer, closed, pts))

    def add_line(self, x1, y1, x2, y2, layer="SCORE"):
        self.lines.append((layer, x1, y1, x2, y2))

    def add_text(self, x, y, text, size_mm=3.2, layer="ENGRAVE"):
        self.texts.append((layer, x, y, size_mm, text))

    def save(self, folder, stem):
        d = os.path.join(OUT_DIR, folder)
        os.makedirs(d, exist_ok=True)
        svg_path = os.path.join(d, f"{stem}.svg")
        dxf_path = os.path.join(d, f"{stem}.dxf")
        self._write_svg(svg_path)
        self._write_dxf(dxf_path)
        return svg_path, dxf_path

    def _write_svg(self, path):
        colors = {"CUT": "#FF0000", "SCORE": "#0000FF", "ENGRAVE": "#008000"}
        widths = {"CUT": "0.15", "SCORE": "0.12", "ENGRAVE": "0.18"}
        out = [
            f'<?xml version="1.0" encoding="UTF-8"?>',
            f'<svg xmlns="http://www.w3.org/2000/svg" width="{self.w:.2f}mm" height="{self.h:.2f}mm" viewBox="0 0 {self.w:.2f} {self.h:.2f}">',
            f'  <title>{self.title} ({self.material})</title>',
            f'  <rect x="0.2" y="0.2" width="{self.w - 0.4:.2f}" height="{self.h - 0.4:.2f}" fill="none" stroke="#CCCCCC" stroke-width="0.2"/>',
            f'  <text x="4" y="6.5" font-family="DejaVu Sans, Arial, sans-serif" font-size="3.6" fill="#008000">{self.title}  |  {self.material}  |  1:1 mm (Red=Cut, Blue=Score, Green=Engrave)</text>',
        ]
        for layer, closed, pts in self.polys:
            c = colors.get(layer, "#FF0000")
            sw = widths.get(layer, "0.15")
            pstr = " ".join(f"{px:.3f},{py:.3f}" for px, py in pts)
            tag = "polygon" if closed else "polyline"
            out.append(f'  <{tag} points="{pstr}" fill="none" stroke="{c}" stroke-width="{sw}"/>')
        for layer, x1, y1, x2, y2 in self.lines:
            c = colors.get(layer, "#0000FF")
            sw = widths.get(layer, "0.12")
            out.append(f'  <line x1="{x1:.3f}" y1="{y1:.3f}" x2="{x2:.3f}" y2="{y2:.3f}" stroke="{c}" stroke-width="{sw}"/>')
        for layer, x, y, sz, txt in self.texts:
            c = colors.get(layer, "#008000")
            safe = txt.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
            out.append(f'  <text x="{x:.3f}" y="{y:.3f}" font-family="DejaVu Sans, Arial, sans-serif" font-size="{sz:.2f}" fill="{c}">{safe}</text>')
        out.append("</svg>\n")
        with open(path, "w", encoding="utf-8") as f:
            f.write("\n".join(out))

    def _write_dxf(self, path):
        # Clean AutoCAD R12/AC1009 DXF in millimeters (universally imported by LightBurn, RDWorks, Glowforge, Inkscape)
        layer_colors = {"CUT": 1, "SCORE": 5, "ENGRAVE": 3}
        lines = [
            "0", "SECTION",
            "2", "HEADER",
            "9", "$INSUNITS", "70", "4",  # 4 = millimeters
            "0", "ENDSEC",
            "0", "SECTION",
            "2", "TABLES",
            "0", "TABLE", "2", "LAYER", "70", "3",
        ]
        for lname, col in layer_colors.items():
            lines += ["0", "LAYER", "2", lname, "70", "0", "62", str(col), "6", "CONTINUOUS"]
        lines += ["0", "ENDTAB", "0", "ENDSEC", "0", "SECTION", "2", "ENTITIES"]

        def emit_line(layer, x1, y1, x2, y2):
            # Flip Y so DXF Y-up matches SVG top-down layout cleanly
            yy1 = self.h - y1
            yy2 = self.h - y2
            lines.extend([
                "0", "LINE", "8", layer,
                "10", f"{x1:.4f}", "20", f"{yy1:.4f}", "30", "0.0",
                "11", f"{x2:.4f}", "21", f"{yy2:.4f}", "31", "0.0",
            ])

        for layer, closed, pts in self.polys:
            n = len(pts)
            for i in range(n - (0 if closed else 1)):
                p1 = pts[i]
                p2 = pts[(i + 1) % n]
                emit_line(layer, p1[0], p1[1], p2[0], p2[1])
        for layer, x1, y1, x2, y2 in self.lines:
            emit_line(layer, x1, y1, x2, y2)
        for layer, x, y, sz, txt in self.texts:
            yy = self.h - y
            lines.extend([
                "0", "TEXT", "8", layer,
                "10", f"{x:.4f}", "20", f"{yy:.4f}", "30", "0.0",
                "40", f"{sz:.3f}", "1", txt,
            ])

        lines += ["0", "ENDSEC", "0", "EOF", ""]
        with open(path, "w", encoding="utf-8") as f:
            f.write("\n".join(lines))


def build_all():
    created = []

    # 1. Green Line #3656 — Clear/Frosted 1.0-1.5mm Acrylic Glazing
    s = LaserSheet(220, 80, "01 Green Line Type 7 (#3656) Window Glazing", "1.0-1.5mm Clear or Frosted Acrylic")
    for i in range(4):
        x = 6 + (i % 2) * 102
        y = 14 + (i // 2) * 16
        s.add_rect(x, y, 94.9, 9.2, "CUT", r=0.8)
        s.add_text(x + 3, y + 5.8, f"Side Window Strip #{i+1} (94.9x9.2)", 2.4)
    for i in range(2):
        x = 6 + i * 32
        s.add_rect(x, 50, 22.6, 8.8, "CUT", r=1.2)
        s.add_text(x + 2, 55.2, f"Cab Front #{i+1}", 2.2)
    for i in range(2):
        x = 76 + i * 24
        s.add_rect(x, 50, 18.2, 2.8, "CUT", r=0.4)
        s.add_text(x + 1, 57.0, f"Dest Sign #{i+1}", 2.0)
    created.append(s.save("01_Green_Line_Train_3656", "green_line_3656_windows_1_5mm_acrylic"))

    # 2. Red Line Train — Clear/Frosted 1.0-1.5mm Acrylic Glazing
    s = LaserSheet(220, 80, "02 MBTA Red Line Train Window Glazing", "1.0-1.5mm Clear or Frosted Acrylic")
    for i in range(4):
        x = 6 + (i % 2) * 103
        y = 14 + (i // 2) * 16
        s.add_rect(x, y, 96.0, 9.2, "CUT", r=0.8)
        s.add_text(x + 3, y + 5.8, f"Red Line Side Strip #{i+1} (96.0x9.2)", 2.4)
    for i in range(4):
        x = 6 + i * 16
        s.add_rect(x, 50, 10.6, 8.2, "CUT", r=1.0)
        s.add_text(x + 1, 61.5, f"Cab #{i+1}", 2.0)
    for i in range(2):
        x = 76 + i * 14
        s.add_rect(x, 50, 7.6, 8.2, "CUT", r=0.9)
        s.add_text(x + 0.5, 61.5, f"End #{i+1}", 2.0)
    created.append(s.save("02_Red_Line_Train", "red_line_train_windows_1_5mm_acrylic"))

    # 3. BC Shuttle Bus — Clear/Tinted 1.0-1.5mm Acrylic Glazing
    s = LaserSheet(170, 72, "03 Boston College Shuttle Bus Glazing", "1.0-1.5mm Clear or Smoke-Tint Acrylic")
    for i in range(2):
        y = 14 + i * 16
        s.add_rect(6, y, 126.0, 10.6, "CUT", r=0.8)
        s.add_text(10, y + 6.4, f"BC Bus Side Window Strip #{i+1} (126.0x10.6)", 2.5)
    s.add_rect(6, 48, 22.8, 9.4, "CUT", r=1.0)
    s.add_text(8, 53.5, "Flat Windshield", 2.2)
    s.add_rect(35, 48, 20.0, 7.6, "CUT", r=0.8)
    s.add_text(37, 52.8, "Rear Window", 2.2)
    s.add_rect(62, 48, 19.0, 2.4, "CUT", r=0.3)
    s.add_text(62, 54.0, "BC SHUTTLE Sign", 2.0)
    created.append(s.save("03_BC_Shuttle_Bus", "bc_shuttle_bus_windows_1_5mm_acrylic"))

    # 4. MBTA Yellow Bus #2085 — Clear/Tinted 1.0-1.5mm Acrylic Glazing
    s = LaserSheet(170, 72, "04 MBTA Yellow Bus #2085 (New Flyer Xcelsior) Glazing", "1.0-1.5mm Clear or Smoke-Tint Acrylic")
    for i in range(2):
        y = 14 + i * 16
        s.add_rect(6, y, 124.0, 10.4, "CUT", r=0.8)
        s.add_text(10, y + 6.4, f"MBTA Bus Side Window Strip #{i+1} (124.0x10.4)", 2.5)
    for i in range(2):
        x = 6 + i * 16
        s.add_rect(x, 48, 10.6, 7.6, "CUT", r=0.9)
        s.add_text(x + 0.5, 59.0, f"WS #{i+1}", 2.0)
    s.add_rect(42, 48, 20.0, 8.0, "CUT", r=0.8)
    s.add_text(44, 53.0, "Rear Window", 2.2)
    s.add_rect(68, 48, 21.6, 3.0, "CUT", r=0.3)
    s.add_text(68, 55.0, "47 CENTRAL SQ Sign", 2.0)
    created.append(s.save("04_MBTA_Yellow_Bus_2085", "mbta_yellow_bus_2085_windows_1_5mm_acrylic"))

    # 5. Reservoir Station & Busway — Clear 1.5mm Acrylic Plaza Shelter Window Panes
    # Exact match to station_reservoir_plaza_shelter() wall_h=24.8 -> window h = 24.8 - 6.6 = 18.2mm!
    s = LaserSheet(155, 65, "05 Reservoir Station Plaza Shelter Glazing", "1.5mm Clear Acrylic")
    x = 6
    for i in range(3):
        s.add_rect(x, 14, 7.8, 18.0, "CUT", r=0.4)
        s.add_text(x + 0.8, 36.0, f"Back #{i+1}", 2.1)
        x += 12
    for i in range(3):
        s.add_rect(x, 14, 9.0, 18.0, "CUT", r=0.4)
        s.add_text(x + 0.8, 36.0, f"East #{i+1}", 2.1)
        x += 13
    s.add_rect(x, 14, 8.4, 18.0, "CUT", r=0.4)
    s.add_text(x + 0.6, 36.0, "West #1", 2.1)
    # T Reservoir fascia lens
    s.add_rect(6, 44, 30.0, 3.6, "CUT", r=0.3)
    s.add_text(8, 46.8, "T RESERVOIR", 2.4)
    created.append(s.save("05_Reservoir_Station_Busway", "reservoir_shelter_windows_1_5mm_acrylic"))

    # 6. Longwood Station — Clear 1.5mm Acrylic Shelter Windscreen + Nameboard Lens
    # Exact match to station_longwood_shelter() shel_l=68.0 -> inner windscreen bay 57.0 x 17.8mm
    s = LaserSheet(130, 56, "06 Longwood Station Shelter Glazing", "1.5mm Clear Acrylic")
    s.add_rect(6, 14, 57.0, 17.8, "CUT", r=0.5)
    for rx in [14.25, 28.5, 42.75]:
        s.add_line(6 + rx, 14.5, 6 + rx, 31.3, "SCORE")
    s.add_text(10, 36.0, "Longwood Rear Windscreen Glazing (57.0x17.8mm)", 2.3)
    s.add_rect(6, 42, 43.4, 2.4, "CUT", r=0.2)
    s.add_text(14, 48.0, "LONGWOOD Nameboard Lens (43.4x2.4mm)", 2.2)
    created.append(s.save("06_Longwood_Station", "longwood_shelter_glazing_1_5mm_acrylic"))

    # 7. Fenway Station & Bridge — (A) Yellowed Translucent Corrugated Stair Panels + (B) Shelter Clear Glazing
    # Exact match to fenway_bridge_stairs() v6.8:
    # st_l=50, st_tot_w=26, x_hi0=9.0, x_land1=35.5, z_top=60.5, z_mid=35.4, z_bot=10.2, para_h=9.2
    s = LaserSheet(165, 86, "07A Fenway SE Staircase Translucent Corrugated Panels", "1.5mm Translucent Amber/Yellowed Acrylic (Score Corrugations)")
    # Panel 1: South outer wrapping L-panel (top landing + sloped upper flight + turnaround full height)
    # Local origin at (8, 76) with Y-up mapped as y_svg = 76 - z_local (z_local = 0 .. 69.7 -> fits inside y=6..76!)
    ox, oy = 8.0, 80.0
    south_pts = [
        (ox + 0.0,  oy - 57.5),
        (ox + 0.0,  oy - 69.5),  # Top landing parapet top
        (ox + 9.0,  oy - 69.5),  # Top of slope
        (ox + 35.5, oy - 44.4),  # Mid turnaround parapet top
        (ox + 50.0, oy - 44.4),  # East corner top
        (ox + 50.0, oy - 1.5),   # East corner bottom
        (ox + 35.5, oy - 1.5),   # Turnaround bottom-west
        (ox + 35.5, oy - 31.0),  # Bottom of upper stair stringer at turnaround
        (ox + 9.0,  oy - 56.1),  # Bottom of upper stair stringer at top
    ]
    s.add_poly(south_pts, "CUT", closed=True)
    # Score vertical corrugation flutes every 2.2mm across South panel!
    x_rib = 2.0
    while x_rib <= 48.5:
        if x_rib <= 9.0:
            z_hi, z_lo = 69.0, 57.8
        elif x_rib <= 35.5:
            t = (x_rib - 9.0) / (35.5 - 9.0)
            z_hi = 69.0 * (1 - t) + 44.0 * t
            z_lo = 56.5 * (1 - t) + 31.5 * t
        else:
            z_hi, z_lo = 44.0, 2.0
        s.add_line(ox + x_rib, oy - z_hi, ox + x_rib, oy - z_lo, "SCORE")
        x_rib += 2.2
    s.add_text(ox + 2, 83.5, "South Outer Wrap Panel", 2.3)

    # Panel 2: East turnaround full-height panel (25.6 x 42.9mm)
    ex, ey = 66.0, 35.0
    s.add_rect(ex, ey, 25.6, 42.9, "CUT", r=0.3)
    xr = 2.0
    while xr <= 24.0:
        s.add_line(ex + xr, ey + 0.5, ex + xr, ey + 42.4, "SCORE")
        xr += 2.2
    s.add_text(ex, 82.0, "East Turnaround (25.6x42.9)", 2.2)

    # Panel 3: North trackside panel (sloped lower flight + turnaround tower)
    nx, ny = 100.0, 80.0
    north_pts = [
        (nx + 0.0,  ny - 1.5),
        (nx + 0.0,  ny - 19.2),  # Lower foot parapet top (z_bot + para_h = 19.4)
        (nx + 22.5, ny - 44.4),  # Mid turnaround parapet top
        (nx + 37.0, ny - 44.4),  # East corner top
        (nx + 37.0, ny - 1.5),   # East corner bottom
    ]
    s.add_poly(north_pts, "CUT", closed=True)
    xr = 2.0
    while xr <= 35.5:
        if xr <= 22.5:
            t = xr / 22.5
            z_hi = 19.0 * (1 - t) + 44.0 * t
        else:
            z_hi = 44.0
        s.add_line(nx + xr, ny - z_hi, nx + xr, ny - 2.0, "SCORE")
        xr += 2.2
    s.add_text(nx + 1, 83.5, "North Trackside Wrap Panel", 2.3)
    created.append(s.save("07_Fenway_Station_and_Bridge", "fenway_stairs_corrugated_panels_1_5mm_amber_acrylic"))

    # 7B: Fenway Platform Shelter Clear Glazing
    s = LaserSheet(135, 56, "07B Fenway Station Platform Shelter Glazing", "1.5mm Clear Acrylic")
    s.add_rect(6, 14, 61.0, 17.8, "CUT", r=0.5)
    for rx in [15.25, 30.5, 45.75]:
        s.add_line(6 + rx, 14.5, 6 + rx, 31.3, "SCORE")
    s.add_text(10, 36.0, "Fenway Rear Windscreen Glazing (61.0x17.8mm)", 2.3)
    s.add_rect(6, 42, 46.2, 2.4, "CUT", r=0.2)
    s.add_text(14, 48.0, "FENWAY Nameboard Lens (46.2x2.4mm)", 2.2)
    created.append(s.save("07_Fenway_Station_and_Bridge", "fenway_shelter_glazing_1_5mm_acrylic"))

    # 8. Longfellow Bridge — 2 Interlocking 3mm Wood/Acrylic Charles River Baseplates + Optional Laser Railings
    # Total span w/ ramps ~ 690 x 130mm -> 2 halves of 345 x 130mm (fits standard Glowforge/Epilog bed!)
    for idx, label in enumerate(["West_Half_Boston_Side", "East_Half_Cambridge_Side"]):
        s = LaserSheet(365, 148, f"08 Longfellow Bridge Baseplate — {label.replace('_', ' ')}", "3.0mm Plywood, MDF, or Blue Acrylic")
        bx, by, bw, bh = 10.0, 12.0, 345.0, 130.0
        # Interlocking puzzle tab on right edge of half 0, matching notch on left edge of half 1
        if idx == 0:
            pts = [
                (bx, by), (bx + bw, by),
                (bx + bw, by + 48), (bx + bw + 8, by + 44), (bx + bw + 8, by + 86), (bx + bw, by + 82),
                (bx + bw, by + bh), (bx, by + bh)
            ]
        else:
            pts = [
                (bx, by), (bx + bw, by), (bx + bw, by + bh), (bx, by + bh),
                (bx, by + 82), (bx + 8, by + 86), (bx + 8, by + 44), (bx, by + 48)
            ]
        s.add_poly(pts, "CUT", closed=True)
        # Engraved pier & track alignment guides
        s.add_line(bx + 10, by + bh / 2, bx + bw - 10, by + bh / 2, "ENGRAVE")
        s.add_rect(bx + (240 if idx == 0 else 40), by + 25, 65, 80, "ENGRAVE")
        s.add_text(bx + (244 if idx == 0 else 44), by + 68, "SALT & PEPPER PIER", 3.5)
        s.add_text(bx + 20, by + 18, f"LONGFELLOW BRIDGE BASEPLATE — {label.replace('_', ' ')} (345x130mm)", 4.0)
        created.append(s.save("08_Longfellow_Bridge", f"longfellow_baseplate_{label.lower()}_3mm"))

    # Optional crisp laser-cut wrought-iron Longfellow railings (154.0 x 11.9mm x 2)
    s = LaserSheet(170, 50, "08C Longfellow Bridge Fine Wrought-Iron Railings (Optional)", "1.5mm Black Acrylic or Delrin")
    for i in range(2):
        ry = 12 + i * 17
        s.add_rect(8, ry, 154.0, 11.9, "CUT", r=0.2)
        px = 12.0
        while px <= 156.0:
            s.add_rect(px, ry + 1.8, 3.8, 8.3, "CUT", r=0.2)
            px += 6.0
        s.add_text(10, ry + 15.0, f"Longfellow Bridge Railing #{i+1} (154.0x11.9mm)", 2.2)
    created.append(s.save("08_Longfellow_Bridge", "longfellow_bridge_railings_1_5mm_black_acrylic"))

    # 9. Full D-Branch Credenza Baseplate (975 x 180mm -> 3 Interlocking Puzzle-Joint Tiles, 325 x 180mm each!)
    # Fits standard desktop laser cutters (14" x 8" bed) and aligns every station, track, pier, and wire hole!
    # World X spans -14 .. 961 (975mm), World Y spans -62 .. +118 (180mm). Map x_sheet = (wx + 14) - tile*325, y_sheet = 118 - wy
    tile_names = [
        ("Tile_1_West_Reservoir", -14.0, 311.0),
        ("Tile_2_Center_Longwood", 311.0, 636.0),
        ("Tile_3_East_Fenway", 636.0, 961.0),
    ]
    for tidx, (tname, wx0, wx1) in enumerate(tile_names):
        s = LaserSheet(350, 200, f"09 D-Branch Credenza Baseplate — {tname.replace('_', ' ')}", "3.0mm Plywood or MDF")
        bx, by, bw, bh = 12.0, 12.0, 325.0, 180.0
        pts = [(bx, by)]
        # Right edge tab for tiles 0 and 1
        if tidx < 2:
            pts += [(bx + bw, by), (bx + bw, by + 65), (bx + bw + 8, by + 61), (bx + bw + 8, by + 119), (bx + bw, by + 115), (bx + bw, by + bh)]
        else:
            pts += [(bx + bw, by), (bx + bw, by + bh)]
        # Left edge socket for tiles 1 and 2
        if tidx > 0:
            pts += [(bx, by + bh), (bx, by + 115), (bx + 8, by + 119), (bx + 8, by + 61), (bx, by + 65)]
        else:
            pts += [(bx, by + bh)]
        s.add_poly(pts, "CUT", closed=True)

        def map_xy(wx, wy):
            return bx + (wx - wx0), by + (118.0 - wy)

        # Track centerline & roadbed edges (world Y = -14.25 .. +14.25)
        tx0, ty_c = map_xy(wx0 + 2, 0.0)
        tx1, _    = map_xy(wx1 - 2, 0.0)
        s.add_line(tx0, ty_c, tx1, ty_c, "SCORE")
        _, ty_n = map_xy(wx0, 14.25)
        _, ty_s = map_xy(wx0, -14.25)
        s.add_line(tx0, ty_n, tx1, ty_n, "ENGRAVE")
        s.add_line(tx0, ty_s, tx1, ty_s, "ENGRAVE")
        s.add_text(bx + 14, ty_c - 3.0, "HO TRACK CENTERLINE (Y=0)", 3.0)

        # Wire pass-through slots (12 x 6mm CUT) under key illuminated buildings
        if tidx == 0:
            # Reservoir Tunnel & Busway footprint (X = 0..172, Y = -28..84)
            rx0, ry0 = map_xy(0, 84)
            rx1, ry1 = map_xy(172, -28)
            s.add_rect(rx0, ry0, rx1 - rx0, ry1 - ry0, "ENGRAVE")
            s.add_text(rx0 + 8, ry0 + 12, "RESERVOIR TUNNEL & BUSWAY (172x112mm)", 3.6)
            wx_hole, wy_hole = map_xy(85, 52)
            s.add_rect(wx_hole - 6, wy_hole - 3, 12, 6, "CUT", r=1.5)
            s.add_text(wx_hole - 16, wy_hole + 8, "5V LED WIRE HOLE", 2.6)
        elif tidx == 1:
            # Longwood Station Platform footprint (X = 395..524, Y = 14.5..43.0)
            lx0, ly0 = map_xy(395, 43)
            lx1, ly1 = map_xy(524, 14.5)
            s.add_rect(lx0, ly0, lx1 - lx0, ly1 - ly0, "ENGRAVE")
            s.add_text(lx0 + 6, ly0 + 10, "LONGWOOD STATION (129x28.5mm)", 3.4)
            wx_hole, wy_hole = map_xy(460, 32)
            s.add_rect(wx_hole - 6, wy_hole - 3, 12, 6, "CUT", r=1.5)
            s.add_text(wx_hole - 14, wy_hole + 8, "SHELTER LED WIRE", 2.4)
        elif tidx == 2:
            # Fenway Platform (X = 720..896, Y = 14.5..45.0)
            fx0, fy0 = map_xy(720, 45)
            fx1, fy1 = map_xy(896, 14.5)
            s.add_rect(fx0, fy0, fx1 - fx0, fy1 - fy0, "ENGRAVE")
            s.add_text(fx0 + 6, fy0 + 10, "FENWAY PLATFORM (176x30.5mm)", 3.4)
            # Park Drive Bridge Piers (X = 830..898)
            p1x0, p1y0 = map_xy(830, -19)
            p1x1, p1y1 = map_xy(898, -50)
            s.add_rect(p1x0, p1y0, p1x1 - p1x0, p1y1 - p1y0, "ENGRAVE")
            s.add_text(p1x0 + 4, p1y0 + 10, "FRONT PIER", 3.0)
            p2x0, p2y0 = map_xy(830, 82)
            p2x1, p2y1 = map_xy(898, 51)
            s.add_rect(p2x0, p2y0, p2x1 - p2x0, p2y1 - p2y0, "ENGRAVE")
            s.add_text(p2x0 + 4, p2y0 + 10, "REAR PIER", 3.0)
            # Fenway SE Wrapping Staircase (X = 892..942, Y = -45..-19)
            sx0, sy0 = map_xy(892, -19)
            sx1, sy1 = map_xy(942, -45)
            s.add_rect(sx0, sy0, sx1 - sx0, sy1 - sy0, "ENGRAVE")
            s.add_text(sx0 + 3, sy0 + 10, "FENWAY SE", 2.8)
            s.add_text(sx0 + 3, sy0 + 15, "STAIRS", 2.8)
            # Wire pass-through slot under Fenway Bridge + Shelter
            wx_hole, wy_hole = map_xy(790, 34)
            s.add_rect(wx_hole - 6, wy_hole - 3, 12, 6, "CUT", r=1.5)
            wx_hole2, wy_hole2 = map_xy(864, -34)
            s.add_rect(wx_hole2 - 6, wy_hole2 - 3, 12, 6, "CUT", r=1.5)

        s.add_text(bx + 14, by + bh - 6, f"D-BRANCH CREDENZA BASEPLATE — {tname.replace('_', ' ')} (325x180mm)", 3.8)
        created.append(s.save("09_Track_and_Baseplate", f"d_branch_credenza_baseplate_{tname.lower()}_3mm"))

    print(f"Generated {len(created)} laser-cut sets ({len(created)*2} SVG+DXF files) in {OUT_DIR}")
    for svg, dxf in created:
        print("  -", os.path.relpath(svg, ROOT), "+", os.path.basename(dxf))


if __name__ == "__main__":
    build_all()
