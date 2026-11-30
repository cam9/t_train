#!/usr/bin/env python3
"""
Generates v4.0 1:87 HO Technical Blueprints:
  1. renders/06_track_layout_blueprints.png — Exact 38.2" Reservoir Tunnel <-> Longwood <-> Fenway Bridge
     Credenza Track Plan with Hidden Underside Magnet Locations & Clearances!
  2. renders/07_wiring_schematic.png — Complete QT Py SAMD21 + Charger BFF + DRV8833 + GW1812-N20
     Auto-Reversing Shuttle + Directional LEDs + Optional Real Brass Solenoid Bell Schematic!
"""
import os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, Rectangle, Circle
import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RENDERS = os.path.join(ROOT, "renders")
os.makedirs(RENDERS, exist_ok=True)


def make_track_blueprint():
    fig, ax = plt.subplots(figsize=(16, 7.6), dpi=170, facecolor="#F8FAFC")
    ax.set_facecolor("#FFFFFF")
    ax.set_xlim(-35, 1005)
    ax.set_ylim(-95, 185)
    ax.set_aspect("equal")

    fig.suptitle('MBTA GREEN LINE D-BRANCH (1:87 HO) — 38.2" CREDENZA TRACK & MAGNET BLUEPRINT (v4.0)',
                 fontsize=15, fontweight="bold", color="#0F172A", y=0.96)
    ax.set_title('7× 135 mm 3D-Printed Plastic Straights (945 mm) + 2× Bumpers = 970 mm (38.2")  •  Zero Metal Rails!',
                 fontsize=11, color="#065F46", fontweight="bold", pad=10)

    # Credenza 39" x 9" (990 x 228 mm) bounding outline
    ax.add_patch(Rectangle((-20, -68), 990, 228, facecolor="#F5EFE6", edgecolor="#78350F", lw=2.0, ls="--", zorder=0))
    ax.text(475, 166, 'YOUR CREDENZA FRONT STRIP (~39" × 9" / 990 × 228 mm) — Ceramic Village sits along top edge',
            ha="center", va="bottom", fontsize=9.5, fontweight="bold", color="#78350F")

    # 7x 135 mm Straight Track Segments
    for i in range(7):
        x0 = i * 135.0
        col = "#334155" if i % 2 == 0 else "#475569"
        ax.add_patch(Rectangle((x0, -14.25), 135.0, 28.5, facecolor=col, edgecolor="#0F172A", lw=0.8, zorder=2))
        ax.plot([x0, x0 + 135], [-9.2, -9.2], color="#CBD5E1", lw=1.2, zorder=3)
        ax.plot([x0, x0 + 135], [ 9.2,  9.2], color="#CBD5E1", lw=1.2, zorder=3)
        ax.text(x0 + 67.5, -24, f"Track #{i+1}\n(135mm)", ha="center", va="top", fontsize=7.8, color="#334155", fontweight="bold")

    # Bumpers at ends
    ax.add_patch(Rectangle((-16, -14.25), 16, 28.5, facecolor="#991B1B", edgecolor="#111", lw=0.9, zorder=3))
    ax.add_patch(Rectangle((945, -14.25), 16, 28.5, facecolor="#991B1B", edgecolor="#111", lw=0.9, zorder=3))

    # 1. RESERVOIR TUNNEL PORTAL CAVE (X = -14..98) + Platform (X = 102..227)
    ax.add_patch(FancyBboxPatch((-14, -34), 112, 68, boxstyle="round,pad=0.3,rounding_size=2",
                                facecolor="#D6D3CD", edgecolor="#44403C", lw=1.6, alpha=0.88, zorder=4))
    ax.text(42, 82, "1. RESERVOIR TUNNEL CAVE\n(112 × 68 mm)\nTrain pulls partway inside!", ha="center", va="bottom",
            fontsize=8.6, fontweight="bold", color="#1C1917",
            bbox=dict(boxstyle="round,pad=0.25", facecolor="#FEFCE8", edgecolor="#A8A29E"))
    ax.add_patch(Rectangle((102, 18), 125, 30, facecolor="#94A3B8", edgecolor="#334155", lw=1.0, zorder=3))
    ax.text(164, 54, "Reservoir Platform (125mm)", ha="center", va="bottom", fontsize=8.2, fontweight="bold", color="#334155")

    # 2. LONGWOOD STOP (X = 460..565)
    ax.add_patch(Rectangle((460, 18), 105, 28, facecolor="#94A3B8", edgecolor="#334155", lw=1.0, zorder=3))
    ax.add_patch(Rectangle((478, 30), 68, 14, facecolor="#047857", edgecolor="#064E3B", lw=1.0, zorder=4))
    ax.add_patch(Circle((555, 28), 5.5, facecolor="#FFFFFF", edgecolor="#0F172A", lw=1.2, zorder=5))
    ax.text(555, 28, "T", ha="center", va="center", fontsize=6.5, fontweight="bold", zorder=6)
    ax.text(512, 54, "2. LONGWOOD STOP\n(Curved Shelter + 'T' Sign)", ha="center", va="bottom",
            fontsize=8.6, fontweight="bold", color="#065F46")

    # 3. FENWAY OVERPASS BRIDGE (X = 710..768) + CATENARY GANTRY (X = 702) + FENWAY PLATFORM (X = 782..907)
    ax.add_patch(Rectangle((710, -48), 58, 96, facecolor="#5EEAD4", edgecolor="#0F766E", lw=1.6, alpha=0.55, zorder=5))
    ax.add_patch(Rectangle((710, -48), 58, 26, facecolor="#A8A29E", edgecolor="#44403C", lw=1.2, zorder=6))
    ax.add_patch(Rectangle((710,  22), 58, 26, facecolor="#A8A29E", edgecolor="#44403C", lw=1.2, zorder=6))
    ax.plot([702, 702], [-28, 28], color="#0F172A", lw=3.2, zorder=6)
    ax.text(739, 55, "3. FENWAY BRIDGE\n& Catenary Gantry\n(58 × 96 × 66mm H)", ha="center", va="bottom",
            fontsize=8.6, fontweight="bold", color="#0F766E",
            bbox=dict(boxstyle="round,pad=0.25", facecolor="#F0FDFA", edgecolor="#5EEAD4"))
    ax.add_patch(Rectangle((782, 18), 125, 30, facecolor="#94A3B8", edgecolor="#334155", lw=1.0, zorder=3))
    ax.add_patch(Rectangle((802, 30), 82, 14, facecolor="#047857", edgecolor="#064E3B", lw=1.0, zorder=4))
    ax.text(845, 55, "4. FENWAY STATION\n(125mm + Shelter)", ha="center", va="bottom", fontsize=8.4, fontweight="bold", color="#334155")

    # 3 HIDDEN UNDERSIDE NEODYMIUM MAGNET POSITIONS (Trigger Car A Belly Reed Switch!)
    mags = [
        (111.0, "MAGNET #1\n(Track #1, X=111mm)\nStops #3656 in\nReservoir Tunnel!"),
        (472.5, "MAGNET #2 (Optional)\n(Track #4, X=67.5mm)\n3.2s Passenger Pause\nat Longwood!"),
        (834.0, "MAGNET #3\n(Track #7, X=24mm)\nStops #3656 at\nFenway Platform!"),
    ]
    for mx, mlabel in mags:
        ax.add_patch(Circle((mx, 0), 7.5, facecolor="#EF4444", edgecolor="#7F1D1D", lw=1.5, zorder=7))
        ax.text(mx, 0, "M", ha="center", va="center", fontsize=7.5, fontweight="bold", color="white", zorder=8)
        ax.annotate(mlabel, xy=(mx, -8), xytext=(mx, -58),
                    ha="center", va="top", fontsize=8.0, fontweight="bold", color="#991B1B",
                    arrowprops=dict(arrowstyle="->", color="#DC2626", lw=1.5),
                    bbox=dict(boxstyle="round,pad=0.25", facecolor="#FEF2F2", edgecolor="#FCA5A5"))

    # Show 1:87 HO #3656 Trolley footprint (229 x 30.7 mm)
    ax.add_patch(Rectangle((230, -15.3), 109.5, 30.6, facecolor="#00843D", edgecolor="#052E16", lw=1.3, alpha=0.92, zorder=6))
    ax.add_patch(Rectangle((349.7, -15.3), 109.5, 30.6, facecolor="#00843D", edgecolor="#052E16", lw=1.3, alpha=0.92, zorder=6))
    ax.add_patch(Rectangle((339.5, -13.5), 10.2, 27.0, facecolor="#475569", edgecolor="#0F172A", lw=1.0, zorder=6))
    ax.text(344.6, 0, "1:87 HO #3656 (9.0\" / 229mm)", ha="center", va="center", fontsize=8.0, fontweight="bold", color="white", zorder=7)

    ax.set_xlabel("Track Position Along Credenza (mm  •  970 mm = 38.2 inches)", fontsize=10, fontweight="bold", color="#334155")
    ax.set_ylabel("Depth (mm)", fontsize=10, fontweight="bold", color="#334155")
    ax.grid(True, color="#E2E8F0", lw=0.6, zorder=0)
    plt.tight_layout(rect=[0, 0, 1, 0.93])
    out = os.path.join(RENDERS, "06_track_layout_blueprints.png")
    plt.savefig(out, dpi=170)
    plt.close(fig)
    print(f"Generated {out}")


