#!/usr/bin/env python3
"""
Automated QA Verification for MBTA Green Line 1:64 Printable STLs.
Checks:
  - Manifold / watertightness (trimesh)
  - Bounding box fits Prusa MINI+ build volume (180 x 180 x 180 mm)
  - Volume (cm^3) and estimated PLA filament weight (grams, ~20% infill + walls ~0.55x solid)
"""
import glob
import os
import sys
import trimesh

PRUSA_MINI_MAX = (180.0, 180.0, 180.0)
PLA_DENSITY_G_CM3 = 1.24
EFFECTIVE_FILL_FACTOR = 0.65  # Conservative blend of 3 perimeters + 15-20% gyroid infill

def main():
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    stl_files = sorted(glob.glob(os.path.join(root, "stl", "**", "*.stl"), recursive=True))
    if not stl_files:
        print("ERROR: No STL files found!")
        sys.exit(1)

    print(f"{'STL File':<55} {'Dims (mm)':<22} {'MINI?':<6} {'Watertight?':<12} {'Est g':>6}")
    print("-" * 107)

    failures = 0
    total_train_g = 0.0

    for path in stl_files:
        rel = os.path.relpath(path, os.path.join(root, "stl"))
        mesh = trimesh.load(path, force="mesh")
        extents = mesh.extents
        fits = all(e <= m for e, m in zip(sorted(extents), sorted(PRUSA_MINI_MAX)))
        wt = mesh.is_watertight
        vol_cm3 = abs(mesh.volume) / 1000.0
        est_g = vol_cm3 * PLA_DENSITY_G_CM3 * EFFECTIVE_FILL_FACTOR

        if not fits or not wt or vol_cm3 <= 0.01:
            failures += 1

        dim_str = f"{extents[0]:5.1f}x{extents[1]:5.1f}x{extents[2]:5.1f}"
        print(f"{rel:<55} {dim_str:<22} {'OK' if fits else 'FAIL':<6} {'YES' if wt else 'NO!':<12} {est_g:6.1f}")

    print("-" * 107)
    print(f"Checked {len(stl_files)} STL files. Failures: {failures}")
    if failures > 0:
        sys.exit(1)

if __name__ == "__main__":
    main()
