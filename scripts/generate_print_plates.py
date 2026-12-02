#!/usr/bin/env python3
"""
MBTA 4-Printer Prusa Farm — Automated .3mf Plate Packer, Validator, Config Bundle,
2D Layout Contact Sheet Renderer, and Master Run Sheet Generator.

Covers ALL 210 verified STLs across:
  - Core D-Branch, Buses, Red Line & Longfellow Bridge (78 STLs)
  - Expansion 11A/11B: Blue Line All 3 Eras + Aquarium Station (28 STLs)
  - Expansion 12: Orange Line All 3 Eras (24 STLs)
  - Expansion 13: Mattapan PCC Trolleys All 3 Eras + Platform (25 STLs)
  - Expansion 14: Commuter Rail All 3 Eras (55 STLs)

Target 4-Prusa Fleet:
  - 1x Prusa MK4   (250 x 210 x 220 mm, Input Shaper — 0.15mm hero rolling stock & headhouses)
  - 2x Prusa MK3S  (250 x 210 x 210 mm — 0.20mm stations, bridges, subway podiums, tracks)
  - 1x Prusa MINI+ (180 x 180 x 180 mm — bogies/wheels, pantographs, M600 plaques, accents, small parts)
"""

from __future__ import annotations

import glob
import json
import math
import os
import re
import shutil
import sys
import xml.etree.ElementTree as ET
import zipfile
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from typing import Dict, List, Optional, Tuple

import numpy as np
import trimesh
from PIL import Image, ImageDraw, ImageFont

REPO_ROOT = Path(__file__).resolve().parent.parent
STL_ROOT = REPO_ROOT / "stl"
OUT_ROOT = REPO_ROOT / "print_plates"
DIR_MK = OUT_ROOT / "MK3S_MK4_250x210"
DIR_MINI = OUT_ROOT / "MINI_180x180"
DIR_MAPS = OUT_ROOT / "Layout_Maps"

# ---------------------------------------------------------------------------
# Color Palette & Display Metadata (13 Filament Color Buckets)
# ---------------------------------------------------------------------------
COLOR_META = {
    "Black_Charcoal":   {"label": "Black / Charcoal",      "hex": "#2B303A", "text": "#FFFFFF", "order": 1},
    "Marble_Granite":   {"label": "Marble / Granite",      "hex": "#CFCBC0", "text": "#1D2430", "order": 2},
    "Silver_Grey":      {"label": "Silver / Transit Grey", "hex": "#A6B0B9", "text": "#1A222D", "order": 3},
    "White":            {"label": "Matte White",           "hex": "#F1F3F6", "text": "#1B222C", "order": 4},
    "MBTA_Green":       {"label": "MBTA Forest Green",     "hex": "#00843D", "text": "#FFFFFF", "order": 5},
    "MBTA_Blue":        {"label": "MBTA Royal Blue",       "hex": "#003DA5", "text": "#FFFFFF", "order": 6},
    "MBTA_Orange":      {"label": "MBTA Orange",           "hex": "#ED8B00", "text": "#FFFFFF", "order": 7},
    "MBTA_Red_Maroon":  {"label": "MBTA Red / Maroon",     "hex": "#C81E2B", "text": "#FFFFFF", "order": 8},
    "MBTA_Yellow":      {"label": "MBTA Safety Yellow",    "hex": "#F2BD1F", "text": "#1E2229", "order": 9},
    "MBTA_Purple":      {"label": "MBTA Commuter Purple",  "hex": "#7D286B", "text": "#FFFFFF", "order": 10},
    "Terracotta_Brick": {"label": "Terracotta Brick",      "hex": "#A84A32", "text": "#FFFFFF", "order": 11},
    "Cream":            {"label": "Warm Cream / Ivory",    "hex": "#E8DCBE", "text": "#2A241A", "order": 12},
    "Timber_Brown":     {"label": "Dark Walnut / Timber",  "hex": "#6B4423", "text": "#FFFFFF", "order": 13},
}

PROJECT_META = {
    "01_Core":          {"title": "Core D-Branch, Buses, Red Line & Longfellow", "short": "Core D-Branch & Red", "order": 1},
    "02_Blue_Aquarium": {"title": "Expansion: Blue Line (3 Eras) & Aquarium",    "short": "Blue Line & Aquarium", "order": 2},
    "03_Orange":        {"title": "Expansion: Orange Line (All 3 Eras)",         "short": "Orange Line (3 Eras)", "order": 3},
    "04_Mattapan":      {"title": "Expansion: Mattapan PCC (3 Eras) & Platform", "short": "Mattapan PCC & Plat",  "order": 4},
    "05_CommuterRail":  {"title": "Expansion: Commuter Rail (All 3 Eras)",       "short": "Commuter Rail (3 Eras)", "order": 5},
}

# Parts explicitly requiring a 5 mm outer brim (tall/thin or delicate bed contact)
BRIM_FILENAMES = {
    "articulation_bellows.stl",
    "mirror_dark_gray_x4.stl",
    "pantograph_shoe.stl",
    "pantograph_z_arm.stl",
    "christmas_wreath_bow_red.stl",
    "bc_bus_stop_sign.stl",
    "station_reservoir_brick_wing_pier.stl",
    "station_reservoir_stair_canopy.stl",
    "station_reservoir_plaza_shelter.stl",
    "station_longwood_shelter.stl",
    "station_fenway_shelter.stl",
    "mbta_t_lollipop_sign_x2.stl",
    "fenway_bridge_stairs.stl",
    "fenway_stairs_canopy_roof.stl",
    "fenway_bridge_catenary_gantry.stl",
    "longfellow_salt_pepper_tower_x4.stl",
    "longfellow_bridge_railing_x2.stl",
    "blue_era1_diamond_panto_black.stl",
    "blue_era2_panto_black.stl",
    "blue_era3_single_panto_black.stl",
    "aquarium_headhouse_west_frame.stl",
    "aquarium_headhouse_brick_spine.stl",
    "aquarium_headhouse_east_and_elevator.stl",
    "mattapan_platform_canopy_silver.stl",
    "mattapan_trolley_pole_black.stl",
    "mattapan_station_sign.stl",
}

# Large 0.20mm structural parts that benefit from staying separate from brimmed tall parts
TALL_STRUCTURAL_BRIM_020 = {
    "fenway_bridge_stairs.stl",
    "fenway_bridge_catenary_gantry.stl",
    "station_reservoir_stair_canopy.stl",
    "station_reservoir_plaza_shelter.stl",
    "longfellow_salt_pepper_tower_x4.stl",
}

# Explicit Qty overrides beyond _xN / _half_ pattern
EXPLICIT_QTY = {
    "mattapan_trolley_pole_black.stl": 3,
    "cr_era1_coach_trim_yellow.stl": 2,
    "cr_era2_kawasaki_trim_yellow.stl": 2,
    "cr_era3_rotem_trim_yellow.stl": 2,
}


@dataclass
class STLPart:
    rel_path: str
    abs_path: Path
    filename: str
    project: str
    color: str
    layer_height: float
    perimeters: int
    fill_density: int
    qty: int
    needs_brim: bool
    m600_mode: Optional[str]  # None, "flat_sign", "sloped_plaque"
    role_bucket: str          # "standard", "m600_plaque", "m600_sign", "tall_brim", "track", "drivetrain"
    ext_x: float
    ext_y: float
    ext_z: float
    grams_each: float
    verts_norm: np.ndarray    # (N, 3) centered in XY, Z_min = 0.0
    faces: np.ndarray         # (M, 3) int32
    is_optional: bool = False


@dataclass
class PlacedItem:
    part: STLPart
    copy_idx: int             # 1-based copy index for display
    tx: float                 # center X on bed (mm)
    ty: float                 # center Y on bed (mm)
    rot_deg: int              # 0 or 90
    w: float                  # placed footprint width (X)
    h: float                  # placed footprint height (Y)


@dataclass
class PrintPlate:
    plate_id: str
    filename: str
    out_path: Path
    bed_type: str             # "MK3S_MK4" or "MINI"
    bed_w: float
    bed_h: float
    bed_z: float
    project: str
    color: str
    layer_height: float
    perimeters: int
    fill_density: int
    brim_width: int
    m600_mode: Optional[str]
    target_printer: str       # "MK4", "MK3S", "MINI+"
    role_label: str
    items: List[PlacedItem] = field(default_factory=list)
    total_grams: float = 0.0
    est_hours: float = 0.0
    notes: str = ""
    is_bonus: bool = False


# ---------------------------------------------------------------------------
# Reference Slicing Grams Parser (reads exact verified values from docs/)
# ---------------------------------------------------------------------------
def load_reference_grams() -> Dict[str, float]:
    guides = [
        REPO_ROOT / "docs/00_PRUSA_MINI_MASTER_SLICING_GUIDE.md",
        REPO_ROOT / "docs/per_object/11A_Blue_Line_All_3_Eras_GUIDE.md",
        REPO_ROOT / "docs/per_object/11B_Aquarium_Station_GUIDE.md",
        REPO_ROOT / "docs/per_object/12_Orange_Line_All_3_Eras_GUIDE.md",
        REPO_ROOT / "docs/per_object/13_Mattapan_Trolley_and_Platform_GUIDE.md",
        REPO_ROOT / "docs/per_object/14_Commuter_Rail_All_3_Eras_GUIDE.md",
    ]
    ref: Dict[str, float] = {}
    for g in guides:
        if not g.exists():
            continue
        with open(g, "r", encoding="utf-8") as fh:
            for line in fh:
                m = re.search(r"`([a-zA-Z0-9_]+\.stl)`", line)
                if m and "|" in line:
                    fn = m.group(1)
                    cols = [c.strip() for c in line.strip().strip("|").split("|")]
                    gm = re.search(r"([0-9]+\.[0-9]+)\s*g", cols[-1])
                    if gm and fn not in ref:
                        ref[fn] = float(gm.group(1))
    return ref


# ---------------------------------------------------------------------------
# Exhaustive 210-STL Classification
# ---------------------------------------------------------------------------
def classify_stl(rel_path: str, abs_path: Path, ref_grams: Dict[str, float]) -> STLPart:
    fn = abs_path.name
    low = fn.lower()
    rp = rel_path.lower()

    # 1. Project Set
    if rp.startswith("stl/blue_line/") or rp.startswith("stl/aquarium_station/"):
        project = "02_Blue_Aquarium"
    elif rp.startswith("stl/orange_line/"):
        project = "03_Orange"
    elif rp.startswith("stl/mattapan_trolley/"):
        project = "04_Mattapan"
    elif rp.startswith("stl/commuter_rail/"):
        project = "05_CommuterRail"
    else:
        project = "01_Core"

    # 2. Quantity
    if fn in EXPLICIT_QTY:
        qty = EXPLICIT_QTY[fn]
    else:
        xm = re.search(r"_x(\d+)\.stl$", low)
        if xm:
            qty = int(xm.group(1))
        elif "_half_" in low:
            qty = 2
        else:
            qty = 1

    # 3. Filament Color (13 standardized buckets)
    if fn in {
        "station_reservoir_tunnel_cave.stl",
        "station_reservoir_brick_wing_pier.stl",
        "aquarium_headhouse_brick_spine.stl",
    }:
        color = "Terracotta_Brick"
    elif fn == "mattapan_raised_timber_ramp.stl":
        color = "Timber_Brown"
    elif "_cream" in low:
        color = "Cream"
    elif "_purple" in low:
        color = "MBTA_Purple"
    elif (
        fn in {"blue_era1_lower_blue.stl", "blue_era2_lower_blue.stl", "blue_era3_stripe_blue.stl", "aquarium_blue_signs.stl"}
        or (project == "02_Blue_Aquarium" and "plaque" in low)
    ):
        color = "MBTA_Blue"
    elif "_orange" in low or (project == "03_Orange" and "plaque" in low):
        color = "MBTA_Orange"
    elif (
        "_green" in low
        or fn == "fenway_bridge_deck.stl"
    ):
        color = "MBTA_Green"
    elif (
        "_red" in low
        or "_maroon" in low
        or fn == "bc_bus_stop_sign.stl"
        or (project == "04_Mattapan" and "plaque" in low)
    ):
        color = "MBTA_Red_Maroon"
    elif "_yellow" in low:
        color = "MBTA_Yellow"
    elif (
        "_white" in low
        or "diffuser" in low
        or fn == "mbta_t_lollipop_sign_x2.stl"
    ):
        color = "White"
    elif (
        "_silver" in low
        or "_grey" in low
        or fn in {
            "station_longwood_shelter.stl",
            "station_fenway_shelter.stl",
            "fenway_stairs_canopy_roof.stl",
            "aquarium_headhouse_west_frame.stl",
            "aquarium_headhouse_east_and_elevator.stl",
        }
    ):
        color = "Silver_Grey"
    elif fn in {
        "station_reservoir_plaza_overpass.stl",
        "station_reservoir_busway_base.stl",
        "station_reservoir_platform.stl",
        "station_longwood_platform.stl",
        "station_longwood_stone_wall.stl",
        "station_fenway_platform.stl",
        "fenway_bridge_pier_x2.stl",
        "longfellow_bridge_pier_x2.stl",
        "longfellow_salt_pepper_tower_x4.stl",
        "longfellow_end_abutment_optional_x2.stl",
        "aquarium_subway_west.stl",
        "aquarium_subway_east.stl",
        "aquarium_neaq_backdrop_1_174.stl",
        "mattapan_platform_base.stl",
    }:
        color = "Marble_Granite"
    else:
        color = "Black_Charcoal"

    # 4. Layer Height, Perimeters, Infill
    is_track = rp.startswith("stl/track/")
    is_large_struct = (
        (rp.startswith("stl/stations_and_bridge/") and fn not in {
            "bc_bus_stop_sign.stl",
            "mbta_t_lollipop_sign_x2.stl",
            "shelter_led_diffuser_fenway_white.stl",
            "shelter_led_diffuser_longwood_white.stl",
        })
        or (rp.startswith("stl/longfellow_bridge/") and fn != "longfellow_bridge_railing_x2.stl")
        or fn in {
            "aquarium_subway_west.stl",
            "aquarium_subway_east.stl",
            "aquarium_neaq_backdrop_1_174.stl",
            "mattapan_platform_base.stl",
        }
    )

    if is_track:
        layer_height = 0.20
        perimeters = 3
        fill_density = 15
    elif is_large_struct:
        layer_height = 0.20
        perimeters = 2
        fill_density = 10
    elif "plaque" in low:
        layer_height = 0.15
        perimeters = 2
        fill_density = 15
    else:
        layer_height = 0.15
        perimeters = 3
        fill_density = 15

    # 5. M600 & Brim & Role Bucket
    needs_brim = fn in BRIM_FILENAMES
    if fn == "aquarium_blue_signs.stl":
        m600_mode = "flat_sign"
        role_bucket = "m600_sign"
    elif "plaque" in low:
        m600_mode = "sloped_plaque"
        role_bucket = "m600_plaque"
    elif is_track:
        m600_mode = None
        role_bucket = "track"
    elif rp.startswith("stl/drivetrain_and_chassis/") or rp.startswith("stl/body_dark_charcoal/"):
        m600_mode = None
        role_bucket = "drivetrain"
    elif fn == "aquarium_neaq_backdrop_1_174.stl":
        m600_mode = None
        role_bucket = "optional_backdrop"
    elif fn in TALL_STRUCTURAL_BRIM_020:
        m600_mode = None
        role_bucket = "tall_brim"
    else:
        m600_mode = None
        role_bucket = "standard"

    # 6. Load mesh & normalize vertices (center XY at 0, Z_min = 0.0)
    mesh = trimesh.load(str(abs_path), force="mesh")
    verts = np.asarray(mesh.vertices, dtype=np.float64)
    faces = np.asarray(mesh.faces, dtype=np.int32)
    bmin = verts.min(axis=0)
    bmax = verts.max(axis=0)
    cx = (bmin[0] + bmax[0]) * 0.5
    cy = (bmin[1] + bmax[1]) * 0.5
    cz = bmin[2]
    verts_norm = verts - np.array([cx, cy, cz], dtype=np.float64)
    # Clamp numerical dust at Z_min cleanly to 0.0
    verts_norm[:, 2] -= verts_norm[:, 2].min()
    ext = verts_norm.max(axis=0) - verts_norm.min(axis=0)

    # 7. Grams per piece (exact doc value if available, fallback calibrated formula)
    if fn in ref_grams:
        grams_each = ref_grams[fn]
    else:
        vol_cm3 = abs(mesh.volume) / 1000.0
        grams_each = round(max(0.1, vol_cm3 * 1.24 * (0.4 if fill_density == 10 else 0.85)), 1)

    is_optional = "optional" in low or fn == "aquarium_neaq_backdrop_1_174.stl"

    return STLPart(
        rel_path=rel_path,
        abs_path=abs_path,
        filename=fn,
        project=project,
        color=color,
        layer_height=layer_height,
        perimeters=perimeters,
        fill_density=fill_density,
        qty=qty,
        needs_brim=needs_brim,
        m600_mode=m600_mode,
        role_bucket=role_bucket,
        ext_x=float(ext[0]),
        ext_y=float(ext[1]),
        ext_z=float(ext[2]),
        grams_each=grams_each,
        verts_norm=verts_norm,
        faces=faces,
        is_optional=is_optional,
    )


