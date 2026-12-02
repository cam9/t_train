#!/usr/bin/env python3
"""
Build & Render Pipeline for Phase 4: MBTA Commuter Rail All 3 Historical Eras (1:87 HO)
  - Exports all multi-color Prusa MINI+ STLs (<= 180mm, WT? YES) across:
      stl/commuter_rail/era1_f40ph_single/
      stl/commuter_rail/era2_gp40mc_kawasaki/
      stl/commuter_rail/era3_hsp46_rotem/
  - Renders crisp multi-color consists & 6 photo-matched hero shots for Real-vs-CAD QA!
"""

import argparse
import os
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor, as_completed

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAD_DIR = os.path.join(ROOT, "cad")
STL_DIR = os.path.join(ROOT, "stl", "commuter_rail")
BRAIN = "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/581d37e2-9a30-4c32-bfa8-92bece2f07f3"
RENDERS_DIR = os.path.join(BRAIN, "renders")

STL_JOBS = [
    # --- ERA 1: EMD F40PH (#1011) + Single-Level Coach (#354) ---
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_chassis_front_black"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_chassis_rear_black"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_lower_front_silver"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_lower_rear_silver"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_band_front_purple"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_band_rear_purple"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_upper_front_silver"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_upper_rear_silver"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_trim_yellow"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_details_black"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_f40ph_accents_white"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_coach_chassis_half_black"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_coach_lower_half_silver"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_coach_band_half_purple"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_coach_roof_half_silver"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_coach_trim_yellow"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_coach_accents_white"),
    ("commuter_rail_era1.scad", "era1_f40ph_single", "cr_era1_plaque_purple"),

    # --- ERA 2: GMD GP40MC (#1138) + Kawasaki Bi-Level Coach (#746) ---
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_chassis_front_black"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_chassis_rear_black"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_hood_front_purple"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_hood_rear_purple"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_mid_front_silver"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_mid_rear_silver"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_radiator_rear_black"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_trim_yellow"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_gp40mc_accents_white"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_kawasaki_chassis_half_black"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_kawasaki_lower_half_silver"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_kawasaki_band_half_purple"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_kawasaki_upper_half_silver"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_kawasaki_trim_yellow"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_kawasaki_accents_white"),
    ("commuter_rail_era2.scad", "era2_gp40mc_kawasaki", "cr_era2_plaque_purple"),

    # --- ERA 3: MPI HSP46 (#2034) + Hyundai Rotem Bi-Level Cab Car (#1803) ---
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_chassis_front_black"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_chassis_rear_black"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_nose_front_purple"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_band_rear_purple"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_body_front_silver"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_body_rear_silver"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_details_black"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_trim_yellow"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_hsp46_roundels_white"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_chassis_front_black"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_chassis_rear_black"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_lower_front_silver"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_lower_rear_silver"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_band_front_purple"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_band_rear_purple"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_upper_front_silver"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_upper_rear_silver"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_cab_brow_black"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_trim_yellow"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_rotem_accents_white"),
    ("commuter_rail_era3.scad", "era3_hsp46_rotem", "cr_era3_plaque_purple"),
]

# Camera tuples: (output_png, view_mode, camera_arg, imgsize)
RENDER_JOBS = [
    # Full Consists + Museum Display Plaques (v2 cache-busted!)
    ("cr_era1_v2_consist.png", "era1_consist", "-2,-10,20,70,0,34,635", "1600,900"),
    ("cr_era2_v2_consist.png", "era2_consist", "4,-10,22,70,0,34,680",  "1600,900"),
    ("cr_era3_v2_consist.png", "era3_consist", "18,-10,22,70,0,34,760", "1600,900"),
    # 6 Photo-Matched Hero Closeups for Side-by-Side Real vs CAD v2 Poster!
    ("cr_hero_f40ph_v2.png",        "f40ph_hero",        "16,-2,26,76,0,54,265",  "1200,760"),
    ("cr_hero_single_coach_v2.png", "single_coach_hero", "6,-4,24,56,0,32,300",   "1200,760"),
    ("cr_hero_gp40mc_v2.png",       "gp40mc_hero",       "12,-2,25,77,0,52,290",  "1200,760"),
    ("cr_hero_kawasaki_v2.png",     "kawasaki_hero",     "4,-4,28,76,0,32,305",   "1200,760"),
    ("cr_hero_hsp46_v2.png",        "hsp46_hero",        "20,-2,26,77,0,54,325",  "1200,760"),
    ("cr_hero_rotem_v2.png",        "rotem_hero",        "22,-4,28,77,0,48,325",  "1200,760"),
]


def export_stl(job):
    scad_file, subdir, part = job
    out_dir = os.path.join(STL_DIR, subdir)
    os.makedirs(out_dir, exist_ok=True)
    out_stl = os.path.join(out_dir, f"{part}.stl")
    scad_path = os.path.join(CAD_DIR, scad_file)
    cmd = ["openscad", "-o", out_stl, "-D", f'part="{part}"', scad_path]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0 or not os.path.exists(out_stl):
        return (part, False, res.stderr.strip())
    return (part, True, out_stl)


def render_png(job):
    out_name, view_mode, cam, imgsize = job
    os.makedirs(RENDERS_DIR, exist_ok=True)
    out_png = os.path.join(RENDERS_DIR, out_name)
    scad_path = os.path.join(CAD_DIR, "commuter_rail_preview.scad")
    cmd = [
        "xvfb-run", "-a",
        "openscad",
        "-o", out_png,
        "--colorscheme=Tomorrow",
        f"--imgsize={imgsize}",
        "--projection=p",
        f"--camera={cam}",
        "-D", f'view_mode="{view_mode}"',
        scad_path,
    ]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0 or not os.path.exists(out_png):
        return (out_name, False, res.stderr.strip())
    return (out_name, True, out_png)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--stls-only", action="store_true")
    ap.add_argument("--renders-only", action="store_true")
    ap.add_argument("--workers", type=int, default=4)
    args = ap.parse_args()

    failed = 0
    if not args.renders_only:
        print(f"Exporting {len(STL_JOBS)} Commuter Rail STLs ({args.workers} workers)...")
        with ThreadPoolExecutor(max_workers=args.workers) as ex:
            futs = [ex.submit(export_stl, j) for j in STL_JOBS]
            for f in as_completed(futs):
                name, ok, msg = f.result()
                status = "OK" if ok else "FAIL"
                print(f"  [{status}] {name}" + (f" -> {msg}" if not ok else ""))
                if not ok:
                    failed += 1

    if not args.stls_only:
        print(f"Rendering {len(RENDER_JOBS)} Commuter Rail preview PNGs...")
        # Run renders sequentially or 2 at a time so xvfb-run instances never collide
        for job in RENDER_JOBS:
            name, ok, msg = render_png(job)
            status = "OK" if ok else "FAIL"
            print(f"  [{status}] {name}" + (f" -> {msg}" if not ok else ""))
            if not ok:
                failed += 1

    if failed:
        print(f"ERROR: {failed} job(s) failed!")
        sys.exit(1)
    print("All requested Commuter Rail jobs completed cleanly!")


if __name__ == "__main__":
    main()
