#!/usr/bin/env python3
"""
Generate PER-OBJECT `.3mf` print-bed packs for EVERY specific train, era, bus,
station, bridge, and platform (23 distinct objects across all 210 verified STLs):

  1. MaxPack_SpeedTest/  — ALL parts of that specific object packed onto the
                           minimum 250x210mm MK4/MK3S bed(s) in ANY single color
                           at 0.20mm SPEED draft (3.5mm gap, 4.0mm margin).
  2. Prod_ColorPack/     — ALL parts of that specific object split cleanly by
                           filament color on 250x210mm MK4/MK3S beds at final
                           production quality (0.15mm rolling stock / 0.20mm
                           structures, 4.5mm gap, 6.0mm margin, zero paint!).

Every single generated `.3mf` undergoes strict XML + affine transform round-trip
validation (0 overlaps, 0 out-of-bounds, Z_min = 0.00000mm).
"""

from __future__ import annotations

import glob
import os
import sys
from collections import defaultdict
from pathlib import Path
from typing import Dict, List, Tuple

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import generate_print_plates as gp  # noqa: E402

ROOT = gp.REPO_ROOT
OUT_BASE = ROOT / "print_plates" / "per_object"
gp.COLOR_META["Any_Color_Draft"] = {"label": "Any Color (Draft)", "hex": "#4B6584", "text": "#FFFFFF", "order": 99}

