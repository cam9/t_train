#!/usr/bin/env python3
"""
Create & populate the organized `MBTA_Train_Diorama` Google Drive folder tree,
with STLs, Laser_Cuts (SVG+DXF), Decals, and Renders inside each object's folder,
and share full editor access (`writer`) at the top level with camlunt@google.com.
Idempotent: skips files that already exist by exact name inside their target folder.
"""

import concurrent.futures
import glob
import json
import os
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MANIFEST_PATH = "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/581d37e2-9a30-4c32-bfa8-92bece2f07f3/scratch/gdrive_manifest.json"
ROOT_FOLDER_NAME = "MBTA_Train_Diorama"
SHARE_EMAIL = "camlunt@google.com"


def run_gdrive(args, expect_json=True, retries=3):
    cmd = ["gdrive"] + args + (["--json"] if expect_json and "--json" not in args else [])
    last_err = None
    for attempt in range(retries):
        p = subprocess.run(cmd, capture_output=True, text=True)
        if p.returncode == 0:
            out = p.stdout.strip()
            if not expect_json:
                return out
            if not out:
                return None
            try:
                return json.loads(out)
            except json.JSONDecodeError:
                return out
        last_err = p.stderr.strip() or p.stdout.strip()
        time.sleep(1.0 * (attempt + 1))
    raise RuntimeError(f"Command failed: {' '.join(cmd)}\n{last_err}")


def list_children(folder_id=None):
    args = ["readonly", "ls"]
    if folder_id:
        args.append(folder_id)
    res = run_gdrive(args, expect_json=True)
    if not isinstance(res, list):
        return {}
    return {item["name"]: item for item in res}


def get_or_create_folder(name, parent_id=None, existing_map=None):
    if existing_map is None:
        existing_map = list_children(parent_id)
    if name in existing_map and existing_map[name].get("mimeType") == "application/vnd.google-apps.folder":
        return existing_map[name]["id"]
    args = ["mutate", "mkdir", name]
    if parent_id:
        args += ["--parent", parent_id]
    res = run_gdrive(args, expect_json=True)
    fid = res["id"] if isinstance(res, dict) else None
    if not fid:
        # fallback lookup
        m = list_children(parent_id)
        fid = m[name]["id"]
    return fid


CART_BUILDER_HTML = "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/581d37e2-9a30-4c32-bfa8-92bece2f07f3/mbta_cart_builder.html"

TOP_LEVEL_FILES = [
    "docs/00_README_START_HERE.md",
]


def expand_files(patterns):
    files = []
    for pat in patterns:
        full = pat if os.path.isabs(pat) else os.path.join(ROOT, pat)
        if any(ch in pat for ch in "*?["):
            files.extend(sorted(glob.glob(full)))
        elif os.path.isfile(full):
            files.append(full)
    # dedupe preserving order
    seen = set()
    out = []
    for f in files:
        if f not in seen and os.path.isfile(f):
            seen.add(f)
            out.append(f)
    return out


def upload_one(filepath, parent_id):
    run_gdrive(["mutate", "upload", filepath, "--parent", parent_id], expect_json=False, retries=4)
    return os.path.basename(filepath)


