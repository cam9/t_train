#!/usr/bin/env python3
"""
Automated QA Verification & Realistic PrusaSlicer Filament Pooling Estimator (v4.1)
Checks ALL STLs (Green Line + Reservoir/Fenway + Red Line + Longfellow Bridge):
  - Manifold / watertightness (trimesh)
  - Bounding box fits Prusa MINI+ build volume (180 x 180 x 180 mm)
  - Realistic PrusaSlicer PLA gram estimates (actual surface shell + gyroid infill!)
"""
import glob
import os
import sys
import trimesh

PRUSA_MINI_MAX = (180.0, 180.0, 180.0)
PLA_DENSITY_G_CM3 = 1.24

def estimate_sliced_grams(mesh, rel_path):
    """
    Realistic PrusaSlicer weight model (0.4mm nozzle, PLA 1.24 g/cm^3):
      - Heavy landmarks (tunnel, piers, bridge spans, platforms): 2 perimeters (0.88mm avg shell) + 10% gyroid infill
      - Train bodies, chassis, track, railings: 3 perimeters (1.25mm avg shell) + 15% gyroid infill
    """
    vol_mm3 = abs(mesh.volume)
    area_mm2 = mesh.area
    is_landmark = any(k in rel_path for k in [
        "tunnel_cave", "bridge_pier", "bridge_deck", "platform", "longfellow_bridge_span",
        "longfellow_bridge_pier", "longfellow_salt_pepper_tower", "longfellow_end_abutment"
    ])
    shell_t = 0.90 if is_landmark else 1.25
    infill  = 0.10 if is_landmark else 0.15

    # Approximate solid shell volume (clamped to actual volume for thin walls!)
    # Divide area*shell_t by 2 only where walls are thin? Better: thin walls have 2 faces, so true max shell <= vol
    shell_vol = min(vol_mm3, area_mm2 * shell_t * 0.52)
    interior_vol = max(0.0, vol_mm3 - shell_vol)
    plastic_mm3 = shell_vol + interior_vol * infill
    # Add ~6% for top/bottom solid layers & skirt/prime line
    return (plastic_mm3 * 1.06 / 1000.0) * PLA_DENSITY_G_CM3


def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    stl_files = sorted(glob.glob(os.path.join(root, "stl", "**", "*.stl"), recursive=True))
    if not stl_files:
        print("ERROR: No STL files found!")
        sys.exit(1)

    print(f"{'STL File':<58} {'Dims (mm)':<22} {'MINI?':<6} {'WT?':<5} {'Sliced g':>8}")
    print("-" * 105)

    failures = 0
    for path in stl_files:
        rel = os.path.relpath(path, os.path.join(root, "stl"))
        mesh = trimesh.load(path, force="mesh")
        extents = mesh.extents
        fits = all(e <= m for e, m in zip(sorted(extents), sorted(PRUSA_MINI_MAX)))
        wt = mesh.is_watertight
        vol_cm3 = abs(mesh.volume) / 1000.0
        est_g = estimate_sliced_grams(mesh, rel)

        if not fits or not wt or vol_cm3 <= 0.005:
            failures += 1

        dim_str = f"{extents[0]:5.1f}x{extents[1]:5.1f}x{extents[2]:5.1f}"
        print(f"{rel:<58} {dim_str:<22} {'OK' if fits else 'FAIL':<6} {'YES' if wt else 'NO!':<5} {est_g:7.1f}g")

    print("-" * 105)
    print(f"Checked {len(stl_files)} STL files. Failures: {failures}")
    if failures > 0:
        sys.exit(1)

if __name__ == "__main__":
    main()
