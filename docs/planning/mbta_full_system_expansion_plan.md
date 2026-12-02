# MBTA Full-System Era Expansion — Master Planning Document

> [!IMPORTANT]
> **Quality Gate (Strict Adherence Loop):** Every single train era and landmark below is built in OpenSCAD, exported to watertight zero-support Prusa MINI+ (`≤ 180 mm`) multi-color STLs + `1:1 mm` laser-cut SVG/DXF sheets, rendered from matching camera angles alongside the real reference photos below, and graded by an independent **`adherence-reviewer`** subagent on a **0–100% fidelity rubric**. Any model scoring **< 85%** is automatically revised and re-reviewed until it certifies **≥ 85% real-world adherence**.

---

## 1. Fleet & Landmark Architecture Overview

### Era Marking Strategy (Every Train Unmistakably Marked by Era!)
Every train era model includes **three built-in era identifiers** so eras are instantly readable on the shelf AND in the slicer:
1. **Raised Underframe / Chassis Era Plaque** (embossed directly on bottom chassis & track-side sill): e.g., `BLUE ERA 1 • 0500 (1924–1980)`, `ORANGE ERA 3 • 01400 (2019+)`, `MATTAPAN ERA 3 • PCC HERITAGE (2000+)`, `CR ERA 2 • GP40MC + KAWASAKI (1997–2014)`.
2. **Matching Prototype Car / Road Numbers** (embossed/decal-ready on nose & sides): `#0557`, `#0610`, `#0700`, `#01100`, `#01200`, `#1458`, `#3003`, `#3268`, `#3263`, `#1011/#354`, `#1138/#746`, `#2034/#1803`.
3. **Optional Snap-In Trackside Era Display Stand Plaque** (prints flat in 2 colors via M600 filament swap!) showing the Line Color, Era Number, Car Class, and Service Years.

### Prusa MINI+ (`180 × 180 × 180 mm`) & Laser-Cut Rules
- **Short Vehicles (`≤ 172 mm`):** Blue Line (`166–171 mm`) and Mattapan PCC (`163 mm`) print as **single continuous HO-length shells** on a Prusa MINI+ (`0` mid-car seam!), split vertically by filament color band (Lower Body / Stripe / Window Band / Roof / Chassis) with integrated snap-fit registration lips (`tol = 0.25 mm`).
- **Long Vehicles (`193–299 mm`):** Orange Line (`193–228 mm`) and Commuter Rail Locomotives & Coaches (`197–299 mm`) split cleanly into **interlocking front/rear halves (`≤ 150 mm` per piece)** using concealed dovetail/alignment bulkheads, matching our proven `red_line_train.scad` architecture.
- **100% Zero Supports:** All roof domes, window arches, pantographs, trolley poles, and underframes are oriented flat on `Z = 0` with `≤ 45°` self-supporting fillets and verified `WT? YES` (`Simple: yes`) via `scripts/verify_stls.py`.
- **Per-Object Laser Cuts & LEGO Manuals:** Every phase automatically outputs `1:1 mm` SVG + DXF laser-cut glazing/panel sheets, a LEGO-grade visual step-by-step PDF/PNG manual, per-STL Prusa MINI+ slicing settings, and uploads straight into the shared **`MBTA_Train_Diorama`** Google Drive folder (`camlunt@google.com` full access).

---

## 2. Phase 1 — MBTA Blue Line (All 3 Eras) + Aquarium Station

> [!NOTE]
> **Blue Line Scale Signature:** Real Blue Line cars are **47–49 ft long × 8.6–9.25 ft wide** (built for tight East Boston tunnel & Bowdoin loop curves) — visibly shorter and stubbier than Red/Orange Line cars — AND carry **dual-mode power collection** (third-rail shoes underground + **rooftop pantographs** north of Airport Station!).

### Phase 1 Reference Gallery (Real-World Targets)