def build_tree_spec():
    return {
        "00_Planning_and_Reference_Docs": {
            "_root_files": [
                "docs/planning/*.md",
                "docs/01_PROJECT_PLAN.md",
                "docs/scorecards/*.md",
            ],
            "Reference_Photos": [
                "/home/antigravity/.gemini/jetski/brain/v1/default/jetski_remote_agents_3p_devbox/581d37e2-9a30-4c32-bfa8-92bece2f07f3/refs/*.jpg",
            ],
        },
        "01_Green_Line_Train_3656": {
            "_root_files": [
                "docs/per_object/01_Green_Line_Train_3656_GUIDE.md",
                "docs/manuals/01_Green_Line_3656_LEGO_Manual.pdf",
                "docs/manuals/01_Green_Line_3656_LEGO_Manual.png",
            ],
            "STLs": [
                "stl/body_green/*.stl",
                "stl/body_white/*.stl",
                "stl/body_silver_roof/*.stl",
                "stl/body_dark_charcoal/*.stl",
                "stl/drivetrain_and_chassis/*.stl",
                "stl/holiday_accessories/*.stl",
            ],
            "Laser_Cuts": [
                "laser_cuts/01_Green_Line_Train_3656/*",
                "laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.svg",
                "laser/mbta_t7_ho_windows_1.5mm_smoked_acrylic.dxf",
            ],
            "Decals": ["renders/mbta_green_line_decal_sheet_300dpi.png"],
            "Renders": [
                "renders/01_train_assembled_iso.png",
                "renders/02_train_side_profile.png",
                "renders/03_train_front_nose_wreath.png",
                "renders/04_train_exploded_multicolor.png",
                "renders/05_train_mechanical_cutaway.png",
                "renders/08_train_decorated_cad.png",
            ],
        },
        "02_Red_Line_Train": {
            "_root_files": [
                "docs/per_object/02_Red_Line_Train_GUIDE.md",
                "docs/manuals/02_Red_Line_Train_LEGO_Manual.pdf",
                "docs/manuals/02_Red_Line_Train_LEGO_Manual.png",
            ],
            "STLs": ["stl/red_line_train/*.stl"],
            "Laser_Cuts": ["laser_cuts/02_Red_Line_Train/*"],
            "Decals": ["renders/mbta_red_line_decal_sheet_300dpi.png"],
            "Renders": [
                "renders/12_red_line_assembled_iso.png",
                "renders/13_red_line_exploded_multicolor.png",
            ],
        },
        "03_BC_Shuttle_Bus": {
            "_root_files": [
                "docs/per_object/03_BC_Shuttle_Bus_GUIDE.md",
                "docs/manuals/03_BC_Shuttle_Bus_LEGO_Manual.pdf",
                "docs/manuals/03_BC_Shuttle_Bus_LEGO_Manual.png",
            ],
            "STLs": [
                "stl/bc_shuttle_bus/*.stl",
                "stl/stations_and_bridge/bc_bus_stop_sign.stl",
            ],
            "Laser_Cuts": ["laser_cuts/03_BC_Shuttle_Bus/*"],
            "Decals": ["renders/bc_bus_and_d_branch_decals_300dpi.png"],
            "Renders": [
                "renders/20_bc_shuttle_bus_iso.png",
                "renders/21_bc_shuttle_bus_exploded.png",
            ],
        },
        "04_MBTA_Yellow_Bus_2085": {
            "_root_files": [
                "docs/per_object/04_MBTA_Yellow_Bus_2085_GUIDE.md",
                "docs/manuals/04_MBTA_Yellow_Bus_2085_LEGO_Manual.pdf",
                "docs/manuals/04_MBTA_Yellow_Bus_2085_LEGO_Manual.png",
            ],
            "STLs": ["stl/mbta_yellow_bus/*.stl"],
            "Laser_Cuts": ["laser_cuts/04_MBTA_Yellow_Bus_2085/*"],
            "Renders": [
                "renders/26_mbta_yellow_bus_iso.png",
                "renders/27_mbta_yellow_bus_exploded.png",
                "renders/28_mbta_yellow_bus_real_vs_cad.png",
            ],
        },
        "05_Reservoir_Station_Busway": {
            "_root_files": [
                "docs/per_object/05_Reservoir_Station_Busway_GUIDE.md",
                "docs/manuals/05_Reservoir_Station_Busway_LEGO_Manual.pdf",
                "docs/manuals/05_Reservoir_Station_Busway_LEGO_Manual.png",
            ],
            "STLs": ["stl/stations_and_bridge/station_reservoir_*.stl"],
            "Laser_Cuts": ["laser_cuts/05_Reservoir_Station_Busway/*"],
            "Renders": [
                "renders/18_reservoir_portal_and_bc_bus_closeup.png",
                "renders/v61_reservoir_real_vs_cad.png",
            ],
        },
        "06_Longwood_Station": {
            "_root_files": [
                "docs/per_object/06_Longwood_Station_GUIDE.md",
                "docs/manuals/06_Longwood_Station_LEGO_Manual.pdf",
                "docs/manuals/06_Longwood_Station_LEGO_Manual.png",
            ],
            "STLs": [
                "stl/stations_and_bridge/station_longwood_platform.stl",
                "stl/stations_and_bridge/station_longwood_shelter.stl",
                "stl/stations_and_bridge/station_longwood_stone_wall.stl",
                "stl/stations_and_bridge/shelter_led_diffuser_longwood_white.stl",
            ],
            "Laser_Cuts": ["laser_cuts/06_Longwood_Station/*"],
        },
        "07_Fenway_Station_and_Bridge": {
            "_root_files": [
                "docs/per_object/07_Fenway_Station_and_Bridge_GUIDE.md",
                "docs/manuals/07_Fenway_Station_and_Bridge_LEGO_Manual.pdf",
                "docs/manuals/07_Fenway_Station_and_Bridge_LEGO_Manual.png",
            ],
            "STLs": [
                "stl/stations_and_bridge/fenway_bridge_catenary_gantry.stl",
                "stl/stations_and_bridge/fenway_bridge_deck.stl",
                "stl/stations_and_bridge/fenway_bridge_pier_x2.stl",
                "stl/stations_and_bridge/fenway_bridge_stairs.stl",
                "stl/stations_and_bridge/fenway_stairs_canopy_roof.stl",
                "stl/stations_and_bridge/station_fenway_platform.stl",
                "stl/stations_and_bridge/station_fenway_shelter.stl",
                "stl/stations_and_bridge/shelter_led_diffuser_fenway_white.stl",
                "stl/stations_and_bridge/mbta_t_lollipop_sign_x2.stl",
            ],
            "Laser_Cuts": ["laser_cuts/07_Fenway_Station_and_Bridge/*"],
            "Renders": ["renders/19_fenway_bridge_and_longwood_closeup.png"],
        },
        "08_Longfellow_Bridge": {
            "_root_files": [
                "docs/per_object/08_Longfellow_Bridge_GUIDE.md",
                "docs/manuals/08_Longfellow_Bridge_LEGO_Manual.pdf",
                "docs/manuals/08_Longfellow_Bridge_LEGO_Manual.png",
            ],
            "STLs": ["stl/longfellow_bridge/*.stl"],
            "Laser_Cuts": ["laser_cuts/08_Longfellow_Bridge/*"],
            "Renders": [
                "renders/14_longfellow_bridge_red_line_diorama.png",
                "renders/15_longfellow_bridge_side_elevation.png",
                "renders/16_longfellow_pylon_closeup.png",
                "renders/17_longfellow_real_vs_cad_comparison.png",
            ],
        },
        "09_Track_and_Baseplate": {
            "_root_files": [
                "docs/per_object/09_Track_and_Baseplate_GUIDE.md",
                "docs/manuals/09_Track_and_Baseplate_LEGO_Manual.pdf",
                "docs/manuals/09_Track_and_Baseplate_LEGO_Manual.png",
            ],
            "STLs": ["stl/track/*.stl"],
            "Laser_Cuts": ["laser_cuts/09_Track_and_Baseplate/*"],
            "Renders": [
                "renders/06_track_layout_blueprints.png",
                "renders/11_d_branch_full_diorama_cad.png",
            ],
        },
        "10_Docs_and_Build_Guides": {
            "_root_files": [
                "docs/00_*.md",
                "docs/*.md",
                "renders/07_wiring_schematic.png",
                "renders/10_lego_assembly_manual.png",
                CART_BUILDER_HTML,
            ],
            "Firmware": [
                "firmware/green_line_shuttle/*",
            ],
            "Adherence_Scorecards": [
                "docs/scorecards/*.md",
            ],
        },
        "11_Blue_Line_All_Eras_and_Aquarium": {
            "_root_files": [
                "docs/per_object/11A_Blue_Line_All_3_Eras_GUIDE.md",
                "docs/manuals/11A_Blue_Line_All_3_Eras_LEGO_Manual.pdf",
                "docs/manuals/11A_Blue_Line_All_3_Eras_LEGO_Manual.png",
                "docs/per_object/11B_Aquarium_Station_GUIDE.md",
                "docs/manuals/11B_Aquarium_Station_LEGO_Manual.pdf",
                "docs/manuals/11B_Aquarium_Station_LEGO_Manual.png",
                "docs/scorecards/Blue_Line_All_3_Eras_Adherence_Scorecard.md",
                "docs/scorecards/Aquarium_Station_Adherence_Scorecard.md",
            ],
            "STLs_Era1_0500": ["stl/blue_line/era1_0500/*.stl"],
            "STLs_Era2_0600": ["stl/blue_line/era2_0600/*.stl"],
            "STLs_Era3_0700": ["stl/blue_line/era3_0700/*.stl"],
            "STLs_Aquarium_Station": ["stl/aquarium_station/*.stl"],
            "Laser_Cuts": ["laser_cuts/11_Blue_Line_All_Eras/*"],
            "Renders": [
                "renders/expansion/blue_*.png",
                "renders/expansion/aquarium_*.png",
            ],
        },
        "12_Orange_Line_All_Eras": {
            "_root_files": [
                "docs/per_object/12_Orange_Line_All_3_Eras_GUIDE.md",
                "docs/manuals/12_Orange_Line_All_3_Eras_LEGO_Manual.pdf",
                "docs/manuals/12_Orange_Line_All_3_Eras_LEGO_Manual.png",
                "docs/scorecards/Orange_Line_All_3_Eras_Adherence_Scorecard.md",
            ],
            "STLs_Era1_01100": ["stl/orange_line/era1_01100/*.stl"],
            "STLs_Era2_01200": ["stl/orange_line/era2_01200/*.stl"],
            "STLs_Era3_01400": ["stl/orange_line/era3_01400/*.stl"],
            "Laser_Cuts": ["laser_cuts/12_Orange_Line_All_Eras/*"],
            "Renders": ["renders/expansion/orange_*.png"],
        },
        "13_Mattapan_Trolley_and_Platform": {
            "_root_files": [
                "docs/per_object/13_Mattapan_Trolley_and_Platform_GUIDE.md",
                "docs/manuals/13_Mattapan_Trolley_and_Platform_LEGO_Manual.pdf",
                "docs/manuals/13_Mattapan_Trolley_and_Platform_LEGO_Manual.png",
                "docs/scorecards/Mattapan_High_Speed_Line_Adherence_Scorecard.md",
            ],
            "STLs_Era1_MTA_PCC_3003": [
                "stl/mattapan_trolley/era1_mta_pcc/*.stl",
                "stl/mattapan_trolley/mattapan_trolley_pole_black.stl",
            ],
            "STLs_Era2_MBTA_Green_PCC_3268": [
                "stl/mattapan_trolley/era2_mbta_green_pcc/*.stl",
                "stl/mattapan_trolley/mattapan_trolley_pole_black.stl",
            ],
            "STLs_Era3_Heritage_PCC_3263": [
                "stl/mattapan_trolley/era3_heritage_pcc/*.stl",
                "stl/mattapan_trolley/mattapan_trolley_pole_black.stl",
            ],
            "STLs_Raised_Boarding_Platform": ["stl/mattapan_trolley/platform/*.stl"],
            "Laser_Cuts": ["laser_cuts/13_Mattapan_Trolley_and_Platform/*"],
            "Renders": ["renders/expansion/mattapan_*.png"],
        },
        "14_Commuter_Rail_All_Eras": {
            "_root_files": [
                "docs/per_object/14_Commuter_Rail_All_3_Eras_GUIDE.md",
                "docs/manuals/14_Commuter_Rail_All_3_Eras_LEGO_Manual.pdf",
                "docs/manuals/14_Commuter_Rail_All_3_Eras_LEGO_Manual.png",
                "docs/scorecards/Commuter_Rail_All_3_Eras_Adherence_Scorecard.md",
            ],
            "STLs_Era1_F40PH_and_Single_Coach": ["stl/commuter_rail/era1_f40ph_single/*.stl"],
            "STLs_Era2_GP40MC_and_Kawasaki": ["stl/commuter_rail/era2_gp40mc_kawasaki/*.stl"],
            "STLs_Era3_HSP46_and_Rotem": ["stl/commuter_rail/era3_hsp46_rotem/*.stl"],
            "Laser_Cuts": ["laser_cuts/14_Commuter_Rail_All_Eras/*"],
            "Renders": ["renders/expansion/cr_*.png"],
        },
        "15_Print_Bed_Plates_3MF": {
            "_root_files": [
                "print_plates/00_4_PRINTER_FARM_RUN_SHEET.md",
                "print_plates/MBTA_Prusa_Farm_Config_Bundle.ini",
                "print_plates/Speed_Test_MaxPack_AnyColor/00_SPEED_TEST_MAXPACK_GUIDE.md",
                "print_plates/Speed_Test_MaxPack_AnyColor/MBTA_Speed_Test_Draft_Profile.ini",
            ],
            "MK3S_MK4_250x210": ["print_plates/MK3S_MK4_250x210/*.3mf"],
            "MINI_180x180": ["print_plates/MINI_180x180/*.3mf"],
            "Layout_Maps": ["print_plates/Layout_Maps/*.png"],
            "Speed_Test_Starter_Plates": ["print_plates/Speed_Test_MaxPack_AnyColor/Quick_Starter_Test_Plates/*.3mf"],
            "Speed_Test_MaxPack_MK3S_MK4": ["print_plates/Speed_Test_MaxPack_AnyColor/MK3S_MK4_250x210/*.3mf"],
            "Speed_Test_MaxPack_MINI": ["print_plates/Speed_Test_MaxPack_AnyColor/MINI_180x180/*.3mf"],
            "Speed_Test_Layout_Maps": ["print_plates/Speed_Test_MaxPack_AnyColor/Layout_Maps/*.png"],
        },
        "16_Kendall_Square_Google_Campus_OPTIONS": {
            "_root_files": [
                "docs/planning/00_KENDALL_OPTIONS_README.md",
            ],
            "CAD": ["cad/kendall_google_campus.scad"],
            "Option_Comparison_Renders": ["renders/*kendall*.png"],
        },
    }