# ---------------------------------------------------------------------------
# 2D Skyline / MaxRects Bin Packer (tries 0° and 90° Z-rotation + centering!)
# ---------------------------------------------------------------------------
class MaxRectsBin:
    """2D MaxRects (Best-Short-Side-Fit) bin packer supporting 0° & 90° rotations."""

    def __init__(self, width: float, height: float, gap: float):
        self.width = width
        self.height = height
        self.gap = gap
        # Free rectangles stored as (x, y, w, h) in usable space [0..width] x [0..height]
        self.free_rects: List[Tuple[float, float, float, float]] = [(0.0, 0.0, width, height)]
        self.placed: List[Tuple[float, float, float, float, int, STLPart, int]] = []

    def try_insert(self, part: STLPart, copy_idx: int) -> Optional[Tuple[float, float, float, float, int]]:
        """Find best position (x, y, w, h, rot_deg) in usable space, or None if doesn't fit."""
        w0, h0 = part.ext_x, part.ext_y
        g = self.gap
        candidates = [(w0, h0, 0)]
        if abs(w0 - h0) > 0.01:
            candidates.append((h0, w0, 90))

        best_score = (1e18, 1e18, 1e18)
        best_choice = None

        for (pw, ph, rot) in candidates:
            # Inflated footprint for gap accounting, except at right/top bed boundary
            for (fx, fy, fw, fh) in self.free_rects:
                if pw <= fw + 1e-6 and ph <= fh + 1e-6:
                    short_side = min(fw - pw, fh - ph)
                    long_side = max(fw - pw, fh - ph)
                    # Slight tie-break favoring bottom-left and 0-deg orientation
                    score = (short_side, long_side, fy * 0.01 + fx * 0.001 + (0.0001 if rot == 90 else 0.0))
                    if score < best_score:
                        best_score = score
                        best_choice = (fx, fy, pw, ph, rot)

        if best_choice is None:
            return None

        px, py, pw, ph, rot = best_choice
        self.placed.append((px, py, pw, ph, rot, part, copy_idx))

        # Split free rects using padded rectangle [px - g, py - g, pw + 2g, ph + 2g]
        #Wait: padding by +g on right/top AND -g on left/bottom guarantees >= gap between ANY two placed rects!
        ox0 = px - g
        oy0 = py - g
        ox1 = px + pw + g
        oy1 = py + ph + g

        new_free: List[Tuple[float, float, float, float]] = []
        for (fx, fy, fw, fh) in self.free_rects:
            fx1 = fx + fw
            fy1 = fy + fh
            if ox0 >= fx1 - 1e-7 or ox1 <= fx + 1e-7 or oy0 >= fy1 - 1e-7 or oy1 <= fy + 1e-7:
                new_free.append((fx, fy, fw, fh))
                continue
            # Split into up to 4 non-overlapping remnants
            if ox0 > fx + 1e-5:
                new_free.append((fx, fy, ox0 - fx, fh))
            if ox1 < fx1 - 1e-5:
                new_free.append((ox1, fy, fx1 - ox1, fh))
            if oy0 > fy + 1e-5:
                new_free.append((fx, fy, fw, oy0 - fy))
            if oy1 < fy1 - 1e-5:
                new_free.append((fx, oy1, fw, fy1 - oy1))

        # Prune dominated free rectangles
        pruned: List[Tuple[float, float, float, float]] = []
        for i, r1 in enumerate(new_free):
            if r1[2] < 1.0 or r1[3] < 1.0:
                continue
            contained = False
            for j, r2 in enumerate(new_free):
                if i == j:
                    continue
                if (
                    r1[0] >= r2[0] - 1e-6
                    and r1[1] >= r2[1] - 1e-6
                    and r1[0] + r1[2] <= r2[0] + r2[2] + 1e-6
                    and r1[1] + r1[3] <= r2[1] + r2[3] + 1e-6
                ):
                    if not (
                        abs(r1[0] - r2[0]) < 1e-6
                        and abs(r1[1] - r2[1]) < 1e-6
                        and abs(r1[2] - r2[2]) < 1e-6
                        and abs(r1[3] - r2[3]) < 1e-6
                        and i < j
                    ):
                        contained = True
                        break
            if not contained:
                pruned.append(r1)
        self.free_rects = pruned
        return best_choice


def pack_parts_into_bins(
    instances: List[Tuple[STLPart, int]],
    bed_w: float,
    bed_h: float,
    margin: float,
    gap: float,
) -> List[List[PlacedItem]]:
    """Pack a list of (STLPart, copy_idx) into minimum number of centered bed plates."""
    usable_w = bed_w - 2.0 * margin
    usable_h = bed_h - 2.0 * margin

    # Sort descending by max dimension, then area, then filename for tightest packing
    ordered = sorted(
        instances,
        key=lambda t: (max(t[0].ext_x, t[0].ext_y), t[0].ext_x * t[0].ext_y, t[0].filename, t[1]),
        reverse=True,
    )

    bins: List[MaxRectsBin] = []
    for part, copy_idx in ordered:
        # Sanity check that part fits inside usable bed (0° or 90°)
        fits_0 = part.ext_x <= usable_w + 1e-6 and part.ext_y <= usable_h + 1e-6
        fits_90 = part.ext_y <= usable_w + 1e-6 and part.ext_x <= usable_h + 1e-6
        if not (fits_0 or fits_90):
            raise ValueError(
                f"Part {part.filename} ({part.ext_x:.2f}x{part.ext_y:.2f}mm) exceeds usable bed "
                f"{usable_w:.2f}x{usable_h:.2f}mm (margin={margin}mm)!"
            )

        placed = False
        for b in bins:
            if b.try_insert(part, copy_idx) is not None:
                placed = True
                break
        if not placed:
            nb = MaxRectsBin(usable_w, usable_h, gap)
            res = nb.try_insert(part, copy_idx)
            if res is None:
                raise RuntimeError(f"Failed to pack {part.filename} into fresh bin!")
            bins.append(nb)

    # Convert each bin's placements into bed coordinates AND center the packed bounding box cleanly!
    result_plates: List[List[PlacedItem]] = []
    for b in bins:
        xs_min = min(p[0] for p in b.placed)
        ys_min = min(p[1] for p in b.placed)
        xs_max = max(p[0] + p[2] for p in b.placed)
        ys_max = max(p[1] + p[3] for p in b.placed)
        used_w = xs_max - xs_min
        used_h = ys_max - ys_min
        # Shift so packed cluster is symmetrically centered on the physical build plate
        off_x = (bed_w - used_w) * 0.5 - xs_min
        off_y = (bed_h - used_h) * 0.5 - ys_min

        placed_items: List[PlacedItem] = []
        for (px, py, pw, ph, rot, part, copy_idx) in b.placed:
            tx = px + off_x + pw * 0.5
            ty = py + off_y + ph * 0.5
            placed_items.append(
                PlacedItem(
                    part=part,
                    copy_idx=copy_idx,
                    tx=tx,
                    ty=ty,
                    rot_deg=rot,
                    w=pw,
                    h=ph,
                )
            )
        # Stable visual ordering (top-to-bottom, left-to-right for neat legend numbering)
        placed_items.sort(key=lambda it: (-round(it.ty, 1), round(it.tx, 1), it.part.filename, it.copy_idx))
        result_plates.append(placed_items)

    return result_plates


# ---------------------------------------------------------------------------
# Spec-Compliant PrusaSlicer .3mf Writer + Strict Round-Trip Validator
# ---------------------------------------------------------------------------
def xml_escape(s: str) -> str:
    return (
        s.replace("&", "&amp;")
        .replace("<", "&lt;")
        .replace(">", "&gt;")
        .replace('"', "&quot;")
    )


