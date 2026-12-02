# MBTA Full-System 1:87 HO Diorama — Multi-Agent Handoff & Status Board

- **GitHub Repository:** `https://github.com/cam9/t_train` (Branch: `main`, latest verified commit `2f5fcf2`)
- **Google Drive Root Folder:** `MBTA_Train_Diorama` (`https://drive.google.com/drive/folders/1l7u4arnSaYZ1wESmeDdphnH316eZk0km`, shared w/ `camlunt@google.com` as `writer`)
- **Hardware / Printer Constraints (MANDATORY for all agents):**
  - **Scale:** `1:87` HO gauge (`16.5 mm` track gauge, `rail_top_z = 7.4 mm`, `axle_z = 5.8 mm`, shared `cad/params.scad`). Landmark backdrops (Kendall Google Office Option B+ & New England Aquarium) use `1:174` (half-HO) above true `1:87` HO cutaway subway bores (`48 × 52 mm`, `deck_z = 58.0 mm`).
  - **Printer:** Prusa MINI+ (`180 × 180 × 180 mm` max envelope), **ZERO supports (`0%`)**, flat on `Z = 0`, multi-color filament-band splits (`tol_snap = 0.25 mm`).
  - **Verification Gate:** Every STL MUST pass `python3 scripts/verify_stls.py` (`MINI? OK <= 180 mm`, `WT? YES`, `Failures: 0`).
  - **Adherence Gate:** Every new train/landmark MUST be compared side-by-side against real Wikimedia/Google reference photos by an independent `adherence-reviewer` and iterated until scoring **>= 85%**.
  - **Deliverables per Object Folder in Drive:** `STLs/` (by era), `Laser_Cuts/` (`1:1 mm` SVG + DXF, Red=Cut / Blue=Score / Green=Engrave), `*_GUIDE.md` (exact Prusa MINI+ slicing & wiring table), `*_LEGO_Manual.{pdf,png}` (LEGO-grade illustrated step-by-step booklet), `*_Adherence_Scorecard.md`, and `Renders/` (Real-vs-CAD comparison).

---

## 1. Completed & Certified (`210 / 210` STLs, `0` Failures, `14` LEGO Manuals)

| Drive Folder | Contents | Certified Adherence | Status |
| :--- | :--- | :---: | :---: |
| `01_Green_Line_Train_3656/` | Type 7 `#3656` articulated motorized shuttle trolley + holiday wreath + laser smoked acrylic + decals + LEGO manual | Baseline | **DONE** |
| `02_Red_Line_Train/` | Red Line `#1900` CRRC subway car + laser glazing + decals + LEGO manual | Baseline | **DONE** |
| `03_BC_Shuttle_Bus/` | Boston College 40-ft Gillig flat-face shuttle bus + sign + laser glazing + decals + LEGO manual | Baseline | **DONE** |
| `04_MBTA_Yellow_Bus_2085/` | MBTA New Flyer Xcelsior `#2085` (Route 47) + laser glazing + LEGO manual | Baseline | **DONE** |
| `05_Reservoir_Station_Busway/` | Reservoir tunnel cave, curved rooftop bus loop, over-track plaza, stairs, open canopy, `"T Reservoir"` shelter + laser glass + LEGO manual | Baseline | **DONE** |
| `06_Longwood_Station/` | Longwood platform, curved shelter, granite retaining wall + laser glass + LEGO manual | Baseline | **DONE** |
| `07_Fenway_Station_and_Bridge/` | Fenway platform, shelter, Park Drive girder bridge, photo-exact SE corrugated-plastic switchback stairs + flat corrugated roof + laser amber panels + LEGO manual | Baseline | **DONE** |
| `08_Longfellow_Bridge/` | `38.8"` Salt-and-Pepper Bridge + 4 pylons + ramps + interlocking 3 mm laser baseplates + LEGO manual | Baseline | **DONE** |
| `09_Track_and_Baseplate/` | Snap-fit HO straight/curve tracks, bumpers, 3-tile interlocking credenza baseplate + LEGO manual | Baseline | **DONE** |
| `10_Docs_and_Build_Guides/` | Master Slicing Guide, Master Wiring & Electronics Guide, Laser Cutter Guide, `Firmware/code.py`, `mbta_cart_builder.html`, `Adherence_Scorecards/` | — | **DONE** |
| `11_Blue_Line_All_Eras_and_Aquarium/` | Blue Era 1 `0500` (`#0557`), Era 2 `0600` (`#0610`), Era 3 `0700` (`#0700`) + **Aquarium Station** (Long Wharf headhouse + `1:87` vault + `1:174` NEAq) + laser cuts + 2 LEGO manuals | **94% / 95% / 93% / 92% PASS** | **DONE** |
| `12_Orange_Line_All_Eras/` | Orange Era 1 `01100`, Era 2 `01200`, Era 3 `01400` (`#1458`) — 3rd-rail only + laser cuts + LEGO manual | **96% / 96% / 97% PASS** | **DONE** |
| `13_Mattapan_Trolley_and_Platform/` | Mattapan PCC Era 1 `#3003`, Era 2 `#3268`, Era 3 `#3263` + **Raised Timber Boarding Platform** (`Butler / Capen St`) + laser acrylic & wood lattice + LEGO manual | **93% / 93% / 94% / 93% PASS** | **DONE** |
| `14_Commuter_Rail_All_Eras/` | CR Era 1 `F40PH #1011` + Single Coach `#354`, Era 2 `GP40MC #1138` + Kawasaki `#746`, Era 3 `HSP46 #2034` + Rotem CTC-5 `#1803` + laser cuts + LEGO manual | **89.5% / 90.3% / 91.8% PASS** | **DONE** |