````carousel
![Blue Line Era 1 (1924–1980) — St. Louis #3 car #0557 at Wonderland w/ diamond pantograph & roof resistor grids](Reference_Photos/blue_era1_0500.jpg)
<!-- slide -->
![Blue Line Era 1 Companion — Pullman #1/#2 car #0519 (1967) w/ iconic rooftop drum headlight & MTA slate-blue livery](Reference_Photos/blue_era1_0519_pullman.jpg)
<!-- slide -->
![Blue Line Era 2 (1978–2009) — Hawker Siddeley #4 car #0610 w/ sky/royal blue lower body, white upper band & fluted skirt](Reference_Photos/blue_era2_0600.jpg)
<!-- slide -->
![Blue Line Era 3 (2008–Present) — Siemens #5 car (0700-series) w/ sculpted black cab mask, royal blue waist stripe & single-arm pantograph](Reference_Photos/blue_era3_0700.jpg)
<!-- slide -->
![Aquarium Station Main Long Wharf Headhouse — 2003 Harry Ellenzweig sloped trapezoidal steel-and-glass frame straddling red-brick spine wall](Reference_Photos/aquarium_station_headhouse.jpg)
<!-- slide -->
![Aquarium Station Aerial — Dual Long Wharf east headhouses, central brick fin spine wall, overhead aluminum truss & glass elevator tower](Reference_Photos/aquarium_station_entrance_2.jpg)
````

### Phase 1 Exact Build Matrix

| Deliverable | Era / Service Years | 1:87 HO Dimensions (mm) | Key Visual Adherence Features | Filament Colors |
| :--- | :--- | :--- | :--- | :--- |
| **Blue Era 1 — `0500` Series** (`#0557`) | **Era 1** (`1924–1980`) | `169.9 × 30.1 × 39.7` (1-pc MINI+!) | Arched monitor roof, **full-length roof resistor grids**, **diamond scissor pantograph**, flat riveted nose w/ `"REVERE"` transom & round `(T)` emblem, 2 door pairs/side, rounded windows | MBTA Blue, White, Silver Roof, Charcoal |
| **Blue Era 2 — `0600` Series** (`#0610`) | **Era 2** (`1978–2009`) | `171.1 × 32.4 × 40.9` (1-pc MINI+!) | Boxy PATH-derived aluminum shell w/ **rounded upper brow**, recessed center end door, **twin rectangular stainless light cages**, fluted lower sides, louvered roof resistor box + pantograph | Sky/Royal Blue, White, Silver/Grey, Charcoal |
| **Blue Era 3 — `0700` Series** (`#0700`) | **Era 3** (`2008–Present`) | `168.2 × 32.4 × 41.4` (1-pc MINI+!) | Sleek stainless body, **sculpted black-framed recessed front cab mask**, flush center door, amber `"WONDERLAND"` LED brow, bold royal-blue lower waist band, **low-profile HVAC pods + single-arm Z-pantograph** | Stainless Silver, Royal Blue, Matte Black, Charcoal |
| **Aquarium Station + Waterfront Landmark** | Modern (`2003–Present`) | **Subway Bore:** True `1:87 HO` (`48 × 52 mm` cutaway)<br>**Headhouse & Waterfront Plaza:** Matched to **Kendall Office Option B+ (`1:174` landmark backdrop + `1:87` Long Wharf sloped glass/brick headhouse)** | Sloped **trapezoidal brushed-aluminum portal** straddling **protruding red-brick central spine wall**, gridded laser-cut clear acrylic skylight panels, twin glass door bays + Blue `AQUARIUM / TO TRAINS` fascia, `(T)` lollipop, overhead steel truss to glazed elevator tower, AND **1:87 cutaway underground Blue Line vault** w/ triple-arch ceiling & Jun Kaneko black-and-white tile bands! | Terracotta Brick, Silver/Aluminum, MBTA Blue, Granite Grey, Clear 1.5 mm Laser Acrylic |

---

## 3. Phase 2 — MBTA Orange Line (All 3 Eras)

> [!NOTE]
> **Orange Line Scale Signature:** Heavy-rail 3rd-rail subway (**NO pantographs!**), 3 door pairs per side, `9'3"` wide (`32.4 mm` in 1:87 — visibly slimmer than Red Line's `10'0"` / `34 mm`). Era 1 (`01100`) is shorter (`55 ft / 192.7 mm`), while Era 2 (`01200`) and Era 3 (`01400`) are full `65 ft / 227.7 mm` cars split cleanly in two interlocking `114 mm` halves for Prusa MINI+.

### Phase 2 Reference Gallery (Real-World Targets)

````carousel
![Orange Line Era 1 (1957–1981) — Pullman-Standard #11 (01100-series) on the Main Line El w/ semicircular arch roof & twin upper marker lamps](Reference_Photos/orange_era1_01100.jpg)
<!-- slide -->
![Orange Line Era 2 (1980–2022) — Hawker Siddeley #12 (01200-series) at Assembly Station w/ bright orange wrap, white upper band & fluted stainless skirts](Reference_Photos/orange_era2_01200.jpg)
<!-- slide -->
![Orange Line Era 3 (2019–Present) — CRRC #14 (01400-series, car #1458) at Oak Grove w/ sculpted black mask, vibrant orange U-ring, vertical LED bars & corrugated roof](Reference_Photos/orange_era3_01400.jpg)
````

### Phase 2 Exact Build Matrix

| Deliverable | Era / Service Years | 1:87 HO Dimensions (mm) | Key Visual Adherence Features | Filament Colors |
| :--- | :--- | :--- | :--- | :--- |
| **Orange Era 1 — `01100` Series** (`#01100`) | **Era 1** (`1957–1981`) | `192.7 × 32.7 × 41.4` (`2 × 96.4 mm` halves) | Shorter 55-ft Main Line El body, **smooth semicircular arched roof**, flat grey front face w/ center storm door, twin squarish cab windows, **protruding twin upper marker lamps**, burnt-orange sides | Burnt Orange, Silver/Grey, Charcoal |
| **Orange Era 2 — `01200` Series** (`#01200`) | **Era 2** (`1980–2022`) | `227.7 × 32.4 × 41.9` (`2 × 113.9 mm` halves) | Boxy 65-ft Hawker Siddeley car, flat nose w/ curved brow & `"OAK GROVE"` sign, **bright orange wrap + crisp white upper window band + grey roof cap**, **twin rectangular stainless bumper light cages**, fluted lower stainless skirt, 3 doors/side | Bright Orange, White, Silver/Grey, Charcoal |
| **Orange Era 3 — `01400` Series** (`#1458`) | **Era 3** (`2019–Present`) | `227.7 × 32.4 × 42.0` (`2 × 113.9 mm` halves) | Modern CRRC sculpted stainless body, **gloss-black curved front mask bordered by vibrant orange U-ring & cheeks**, **vertical triple-bar LED markers**, dual round LED headlights, bold orange `(T)` badge, corrugated roof w/ flush HVAC grilles | Bright Orange, Stainless Silver, Matte Black, Charcoal |

---

## 4. Phase 3 — Mattapan High-Speed Line PCC Trolley (All 3 Eras) + Raised Boarding Platform

> [!NOTE]
> **Mattapan PCC Signature:** Narrowest & sleekest vehicle on the MBTA (`46'5" × 8'4"` → `162.7 × 29.2 mm` in 1:87 HO — prints in **one seamless piece** on Prusa MINI+!), featuring the unmistakable **Art Deco bullet-rounded nose**, V-split sloped windshields, **single winged chrome headlight**, standee windows, and **rear-mounted trolley pole**! Paired with an authentic **raised mini-high timber boarding platform** (Butler / Capen Street style) with wooden lattice skirt, steel ADA handrail, hinged diamond-plate bridge plate, and overhead tubular canopy.

### Phase 3 Reference Gallery (Real-World Targets)

````carousel
![Mattapan PCC Era 1 (1945–1968) — MTA Classic Wartime PCC #3003 in burnt orange, cream window band & cream roof w/ winged single headlight](Reference_Photos/mattapan_pcc_era1_mta.jpg)
<!-- slide -->
![Mattapan PCC Era 2 (1968–1999) — MBTA Green/White PCC #3268 w/ forest-green lower body, white upper band, grey roof spine & trolley pole](Reference_Photos/mattapan_pcc_era2_green.jpg)
<!-- slide -->
![Mattapan PCC Era 3 (2000–Present) — Refurbished Heritage PCC #3263 at Capen Street w/ tangerine/cream/maroon livery & prominent white rooftop AC pod](Reference_Photos/mattapan_pcc_era3_heritage.jpg)
<!-- slide -->
![Mattapan Raised Platform — Mini-high timber boarding ramp at Butler Station w/ stained wood deck, lattice skirt, ADA pipe handrail, diamond-plate bridge & tubular canopy](Reference_Photos/mattapan_raised_platform.jpg)
````

### Phase 3 Exact Build Matrix

| Deliverable | Era / Service Years | 1:87 HO Dimensions (mm) | Key Visual Adherence Features | Filament Colors |
| :--- | :--- | :--- | :--- | :--- |
| **Mattapan PCC Era 1 — MTA Classic** (`#3003`) | **Era 1** (`1945–1968`) | `162.7 × 29.2 × 35.3` (1-pc MINI+!) | Bullet-rounded streamlined Art Deco shell, V-split windshields, **chrome winged single headlight**, clean low-profile **cream roof** (NO AC pod!), burnt-orange body + maroon beltline stripe, rear trolley pole | Burnt Orange, Cream, Maroon, Charcoal |
| **Mattapan PCC Era 2 — MBTA Green/White** (`#3268`) | **Era 2** (`1968–1999`) | `162.7 × 29.2 × 35.8` (1-pc MINI+!) | Iconic **MBTA Forest Green lower body**, crisp white window band, **grey roof w/ raised central vent spine**, circular `(T)` side badge, winged headlight, rear trolley pole | MBTA Green, White, Silver/Grey, Charcoal |
| **Mattapan PCC Era 3 — Heritage Refurb** (`#3263`) | **Era 3** (`2000–Present`) | `162.7 × 29.2 × 39.7` (1-pc MINI+!) | Rebuilt Mattapan Tangerine Orange + Cream + Maroon stripe, silver-grey roof topped by the **unmistakable bulky white rounded rooftop AC pod**, black ribbed anti-climber, `"MATTAPAN-ASHMONT"` sign, trolley pole | Tangerine Orange, Cream, Maroon, White, Silver, Charcoal |
| **Mattapan Raised Boarding Platform** (`Butler / Capen St`) | Modern (`1990s–Present`) | `176.0 × 44.0 × 44.0` (fits MINI+!) | Asphalt ground deck w/ yellow tactile strip + **raised dark-timber mini-high boarding ramp** (sloped plank deck, wooden rail slats, ADA pipe handrail, **lattice skirt** underneath, hinged **diamond-plate wheelchair bridge plate**), silver tubular overhead canopy, and **Red Line `CAPEN ST / MATTAPAN` sign** | Dark Brown Timber, Concrete/Asphalt Grey, Silver/Aluminum, MBTA Red, Yellow |

---

## 5. Phase 4 — MBTA Commuter Rail Fleet (All 3 Eras — Locomotive + Matching Coach)

> [!NOTE]
> **Commuter Rail Scale Signature:** Heavy-rail AAR loading gauge (`15'6"` tall → **`54.8 mm` in 1:87 HO** — nearly **40% taller** than subway cars!). Each era pairs the signature **locomotive** with its iconic **matching coach** (single-level for Era 1, Kawasaki bi-level for Era 2, Hyundai Rotem bi-level cab car for Era 3), split cleanly into `≤ 150 mm` interlocking halves for Prusa MINI+ zero-support printing!

### Phase 4 Reference Gallery (Real-World Targets)

````carousel
![Commuter Rail Era 1 Loco (1978–1990s) — EMD F40PH #1011 full-width cowl body, purple/yellow band, brass bell & stacked headlights](Reference_Photos/cr_era1_f40ph.jpg)
<!-- slide -->
![Commuter Rail Era 1 Coach — Single-level fluted Pullman BTC-1 (#354) & smooth MBB BTC-3 (#517) stainless coaches w/ purple window band](Reference_Photos/cr_era1_single_coach.jpg)
<!-- slide -->
![Commuter Rail Era 2 Loco (1997–2014) — GMD GP40MC #1138 wide Canadian comfort cab, narrow recessed long hood, external walkways & flared radiator](Reference_Photos/cr_era2_gp40mc.jpg)
<!-- slide -->
![Commuter Rail Era 2 Coach — Kawasaki Bi-Level #746 (BTC-4) w/ chamfered upper roof shoulders, 8+8 stacked windows & stepped purple band](Reference_Photos/cr_era2_kawasaki_bilevel.jpg)
<!-- slide -->
![Commuter Rail Era 3 Loco (2014–Present) — MPI HSP46 #2034 sculpted faceted purple nose, yellow V-chevron, pill numberboard pods & giant side (T) roundel](Reference_Photos/cr_era3_hsp46.jpg)
<!-- slide -->
![Commuter Rail Era 3 Coach — Hyundai Rotem Bi-Level Cab Car #1803 (CTC-5) w/ squared stainless cab nose, recessed dark roof brow & smooth bi-level sides](Reference_Photos/cr_era3_rotem_bilevel.jpg)
````

### Phase 4 Exact Build Matrix

| Deliverable | Era / Service Years | 1:87 HO Dimensions (mm) | Key Visual Adherence Features | Filament Colors |
| :--- | :--- | :--- | :--- | :--- |
| **CR Era 1 — EMD F40PH (`#1011`) + Single-Level Coach (`#354`)** | **Era 1** (`1978–1990s`) | Loco: `196.8 × 37.1 × 54.8`<br>Coach: `228.0* × 35.0 × 47.3` | **F40PH:** Flat vertical cowl nose, dual stacked center headlights, recessed `1011` numberboards flanking brass bell, 3-chime horn, black snowplow, purple/yellow band.<br>**Coach:** Noticeably lower single-level roof (`47.3 mm`), fluted stainless skirt & roof, single row of rectangular windows inside purple/yellow band | MBTA Commuter Purple, Stainless Silver, Signal Yellow, Matte Black |
| **CR Era 2 — GMD GP40MC (`#1138`) + Kawasaki Bi-Level (`#746`)** | **Era 2** (`1997–2014`) | Loco: `219.6 × 36.2 × 54.0`<br>Coach: `240.0* × 35.0 × 54.3` | **GP40MC:** Unmistakable **hood-unit silhouette** — wide Canadian comfort cab + narrow long hood + open side walkways w/ yellow handrails + flared black radiator box.<br>**Kawasaki:** Tall 15.5-ft bi-level w/ **45° chamfered upper roof shoulders**, corrugated roof, 8+8 stacked dark windows, purple stripe stepping down at end doors | MBTA Commuter Purple, Stainless Silver, Signal Yellow, Matte Black |
| **CR Era 3 — MPI HSP46 (`#2034`) + Rotem Bi-Level Cab (`#1803`)** | **Era 3** (`2014–Present`) | Loco: `248.7 × 35.0 × 53.9`<br>Coach: `240.0* × 35.0 × 54.3` | **HSP46:** Sculpted **faceted purple aerodynamic nose**, brow headlight pod, black pill-shaped `2034` pods, **yellow V-chevron** above black pilot, massive side `(T)` emblem.<br>**Rotem CTC-5:** Smooth stainless bi-level, squared cab front w/ black center diaphragm & **dark recessed roof brow** w/ red markers & horn | MBTA Commuter Purple, Stainless Silver, Signal Yellow, Matte Black |

*\*Note: Commuter Rail coaches use selective-compression shelf length (`228–240 mm`, ~78% length, 100% true 1:87 HO width & height) so they fit neatly alongside our `216–229 mm` HO Green/Red/Orange trains AND split cleanly into two `114–120 mm` Prusa MINI+ halves (full 299 mm scale option also parameterized!).*

---

## 6. Subagent Execution & ≥ 85% Adherence Review Loop

```mermaid
flowchart LR
    A["1. Phase CAD Builder Subagent (OpenSCAD + Multi-Color STLs + Laser Cuts)"] --> B["2. Automated Geometry Gate (verify_stls.py: MINI<=180mm, WT=YES)"]
    B --> C["3. Multi-Angle Render + Side-by-Side Photo Composite"]
    C --> D["4. Independent adherence-reviewer Subagent (0–100% Rubric)"]
    D -->|"< 85%: REVISE w/ mm-exact fix list"| A
    D -->|">= 85%: CERTIFIED PASS"| E["5. LEGO Manual + Slicing Guide + Git Push + Google Drive Upload"]
```

### Adherence Rubric (100 Points — Pass Threshold ≥ 85%)
| Category | Weight | What the `adherence-reviewer` Inspects via `view_file` |
| :--- | :---: | :--- |
| **1. Overall Silhouette & Proportions** | 25% | L×W×H ratio, roof curvature/chamfers, stubby Blue vs long Orange vs tall Commuter Rail vs sleek PCC |
| **2. Front Face / Nose & Cab Geometry** | 20% | Windshield rake & split, destination brow, headlights/LED bars/wings, end door, plow/anti-climber |
| **3. Side Window & Door Rhythm** | 20% | Exact door count (2 vs 3 vs end vestibules), window count & corner radii, fluted vs smooth sides |
| **4. Livery & Multi-Color Band Alignment** | 15% | Exact stripe elevations, front mask color splits, roof colors, yellow pinstripes/chevrons |
| **5. Roof & Underframe Signature Equipment** | 10% | Diamond vs single-arm pantograph, trolley pole, PCC Era 3 AC pod, radiator flares, exhausts/horns |
| **6. Era Marking & Distinctiveness** | 10% | Embossed Era plaque + car number clearly readable; unmistakable visual separation across all eras |

### Target Google Drive Expansion Folders (inside `MBTA_Train_Diorama`)
- `11_Blue_Line_All_Eras_and_Aquarium/` (`Era1_0500/`, `Era2_0600/`, `Era3_0700/`, `Aquarium_Station/`, each with `STLs/`, `Laser_Cuts/`, `LEGO_Manual.pdf`, `Slicing_Guide.md`, `Adherence_Scorecard.md`)
- `12_Orange_Line_All_Eras/` (`Era1_01100/`, `Era2_01200/`, `Era3_01400/`)
- `13_Mattapan_Trolley_and_Platform/` (`Era1_MTA_PCC/`, `Era2_MBTA_Green_PCC/`, `Era3_Heritage_PCC/`, `Raised_Boarding_Platform/`)
- `14_Commuter_Rail_All_Eras/` (`Era1_F40PH_SingleLevel/`, `Era2_GP40MC_Kawasaki/`, `Era3_HSP46_Rotem/`)

---

## 7. Execution Sequence
1. **Immediate (In Progress):** Finish uploading LEGO-grade manuals, per-STL Prusa MINI+ slicing guides, master wiring/firmware guides, and shopping cart HTML for existing folders `01–10` into Drive (`camlunt@google.com`).
2. **Phase 1 Kickoff (Next):** Launch parallel CAD builder subagents for **Blue Line Eras 1–3 (`0500`, `0600`, `0700`)** + **Aquarium Station** → run `verify_stls.py` → submit to **`adherence-reviewer`** until **≥ 85% certified** → generate laser cuts & LEGO manuals → push to GitHub & upload to Drive!
3. **Phase 2:** **Orange Line Eras 1–3 (`01100`, `01200`, `01400`)** → `≥ 85%` adherence loop → Drive upload.
4. **Phase 3:** **Mattapan PCC Eras 1–3 + Raised Boarding Platform** → `≥ 85%` adherence loop → Drive upload.
5. **Phase 4:** **Commuter Rail Eras 1–3 (F40PH+Single, GP40MC+Kawasaki, HSP46+Rotem)** → `≥ 85%` adherence loop → Drive upload.