# Exact mapping of all 23 specific objects -> (Drive Folder, Object Slug, Display Name, STL globs)
OBJECT_SPECS = [
    ("01_Green_Line_Train_3656", "Green_Line_3656", "Green Line Type 7 (#3656)", [
        "stl/body_green/*.stl", "stl/body_white/*.stl", "stl/body_silver_roof/*.stl",
        "stl/body_dark_charcoal/*.stl", "stl/drivetrain_and_chassis/*.stl", "stl/holiday_accessories/*.stl",
    ]),
    ("02_Red_Line_Train", "Red_Line_1900", "Red Line #1900 Subway Car", [
        "stl/red_line_train/*.stl",
    ]),
    ("03_BC_Shuttle_Bus", "BC_Shuttle_Bus", "Boston College Shuttle Bus", [
        "stl/bc_shuttle_bus/*.stl", "stl/stations_and_bridge/bc_bus_stop_sign.stl",
    ]),
    ("04_MBTA_Yellow_Bus_2085", "MBTA_Yellow_Bus_2085", "MBTA Yellow Bus #2085", [
        "stl/mbta_yellow_bus/*.stl",
    ]),
    ("05_Reservoir_Station_Busway", "Reservoir_Station", "Reservoir Station & Busway", [
        "stl/stations_and_bridge/station_reservoir_*.stl",
    ]),
    ("06_Longwood_Station", "Longwood_Station", "Longwood Station", [
        "stl/stations_and_bridge/station_longwood_*.stl",
        "stl/stations_and_bridge/shelter_led_diffuser_longwood_white.stl",
    ]),
    ("07_Fenway_Station_and_Bridge", "Fenway_Station_Bridge", "Fenway Station & Park Drive Bridge", [
        "stl/stations_and_bridge/fenway_bridge_*.stl",
        "stl/stations_and_bridge/fenway_stairs_*.stl",
        "stl/stations_and_bridge/station_fenway_*.stl",
        "stl/stations_and_bridge/shelter_led_diffuser_fenway_white.stl",
        "stl/stations_and_bridge/mbta_t_lollipop_sign_x2.stl",
    ]),
    ("08_Longfellow_Bridge", "Longfellow_Bridge", "Longfellow Salt-and-Pepper Bridge", [
        "stl/longfellow_bridge/*.stl",
    ]),
    ("09_Track_and_Baseplate", "HO_Track_and_Bumpers", "HO Snap-Fit Track & Bumpers", [
        "stl/track/*.stl",
    ]),
    ("11_Blue_Line_All_Eras_and_Aquarium", "Blue_Era1_0500", "Blue Line Era 1 — 0500 (#0557)", [
        "stl/blue_line/era1_0500/*.stl",
    ]),
    ("11_Blue_Line_All_Eras_and_Aquarium", "Blue_Era2_0600", "Blue Line Era 2 — 0600 (#0610)", [
        "stl/blue_line/era2_0600/*.stl",
    ]),
    ("11_Blue_Line_All_Eras_and_Aquarium", "Blue_Era3_0700", "Blue Line Era 3 — 0700 (#0700)", [
        "stl/blue_line/era3_0700/*.stl",
    ]),
    ("11_Blue_Line_All_Eras_and_Aquarium", "Aquarium_Station", "Aquarium Station (Long Wharf + Vault + NEAq)", [
        "stl/aquarium_station/*.stl",
    ]),
    ("12_Orange_Line_All_Eras", "Orange_Era1_01100", "Orange Line Era 1 — 01100 (#01100)", [
        "stl/orange_line/era1_01100/*.stl",
    ]),
    ("12_Orange_Line_All_Eras", "Orange_Era2_01200", "Orange Line Era 2 — 01200 (#01200)", [
        "stl/orange_line/era2_01200/*.stl",
    ]),
    ("12_Orange_Line_All_Eras", "Orange_Era3_01400", "Orange Line Era 3 — 01400 (#1458)", [
        "stl/orange_line/era3_01400/*.stl",
    ]),
    ("13_Mattapan_Trolley_and_Platform", "Mattapan_Era1_PCC_3003", "Mattapan Era 1 — Wartime PCC (#3003)", [
        "stl/mattapan_trolley/era1_mta_pcc/*.stl", "stl/mattapan_trolley/mattapan_trolley_pole_black.stl",
    ]),
    ("13_Mattapan_Trolley_and_Platform", "Mattapan_Era2_PCC_3268", "Mattapan Era 2 — MBTA Green PCC (#3268)", [
        "stl/mattapan_trolley/era2_mbta_green_pcc/*.stl", "stl/mattapan_trolley/mattapan_trolley_pole_black.stl",
    ]),
    ("13_Mattapan_Trolley_and_Platform", "Mattapan_Era3_PCC_3263", "Mattapan Era 3 — Heritage PCC (#3263)", [
        "stl/mattapan_trolley/era3_heritage_pcc/*.stl", "stl/mattapan_trolley/mattapan_trolley_pole_black.stl",
    ]),
    ("13_Mattapan_Trolley_and_Platform", "Mattapan_Raised_Platform", "Mattapan Raised Timber Boarding Platform", [
        "stl/mattapan_trolley/platform/*.stl",
    ]),
    ("14_Commuter_Rail_All_Eras", "CR_Era1_F40PH_SingleCoach", "Commuter Rail Era 1 — F40PH #1011 + Coach #354", [
        "stl/commuter_rail/era1_f40ph_single/*.stl",
    ]),
    ("14_Commuter_Rail_All_Eras", "CR_Era2_GP40MC_Kawasaki", "Commuter Rail Era 2 — GP40MC #1138 + Kawasaki #746", [
        "stl/commuter_rail/era2_gp40mc_kawasaki/*.stl",
    ]),
    ("14_Commuter_Rail_All_Eras", "CR_Era3_HSP46_Rotem", "Commuter Rail Era 3 — HSP46 #2034 + Rotem #1803", [
        "stl/commuter_rail/era3_hsp46_rotem/*.stl",
    ]),
]


def resolve_parts(patterns: List[str], parts_by_rel: Dict[str, gp.STLPart]) -> List[Tuple[gp.STLPart, int]]:
    out: List[Tuple[gp.STLPart, int]] = []
    seen = set()
    for pat in patterns:
        for full in sorted(glob.glob(str(ROOT / pat))):
            rel = Path(full).relative_to(gp.STL_ROOT).as_posix()
            if rel in seen:
                continue
            seen.add(rel)
            part = parts_by_rel[rel]
            # Per individual Mattapan era, only 1 trolley pole is needed!
            q = 1 if part.filename == "mattapan_trolley_pole_black.stl" else part.qty
            for c in range(1, q + 1):
                out.append((part, c))
    return out


