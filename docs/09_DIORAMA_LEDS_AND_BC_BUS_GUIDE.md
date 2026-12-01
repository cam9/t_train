# 09 — Green Line D-Branch Diorama (`v5.1`) LED Lighting & `1:87` HO BC Shuttle Bus Guide

> **Plug-and-Play Warm-White Diorama Glow (~\$10–\$14 total, ZERO soldering required!) + Bonus `1:87` HO Boston College ("BC Shuttle") Bus parked right at the Reservoir Bus Loop!**

![Upgraded v5.1 38.2" Boston Green Line D-Branch Diorama with Reservoir Bus Loop, BC Shuttle Bus, and Glowing LEDs](../renders/11_d_branch_full_diorama_cad.png)

![Close-Up: Reservoir Richardsonian Stone Portal, Illuminated Headhouse, Map Kiosk, Bus Loop & BC Shuttle Bus](../renders/18_reservoir_portal_and_bc_bus_closeup.png)

![Close-Up: Fenway Park Drive Riveted Steel Bridge, Stepped Granite Wing Piers, Catenary Gantry & Glowing Shelter](../renders/19_fenway_bridge_and_longwood_closeup.png)

---

## 1. What's New in the `v5.1` D-Branch Diorama Upgrade
1. **Reservoir Richardsonian Stone Portal (`station_reservoir_tunnel_cave.stl`):**
   - Continuous carved stone arch collar + **11 radial granite voussoirs + projecting central keystone**, flanking stepped corner buttress pilasters, **vintage portal wall sconce lanterns**, Chestnut Hill Ave parapet walls, and a **hollow illuminated 1888-inspired barrel-vaulted headhouse** with arched clerestory windows!
   - **Built-in LED pockets:** Full-length `10 × 3.8 mm` tunnel ceiling LED channel + vertical wire chimney to the illuminated headhouse + rear hidden cavern (`X = 2..17 mm`) with flat bottom USB cable exit!
2. **Reservoir Platform + Standing Map Kiosk + Reservoir Bus Loop (`station_reservoir_bus_loop.stl`):**
   - Clean Reservoir platform with beveled tactile warning strip, **MBTA CharlieCard Tap Fare Validator pedestal**, **standing MBTA D-Branch Map & Transfer Kiosk**, and bench — seamlessly meeting the **curved-curb Reservoir Busway Loop** with asphalt pull-in bay, boarding bench, tire alignment dimples, and snap-in **`BC SHUTTLE / 51 · 86`** bus stop sign (`bc_bus_stop_sign.stl`)!
3. **Longwood Station + Iconic Brookline Olmsted Stone Retaining Wall (`station_longwood_stone_wall.stl`):**
   - Smooth 24-point sweeping curved cantilevered canopy shelter with external structural arch ribs, suspended `"LONGWOOD"` station nameboard frame, slatted transit bench w/ armrests, CharlieCard fare validator, refined `"T"` lollipop sign, and Brookline's signature dressed-granite retaining wall with wrought-iron park fence!
4. **Fenway / Park Drive Emerald Necklace Bridge (`fenway_bridge_pier_x2.stl` + `fenway_bridge_deck.stl` + `fenway_bridge_catenary_gantry.stl`):**
   - **Stepped granite wing-wall buttress shoulders** with beveled stone caps, curved `45°` stone arch corbels, authentic **Park Drive riveted steel plate-girder fascia** with vertical web stiffeners & beveled granite corner newel posts, X-braced steel catenary H-gantry with ceramic insulators, and an **overhead underpass LED strip pocket** directly over the tracks!

---

## 2. Built-In Diorama `5V` Warm-White LED Lighting (Zero-Solder Option!)

Every single platform, curved shelter, bridge pier, tunnel cave, and the BC Shuttle Bus now has **hidden `3.5–6.0 mm` cable channels and recessed LED pockets built directly into the STLs** — so zero wires are visible from the front!

### Option A — Easiest Zero-Solder Setup (~\$7–\$10 Total!)
- **1× `5V` USB Warm-White (`2700K`) Micro Copper-Wire Fairy LED String (`3 m` / `30 LEDs`, ~\$7 on Amazon)**
- Plugs straight into ANY USB phone charger, power strip, or smart holiday timer plug!

### Option B — Ultra-Bright Architectural COB / Pre-Wired LED Setup (~\$12–\$15 Total)
- **1× `5V` Warm-White `2700K` `5 mm`-Wide Cuttable USB COB LED Strip (`1 m`, ~\$9)** OR **10-pack Pre-Wired `5V` `3 mm` Warm-White LEDs w/ Built-In Resistors (~\$6) + USB-A Pigtail (~\$3)**.

### Hidden Wire Routing Map (Zero Visible Wires!)
| Landmark | Built-In LED Pocket / Diffuser | Hidden Cable Route |
| :--- | :--- | :--- |
| **1. Reservoir Tunnel & Headhouse** | `10 × 3.8 mm` arch ceiling channel + hollow arched-window headhouse | Drops straight down the internal vertical chimney into the hidden rear cavern (`-X` back exit) |
| **2. BC Shuttle Bus (at Bus Loop)** | Hollow cabin + `bc_bus_diffuser_white.stl` + `Ø5.8 mm` floor port | Threads up through `station_reservoir_bus_loop.stl`'s bottom `6 mm` channel straight into bus center! |
| **3. Longwood Curved Shelter** | `6.0 × 2.4 mm` under-canopy channel + `shelter_led_diffuser_longwood_white.stl` | Drops down rear `2.2 mm` column groove → `Ø4.4 mm` platform hole → `6 × 3.6 mm` under-platform chase! |
| **4. Fenway Park Drive Underpass** | `10.4 × 43 × 2.6 mm` under-deck pocket directly over HO track | Routes cleanly down the **REAR (`+Y`)** `4.8 mm` vertical pier wire chase (front granite stays 100% solid!) |
| **5. Fenway Curved Shelter** | `6.0 × 2.4 mm` under-canopy channel + `shelter_led_diffuser_fenway_white.stl` | Drops down rear column groove → platform wire hole → under-platform cable chase! |

---

## 3. Bonus Credit: `1:87` HO Boston College ("BC Shuttle") Bus (`41.0 g` Total!)

![1:87 HO Boston College Shuttle Bus Multi-Color Hero Render](../renders/20_bc_shuttle_bus_iso.png)

![BC Shuttle Bus 5-Part Click-Together Multi-Color Exploded Stack](../renders/21_bc_shuttle_bus_exploded.png)

Modeled after Boston College's real 40-ft Gillig / New Flyer low-floor transit coaches serving the Reservoir MBTA Busway (`140.0 × 29.6 × 35.6 mm` — true `1:87` HO scale matched to `#3656`!). Every piece prints flat on the **Prusa MINI+** with **zero supports**:

| STL File (`stl/bc_shuttle_bus/...`) | Filament Color (`1.75 mm` PLA) | Grams | Notes |
| :--- | :--- | ---: | :--- |
| `bc_bus_chassis_black.stl` | **Matte Black** (coworker spool!) | `10.9 g` | Chassis pan, 4 deep-dish tires (wide rear duals!), slim front bike rack, `Ø5.8 mm` LED port |
| `bc_bus_lower_white.stl` | **Matte White** (coworker spool!) | `8.1 g` | Low-floor body skirt, headlight buckets, bi-parting door seams, rear engine louvers |
| `bc_bus_stripe_maroon.stl` | **BC Maroon** *(or your pooled **MBTA Red**!)* | `4.6 g` | Wrap-around BC beltline stripe (`100%` snap-aligned!) |
| `bc_bus_upper_black.stl` | **Matte Black** (coworker spool!) | `6.1 g` | Panoramic transit windows, front windshield, `"BC SHUTTLE"` headsign notch, side mirrors |
| `bc_bus_roof_white.stl` | **Matte White** (coworker spool!) | `8.6 g` | Crowned transit roof, Thermo King rooftop HVAC pod w/ 3 condenser fans, dual escape hatches |
| `bc_bus_diffuser_white.stl` | **Matte White** (coworker spool!) | `2.7 g` | `0.5 mm` translucent cabin light diffuser (makes all windows & `"BC SHUTTLE"` sign glow!) |
| **Total BC Shuttle Bus** | **Uses your existing White + Black + Red/Maroon!** | **`41.0 g`** | **+\$0 extra spools needed** if printed with your pooled Red/Maroon, White & Black! |

### Printable 300-DPI Decals (Bus Livery + Station Nameboards + Map Kiosk!)
Print [`renders/bc_bus_and_d_branch_decals_300dpi.png`](../renders/bc_bus_and_d_branch_decals_300dpi.png) at **100% scale** on `4×6"` photo paper or matte sticker paper for crisp `"BOSTON COLLEGE • EAGLE TRANSIT"` maroon/gold side stripes, backlit `"BC SHUTTLE"` amber front headsigns, `"RESERVOIR"` / `"LONGWOOD"` / `"FENWAY"` station nameboards, `"BC SHUTTLE / 51 · 86"` bus stop plaques, and the Reservoir Platform MBTA system map poster!