---

## 2. Open / Backlog Tasks Ready for Extra Agents

Extra agents picking up work should claim one item below, follow the exact `>= 85%` adherence loop + `verify_stls.py` gate, and sync via `scripts/upload_to_gdrive.py`:

1. **300-DPI Print-and-Apply Decal Sheets for New Expansion Lines (`11`–`14`)**
   - Generate crisp 300-DPI PNG decal sheets (with `50.0 mm` calibration bar matching `scripts/generate_decals.py`) for Blue Line (`0557/0610/0700`, `REVERE`, `BOWDOIN`, `WONDERLAND`, `AQUARIUM`), Orange Line (`01100/01200/1458`, `OAK GROVE`, `FOREST HILLS`), Mattapan (`3003/3268/3263`, `ASHMONT`, `PARK ST.`, `MATTAPAN-ASHMONT`, `CAPEN ST`), and Commuter Rail (`1011/354/1138/746/2034/1803`, `MBTA`, `(T)` roundels).
2. **Additional Green Line & Red Line Historical Eras (Parity w/ Blue & Orange!)**
   - **Green Line Historical Eras:** Boeing-Vertol US SLRV (1976–2007), Breda Type 8 (1999–present), CAF Type 9 (2018–present), CAF Type 10 Supercar (future), marked by era w/ plaques! (Type 7 `#3656` is already complete in `01/`.)
   - **Red Line Historical Eras:** Pullman `01400` Bluebirds (1963–1994), Pullman `01500/01600` Silverbirds (1969–present), UTDC `01700` (1988–present), Bombardier `01800` (1993–present), marked by era w/ plaques! (CRRC `01900` is already complete in `02/`.)
3. **Kendall Square Google Cambridge 3-Tower Campus Finalization**
   - Prototype CAD already exists in `cad/kendall_google_campus.scad` (untracked on dev VM; awaiting user confirmation between Option B compact `10.8"` vs Option B+ half-HO `1:174` `19.6"`). Split into `<= 180 mm` Prusa MINI+ STLs + smoked acrylic laser curtain walls + LEGO manual + `>= 85%` adherence check!
4. **Additional Iconic Boston Stations & Silver Line (Optional Future Phases)**
   - **Silver Line** articulated 60-ft New Flyer DE60LF/Xcelsior bus + Courthouse/South Station stop.
   - **Commuter Rail Iconic Station:** South Station granite neoclassical headhouse facade (`1:174` landmark scale over `1:87` HO platforms) or Back Bay arched brick portal.
   - **Orange Line Iconic Station:** Forest Hills clock tower & glass headhouse or Back Bay/Ruggles arched concourse.