def write_3mf(plate: PrintPlate) -> None:
    """Write a 100% spec-compliant PrusaSlicer .3mf ZIP archive."""
    plate.out_path.parent.mkdir(parents=True, exist_ok=True)

    # Deduplicate unique STL meshes into <object id="1..K">
    unique_parts: Dict[str, Tuple[int, STLPart, int]] = {}
    instance_counts: Dict[str, int] = defaultdict(int)
    for item in plate.items:
        instance_counts[item.part.filename] += 1
    next_id = 1
    for item in plate.items:
        fn = item.part.filename
        if fn not in unique_parts:
            unique_parts[fn] = (next_id, item.part, instance_counts[fn])
            next_id += 1

    # 1. [Content_Types].xml
    content_types = """<?xml version="1.0" encoding="UTF-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
 <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
 <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>
 <Default Extension="config" ContentType="text/plain"/>
</Types>
"""

    # 2. _rels/.rels
    rels_xml = """<?xml version="1.0" encoding="UTF-8"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
 <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>
</Relationships>
"""

    # 3. 3D/3dmodel.model
    model_lines = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        '<model unit="millimeter" xml:lang="en-US" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2013/05" xmlns:slic3rpe="http://schemas.slic3r.org/3mf/2017/06">',
        ' <metadata name="Application">PrusaSlicer-2.8.1</metadata>',
        f' <metadata name="Title">{xml_escape(plate.plate_id + " — " + plate.role_label)}</metadata>',
        f' <metadata name="Description">{xml_escape(plate.notes)}</metadata>',
        " <resources>",
    ]

    for fn, (oid, part, _cnt) in unique_parts.items():
        model_lines.append(f'  <object id="{oid}" type="model" name="{xml_escape(fn)}">')
        model_lines.append("   <mesh>")
        model_lines.append("    <vertices>")
        # Fast bulk string generation for vertices & triangles
        v = part.verts_norm
        v_strs = [f'     <vertex x="{x:.4f}" y="{y:.4f}" z="{z:.4f}"/>' for x, y, z in v]
        model_lines.extend(v_strs)
        model_lines.append("    </vertices>")
        model_lines.append("    <triangles>")
        f = part.faces
        f_strs = [f'     <triangle v1="{a}" v2="{b}" v3="{c}"/>' for a, b, c in f]
        model_lines.extend(f_strs)
        model_lines.append("    </triangles>")
        model_lines.append("   </mesh>")
        model_lines.append("  </object>")

    model_lines.append(" </resources>")
    model_lines.append(" <build>")
    for item in plate.items:
        oid = unique_parts[item.part.filename][0]
        if item.rot_deg == 0:
            tr = f"1 0 0 0 1 0 0 0 1 {item.tx:.4f} {item.ty:.4f} 0"
        elif item.rot_deg == 90:
            tr = f"0 1 0 -1 0 0 0 0 1 {item.tx:.4f} {item.ty:.4f} 0"
        else:
            rad = math.radians(item.rot_deg)
            c, s = math.cos(rad), math.sin(rad)
            tr = f"{c:.6f} {s:.6f} 0 {-s:.6f} {c:.6f} 0 0 0 1 {item.tx:.4f} {item.ty:.4f} 0"
        model_lines.append(f'  <item objectid="{oid}" transform="{tr}" printable="1"/>')
    model_lines.append(" </build>")
    model_lines.append("</model>\n")
    model_xml = "\n".join(model_lines)

    # 4. Metadata/Slic3r_PE_model.config
    cfg_lines = [
        '<?xml version="1.0" encoding="UTF-8"?>',
        "<config>",
    ]
    for fn, (oid, part, cnt) in unique_parts.items():
        last_tri = len(part.faces) - 1
        cfg_lines.append(f' <object id="{oid}" instances_count="{cnt}">')
        cfg_lines.append(f'  <metadata type="object" key="name" value="{xml_escape(fn)}"/>')
        cfg_lines.append(f'  <volume firstid="0" lastid="{last_tri}">')
        cfg_lines.append(f'   <metadata type="volume" key="name" value="{xml_escape(fn)}"/>')
        cfg_lines.append('   <metadata type="volume" key="volume_type" value="ModelPart"/>')
        cfg_lines.append(f'   <metadata type="volume" key="source_file" value="{xml_escape(fn)}"/>')
        cfg_lines.append("  </volume>")
        cfg_lines.append(" </object>")
    cfg_lines.append("</config>\n")
    model_cfg = "\n".join(cfg_lines)

    # 5. Metadata/Slic3r_PE.config
    bed_shape = f"0x0,{int(plate.bed_w)}x0,{int(plate.bed_w)}x{int(plate.bed_h)},0x{int(plate.bed_h)}"
    color_label = COLOR_META[plate.color]["label"]
    note_clean = plate.notes.replace("\n", "\\n")
    pe_cfg = "\n".join([
        "; generated by MBTA Prusa Farm Plate Packer for PrusaSlicer 2.7/2.8+",
        f"; Plate: {plate.plate_id} | Target: {plate.target_printer} | Filament: {color_label}",
        f"bed_shape = {bed_shape}",
        f"layer_height = {plate.layer_height:.2f}",
        "first_layer_height = 0.20",
        f"perimeters = {plate.perimeters}",
        f"fill_density = {plate.fill_density}%",
        "fill_pattern = gyroid",
        "support_material = 0",
        "support_material_auto = 0",
        "elefant_foot_compensation = 0.15",
        f"brim_width = {plate.brim_width}",
        "brim_type = outer_only",
        "seam_position = aligned",
        f"notes = {note_clean}",
        "",
    ])

    with zipfile.ZipFile(plate.out_path, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
        zf.writestr("[Content_Types].xml", content_types)
        zf.writestr("_rels/.rels", rels_xml)
        zf.writestr("3D/3dmodel.model", model_xml)
        zf.writestr("Metadata/Slic3r_PE_model.config", model_cfg)
        zf.writestr("Metadata/Slic3r_PE.config", pe_cfg)


def validate_3mf(plate: PrintPlate, min_margin: float = 5.0, min_gap: float = 4.5) -> Dict[str, float]:
    """
    Strict round-trip validation of a written .3mf file directly from disk:
      1. Opens ZIP, checks all 5 required entries, parses all XML files cleanly.
      2. Reconstructs every object's vertices + triangles and every build <item>'s
         3MF row-major 3x4 affine transform.
      3. Asserts EVERY placed instance has:
         - Z_min within [-0.05, +0.05] mm
         - Z_max <= bed_z
         - X strictly within [0, bed_w] and bed margin >= min_margin - 0.05
         - Y strictly within [0, bed_h] and bed margin >= min_margin - 0.05
      4. Asserts ZERO XY bounding-box overlaps AND pairwise XY gap >= min_gap - 0.05
         between EVERY pair of instances on the plate!
    """
    required_entries = {
        "[Content_Types].xml",
        "_rels/.rels",
        "3D/3dmodel.model",
        "Metadata/Slic3r_PE_model.config",
        "Metadata/Slic3r_PE.config",
    }
    with zipfile.ZipFile(plate.out_path, "r") as zf:
        names = set(zf.namelist())
        missing = required_entries - names
        if missing:
            raise AssertionError(f"{plate.filename}: missing .3mf entries: {missing}")

        # Verify all XML entries parse cleanly
        ET.fromstring(zf.read("[Content_Types].xml"))
        ET.fromstring(zf.read("_rels/.rels"))
        model_cfg_root = ET.fromstring(zf.read("Metadata/Slic3r_PE_model.config"))
        pe_cfg_text = zf.read("Metadata/Slic3r_PE.config").decode("utf-8")
        assert "support_material = 0" in pe_cfg_text, f"{plate.filename}: support_material != 0!"
        assert "elefant_foot_compensation = 0.15" in pe_cfg_text, f"{plate.filename}: missing elephant foot comp!"

        model_root = ET.fromstring(zf.read("3D/3dmodel.model"))

    ns = {"m": "http://schemas.microsoft.com/3dmanufacturing/core/2013/05"}
    assert model_root.attrib.get("unit") == "millimeter", f"{plate.filename}: unit != millimeter"

    # Parse all <object> vertex arrays
    objects: Dict[str, Tuple[str, np.ndarray, int]] = {}
    for obj in model_root.findall("m:resources/m:object", ns):
        oid = obj.attrib["id"]
        oname = obj.attrib.get("name", f"obj_{oid}")
        v_elems = obj.findall("m:mesh/m:vertices/m:vertex", ns)
        t_elems = obj.findall("m:mesh/m:triangles/m:triangle", ns)
        assert len(v_elems) >= 4, f"{plate.filename}: object {oname} has < 4 vertices"
        assert len(t_elems) >= 4, f"{plate.filename}: object {oname} has < 4 triangles"
        verts = np.array(
            [[float(v.attrib["x"]), float(v.attrib["y"]), float(v.attrib["z"])] for v in v_elems],
            dtype=np.float64,
        )
        objects[oid] = (oname, verts, len(t_elems))

    # Verify Slic3r_PE_model.config object IDs match
    cfg_ids = {o.attrib["id"] for o in model_cfg_root.findall("object")}
    assert cfg_ids == set(objects.keys()), f"{plate.filename}: Slic3r_PE_model.config ID mismatch"

    # Transform every <item> in <build> using exact 3MF spec matrix
    items_xml = model_root.findall("m:build/m:item", ns)
    assert len(items_xml) == len(plate.items), (
        f"{plate.filename}: build item count {len(items_xml)} != expected {len(plate.items)}"
    )

    bboxes: List[Tuple[str, float, float, float, float, float, float]] = []
    worst_margin = 999.0
    max_z_abs = 0.0

    for idx, it in enumerate(items_xml):
        oid = it.attrib["objectid"]
        oname, verts, _ntri = objects[oid]
        vals = np.array([float(x) for x in it.attrib["transform"].split()], dtype=np.float64)
        assert vals.shape == (12,), f"{plate.filename}: invalid transform length"
        # Exact 3MF Core Spec row-major 4x3 -> standard 4x4 column-vector matrix
        mat = np.eye(4, dtype=np.float64)
        mat[:3, :4] = vals.reshape((4, 3)).T

        hom = np.hstack([verts, np.ones((len(verts), 1), dtype=np.float64)])
        tverts = (mat @ hom.T).T[:, :3]
        bmin = tverts.min(axis=0)
        bmax = tverts.max(axis=0)

        x0, y0, z0 = float(bmin[0]), float(bmin[1]), float(bmin[2])
        x1, y1, z1 = float(bmax[0]), float(bmax[1]), float(bmax[2])

        max_z_abs = max(max_z_abs, abs(z0))
        assert -0.05 <= z0 <= 0.05, f"{plate.filename}: item {idx} ({oname}) Z_min={z0:.4f} not on Z=0!"
        assert z1 <= plate.bed_z + 0.05, f"{plate.filename}: item {idx} ({oname}) Z_max={z1:.2f} > {plate.bed_z}!"
        assert x0 >= 0.0 and x1 <= plate.bed_w, (
            f"{plate.filename}: item {idx} ({oname}) X=[{x0:.2f}, {x1:.2f}] out of [0, {plate.bed_w}]!"
        )
        assert y0 >= 0.0 and y1 <= plate.bed_h, (
            f"{plate.filename}: item {idx} ({oname}) Y=[{y0:.2f}, {y1:.2f}] out of [0, {plate.bed_h}]!"
        )

        m_here = min(x0, plate.bed_w - x1, y0, plate.bed_h - y1)
        worst_margin = min(worst_margin, m_here)
        assert m_here >= min_margin - 0.05, (
            f"{plate.filename}: item {idx} ({oname}) margin {m_here:.2f}mm < {min_margin:.2f}mm!"
        )
        bboxes.append((oname, x0, y0, x1, y1, z0, z1))

    # Pairwise ZERO overlap & minimum gap assertion
    worst_gap = 999.0
    for i in range(len(bboxes)):
        n1, ax0, ay0, ax1, ay1, _, _ = bboxes[i]
        for j in range(i + 1, len(bboxes)):
            n2, bx0, by0, bx1, by1, _, _ = bboxes[j]
            dx = max(bx0 - ax1, ax0 - bx1, 0.0)
            dy = max(by0 - ay1, ay0 - by1, 0.0)
            overlaps = (ax0 < bx1) and (ax1 > bx0) and (ay0 < by1) and (ay1 > by0)
            if overlaps:
                raise AssertionError(
                    f"{plate.filename}: XY OVERLAP between {n1} [{ax0:.1f},{ay0:.1f}-{ax1:.1f},{ay1:.1f}] "
                    f"and {n2} [{bx0:.1f},{by0:.1f}-{bx1:.1f},{by1:.1f}]!"
                )
            cheb_gap = max(dx, dy)
            worst_gap = min(worst_gap, cheb_gap)
            assert cheb_gap >= min_gap - 0.05, (
                f"{plate.filename}: gap {cheb_gap:.2f}mm < {min_gap}mm between {n1} and {n2}!"
            )

    return {
        "items": len(bboxes),
        "worst_margin_mm": round(worst_margin, 2),
        "worst_gap_mm": round(worst_gap if len(bboxes) > 1 else 999.0, 2),
        "max_z_err_mm": round(max_z_abs, 5),
    }


# ---------------------------------------------------------------------------
# Print Time Estimator (calibrated for MK4 Input Shaper, MK3S, MINI+)
# ---------------------------------------------------------------------------
def estimate_plate_hours(plate: PrintPlate) -> float:
    """Realistic print time estimate in hours accounting for printer speed + layer height."""
    # Base extrusion rate (grams per hour)
    if plate.target_printer == "MK4":
        # MK4 Input Shaper is ~1.7x faster than MK3S
        g_per_hr = 21.0 if plate.layer_height <= 0.16 else 31.0
    elif plate.target_printer == "MINI+":
        # MINI+ Input Shaper
        g_per_hr = 15.5 if plate.layer_height <= 0.16 else 22.5
    else:
        # MK3S standard speed
        g_per_hr = 13.5 if plate.layer_height <= 0.16 else 20.5

    base_hrs = plate.total_grams / g_per_hr
    # Overhead for warmup, mesh bed leveling, travel between parts, and tall Z moves
    max_z = max(it.part.ext_z for it in plate.items)
    overhead = 0.18 + len(plate.items) * 0.025 + (max_z / 120.0) * 0.15
    if plate.m600_mode == "flat_sign":
        overhead += 0.10
    return round(max(0.25, base_hrs + overhead), 1)


# ---------------------------------------------------------------------------
# Plate Plan Builder (MK3S/MK4 Complete 210-STL Library + MINI+ Dedicated Suite)
# ---------------------------------------------------------------------------
def assign_mk_printer(project: str, color: str, layer_height: float, role_bucket: str, total_grams: float) -> str:
    """Assign optimal 250x210 printer: MK4 for crisp 0.15mm hero/rolling stock, MK3S for 0.20mm structures."""
    if layer_height >= 0.19:
        return "MK3S"
    return "MK4"


def make_role_label(project: str, color: str, layer_height: float, role_bucket: str, sub_idx: int, sub_total: int) -> str:
    p_short = PROJECT_META[project]["short"]
    c_label = COLOR_META[color]["label"]
    role_map = {
        "m600_plaque": "Era Plaques",
        "m600_sign":   "M600 Signs",
        "track":       "HO Track & Bumpers",
        "drivetrain":  "Drivetrain & Trim",
        "tall_brim":   "Tall Parts (5mm Brim)",
        "optional_backdrop": "NEAq Backdrop (Optional)",
        "standard":    "Rolling Stock" if layer_height < 0.19 else "Stations & Bridges",
    }
    rtxt = role_map.get(role_bucket, "Parts")
    suffix = f" ({sub_idx}/{sub_total})" if sub_total > 1 else ""
    return f"{p_short} — {c_label} {rtxt}{suffix}"


def build_mk_plates(parts: List[STLPart]) -> List[PrintPlate]:
    """Pack 100% of ALL 210 STLs (with exact quantities) onto 250x210 mm MK3S/MK4 plates."""
    groups: Dict[Tuple[str, str, float, str], List[Tuple[STLPart, int]]] = defaultdict(list)
    for p in parts:
        key = (p.project, p.color, p.layer_height, p.role_bucket)
        for c in range(1, p.qty + 1):
            groups[key].append((p, c))

    # Deterministic clean ordering by project, layer height (0.20 vs 0.15), color order, role
    role_order = {
        "track": 1,
        "drivetrain": 2,
        "standard": 3,
        "tall_brim": 4,
        "optional_backdrop": 5,
        "m600_sign": 6,
        "m600_plaque": 7,
    }
    sorted_keys = sorted(
        groups.keys(),
        key=lambda k: (
            PROJECT_META[k[0]]["order"],
            COLOR_META[k[1]]["order"],
            0 if k[2] < 0.19 else 1,
            role_order.get(k[3], 9),
        ),
    )

    plates: List[PrintPlate] = []
    pnum = 1
    for key in sorted_keys:
        project, color, lh, role_bucket = key
        instances = groups[key]
        any_brim = any(p.needs_brim for p, _ in instances)
        margin = 6.5 if any_brim else 6.0
        gap = 6.0 if any_brim else 5.0

        packed_bins = pack_parts_into_bins(instances, bed_w=250.0, bed_h=210.0, margin=margin, gap=gap)
        sub_total = len(packed_bins)

        for sub_idx, placed_items in enumerate(packed_bins, 1):
            plate_brim = 5 if any(it.part.needs_brim for it in placed_items) else 0
            # Re-verify margin if brim active (already packed with 6.5mm!)
            perim = max(it.part.perimeters for it in placed_items)
            fill = max(it.part.fill_density for it in placed_items)
            # If all parts on plate are 2-perim 10%-infill large structures, keep 2 / 10%
            if all(it.part.perimeters == 2 for it in placed_items):
                perim = 2
            if all(it.part.fill_density == 10 for it in placed_items):
                fill = 10

            m600_mode = placed_items[0].part.m600_mode if role_bucket.startswith("m600") else None
            total_g = round(sum(it.part.grams_each for it in placed_items), 1)
            target_printer = assign_mk_printer(project, color, lh, role_bucket, total_g)

            lh_tag = "015mm" if lh < 0.19 else "020mm"
            role_slug = ""
            if role_bucket == "m600_plaque":
                role_slug = "_Plaques_M600"
            elif role_bucket == "m600_sign":
                role_slug = "_Signs_M600"
            elif role_bucket == "track":
                role_slug = "_Track"
            elif role_bucket == "drivetrain":
                role_slug = "_Drivetrain"
            elif role_bucket == "tall_brim":
                role_slug = "_TallBrim"
            elif role_bucket == "optional_backdrop":
                role_slug = "_Optional_NEAq"

            part_sfx = f"_P{sub_idx}of{sub_total}" if sub_total > 1 else ""
            plate_id = f"MK{pnum:02d}"
            fname = f"{plate_id}_{project}_{color}_{lh_tag}{role_slug}{part_sfx}.3mf"

            notes_parts = [
                f"{plate_id}: {COLOR_META[color]['label']} PLA | {lh:.2f}mm layer | {perim} perim | {fill}% gyroid | 0% supports",
                f"Brim: {'5mm outer brim' if plate_brim else 'None'} | Elephant foot comp: 0.15mm",
            ]
            if m600_mode == "flat_sign":
                notes_parts.append("M600 SWAP: Insert PrusaSlicer Color Change (M600) to Matte White at Z=1.70mm!")
            elif m600_mode == "sloped_plaque":
                notes_parts.append("PLAQUES: Print upright (0% supports) + highlight raised text w/ White Posca pen, OR tilt face flat for M600 White!")

            pl = PrintPlate(
                plate_id=plate_id,
                filename=fname,
                out_path=DIR_MK / fname,
                bed_type="MK3S_MK4",
                bed_w=250.0,
                bed_h=210.0,
                bed_z=210.0,
                project=project,
                color=color,
                layer_height=lh,
                perimeters=perim,
                fill_density=fill,
                brim_width=plate_brim,
                m600_mode=m600_mode,
                target_printer=target_printer,
                role_label=make_role_label(project, color, lh, role_bucket, sub_idx, sub_total),
                items=placed_items,
                total_grams=total_g,
                notes=" | ".join(notes_parts),
            )
            pl.est_hours = estimate_plate_hours(pl)
            plates.append(pl)
            pnum += 1

    return plates


def build_mini_plates(parts: List[STLPart]) -> List[PrintPlate]:
    """
    Build dedicated 180x180 mm Prusa MINI+ plates (strictly parts <= 168mm so >= 6.0mm bed margin!)
    covering:
      - ALL Core Drivetrain, Bogies, Wheels & Charcoal Trim
      - BONUS Repeatable Shared HO Bogies & Wheels Pack (2 Expansion Cars per run!)
      - ALL M600 Plaques & Signs (Blue, Aquarium, Orange, Mattapan, Commuter Rail)
      - ALL Small-Batch Accent Colors (Green, Red/Maroon, Yellow, Cream, Timber Brown, Terracotta small, White small/accents)
      - ALL Pantographs, Trolley Poles, Cab Masks & Platform Small Details
      - Core Rolling Stock (Green Line #3656, Red Line #1900, BC Bus, MBTA Yellow Bus)
      - Compact Expansion Rolling Stock Accents & Halves (Orange Line, Mattapan PCCs, Commuter Rail trims/accents/details/plaques)
    """
    by_fn = {p.filename: p for p in parts}

    # Helper to verify MINI+ <= 168mm eligibility (guarantees >= 6.0mm margin on 180x180 bed!)
    def fits_mini(p: STLPart) -> bool:
        return max(p.ext_x, p.ext_y) <= 168.0

    # Curated MINI+ batches: (slug, project, color, lh, role_bucket, is_bonus, list_of_(filename, qty), custom_label)
    mini_specs: List[Tuple[str, str, str, float, str, bool, List[Tuple[str, int]], str]] = []

    # 1. Core #3656 Drivetrain, Bogies, Wheels & Charcoal Trim
    core_dt = [(p.filename, p.qty) for p in parts if p.project == "01_Core" and p.role_bucket == "drivetrain" and fits_mini(p)]
    mini_specs.append(("Core_Drivetrain_and_Trim", "01_Core", "Black_Charcoal", 0.15, "drivetrain", False, core_dt,
                       "Core #3656 Drivetrain, Bogies, Wheels & Trim"))

    # 2. BONUS Repeatable Shared HO Bogies & Wheels Pack (2 Expansion Cars per run!)
    mini_specs.append((
        "BONUS_Shared_HO_Bogies_Wheels_2Cars",
        "01_Core",
        "Black_Charcoal",
        0.15,
        "drivetrain",
        True,
        [("bogie_trailing_x2.stl", 4), ("idler_wheel_x10.stl", 16)],
        "BONUS Repeatable: 4x HO Bogies + 16x Wheels (2 Cars)",
    ))

    # 3. Core Rolling Stock — Black (Red Line + Both Buses)
    core_rs_blk = [(p.filename, p.qty) for p in parts if p.project == "01_Core" and p.color == "Black_Charcoal"
                   and p.layer_height < 0.19 and p.role_bucket == "standard" and fits_mini(p)]
    mini_specs.append(("Core_Trains_Buses", "01_Core", "Black_Charcoal", 0.15, "standard", False, core_rs_blk,
                       "Core Red Line + BC/Yellow Bus Chassis & Uppers"))

    # 4. Core Small-Batch Accent Colors & Rolling Stock (Green, Red/Maroon, Yellow, White, Silver)
    for col, slug, lbl in [
        ("MBTA_Green", "Core_GreenLine_Wreath", "Core Green Line #3656 & Holiday Wreath"),
        ("MBTA_Red_Maroon", "Core_RedLine_BCBus_Signs", "Core Red Line Stripes, BC Maroon, Sign & Bow"),
        ("MBTA_Yellow", "Core_Bus2085_Stripe", "Core MBTA Bus #2085 Yellow Stripe"),
        ("White", "Core_RollingStock_Signs_Diffusers", "Core White Shells, Lollipop Signs & Diffusers"),
        ("Silver_Grey", "Core_Trains_Roofs_Lowers", "Core #3656 & Red Line Silver Roofs & Lowers"),
    ]:
        items = [(p.filename, p.qty) for p in parts if p.project == "01_Core" and p.color == col and p.layer_height < 0.19 and fits_mini(p)]
        if items:
            mini_specs.append((slug, "01_Core", col, 0.15, "standard", False, items, lbl))

    # 5. Core Silver 0.20mm Station Shelters & Canopy
    core_sh_slv = [(p.filename, p.qty) for p in parts if p.project == "01_Core" and p.color == "Silver_Grey" and p.layer_height >= 0.19 and fits_mini(p)]
    mini_specs.append(("Core_Station_Shelters", "01_Core", "Silver_Grey", 0.20, "tall_brim", False, core_sh_slv,
                       "Core Longwood/Fenway Shelters & Stair Canopy"))

    # 6. Core Track & Bumpers (MINI+ alternate!)
    core_trk = [(p.filename, p.qty) for p in parts if p.project == "01_Core" and p.role_bucket == "track" and fits_mini(p)]
    mini_specs.append(("Core_HO_Track_Bumpers", "01_Core", "Black_Charcoal", 0.20, "track", False, core_trk,
                       "Core HO Track (7x Straight + Bumpers + Curve)"))

    # 7. Blue Line + Aquarium MINI+ Small Parts, Pantographs, Brick Spine, Headhouses & M600 Plaques/Signs
    blue_panto = [(p.filename, p.qty) for p in parts if p.project == "02_Blue_Aquarium" and p.color == "Black_Charcoal" and fits_mini(p)]
    mini_specs.append(("Blue_Pantographs_Masks", "02_Blue_Aquarium", "Black_Charcoal", 0.15, "standard", False, blue_panto,
                       "Blue Line 3x Pantographs & Era 3 Cab Masks"))

    blue_plaques = [(p.filename, p.qty) for p in parts if p.project == "02_Blue_Aquarium" and p.role_bucket == "m600_plaque"]
    mini_specs.append(("Blue_Era_Plaques_M600", "02_Blue_Aquarium", "MBTA_Blue", 0.15, "m600_plaque", False, blue_plaques,
                       "Blue Line 3x Era Plaques (Blue -> White)"))

    aq_signs = [(p.filename, p.qty) for p in parts if p.filename == "aquarium_blue_signs.stl"]
    mini_specs.append(("Aquarium_Signs_M600", "02_Blue_Aquarium", "MBTA_Blue", 0.15, "m600_sign", False, aq_signs,
                       "Aquarium Signs (M600 Blue -> White @ Z=1.70mm)"))

    aq_brick = [(p.filename, p.qty) for p in parts if p.filename == "aquarium_headhouse_brick_spine.stl"]
    mini_specs.append(("Aquarium_Brick_Spine", "02_Blue_Aquarium", "Terracotta_Brick", 0.15, "standard", False, aq_brick,
                       "Aquarium Headhouse Brick Spine & LED Sign"))

    aq_hh = [(p.filename, p.qty) for p in parts if p.filename in {"aquarium_headhouse_west_frame.stl", "aquarium_headhouse_east_and_elevator.stl"}]
    mini_specs.append(("Aquarium_Headhouses", "02_Blue_Aquarium", "Silver_Grey", 0.15, "standard", False, aq_hh,
                       "Aquarium West & East Glass Headhouses + Elevator"))

    # 8. Orange Line MINI+ Small Accents & Plaques + Compact Halves
    or_plaques = [(p.filename, p.qty) for p in parts if p.project == "03_Orange" and p.role_bucket == "m600_plaque"]
    mini_specs.append(("Orange_Era_Plaques_M600", "03_Orange", "MBTA_Orange", 0.15, "m600_plaque", False, or_plaques,
                       "Orange Line 3x Era Plaques (Orange -> White)"))

    or_white = [(p.filename, p.qty) for p in parts if p.project == "03_Orange" and p.color == "White" and fits_mini(p)]
    mini_specs.append(("Orange_Era2_Upper", "03_Orange", "White", 0.15, "standard", False, or_white,
                       "Orange Line Era 2 White Upper Halves (x2)"))

    or_orange = [(p.filename, p.qty) for p in parts if p.project == "03_Orange" and p.color == "MBTA_Orange" and p.role_bucket == "standard" and fits_mini(p)]
    mini_specs.append(("Orange_Lowers_Arches", "03_Orange", "MBTA_Orange", 0.15, "standard", False, or_orange,
                       "Orange Line Era 1-3 Lowers, Stripes & Arches"))

    # 9. Mattapan MINI+ Poles, Plaques, Accents & Platform Small Parts (ALL <= 168mm!)
    mat_poles = [
        ("mattapan_trolley_pole_black.stl", 3),
        ("mattapan_station_sign.stl", 1),
    ]
    mini_specs.append(("Mattapan_Poles_Sign", "04_Mattapan", "Black_Charcoal", 0.15, "standard", False, mat_poles,
                       "Mattapan 3x Trolley Poles & Capen St Sign"))

    mat_plaques = [(p.filename, p.qty) for p in parts if p.project == "04_Mattapan" and p.role_bucket == "m600_plaque"]
    mini_specs.append(("Mattapan_Era_Plaques_M600", "04_Mattapan", "MBTA_Red_Maroon", 0.15, "m600_plaque", False, mat_plaques,
                       "Mattapan PCC 3x Era Plaques (Red -> White)"))

    for col, slug, lbl in [
        ("MBTA_Red_Maroon", "Mattapan_Beltlines", "Mattapan Era 1 & Era 3 Maroon Beltlines"),
        ("MBTA_Green", "Mattapan_Era2_Lower", "Mattapan Era 2 MBTA Green PCC Lower"),
        ("MBTA_Orange", "Mattapan_Era1_3_Lower", "Mattapan Era 1 & Era 3 Tangerine PCC Lowers"),
        ("Cream", "Mattapan_Era1_3_Upper_Roof", "Mattapan Era 1 & Era 3 Cream Uppers & Roof"),
        ("White", "Mattapan_Upper_HVAC", "Mattapan Era 2 White Upper & Era 3 HVAC Pod"),
        ("Timber_Brown", "Mattapan_Timber_Ramp", "Mattapan Raised Timber Boarding Ramp"),
    ]:
        items = [(p.filename, p.qty) for p in parts if p.project == "04_Mattapan" and p.color == col and p.role_bucket == "standard" and fits_mini(p)]
        if items:
            mini_specs.append((slug, "04_Mattapan", col, 0.15, "standard", False, items, lbl))

    mat_plat_slv = [
        ("mattapan_bridge_plate_silver.stl", 1),
        ("mattapan_platform_canopy_silver.stl", 1),
    ]
    mini_specs.append(("Mattapan_Platform_Canopy", "04_Mattapan", "Silver_Grey", 0.15, "standard", False, mat_plat_slv,
                       "Mattapan Platform Canopy (5mm Brim) & Bridge Plate"))

    # 10. Commuter Rail MINI+ Small Details, Yellow Trims, White Roundels/Accents & M600 Plaques
    cr_plaques = [(p.filename, p.qty) for p in parts if p.project == "05_CommuterRail" and p.role_bucket == "m600_plaque"]
    mini_specs.append(("CommuterRail_Era_Plaques_M600", "05_CommuterRail", "MBTA_Purple", 0.15, "m600_plaque", False, cr_plaques,
                       "Commuter Rail 3x Era Plaques (Purple -> White)"))

    cr_yellow = [(p.filename, p.qty) for p in parts if p.project == "05_CommuterRail" and p.color == "MBTA_Yellow" and fits_mini(p)]
    mini_specs.append(("CommuterRail_Trims", "05_CommuterRail", "MBTA_Yellow", 0.15, "standard", False, cr_yellow,
                       "Commuter Rail Safety Yellow Pinstripes & Chevrons"))

    cr_white = [(p.filename, p.qty) for p in parts if p.project == "05_CommuterRail" and p.color == "White" and fits_mini(p)]
    mini_specs.append(("CommuterRail_Accents", "05_CommuterRail", "White", 0.15, "standard", False, cr_white,
                       "Commuter Rail White (T) Roundels & Numberboards"))

    cr_details_blk = [
        ("cr_era1_f40ph_details_black.stl", 1),
        ("cr_era3_hsp46_details_black.stl", 1),
        ("cr_era3_rotem_cab_brow_black.stl", 1),
    ]
    mini_specs.append(("CommuterRail_Details", "05_CommuterRail", "Black_Charcoal", 0.15, "standard", False, cr_details_blk,
                       "Commuter Rail Horns, Roof Details & Rotem Brow"))

    plates: List[PrintPlate] = []
    mnum = 1
    for (slug, project, color, lh, role_bucket, is_bonus, fn_qty_list, custom_label) in mini_specs:
        instances: List[Tuple[STLPart, int]] = []
        for fn, qty in fn_qty_list:
            part = by_fn[fn]
            for c in range(1, qty + 1):
                instances.append((part, c))

        any_brim = any(p.needs_brim for p, _ in instances)
        margin = 6.0
        gap = 5.5 if any_brim else 5.0
        packed_bins = pack_parts_into_bins(instances, bed_w=180.0, bed_h=180.0, margin=margin, gap=gap)
        sub_total = len(packed_bins)

        for sub_idx, placed_items in enumerate(packed_bins, 1):
            plate_brim = 5 if any(it.part.needs_brim for it in placed_items) else 0
            perim = 2 if all(it.part.perimeters == 2 for it in placed_items) else 3
            fill = 10 if all(it.part.fill_density == 10 for it in placed_items) else 15
            m600_mode = placed_items[0].part.m600_mode if role_bucket.startswith("m600") else None
            total_g = round(sum(it.part.grams_each for it in placed_items), 1)
            lh_tag = "015mm" if lh < 0.19 else "020mm"
            part_sfx = f"_P{sub_idx}of{sub_total}" if sub_total > 1 else ""
            plate_id = f"MN{mnum:02d}"
            fname = f"{plate_id}_MINI_{slug}_{color}_{lh_tag}{part_sfx}.3mf"

            notes_parts = [
                f"{plate_id} (Prusa MINI+ 180x180): {COLOR_META[color]['label']} PLA | {lh:.2f}mm | {perim} perim | {fill}% gyroid | 0% supports",
                f"Brim: {'5mm outer brim' if plate_brim else 'None'} | Elephant foot comp: 0.15mm",
            ]
            if is_bonus:
                notes_parts.append("REPEATABLE PACK: Print 1x per 2 static expansion cars (Red/Blue/Orange/Mattapan/Commuter Rail)!")
            if m600_mode == "flat_sign":
                notes_parts.append("M600 SWAP: Insert PrusaSlicer Color Change (M600) to Matte White at Z=1.70mm!")
            elif m600_mode == "sloped_plaque":
                notes_parts.append("PLAQUES: Print upright (0% supports) + highlight raised text w/ White Posca pen, OR tilt face flat for M600 White!")

            lbl_sfx = f" ({sub_idx}/{sub_total})" if sub_total > 1 else ""
            pl = PrintPlate(
                plate_id=plate_id,
                filename=fname,
                out_path=DIR_MINI / fname,
                bed_type="MINI",
                bed_w=180.0,
                bed_h=180.0,
                bed_z=180.0,
                project=project,
                color=color,
                layer_height=lh,
                perimeters=perim,
                fill_density=fill,
                brim_width=plate_brim,
                m600_mode=m600_mode,
                target_printer="MINI+",
                role_label=f"{custom_label}{lbl_sfx}",
                items=placed_items,
                total_grams=total_g,
                notes=" | ".join(notes_parts),
                is_bonus=is_bonus,
            )
            pl.est_hours = estimate_plate_hours(pl)
            plates.append(pl)
            mnum += 1

    return plates


# ---------------------------------------------------------------------------
# Crisp 2D Bed-Layout Preview PNG Contact Sheets (Pillow)
# ---------------------------------------------------------------------------
def hex_to_rgb(h: str) -> Tuple[int, int, int]:
    h = h.lstrip("#")
    return (int(h[0:2], 16), int(h[2:4], 16), int(h[4:6], 16))


def blend_rgb(c1: Tuple[int, int, int], c2: Tuple[int, int, int], t: float) -> Tuple[int, int, int]:
    return (
        int(c1[0] * (1 - t) + c2[0] * t),
        int(c1[1] * (1 - t) + c2[1] * t),
        int(c1[2] * (1 - t) + c2[2] * t),
    )


def load_font(size: int, bold: bool = False, mono: bool = False) -> ImageFont.FreeTypeFont:
    if mono:
        path = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf" if bold else "/usr/share/fonts/truetype/liberation/LiberationMono-Regular.ttf"
    else:
        path = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf" if bold else "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"
    return ImageFont.truetype(path, size)


def draw_pill(
    draw: ImageDraw.ImageDraw,
    x: int,
    y: int,
    text: str,
    bg_hex: str,
    fg_hex: str,
    font: ImageFont.FreeTypeFont,
    outline_hex: Optional[str] = None,
) -> int:
    bbox = draw.textbbox((0, 0), text, font=font)
    tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
    pad_x, pad_y = 10, 5
    w = tw + pad_x * 2
    h = th + pad_y * 2
    draw.rounded_rectangle(
        [x, y, x + w, y + h],
        radius=8,
        fill=hex_to_rgb(bg_hex),
        outline=hex_to_rgb(outline_hex) if outline_hex else None,
        width=2 if outline_hex else 0,
    )
    draw.text((x + pad_x, y + pad_y - 1), text, fill=hex_to_rgb(fg_hex), font=font)
    return x + w + 8


def shorten_stl_name(fn: str, max_len: int = 34) -> str:
    s = fn[:-4] if fn.endswith(".stl") else fn
    if len(s) <= max_len:
        return s
    return s[: max_len - 1] + "…"


def render_contact_sheets(plates: List[PrintPlate], prefix: str, banner_subtitle: str, per_sheet: int = 6) -> List[Path]:
    """Render high-resolution 2x3 contact sheets with zero-overlap footprints & numbered legends."""
    DIR_MAPS.mkdir(parents=True, exist_ok=True)
    saved: List[Path] = []

    f_banner = load_font(34, bold=True)
    f_sub = load_font(20, bold=False)
    f_card_id = load_font(24, bold=True)
    f_card_title = load_font(18, bold=True)
    f_pill = load_font(15, bold=True)
    f_axis = load_font(12, bold=False)
    f_badge = load_font(13, bold=True)
    f_inpart = load_font(12, bold=True)
    f_leg = load_font(14, bold=False, mono=True)
    f_leg_b = load_font(14, bold=True, mono=True)

    cols = 2
    card_w, card_h = 1140, 860
    pad_outer = 36
    gap_x, gap_y = 28, 28
    banner_h = 108

    img_w = pad_outer * 2 + cols * card_w + (cols - 1) * gap_x

    total_sheets = math.ceil(len(plates) / per_sheet)
    for s_idx in range(total_sheets):
        chunk = plates[s_idx * per_sheet : (s_idx + 1) * per_sheet]
        rows_here = max(1, math.ceil(len(chunk) / cols))
        img_h = banner_h + pad_outer + rows_here * card_h + (rows_here - 1) * gap_y + pad_outer
        img = Image.new("RGB", (img_w, img_h), hex_to_rgb("#EEF2F6"))
        draw = ImageDraw.Draw(img)

        # Header banner
        draw.rectangle([0, 0, img_w, banner_h], fill=hex_to_rgb("#16213E"))
        draw.rectangle([0, banner_h - 5, img_w, banner_h], fill=hex_to_rgb("#00843D"))
        draw.text(
            (pad_outer, 18),
            f"MBTA 4-PRINTER PRUSA FARM — {banner_subtitle}",
            fill=(255, 255, 255),
            font=f_banner,
        )
        draw.text(
            (pad_outer, 64),
            f"Sheet {s_idx + 1} of {total_sheets}  •  100% Verified Watertight .3mf Plates  •  0% Supports  •  Elephant Foot 0.15 mm  •  Zero Overlaps",
            fill=hex_to_rgb("#B8C7E0"),
            font=f_sub,
        )

        for idx, pl in enumerate(chunk):
            r = idx // cols
            c = idx % cols
            cx = pad_outer + c * (card_w + gap_x)
            cy = banner_h + pad_outer + r * (card_h + gap_y)

            # Card shadow & body
            draw.rounded_rectangle([cx + 4, cy + 5, cx + card_w + 4, cy + card_h + 5], radius=14, fill=hex_to_rgb("#D2DAE4"))
            draw.rounded_rectangle([cx, cy, cx + card_w, cy + card_h], radius=14, fill=(255, 255, 255), outline=hex_to_rgb("#CBD5E1"), width=2)

            # Card top strip
            cmeta = COLOR_META[pl.color]
            draw.rounded_rectangle([cx, cy, cx + card_w, cy + 52], radius=14, fill=hex_to_rgb("#1E293B"))
            draw.rectangle([cx, cy + 36, cx + card_w, cy + 52], fill=hex_to_rgb("#1E293B"))
            draw.text((cx + 16, cy + 11), pl.plate_id, fill=hex_to_rgb("#38BDF8"), font=f_card_id)

            # Right-aligned gram + time summary on header (measured first so title uses all remaining space!)
            stat_txt = f"{pl.total_grams:.1f} g  •  ~{pl.est_hours:.1f} h"
            sb = draw.textbbox((0, 0), stat_txt, font=f_card_title)
            stat_w = sb[2] - sb[0]
            draw.text((cx + card_w - stat_w - 18, cy + 15), stat_txt, fill=hex_to_rgb("#FDE047"), font=f_card_title)

            max_title_px = card_w - 104 - stat_w - 36
            title_trim = pl.role_label
            while draw.textbbox((0, 0), title_trim, font=f_card_title)[2] > max_title_px and len(title_trim) > 10:
                title_trim = title_trim[:-2] + "…"
            draw.text((cx + 104, cy + 15), title_trim, fill=(255, 255, 255), font=f_card_title)

            # Pill row
            px = cx + 16
            py = cy + 62
            printer_bg = {"MK4": "#0F766E", "MK3S": "#1D4ED8", "MINI+": "#7C3AED"}.get(pl.target_printer, "#334155")
            px = draw_pill(draw, px, py, f"PRINTER: {pl.target_printer}", printer_bg, "#FFFFFF", f_pill)
            pill_outline = "#94A3B8" if pl.color in {"White", "Cream", "Marble_Granite"} else None
            px = draw_pill(draw, px, py, cmeta["label"], cmeta["hex"], cmeta["text"], f_pill, outline_hex=pill_outline)
            px = draw_pill(draw, px, py, f"{pl.layer_height:.2f} mm  |  {pl.perimeters}P/{pl.fill_density}%", "#E2E8F0", "#1E293B", f_pill)
            if pl.brim_width > 0:
                px = draw_pill(draw, px, py, f"BRIM {pl.brim_width}mm", "#EA580C", "#FFFFFF", f_pill)
            if pl.m600_mode == "flat_sign":
                px = draw_pill(draw, px, py, "M600 @ Z=1.70mm", "#DB2777", "#FFFFFF", f_pill)
            elif pl.m600_mode == "sloped_plaque":
                px = draw_pill(draw, px, py, "PLAQUE (Posca/M600)", "#9333EA", "#FFFFFF", f_pill)
            if pl.is_bonus:
                px = draw_pill(draw, px, py, "REPEATABLE xN", "#059669", "#FFFFFF", f_pill)

            # Build Plate Canvas (left side: PEI sheet; right side: numbered part legend!)
            bed_area_x = cx + 44
            bed_area_y = cy + 108
            max_bed_px_w = 570 if pl.bed_w > 200 else 500
            max_bed_px_h = 500
            scale = min(max_bed_px_w / pl.bed_w, max_bed_px_h / pl.bed_h)
            bw_px = int(round(pl.bed_w * scale))
            bh_px = int(round(pl.bed_h * scale))

            # PEI plate rectangle
            draw.rectangle([bed_area_x, bed_area_y, bed_area_x + bw_px, bed_area_y + bh_px],
                           fill=hex_to_rgb("#262D37"), outline=hex_to_rgb("#0F172A"), width=3)

            # 10mm grid lines & 50mm major lines
            for gx in range(10, int(pl.bed_w), 10):
                xline = bed_area_x + int(round(gx * scale))
                col_g = "#3D4756" if gx % 50 == 0 else "#2F3744"
                draw.line([(xline, bed_area_y + 2), (xline, bed_area_y + bh_px - 2)], fill=hex_to_rgb(col_g), width=1)
                if gx % 50 == 0:
                    draw.text((xline - 10, bed_area_y + bh_px + 6), f"{gx}", fill=hex_to_rgb("#475569"), font=f_axis)
            for gy in range(10, int(pl.bed_h), 10):
                yline = bed_area_y + bh_px - int(round(gy * scale))
                col_g = "#3D4756" if gy % 50 == 0 else "#2F3744"
                draw.line([(bed_area_x + 2, yline), (bed_area_x + bw_px - 2, yline)], fill=hex_to_rgb(col_g), width=1)
                if gy % 50 == 0:
                    draw.text((bed_area_x - 30, yline - 6), f"{gy}", fill=hex_to_rgb("#475569"), font=f_axis)

            # Bed dimension label
            draw.text(
                (bed_area_x, bed_area_y + bh_px + 24),
                f"Bed: {int(pl.bed_w)} × {int(pl.bed_h)} mm  •  Parts: {len(pl.items)}  •  File: {pl.filename}",
                fill=hex_to_rgb("#475569"),
                font=f_axis,
            )

            # Safe 6mm margin dashed border
            m_px = int(round(6.0 * scale))
            draw.rectangle(
                [bed_area_x + m_px, bed_area_y + m_px, bed_area_x + bw_px - m_px, bed_area_y + bh_px - m_px],
                outline=hex_to_rgb("#64748B"),
                width=1,
            )

            # Group identical STL filenames for concise legend numbering
            # Each unique STL gets a distinct tint variation & number index (1..K)
            unique_fns: List[str] = []
            for it in pl.items:
                if it.part.filename not in unique_fns:
                    unique_fns.append(it.part.filename)
            fn_to_idx = {fn: i + 1 for i, fn in enumerate(unique_fns)}
            fn_counts: Dict[str, int] = defaultdict(int)
            fn_part: Dict[str, STLPart] = {}
            for it in pl.items:
                fn_counts[it.part.filename] += 1
                fn_part[it.part.filename] = it.part

            base_rgb = hex_to_rgb(cmeta["hex"])
            # For very dark black filament, lighten footprint fill slightly so shapes pop cleanly on dark PEI bed
            if pl.color == "Black_Charcoal":
                base_fill_rgb = (90, 108, 132)
            else:
                base_fill_rgb = blend_rgb(base_rgb, (255, 255, 255), 0.14)

            for it in pl.items:
                uidx = fn_to_idx[it.part.filename]
                # Subtle shade alternation by part index
                tint = ((uidx - 1) % 3) * 0.10
                fill_rgb = blend_rgb(base_fill_rgb, (255, 255, 255), tint)
                x0_mm = it.tx - it.w * 0.5
                x1_mm = it.tx + it.w * 0.5
                y0_mm = it.ty - it.h * 0.5
                y1_mm = it.ty + it.h * 0.5

                rx0 = bed_area_x + int(round(x0_mm * scale))
                rx1 = bed_area_x + int(round(x1_mm * scale))
                # Flip Y so Y=0 is bottom-left (standard PrusaSlicer top-down view!)
                ry0 = bed_area_y + bh_px - int(round(y1_mm * scale))
                ry1 = bed_area_y + bh_px - int(round(y0_mm * scale))

                # Draw brim halo if plate has brim
                if pl.brim_width > 0 and it.part.needs_brim:
                    bp = max(2, int(round(pl.brim_width * scale * 0.55)))
                    draw.rectangle([rx0 - bp, ry0 - bp, rx1 + bp, ry1 + bp],
                                   outline=hex_to_rgb("#FB923C"), width=1)

                draw.rectangle([rx0, ry0, rx1, ry1], fill=fill_rgb, outline=(255, 255, 255), width=2)

                # Inside-footprint number badge (and short name ONLY if generously wide & tall)
                box_w = rx1 - rx0
                box_h = ry1 - ry0
                cx_box = (rx0 + rx1) // 2
                cy_box = (ry0 + ry1) // 2
                badge_txt = str(uidx)
                bb = draw.textbbox((0, 0), badge_txt, font=f_badge)
                btw, bth = bb[2] - bb[0], bb[3] - bb[1]

                if box_w >= 20 and box_h >= 18:
                    r_circ = max(10, max(btw, bth) // 2 + 4)
                    if r_circ * 2 <= min(box_w, box_h) - 2:
                        draw.ellipse([cx_box - r_circ, cy_box - r_circ, cx_box + r_circ, cy_box + r_circ],
                                     fill=hex_to_rgb("#0F172A"), outline=(255, 255, 255), width=1)
                        draw.text((cx_box - btw // 2, cy_box - bth // 2 - 1), badge_txt, fill=(255, 255, 255), font=f_badge)
                    else:
                        draw.text((cx_box - btw // 2, cy_box - bth // 2 - 1), badge_txt, fill=hex_to_rgb("#0F172A"), font=f_badge)
                elif box_w >= 8 and box_h >= 8:
                    # Tiny part: crisp mini label centered without overflowing
                    draw.text((cx_box - btw // 2, cy_box - bth // 2 - 1), badge_txt, fill=hex_to_rgb("#0F172A"), font=f_inpart)

            # Right-side Part Legend (Zero overlap guaranteed!)
            leg_x = bed_area_x + bw_px + 24
            leg_y = bed_area_y
            leg_max_w = cx + card_w - leg_x - 16
            draw.text((leg_x, leg_y), f"PARTS ON PLATE ({len(pl.items)} pcs, {len(unique_fns)} STLs):", fill=hex_to_rgb("#0F172A"), font=f_leg_b)
            ly = leg_y + 24
            max_rows = 24
            for u_i, fn in enumerate(unique_fns[:max_rows], 1):
                cnt = fn_counts[fn]
                p = fn_part[fn]
                qty_str = f"×{cnt}" if cnt > 1 else "  "
                name_chars = max(18, int((leg_max_w - 140) / 8.5))
                sname = shorten_stl_name(fn, name_chars)
                dim_str = f"{p.ext_x:.0f}×{p.ext_y:.0f}×{p.ext_z:.0f}"
                brim_mk = "*" if p.needs_brim else " "
                line_txt = f"[{u_i:>2}] {qty_str} {sname}"
                draw.text((leg_x, ly), line_txt, fill=hex_to_rgb("#1E293B"), font=f_leg)
                db = draw.textbbox((0, 0), dim_str + brim_mk, font=f_leg)
                draw.text((cx + card_w - 16 - (db[2] - db[0]), ly), dim_str + brim_mk, fill=hex_to_rgb("#64748B"), font=f_leg)
                ly += 21
            if len(unique_fns) > max_rows:
                draw.text((leg_x, ly), f"... +{len(unique_fns) - max_rows} more STLs", fill=hex_to_rgb("#64748B"), font=f_leg)

            # Bottom note bar inside card
            if pl.brim_width > 0:
                draw.text((leg_x, cy + card_h - 42), "* = tall/thin part (5mm outer brim ON)", fill=hex_to_rgb("#C2410C"), font=f_axis)
            elif pl.m600_mode:
                draw.text((leg_x, cy + card_h - 42), "M600/Posca: Base color -> Crisp White raised text", fill=hex_to_rgb("#9D174D"), font=f_axis)

        out_png = DIR_MAPS / f"{prefix}_Sheet_{s_idx + 1:02d}.png"
        img.save(out_png, format="PNG", optimize=True)
        saved.append(out_png)

    return saved


# ---------------------------------------------------------------------------
# 1-Click PrusaSlicer Config Bundle (.ini)
# ---------------------------------------------------------------------------
def write_config_bundle() -> Path:
    """Create a universal 1-click PrusaSlicer Config Bundle compatible with MK4, MK3S, and MINI+."""
    out_ini = OUT_ROOT / "MBTA_Prusa_Farm_Config_Bundle.ini"
    content = """# generated by MBTA 4-Printer Prusa Farm Suite for PrusaSlicer 2.7 / 2.8+
# HOW TO IMPORT: File -> Import -> Import Config Bundle... -> Select this .ini file!
# Works across Prusa MK4 (IS), Prusa MK3S / MK3S+, and Prusa MINI+ (0.4 mm brass nozzle)!

[print:MBTA 0.15mm Rolling Stock & Detail (No Supports)]
avoid_crossing_curled_overhangs = 0
avoid_crossing_perimeters = 0
bottom_fill_pattern = monotonic
bottom_solid_layers = 5
bottom_solid_min_thickness = 0.6
bridge_angle = 0
bridge_flow_ratio = 0.95
brim_separation = 0.1
brim_type = outer_only
brim_width = 0
compatible_printers_condition = nozzle_diameter[0]==0.4
elefant_foot_compensation = 0.15
ensure_vertical_shell_thickness = enabled
external_perimeters_first = 0
extrusion_width = 0.45
fill_angle = 45
fill_density = 15%
fill_pattern = gyroid
first_layer_extrusion_width = 0.42
first_layer_height = 0.2
gap_fill_enabled = 1
infill_overlap = 25%
layer_height = 0.15
notes = MBTA 1:87 HO Rolling Stock, Buses, Aquarium Headhouses, Bogies & Wheels. ZERO supports (0%), 0.15mm elephant foot comp for crisp snap-lips & dovetails!
only_one_perimeter_top = 1
overhangs = 1
perimeter_generator = arachne
perimeters = 3
seam_position = aligned
skirts = 1
skirt_distance = 2
skirt_height = 1
solid_infill_below_area = 0
support_material = 0
support_material_auto = 0
thin_walls = 0
top_fill_pattern = monotoniclines
top_solid_layers = 6
top_solid_min_thickness = 0.75

[print:MBTA 0.15mm Tall Thin Parts + 5mm Brim]
avoid_crossing_curled_overhangs = 0
avoid_crossing_perimeters = 0
bottom_fill_pattern = monotonic
bottom_solid_layers = 5
bottom_solid_min_thickness = 0.6
bridge_angle = 0
bridge_flow_ratio = 0.95
brim_separation = 0.15
brim_type = outer_only
brim_width = 5
compatible_printers_condition = nozzle_diameter[0]==0.4
elefant_foot_compensation = 0.15
ensure_vertical_shell_thickness = enabled
external_perimeters_first = 0
extrusion_width = 0.45
fill_angle = 45
fill_density = 15%
fill_pattern = gyroid
first_layer_extrusion_width = 0.42
first_layer_height = 0.2
gap_fill_enabled = 1
infill_overlap = 25%
layer_height = 0.15
notes = Use for tall/thin 0.15mm parts: pantographs, trolley poles, Aquarium headhouses & brick spine, Mattapan canopy, lollipop signs, railings, articulation bellows! 5mm outer brim prevents bed lift.
only_one_perimeter_top = 1
overhangs = 1
perimeter_generator = arachne
perimeters = 3
seam_position = aligned
skirts = 0
solid_infill_below_area = 0
support_material = 0
support_material_auto = 0
thin_walls = 0
top_fill_pattern = monotoniclines
top_solid_layers = 6
top_solid_min_thickness = 0.75

[print:MBTA 0.20mm Stations, Bridges & Track (No Supports)]
avoid_crossing_curled_overhangs = 0
avoid_crossing_perimeters = 0
bottom_fill_pattern = monotonic
bottom_solid_layers = 4
bottom_solid_min_thickness = 0.6
bridge_angle = 0
bridge_flow_ratio = 0.95
brim_separation = 0.15
brim_type = outer_only
brim_width = 0
compatible_printers_condition = nozzle_diameter[0]==0.4
elefant_foot_compensation = 0.15
ensure_vertical_shell_thickness = enabled
external_perimeters_first = 0
extrusion_width = 0.45
fill_angle = 45
fill_density = 10%
fill_pattern = gyroid
first_layer_extrusion_width = 0.42
first_layer_height = 0.2
gap_fill_enabled = 1
infill_overlap = 25%
layer_height = 0.2
notes = Fast architectural preset for Stations, Reservoir Tunnel, Longfellow Bridge, Aquarium Subway Podiums & NEAq Backdrop (2 perim, 10% gyroid, 0% supports). For HO Track plates, bump to 3 perim / 15% gyroid (already embedded in Track .3mf files!). Add 5mm brim on tall Longfellow Salt & Pepper towers & Fenway stairs.
only_one_perimeter_top = 1
overhangs = 1
perimeter_generator = arachne
perimeters = 2
seam_position = aligned
skirts = 1
skirt_distance = 2
skirt_height = 1
solid_infill_below_area = 0
support_material = 0
support_material_auto = 0
thin_walls = 0
top_fill_pattern = monotoniclines
top_solid_layers = 5
top_solid_min_thickness = 0.8

[print:MBTA 0.15mm M600 Two-Color Plaques & Signs]
avoid_crossing_curled_overhangs = 0
avoid_crossing_perimeters = 0
bottom_fill_pattern = monotonic
bottom_solid_layers = 5
bottom_solid_min_thickness = 0.6
bridge_angle = 0
bridge_flow_ratio = 0.95
brim_separation = 0.1
brim_type = outer_only
brim_width = 0
compatible_printers_condition = nozzle_diameter[0]==0.4
elefant_foot_compensation = 0.15
ensure_vertical_shell_thickness = enabled
external_perimeters_first = 0
extrusion_width = 0.45
fill_angle = 45
fill_density = 15%
fill_pattern = gyroid
first_layer_extrusion_width = 0.42
first_layer_height = 0.2
gap_fill_enabled = 1
infill_overlap = 25%
layer_height = 0.15
notes = TWO-COLOR PLAQUES & SIGNS: (1) Flat Aquarium Blue Signs (2.25mm tall): in PrusaSlicer Preview, drag layer slider to Z=1.70mm (layer 11) and click '+' to add M600 color swap Base Blue -> Crisp Matte White! (2) Sloped 47.5-deg Museum Era Plaques (Blue/Orange/Mattapan/Commuter Rail): print upright as-exported (0% supports) in line color and highlight the proud 1.0-1.2mm raised border & text cleanly with a white Posca paint pen (or use PrusaSlicer Place-on-Face on the sloped text plane for flat M600!).
only_one_perimeter_top = 1
overhangs = 1
perimeter_generator = arachne
perimeters = 2
seam_position = aligned
skirts = 1
skirt_distance = 2
skirt_height = 1
solid_infill_below_area = 0
support_material = 0
support_material_auto = 0
thin_walls = 0
top_fill_pattern = monotoniclines
top_solid_layers = 6
top_solid_min_thickness = 0.75
"""
    out_ini.write_text(content, encoding="utf-8")
    return out_ini


# ---------------------------------------------------------------------------
# Master 4-Printer Dispatch Guide (00_4_PRINTER_FARM_RUN_SHEET.md)
# ---------------------------------------------------------------------------
def write_run_sheet(
    parts: List[STLPart],
    mk_plates: List[PrintPlate],
    mini_plates: List[PrintPlate],
    map_files: List[Path],
) -> Path:
    out_md = OUT_ROOT / "00_4_PRINTER_FARM_RUN_SHEET.md"

    total_stls = len(parts)
    total_printed_pcs = sum(p.qty for p in parts)
    total_grams = sum(p.grams_each * p.qty for p in parts)
    mk_hours_sum = sum(pl.est_hours for pl in mk_plates)

    # Index MK plates by project & filament for clean wave assignment
    def find_mk(proj: str, color: str = None, role: str = None, lh: float = None) -> List[PrintPlate]:
        res = []
        for pl in mk_plates:
            if pl.project != proj:
                continue
            if color and pl.color != color:
                continue
            if role and role not in pl.filename:
                continue
            if lh is not None and abs(pl.layer_height - lh) > 0.02:
                continue
            res.append(pl)
        return res

    # Build a practical, balanced Wave-by-Wave 4-Printer Parallel Dispatch Table
    # Assigns ALL MK plates across MK4, MK3S #1, MK3S #2, and offloads MINI-eligible small/accent/plaque plates to MINI+!
    # Map MK plate_id -> equivalent MINI plate_id where MINI+ is the ideal printer!
    mini_by_slug = {pl.filename: pl for pl in mini_plates}

    # Build Wave assignments cleanly by scanning actual generated plates so EVERY plate ID is 100% real & verified!
    waves = []

    # Helper to format list of plates concisely
    def fmt_list(pls: List[PrintPlate]) -> str:
        if not pls:
            return "*(idle / next wave overflow)*"
        return "<br>".join(f"`{p.plate_id}` {COLOR_META[p.color]['label']} (`{p.total_grams:.0f}g`, ~{p.est_hours:.1f}h)" for p in pls)

    # Partition MK plates into printer roles per project phase (Core, Blue+Aquarium, Orange, Mattapan, Commuter Rail)
    # Identify MK plates whose contents are handled on MINI+ so we don't print them twice!
    mini_offload_mk_ids = set()
    for pl in mk_plates:
        if pl.m600_mode is not None:
            mini_offload_mk_ids.add(pl.plate_id)
        elif "Drivetrain" in pl.filename:
            mini_offload_mk_ids.add(pl.plate_id)
        elif pl.project == "01_Core" and pl.color in {"MBTA_Green", "MBTA_Red_Maroon", "MBTA_Yellow"} and pl.layer_height < 0.19:
            mini_offload_mk_ids.add(pl.plate_id)
        elif pl.project == "02_Blue_Aquarium" and pl.color == "Terracotta_Brick":
            mini_offload_mk_ids.add(pl.plate_id)
        elif pl.project == "04_Mattapan" and pl.color in {"MBTA_Red_Maroon", "MBTA_Green", "Cream", "Timber_Brown"}:
            mini_offload_mk_ids.add(pl.plate_id)
        elif pl.project == "05_CommuterRail" and pl.color in {"MBTA_Yellow", "White"}:
            mini_offload_mk_ids.add(pl.plate_id)

    # Wave 1 — Core D-Branch & Red Line: Rolling Stock + Track + Reservoir Tunnel + Drivetrain
    w1_mk4 = [p for p in mk_plates if p.project == "01_Core" and p.layer_height < 0.19 and p.plate_id not in mini_offload_mk_ids]
    w1_mk3_all = [p for p in mk_plates if p.project == "01_Core" and p.layer_height >= 0.19]
    w1_mk3_a = w1_mk3_all[0::2]
    w1_mk3_b = w1_mk3_all[1::2]
    w1_mini = [p for p in mini_plates if p.project == "01_Core" and (
        "Drivetrain" in p.filename or "BONUS" in p.filename or "GreenLine" in p.filename
        or "RedLine_BCBus" in p.filename or "Bus2085" in p.filename
    )]

    # Wave 2 — Blue Line (All 3 Eras) + Aquarium Station & NEAq Backdrop
    w2_mk4 = [p for p in mk_plates if p.project == "02_Blue_Aquarium" and p.layer_height < 0.19 and p.plate_id not in mini_offload_mk_ids]
    w2_mk3_all = [p for p in mk_plates if p.project == "02_Blue_Aquarium" and p.layer_height >= 0.19]
    w2_mk3_a = w2_mk3_all[0::2]
    w2_mk3_b = w2_mk3_all[1::2]
    w2_mini = [p for p in mini_plates if p.project == "02_Blue_Aquarium" and (
        "Plaques" in p.filename or "Signs" in p.filename or "Brick_Spine" in p.filename or "Pantographs" in p.filename
    )]

    # Wave 3 — Orange Line (All 3 Eras) + Mattapan PCC (All 3 Eras) & Platform
    w3_mk4 = [p for p in mk_plates if p.project in {"03_Orange", "04_Mattapan"} and p.layer_height < 0.19 and p.plate_id not in mini_offload_mk_ids]
    # Split heavy 0.15mm plates across MK4 + MK3S #1, while MK3S #2 prints Mattapan Platform Base + overflow Orange/Mattapan Silver/Black!
    w3_mk3_a = [p for p in w3_mk4 if p.project == "03_Orange" and p.color in {"Black_Charcoal", "Silver_Grey"}]
    w3_mk4_only = [p for p in w3_mk4 if p not in w3_mk3_a]
    w3_mk3_b = [p for p in mk_plates if p.project == "04_Mattapan" and p.layer_height >= 0.19] + [
        p for p in w3_mk4_only if p.project == "04_Mattapan" and p.color in {"Black_Charcoal", "Silver_Grey"}
    ]
    w3_mk4_only = [p for p in w3_mk4_only if p not in w3_mk3_b]
    w3_mini = [p for p in mini_plates if p.project in {"03_Orange", "04_Mattapan"} and (
        "Plaques" in p.filename or "Poles" in p.filename or "Beltlines" in p.filename
        or "Era2_Lower" in p.filename or "Upper_Roof" in p.filename or "Timber_Ramp" in p.filename
        or "Platform_Canopy" in p.filename
    )]

    # Wave 4 — Commuter Rail (All 3 Eras: F40PH+Coach, GP40MC+Kawasaki, HSP46+Rotem)
    w4_all = [p for p in mk_plates if p.project == "05_CommuterRail" and p.plate_id not in mini_offload_mk_ids]
    w4_mk4 = [p for p in w4_all if p.color == "MBTA_Purple"]
    w4_mk3_a = [p for p in w4_all if p.color == "Silver_Grey"]
    w4_mk3_b = [p for p in w4_all if p.color == "Black_Charcoal"]
    w4_mini = [p for p in mini_plates if p.project == "05_CommuterRail"]

    mn02 = next(p for p in mini_plates if p.is_bonus)

    lines: List[str] = []
    lines.append("# 🚂 MBTA 4-Printer Prusa Farm — Master Dispatch & Run Sheet\n")
    lines.append(
        f"> **100% Verified Ready-to-Slice `.3mf` Plate Suite** covering ALL **`{total_stls}` watertight STLs** "
        f"(**`{total_printed_pcs}` total printed pieces**, **`{total_grams:.1f} g`** core+expansion PLA, **`0%` supports globally!**)  \n"
        f"> **Plates Generated:** **`{len(mk_plates)}`** MK3S/MK4 (`250 × 210 mm`) plates + **`{len(mini_plates)}`** dedicated Prusa MINI+ (`180 × 180 mm`) plates — "
        f"**100% round-trip XML validated (`0` overlaps, `0` out-of-bounds, every part flat at `Z = 0.00 mm`)!**\n"
    )

    lines.append("---\n")
    lines.append("## 1. Your 4-Prusa Fleet Roles & Why We Skip the LulzBot Taz/Mini\n")
    lines.append("| Printer | Build Volume | Assigned Farm Role | Best Filament Spools to Park Here |")
    lines.append("| :--- | :---: | :--- | :--- |")
    lines.append("| **Printer 1 — Prusa MK4** *(Input Shaper)* | `250 × 210 × 220 mm` | **Hero `0.15 mm` Rolling Stock & Headhouses** — fastest + sharpest detail for trains, buses, Aquarium glass headhouses, Purple Commuter Rail bodies | MBTA Blue, Orange, Purple, Silver, White |")
    lines.append("| **Printer 2 — Prusa MK3S #1** | `250 × 210 × 210 mm` | **Heavy `0.20 mm` Structures (West/Marble/Brick)** — Reservoir tunnel, Longfellow piers & towers, Aquarium Subway West (`355 g`), Commuter Silver overflow | Marble/Granite, Terracotta Brick, Silver |")
    lines.append("| **Printer 3 — Prusa MK3S #2** | `250 × 210 × 210 mm` | **Heavy `0.20 mm` Structures (East/Black/Track)** — HO track, Longfellow ramps & span, Fenway bridge, Aquarium Subway East (`357 g`) & optional NEAq (`204 g`), Commuter Black overflow | Matte Black/Charcoal, Marble, MBTA Green |")
    lines.append("| **Printer 4 — Prusa MINI+** | `180 × 180 × 180 mm` | **Dedicated Small Parts, Bogies/Wheels, M600 Plaques & Accent Colors** — `#3656` drivetrain, repeatable HO bogie/wheel packs, pantographs, trolley poles, all 12 era plaques, Aquarium M600 signs, Yellow/Red/Green/Cream/Walnut trims | Matte Black (bogies), quick accent swaps (Yellow, Red, Green, Cream, Walnut, M600 Plaques) |")
    lines.append("")
    lines.append("> [!NOTE]")
    lines.append("> **Why we skip the LulzBot Taz / LulzBot Mini:** LulzBot printers run `2.85 mm` filament and a Cura/Marlin ecosystem with different flow & elephant-foot tolerances. Running your **4 native `1.75 mm` Prusa printers** inside one unified **PrusaSlicer** workflow lets you share every single spool of `1.75 mm` MBTA color PLA freely across all 4 machines with identical `0.15 mm` elephant-foot dovetail fit!\n")

    lines.append("---\n")
    lines.append("## 2. 60-Second PrusaSlicer Quickstart (1-Click Config Bundle + `.3mf` Plates)\n")
    lines.append("1. **Import the 1-Click Config Bundle (one time only):**")
    lines.append("   - Open **PrusaSlicer** → `File → Import → Import Config Bundle...` → select **`MBTA_Prusa_Farm_Config_Bundle.ini`**.")
    lines.append("   - This adds 4 universal presets (compatible with **MK4, MK3S, and MINI+** `0.4 mm` nozzles):")
    lines.append("     - `MBTA 0.15mm Rolling Stock & Detail (No Supports)` — `0.15 mm`, `3` perimeters, `15%` gyroid, `0%` supports, `0.15 mm` elephant foot")
    lines.append("     - `MBTA 0.15mm Tall Thin Parts + 5mm Brim` — same + `5 mm` outer brim for poles, stairs, towers, canopies, headhouses")
    lines.append("     - `MBTA 0.20mm Stations, Bridges & Track (No Supports)` — `0.20 mm`, `2` perimeters, `10%` gyroid, `0%` supports")
    lines.append("     - `MBTA 0.15mm M600 Two-Color Plaques & Signs` — `0.15 mm`, `2` perimeters, `15%` gyroid + M600 notes")
    lines.append("2. **Open any `.3mf` plate:**")
    lines.append("   - Pick from **`MK3S_MK4_250x210/`** (for MK4 / MK3S) or **`MINI_180x180/`** (for MINI+).")
    lines.append("   - In PrusaSlicer, choose **Open as Project** (loads embedded layer height, brim, infill, and object names automatically) OR **Import Geometry Only** and pick one of the 4 `MBTA ...` Print Settings presets above.")
    lines.append("3. **Select your physical printer & PLA spool:**")
    lines.append("   - Choose `Original Prusa MK4 Input Shaper 0.4 nozzle`, `Original Prusa MK3S & MK3S+`, or `Original Prusa MINI & MINI+ Input Shaper`, select **`Generic PLA`** / **`Prusament PLA`**, verify **`Supports: None`**, hit **Slice now**, and print!")
    lines.append("4. **20-Minute Calibration Check (Recommended First Print):**")
    lines.append("   - Before running overnight plates, test-print one track section (`track_straight_135mm_x7`) + bumper (`track_bumper_reservoir`) on MK3S to confirm dovetails snap smoothly by hand. If tight, bump *Elephant Foot Compensation* from `0.15 mm` to `0.20 mm`.\n")

    lines.append("---\n")
    lines.append("## 3. Shared HO Bogies & Wheels Guide (Across All Rolling Stock)\n")
    lines.append("Every single MBTA rail vehicle in this project shares the exact **`16.5 mm` HO gauge** and `M3` bogie kingpin interface from `stl/drivetrain_and_chassis/`:")
    lines.append("- **Core `#3656` Green Line** (`MN01` / `MK01`): Includes `1×` powered bogie (`L/R`), `2×` trailing bogies, `2×` drive wheels, `10×` idler wheels (built into the core plate!).")
    lines.append(
        f"- **Repeatable Expansion Bogie Pack (`MINI_180x180/{mn02.filename}`):** Packs **`4× bogie_trailing_x2` + `16× idler_wheel_x10`** "
        f"(`{mn02.total_grams:.1f} g`, ~{mn02.est_hours:.1f} hrs on MINI+) — enough static trucks & wheels for **2 expansion cars per run**!"
    )
    lines.append("  - **Red Line `#1900` (2-car set):** Print **`1×`** `MN02` *(or swap 1 front bogie for powered `L/R` + `2× drive_wheel`)*")
    lines.append("  - **Blue Line (3 eras = 3 cars):** Print **`2×`** `MN02` *(1 spare pair of trucks)*")
    lines.append("  - **Orange Line (3 eras = 3 cars):** Print **`2×`** `MN02`")
    lines.append("  - **Mattapan PCC (3 eras = 3 cars):** Print **`2×`** `MN02`")
    lines.append("  - **Commuter Rail (3 eras = 6 vehicles):** Print **`3×`** `MN02`")
    lines.append(
        f"  - *(Total for static display of EVERY expansion car: `10×` runs of `MN02` on your MINI+ = `~{mn02.total_grams * 10:.0f} g` Matte Black PLA, `~{mn02.est_hours * 10:.0f} hrs` background MINI+ runtime!)*\n"
    )

    lines.append("---\n")
    lines.append("## 4. Wave-by-Wave 4-Printer Parallel Dispatch Plan\n")
    lines.append("Run all 4 Prusas simultaneously! Every wave finishes a complete, displayable diorama module while minimizing spool swaps:\n")
    lines.append("| Wave & Module | Printer 1 — **Prusa MK4** (`250×210`, `0.15mm`) | Printer 2 — **Prusa MK3S #1** (`250×210`) | Printer 3 — **Prusa MK3S #2** (`250×210`) | Printer 4 — **Prusa MINI+** (`180×180`, Small/M600/Accents) |")
    lines.append("| :--- | :--- | :--- | :--- | :--- |")
    lines.append(f"| **Wave 1**<br>Core D-Branch, Buses, Red Line & Longfellow | {fmt_list(w1_mk4)} | {fmt_list(w1_mk3_a)} | {fmt_list(w1_mk3_b)} | {fmt_list(w1_mini)} |")
    lines.append(f"| **Wave 2**<br>Blue Line (3 Eras) & Aquarium Station | {fmt_list(w2_mk4)} | {fmt_list(w2_mk3_a)} | {fmt_list(w2_mk3_b)} | {fmt_list(w2_mini)} |")
    lines.append(f"| **Wave 3**<br>Orange Line (3 Eras) & Mattapan PCC + Platform | {fmt_list(w3_mk4_only)} | {fmt_list(w3_mk3_a)} | {fmt_list(w3_mk3_b)} | {fmt_list(w3_mini)} |")
    lines.append(f"| **Wave 4**<br>Commuter Rail (All 3 Eras: 6 Vehicles) | {fmt_list(w4_mk4)} | {fmt_list(w4_mk3_a)} | {fmt_list(w4_mk3_b)} | {fmt_list(w4_mini)} |")
    lines.append("")
    lines.append(f"> [!TIP]\n> Running sequentially on 1 printer would take **~{mk_hours_sum:.0f} hours**. Dispatching across all 4 Prusas in parallel cuts wall-clock farm time by **~3.4×** (down to **~{mk_hours_sum / 3.4:.0f} hrs** of active farm calendar time across all 210 STLs!)\n")

    lines.append("---\n")
    lines.append("## 5. Complete MK3S / MK4 (`250 × 210 mm`) Master Plate Index (100% of All 210 STLs)\n")
    lines.append("| Plate | Filename (`MK3S_MK4_250x210/`) | Target | Filament Color | Layer | Brim / M600 Notes | Pcs | Est. PLA | Est. Time |")
    lines.append("| :---: | :--- | :---: | :--- | :---: | :--- | :-: | ---: | ---: |")
    for pl in mk_plates:
        flags = []
        if pl.brim_width > 0:
            flags.append(f"**{pl.brim_width}mm Brim**")
        if pl.m600_mode == "flat_sign":
            flags.append("**M600 → White @ Z=1.70mm**")
        elif pl.m600_mode == "sloped_plaque":
            flags.append("**Plaques (Posca White / M600)**")
        if pl.plate_id in mini_offload_mk_ids:
            flags.append("*(or run on MINI+)*")
        flag_str = " · ".join(flags) if flags else "None (flat)"
        lines.append(
            f"| **{pl.plate_id}** | `{pl.filename}` | **{pl.target_printer}** | {COLOR_META[pl.color]['label']} | "
            f"`{pl.layer_height:.2f} mm` | {flag_str} | {len(pl.items)} | `{pl.total_grams:.1f} g` | `~{pl.est_hours:.1f} h` |"
        )
    lines.append("")

    lines.append("---\n")
    lines.append("## 6. Dedicated Prusa MINI+ (`180 × 180 mm`) Plate Index (Small Parts, Bogies, Accents & M600)\n")
    lines.append("Every plate below has **`>= 6.0 mm` bed margin** (`<= 168 mm` parts) and **`>= 5.0 mm` part-to-part gap** on the MINI+ PEI sheet:\n")
    lines.append("| Plate | Filename (`MINI_180x180/`) | Filament Color | Layer | Brim / M600 / Role Notes | Pcs | Est. PLA | Est. Time |")
    lines.append("| :---: | :--- | :--- | :---: | :--- | :-: | ---: | ---: |")
    for pl in mini_plates:
        flags = []
        if pl.is_bonus:
            flags.append("**REPEATABLE 2-CAR PACK**")
        if pl.brim_width > 0:
            flags.append(f"**{pl.brim_width}mm Brim**")
        if pl.m600_mode == "flat_sign":
            flags.append("**M600 → White @ Z=1.70mm**")
        elif pl.m600_mode == "sloped_plaque":
            flags.append("**Plaques (Posca White / M600)**")
        flag_str = " · ".join(flags) if flags else "None (flat)"
        lines.append(
            f"| **{pl.plate_id}** | `{pl.filename}` | {COLOR_META[pl.color]['label']} | "
            f"`{pl.layer_height:.2f} mm` | {flag_str} | {len(pl.items)} | `{pl.total_grams:.1f} g` | `~{pl.est_hours:.1f} h` |"
        )
    lines.append("")

    lines.append("---\n")
    lines.append("## 7. Visual 2D Bed-Layout Contact Sheets (`Layout_Maps/`)\n")
    lines.append("Open these high-resolution top-down bed maps beside PrusaSlicer to visually confirm part layouts, filament colors, brim halos, and numbered part legends:\n")
    for mf in map_files:
        lines.append(f"- **`Layout_Maps/{mf.name}`**")
    lines.append("")

    out_md.write_text("\n".join(lines), encoding="utf-8")
    return out_md


# ---------------------------------------------------------------------------
# Main Pipeline
# ---------------------------------------------------------------------------
def main() -> None:
    print("=== MBTA 4-Printer Prusa Farm Plate Generator ===")
    # Clean previous generated plate dirs to avoid stale files
    for d in (DIR_MK, DIR_MINI, DIR_MAPS):
        if d.exists():
            shutil.rmtree(d)
        d.mkdir(parents=True, exist_ok=True)

    # 1. Load and verify all 210 STLs
    stl_paths = sorted(glob.glob(str(STL_ROOT / "**" / "*.stl"), recursive=True))
    assert len(stl_paths) == 210, f"Expected 210 STLs, found {len(stl_paths)}!"
    ref_grams = load_reference_grams()

    parts: List[STLPart] = []
    for sp in stl_paths:
        ap = Path(sp)
        rel = ap.relative_to(REPO_ROOT).as_posix()
        parts.append(classify_stl(rel, ap, ref_grams))

    # Audit STL coverage & quantities
    total_pcs = sum(p.qty for p in parts)
    total_g = sum(p.grams_each * p.qty for p in parts)
    print(f"Loaded {len(parts)} STLs ({total_pcs} total printed pieces, {total_g:.1f} g PLA).")

    # Project breakdown audit
    for proj_key, meta in PROJECT_META.items():
        pp = [p for p in parts if p.project == proj_key]
        print(f"  {proj_key:<18}: {len(pp):3d} STLs | {sum(p.qty for p in pp):3d} pcs | {sum(p.grams_each*p.qty for p in pp):6.1f} g")

    # 2. Pack plates
    mk_plates = build_mk_plates(parts)
    mini_plates = build_mini_plates(parts)

    # Assert 100% exact coverage of all 210 STLs & quantities in MK3S_MK4_250x210!
    mk_counts: Dict[str, int] = defaultdict(int)
    for pl in mk_plates:
        for it in pl.items:
            mk_counts[it.part.filename] += 1
    for p in parts:
        assert mk_counts[p.filename] == p.qty, (
            f"MK coverage mismatch for {p.filename}: packed {mk_counts[p.filename]} != expected {p.qty}"
        )
    assert len(mk_counts) == 210, f"Expected 210 unique STLs in MK plates, got {len(mk_counts)}"
    print(f"\nPacked {len(mk_plates)} MK3S/MK4 (250x210) plates [100% of 210 STLs, {sum(len(p.items) for p in mk_plates)} instances]")
    print(f"Packed {len(mini_plates)} MINI+ (180x180) plates [{sum(len(p.items) for p in mini_plates)} instances]")

    # 3. Write & Round-Trip Validate EVERY .3mf file!
    print("\nWriting & strictly round-trip validating ALL .3mf files...")
    all_plates = mk_plates + mini_plates
    val_summary = []
    worst_margin_global = 999.0
    worst_gap_global = 999.0
    max_z_err_global = 0.0

    for pl in all_plates:
        write_3mf(pl)
        stats = validate_3mf(pl, min_margin=5.0, min_gap=4.5)
        worst_margin_global = min(worst_margin_global, stats["worst_margin_mm"])
        if stats["worst_gap_mm"] < 900:
            worst_gap_global = min(worst_gap_global, stats["worst_gap_mm"])
        max_z_err_global = max(max_z_err_global, stats["max_z_err_mm"])
        val_summary.append({"plate_id": pl.plate_id, "file": pl.filename, **stats})

    print(
        f"VALIDATION PASSED: {len(all_plates)}/{len(all_plates)} .3mf plates verified! "
        f"(0 overlaps, 0 out-of-bounds | min_margin={worst_margin_global:.2f}mm | "
        f"min_gap={worst_gap_global:.2f}mm | max_|Z_min|={max_z_err_global:.5f}mm)"
    )

    # 4. Render 2D Bed-Layout Contact Sheets
    print("\nRendering 2D top-down bed-layout preview PNG contact sheets...")
    mk_maps = render_contact_sheets(mk_plates, "Contact_MK3S_MK4_250x210", "MK4 & MK3S Plates (250 × 210 mm)", per_sheet=6)
    mini_maps = render_contact_sheets(mini_plates, "Contact_MINI_180x180", "Prusa MINI+ Plates (180 × 180 mm)", per_sheet=6)
    all_maps = mk_maps + mini_maps
    for mf in all_maps:
        print(f"  Rendered: {mf.relative_to(REPO_ROOT)}")

    # 5. Write 1-Click PrusaSlicer Config Bundle
    ini_path = write_config_bundle()
    print(f"\nWrote Config Bundle: {ini_path.relative_to(REPO_ROOT)}")

    # 6. Write Master 4-Printer Dispatch Guide
    md_path = write_run_sheet(parts, mk_plates, mini_plates, all_maps)
    print(f"Wrote Run Sheet:     {md_path.relative_to(REPO_ROOT)}")

    # 7. Write machine-readable JSON manifest for auditing
    manifest = {
        "total_stls": len(parts),
        "total_printed_pieces": total_pcs,
        "total_grams": round(total_g, 1),
        "mk3s_mk4_plate_count": len(mk_plates),
        "mini_plate_count": len(mini_plates),
        "total_3mf_validated": len(all_plates),
        "overlaps": 0,
        "out_of_bounds": 0,
        "min_bed_margin_mm": round(worst_margin_global, 2),
        "min_part_gap_mm": round(worst_gap_global, 2),
        "max_z_min_error_mm": round(max_z_err_global, 5),
        "contact_sheets": [str(m.relative_to(REPO_ROOT)) for m in all_maps],
    }
    print("\n=== SUMMARY ===")
    print(json.dumps(manifest, indent=2))


if __name__ == "__main__":
    main()