def make_plate(
    plate_id: str,
    filename: str,
    out_dir: Path,
    color: str,
    layer_height: float,
    perimeters: int,
    fill_density: int,
    brim_width: int,
    m600_mode: str | None,
    role_label: str,
    items: List[gp.PlacedItem],
) -> gp.PrintPlate:
    total_g = round(sum(it.part.grams_each for it in items), 1)
    rate = 18.0 if layer_height >= 0.20 else 12.5
    est_h = max(0.3, round(total_g / rate + 0.08 * len(items) / 6.0, 1))
    return gp.PrintPlate(
        plate_id=plate_id,
        filename=filename,
        out_path=out_dir / filename,
        bed_type="MK3S_MK4",
        bed_w=250.0,
        bed_h=210.0,
        bed_z=210.0,
        project="PerObject",
        color=color,
        layer_height=layer_height,
        perimeters=perimeters,
        fill_density=fill_density,
        brim_width=brim_width,
        m600_mode=m600_mode,
        target_printer="MK4" if layer_height <= 0.15 else "MK3S",
        role_label=role_label,
        items=items,
        total_grams=total_g,
        est_hours=est_h,
    )


def main() -> None:
    ref_grams = gp.load_reference_grams()
    parts_by_rel: Dict[str, gp.STLPart] = {}
    for sp in sorted(gp.STL_ROOT.rglob("*.stl")):
        rel = sp.relative_to(gp.STL_ROOT).as_posix()
        parts_by_rel[rel] = gp.classify_stl(rel, sp, ref_grams)

    total_maxpack = 0
    total_prod = 0
    validated = 0
    rows = []

    for drive_folder, slug, display_name, patterns in OBJECT_SPECS:
        insts = resolve_parts(patterns, parts_by_rel)
        obj_g = round(sum(p.grams_each for p, _ in insts), 1)

        dir_max = OUT_BASE / drive_folder / "MaxPack_SpeedTest"
        dir_prod = OUT_BASE / drive_folder / "Prod_ColorPack"
        dir_max.mkdir(parents=True, exist_ok=True)
        dir_prod.mkdir(parents=True, exist_ok=True)

        # 1. MAX-PACK SPEED TEST (Any Color, 0.20mm SPEED, 4.0mm margin, 3.5mm gap)
        max_bins = gp.pack_parts_into_bins(insts, bed_w=250.0, bed_h=210.0, margin=4.0, gap=3.5)
        for idx, b_items in enumerate(max_bins, 1):
            suf = "" if len(max_bins) == 1 else f"_P{idx}of{len(max_bins)}"
            fn = f"{slug}_MaxPack_Speed_AnyColor_020mm{suf}.3mf"
            has_tall = any(it.part.needs_brim for it in b_items)
            pl = make_plate(
                plate_id=f"{slug}_M{idx}",
                filename=fn,
                out_dir=dir_max,
                color="Any_Color_Draft",
                layer_height=0.20,
                perimeters=2,
                fill_density=10,
                brim_width=4 if has_tall else 0,
                m600_mode=None,
                role_label=f"{display_name} — MaxPack Speed",
                items=b_items,
            )
            gp.write_3mf(pl)
            gp.validate_3mf(pl, min_margin=3.8, min_gap=3.3)
            total_maxpack += 1
            validated += 1

        # 2. PROD COLOR PACK (Grouped by exact Filament Color + Layer Height, 6.0mm margin, 4.5mm gap)
        # Keep M600 plaques/signs on their own clean plate or with same-color parts when unambiguous
        by_group: Dict[Tuple[str, float, str], List[Tuple[gp.STLPart, int]]] = defaultdict(list)
        for p, c in insts:
            m600_tag = p.m600_mode or "std"
            by_group[(p.color, p.layer_height, m600_tag)].append((p, c))

        prod_count_here = 0
        for (col, lh, m600_tag), g_insts in sorted(
            by_group.items(), key=lambda kv: (gp.COLOR_META[kv[0][0]]["order"], kv[0][1], kv[0][2])
        ):
            p_bins = gp.pack_parts_into_bins(g_insts, bed_w=250.0, bed_h=210.0, margin=6.0, gap=4.5)
            lh_tag = f"{int(round(lh * 100)):03d}mm"
            m_tag = "_M600" if m600_tag != "std" else ""
            for idx, b_items in enumerate(p_bins, 1):
                suf = "" if len(p_bins) == 1 else f"_P{idx}of{len(p_bins)}"
                fn = f"{slug}_Prod_{col}_{lh_tag}{m_tag}{suf}.3mf"
                has_tall = any(it.part.needs_brim for it in b_items)
                perims = max(it.part.perimeters for it in b_items)
                infill = max(it.part.fill_density for it in b_items)
                pl = make_plate(
                    plate_id=f"{slug}_P{prod_count_here+1}",
                    filename=fn,
                    out_dir=dir_prod,
                    color=col,
                    layer_height=lh,
                    perimeters=perims,
                    fill_density=infill,
                    brim_width=5 if has_tall else 0,
                    m600_mode=None if m600_tag == "std" else m600_tag,
                    role_label=f"{display_name} — Prod {col}",
                    items=b_items,
                )
                gp.write_3mf(pl)
                gp.validate_3mf(pl, min_margin=5.8, min_gap=4.3)
                total_prod += 1
                prod_count_here += 1
                validated += 1

        rows.append((drive_folder, slug, display_name, len(insts), obj_g, len(max_bins), prod_count_here))

    # Write crisp index markdown
    idx_md = OUT_BASE / "00_PER_OBJECT_PRINT_BEDS_INDEX.md"
    lines = [
        "# Per-Object Print Beds Index (`MaxPack_SpeedTest` vs `Prod_ColorPack`)",
        "",
        "> Every specific train, era, bus, station, bridge, and platform now has **its own dedicated `Print_Beds_3MF/` folder** right inside its Drive folder!",
        "> - **`MaxPack_SpeedTest/`**: Print that entire object in **ANY single color** (`0.20 mm SPEED`, minimum beds — most single trains fit on **1 bed!**) for fast fit-checks or painting.",
        "> - **`Prod_ColorPack/`**: Print that exact object in **multi-color production PLA** (`0.15 mm` rolling stock / `0.20 mm` structures, zero supports, zero paint!).",
        "",
        "| Drive Folder | Specific Object | Printed Pieces | Total PLA | `MaxPack_SpeedTest` Beds | `Prod_ColorPack` Beds |",
        "| :--- | :--- | :---: | ---: | :---: | :---: |",
    ]
    for df, slug, name, n_pcs, g, n_max, n_prod in rows:
        lines.append(f"| `{df}/Print_Beds_3MF/` | **{name}** (`{slug}`) | {n_pcs} | `{g:.1f} g` | **`{n_max}`** | **`{n_prod}`** |")
    lines += [
        f"| **TOTAL (All 23 Specific Objects)** | — | — | — | **`{total_maxpack}` `.3mf` beds** | **`{total_prod}` `.3mf` beds** |",
        "",
        f"All **{validated} / {validated}** per-object `.3mf` plates passed strict round-trip XML + affine validation (`0` overlaps, `0` out-of-bounds, `Z_min = 0.00000 mm`).",
        "",
    ]
    idx_md.write_text("\n".join(lines), encoding="utf-8")

    print(f"SUCCESS! Generated & validated {validated}/{validated} per-object .3mf beds:")
    print(f"  - MaxPack_SpeedTest: {total_maxpack} plates across 23 specific objects")
    print(f"  - Prod_ColorPack:    {total_prod} plates across 23 specific objects")
    print(f"  - Index written to:  {idx_md}")
    for df, slug, name, n_pcs, g, n_max, n_prod in rows:
        print(f"  {slug:28s} | {n_pcs:2d} pcs | {g:6.1f}g | MaxPack={n_max} | ProdColor={n_prod}")


if __name__ == "__main__":
    main()