def make_wiring_schematic():
    fig, ax = plt.subplots(figsize=(16, 9.2), dpi=170, facecolor="#F8FAFC")
    ax.set_facecolor("#FFFFFF")
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 62)
    ax.axis("off")

    fig.suptitle('MBTA GREEN LINE #3656 (1:87 HO) — AUTO-SHUTTLE & BRASS BELL WIRING SCHEMATIC (v4.0)',
                 fontsize=15.5, fontweight="bold", color="#0F172A", y=0.965)
    fig.text(0.5, 0.925, 'All boards sit flat BELOW the window line!  •  Drag-and-drop CircuitPython code.py  •  1-Plug USB-C Charging in Car B Belly',
             ha="center", fontsize=10.5, color="#065F46", fontweight="bold")

    def box(x, y, w, h, title, body, fc, ec, tc="#0F172A"):
        ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.4,rounding_size=1.2",
                                    facecolor=fc, edgecolor=ec, lw=2.0, zorder=3))
        ax.text(x + w/2, y + h - 1.5, title, ha="center", va="top", fontsize=9.8, fontweight="bold", color=tc, zorder=4)
        ax.text(x + w/2, y + h/2 - 1.2, body, ha="center", va="center", fontsize=8.4, color="#1E293B", linespacing=1.35, zorder=4)

    # Car A / Car B zone boxes
    ax.add_patch(FancyBboxPatch((2, 4), 31, 51, boxstyle="round,pad=0.3,rounding_size=1.5",
                                facecolor="#ECFDF5", edgecolor="#10B981", lw=1.6, ls="--", zorder=1))
    ax.text(17.5, 53.5, "CAR A (Front Motorized Section)", ha="center", va="top", fontsize=10, fontweight="bold", color="#065F46")

    ax.add_patch(FancyBboxPatch((37, 4), 61, 51, boxstyle="round,pad=0.3,rounding_size=1.5",
                                facecolor="#EFF6FF", edgecolor="#3B82F6", lw=1.6, ls="--", zorder=1))
    ax.text(67.5, 53.5, "CAR B (Auto-Shuttle Brain, USB-C Hatch & Optional Brass Bell)", ha="center", va="top", fontsize=10, fontweight="bold", color="#1E40AF")

    # Center Bellows Wire Tunnel label
    ax.add_patch(Rectangle((33.3, 18), 3.4, 24, facecolor="#E2E8F0", edgecolor="#64748B", lw=1.2, zorder=2))
    ax.text(35.0, 30, "CENTER\nBELLOWS\nWIRE\nTUNNEL\n(6 flex\nwires)", ha="center", va="center", fontsize=7.2, fontweight="bold", color="#334155", zorder=3)

    # --- CAR A BLOCKS ---
    box(4.5, 39, 26, 11.5, "Adafruit #3898 Slim LiPo",
        "3.7V 400 mAh (36×17×7.8 mm)\nJST-PH Plug -> Charger BFF #5397\n(~2+ hrs runtime per USB-C charge)",
        "#FEF3C7", "#D97706", "#92400E")

    box(4.5, 22, 26, 12.0, "GW1812-N20 Worm Motor",
        "Double-Shaft Right-Angle Metal\nGearmotor (33×12×10.2 mm)\nSelf-braking worm gear!\n2 wires -> DRV8833 AOUT1/AOUT2",
        "#E2E8F0", "#475569", "#0F172A")

    box(4.5, 6.5, 26, 11.0, "Belly Reed Switch + Car A LEDs",
        "14mm Glass Reed -> QT Py A1 & GND\nCar A Headlights (2× 3mm Warm White)\nCar A Taillights (2× 1.8mm Red)\nInterior Glow (2× 3mm Warm White)",
        "#FEF9C3", "#CA8A04", "#854D0E")

    # --- CAR B BLOCKS ---
    box(40, 35, 27, 15.5, "QT Py SAMD21 (#4600)\n+ LiPo Charger BFF (#5397)",
        "Stacked 22×18×10 mm (USB-C in belly!)\n• BFF Switch = Master ON/OFF\n• 5V/BAT Rail -> DRV8833 + Bell Boost\n• A2/A3 -> DRV8833 AIN1/AIN2 (PWM)\n• A1 -> Reed  |  TX/RX -> Dir LEDs\n• MOSI -> Bell MOSFET SIG",
        "#DBEAFE", "#2563EB", "#1E3A8A")

    box(40, 17.5, 27, 13.0, "Adafruit DRV8833 (#3297)",
        "Dual H-Bridge Motor Driver (26×18mm)\n• VMOT <- BAT+ (3.7V)  |  GND <- GND\n• SLP <- 3V (keeps chip awake!)\n• AIN1 <- A2  |  AIN2 <- A3\n• AOUT1 / AOUT2 -> GW1812-N20 Motor",
        "#DCFCE7", "#16A34A", "#14532D")

    box(40, 6.0, 27, 8.5, "Car B Directional + Cabin LEDs",
        "• TX -> Car A White + Car B Red (220Ω)\n• RX -> Car B White + Car A Red (220Ω)\n• 3V -> 4× Cabin Warm-White LEDs (220Ω)",
        "#FEF9C3", "#CA8A04", "#854D0E")

    # --- OPTIONAL REAL BRASS SOLENOID BELL (CAR B REAR BAY) ---
    ax.add_patch(FancyBboxPatch((70.5, 6.0), 25.5, 44.5, boxstyle="round,pad=0.3,rounding_size=1.2",
                                facecolor="#FFFBEB", edgecolor="#F59E0B", lw=1.8, ls=":", zorder=2))
    ax.text(83.25, 49.0, "OPTIONAL REAL BRASS BELL", ha="center", va="top", fontsize=9.2, fontweight="bold", color="#B45309")

    box(72.5, 36.0, 21.5, 10.5, "MiniBoost 5V (#4654)",
        "17.8×11.3 mm (IN <- BAT+)\nBoosts 3.7V -> 5.2V @ 1A\nfor crisp bell strike!",
        "#FFEDD5", "#EA580C", "#9A3412")

    box(72.5, 22.0, 21.5, 10.5, "STEMMA MOSFET (#5648)",
        "Built-in 1N4007 flyback diode!\nSIG <- QT Py MOSI (38ms tap)\nV+ <- 5V Boost | OUT -> Solenoid",
        "#FEE2E2", "#DC2626", "#991B1B")

    box(72.5, 8.0, 21.5, 10.5, "5V Solenoid (#2776)\n+ Ø22mm Brass Bell",
        "Spring-return plunger strikes\nsolid brass dome rim:\n'DING - DING!' on departure!",
        "#FEF08A", "#CA8A04", "#713F12")

    # Wiring arrows
    arrow_kw = dict(arrowstyle="->", lw=2.0)
    # LiPo -> QT Py BFF
    ax.annotate("", xy=(40, 44.5), xytext=(30.5, 44.5), arrowprops=dict(color="#DC2626", **arrow_kw))
    ax.text(35.0, 45.6, "JST-PH", ha="center", va="bottom", fontsize=7.5, fontweight="bold", color="#DC2626")
    # DRV8833 -> Motor
    ax.annotate("", xy=(30.5, 26.0), xytext=(40, 24.5), arrowprops=dict(color="#16A34A", **arrow_kw))
    # Reed -> QT Py
    ax.annotate("", xy=(40, 38.0), xytext=(30.5, 13.0), arrowprops=dict(color="#CA8A04", lw=1.6, ls="--", arrowstyle="->"))
    # QT Py -> DRV8833
    ax.annotate("", xy=(53.5, 30.5), xytext=(53.5, 35.0), arrowprops=dict(color="#2563EB", **arrow_kw))
    # QT Py -> LEDs
    ax.annotate("", xy=(53.5, 14.5), xytext=(53.5, 17.5), arrowprops=dict(color="#CA8A04", lw=1.6, arrowstyle="->"))
    # BAT+ -> 5V Boost -> MOSFET -> Solenoid
    ax.annotate("", xy=(72.5, 41.2), xytext=(67, 42.5), arrowprops=dict(color="#EA580C", **arrow_kw))
    ax.annotate("", xy=(72.5, 27.2), xytext=(67, 37.5), arrowprops=dict(color="#7C3AED", lw=1.6, ls="--", arrowstyle="->"))
    ax.annotate("", xy=(83.25, 32.5), xytext=(83.25, 36.0), arrowprops=dict(color="#DC2626", **arrow_kw))
    ax.annotate("", xy=(83.25, 18.5), xytext=(83.25, 22.0), arrowprops=dict(color="#B45309", **arrow_kw))

    plt.tight_layout(rect=[0, 0, 1, 0.91])
    out = os.path.join(RENDERS, "07_wiring_schematic.png")
    plt.savefig(out, dpi=170)
    plt.close(fig)
    print(f"Generated {out}")


if __name__ == "__main__":
    make_track_blueprint()
    make_wiring_schematic()