def main():
    print(f"Checking/creating top-level Drive folder '{ROOT_FOLDER_NAME}'...")
    root_id = get_or_create_folder(ROOT_FOLDER_NAME, parent_id=None)
    print(f"Root folder ID: {root_id}")

    print(f"Granting full editor access (writer) to {SHARE_EMAIL}...")
    share_out = run_gdrive(["mutate", "share", root_id, "--email", SHARE_EMAIL, "--role", "writer"], expect_json=False)
    print("Share result:", share_out)

    perms = run_gdrive(["readonly", "permissions", root_id], expect_json=False)
    print("Verified permissions:\n", perms)

    spec = build_tree_spec()
    manifest = {"root_name": ROOT_FOLDER_NAME, "root_id": root_id, "folders": {}}
    existing_top = list_children(root_id)

    upload_jobs = []
    skipped = 0

    # Top-level files placed right inside MBTA_Train_Diorama/ (always refreshed in-place!)
    for fp in expand_files(TOP_LEVEL_FILES):
        bn = os.path.basename(fp)
        if bn in existing_top:
            run_gdrive(["mutate", "update", existing_top[bn]["id"], fp], expect_json=False, retries=3)
            print(f"  Updated top-level file in-place: {bn}")
        else:
            upload_jobs.append((fp, root_id, f"{ROOT_FOLDER_NAME}/{bn}"))

    for obj_name, submap in spec.items():
        obj_id = get_or_create_folder(obj_name, parent_id=root_id, existing_map=existing_top)
        manifest["folders"][obj_name] = {"id": obj_id, "subfolders": {}}
        existing_sub = list_children(obj_id)

        for sub_name, patterns in submap.items():
            files = expand_files(patterns)
            if not files:
                continue
            if sub_name == "_root_files":
                target_id = obj_id
                existing_files = existing_sub
            else:
                target_id = get_or_create_folder(sub_name, parent_id=obj_id, existing_map=existing_sub)
                manifest["folders"][obj_name]["subfolders"][sub_name] = target_id
                existing_files = list_children(target_id)

            for fp in files:
                bn = os.path.basename(fp)
                if bn in existing_files:
                    skipped += 1
                else:
                    upload_jobs.append((fp, target_id, f"{obj_name}/{sub_name}/{bn}"))

    print(f"Uploading {len(upload_jobs)} files ({skipped} already present) across 6 parallel workers...")
    failed = []
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
        futs = {ex.submit(upload_one, fp, pid): label for fp, pid, label in upload_jobs}
        for fut in concurrent.futures.as_completed(futs):
            label = futs[fut]
            try:
                fut.result()
                done += 1
                if done % 20 == 0 or done == len(upload_jobs):
                    print(f"  Progress: {done}/{len(upload_jobs)} uploaded")
            except Exception as e:
                print(f"  FAILED {label}: {e}", file=sys.stderr)
                failed.append((label, str(e)))

    url = run_gdrive(["readonly", "url", root_id], expect_json=False).strip()
    manifest["root_url"] = url
    os.makedirs(os.path.dirname(MANIFEST_PATH), exist_ok=True)
    with open(MANIFEST_PATH, "w", encoding="utf-8") as f:
        json.dump(manifest, f, indent=2)

    print(f"\nDONE! Uploaded: {done}, Skipped: {skipped}, Failed: {len(failed)}")
    print(f"Drive URL: {url}")
    if failed:
        sys.exit(1)


if __name__ == "__main__":
    main()
