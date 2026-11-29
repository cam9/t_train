#!/usr/bin/env python3
"""
Generates high-resolution technical diagrams for the MBTA Green Line 1:64 project:
  1. renders/06_track_layout_blueprints.png  (6.1ft Oval, 7.0ft Oval, 7.4ft Tree Ring + Prusa MINI bed fit)
  2. renders/07_wiring_schematic.png         (Complete visual electrical wiring schematic)
"""
import os
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as patches

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RENDERS = os.path.join(ROOT, "renders")

MBTA_GREEN = "#00843D"
DARK_GRAY  = "#2B2F33"
LIGHT_BG   = "#F7F8FA"

def draw_oval(ax, R, n_straights_per_side, title, subtitle, color=MBTA_GREEN):
    # Draw centerline + inner/outer rails (gauge 22.4mm -> ±12.4mm)
    L = n_straights_per_side * 140.0
    theta_r = np.linspace(-np.pi/2, np.pi/2, 120)
    theta_l = np.linspace(np.pi/2, 3*np.pi/2, 120)

    for dr, lw, col in [(-19, 0.8, "#B0B7BF"), (19, 0.8, "#B0B7BF"),
                        (-12.4, 2.0, DARK_GRAY), (12.4, 2.0, DARK_GRAY)]:
        r = R + dr
        xs = np.concatenate([L/2 + r*np.cos(theta_r), -L/2 + r*np.cos(theta_l), [L/2 + r*np.cos(-np.pi/2)]])
        ys = np.concatenate([r*np.sin(theta_r), r*np.sin(theta_l), [r*np.sin(-np.pi/2)]])
        ax.plot(xs, ys, color=col, linewidth=lw)

    # Mark segment joints!
    n_arc = 6 if R == 250 else 8
    for i in range(n_arc + 1):
        a = -np.pi/2 + i * np.pi / n_arc
        ax.plot([L/2 + (R-22)*np.cos(a), L/2 + (R+22)*np.cos(a)],
                [(R-22)*np.sin(a), (R+22)*np.sin(a)], color=color, lw=1.2, alpha=0.8)
        a2 = np.pi/2 + i * np.pi / n_arc
        ax.plot([-L/2 + (R-22)*np.cos(a2), -L/2 + (R+22)*np.cos(a2)],
                [(R-22)*np.sin(a2), (R+22)*np.sin(a2)], color=color, lw=1.2, alpha=0.8)
    for j in range(1, n_straights_per_side):
        xj = -L/2 + j * 140.0
        for sgn in [-1, 1]:
            ax.plot([xj, xj], [sgn*(R-22), sgn*(R+22)], color=color, lw=1.2, alpha=0.8)

    # Outer dimension callouts
    outer_w_mm = L + 2 * (R + 19)
    outer_h_mm = 2 * (R + 19)
    outer_w_in = outer_w_mm / 25.4
    outer_h_in = outer_h_mm / 25.4
    total_len_mm = 2 * np.pi * R + 2 * L
    total_len_ft = total_len_mm / 304.8

    # Tree placeholder in center
    tree = patches.Circle((0, 0), min(R * 0.48, 150), facecolor="#D9EFE2", edgecolor=MBTA_GREEN, ls="--", lw=1.5)
    ax.add_patch(tree)
    ax.text(0, 0, f"Tree / Center\nSpace\n(Clear Ø {2*(R-25)/25.4:.1f}\")", ha="center", va="center",
            fontsize=8.5, color="#145A32", fontweight="bold")

    ax.set_aspect("equal")
    pad = 85
    ax.set_xlim(-outer_w_mm/2 - pad, outer_w_mm/2 + pad)
    ax.set_ylim(-outer_h_mm/2 - pad, outer_h_mm/2 + pad)
    ax.axis("off")

    ax.set_title(f"{title}\n{subtitle}", fontsize=10.5, fontweight="bold", color=DARK_GRAY, pad=6)
    ax.text(0, -outer_h_mm/2 - 48,
            f"Footprint: {outer_w_in:.1f}\" × {outer_h_in:.1f}\" ({outer_w_mm:.0f}×{outer_h_mm:.0f} mm)\n"
            f"Total Track Length: {total_len_ft:.2f} ft ({total_len_mm/1000:.2f} m)",
            ha="center", va="top", fontsize=9, fontweight="bold", color=MBTA_GREEN,
            bbox=dict(boxstyle="round,pad=0.35", facecolor="white", edgecolor=MBTA_GREEN, lw=1.2))

def build_track_blueprints():
    fig, axes = plt.subplots(1, 3, figsize=(16, 6.2), facecolor=LIGHT_BG)
    fig.suptitle("MBTA Green Line (1:64 S-Gauge) — Modular Printable Track Layouts (Prusa MINI+ Compatible)",
                 fontsize=14, fontweight="bold", color=DARK_GRAY, y=0.97)

    draw_oval(axes[0], 250, 1, "Option A: Starter 6.1 ft Oval (Recommended)",
              "12× R250 Curves (30°) + 2× 140mm Straights")
    draw_oval(axes[1], 250, 2, "Option B: Classic 7.0 ft Christmas Oval",
              "12× R250 Curves (30°) + 4× 140mm Straights")
    draw_oval(axes[2], 360, 0, "Option C: Full-Tree 7.4 ft Ring",
              "16× R360 Large Curves (22.5°) — Fits Big Tree Stands!")

    plt.tight_layout(rect=[0, 0.02, 1, 0.91])
    out = os.path.join(RENDERS, "06_track_layout_blueprints.png")
    fig.savefig(out, dpi=180, facecolor=LIGHT_BG)
    plt.close(fig)
    print(f"Generated {out}")

def build_wiring_schematic():
    fig, ax = plt.subplots(figsize=(15, 8.2), facecolor="white")
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 62)
    ax.axis("off")

    ax.text(50, 59.5, "MBTA Green Line Christmas Train — Tier 1 Power & Lighting Wiring Schematic",
            ha="center", va="center", fontsize=14, fontweight="bold", color=DARK_GRAY)
    ax.text(50, 56.8, "Single-Cell 3.7V LiPo Architecture • USB-C Rechargeable • Zero Coding Required • ~5 Hour Runtime",
            ha="center", va="center", fontsize=10, color=MBTA_GREEN, fontweight="bold")

    # Car B and Car A Dashed Enclosures
    car_b = patches.FancyBboxPatch((3, 6), 54, 47, boxstyle="round,pad=0.6",
                                   facecolor="#F4F9F6", edgecolor=MBTA_GREEN, lw=2, ls="--")
    car_a = patches.FancyBboxPatch((64, 6), 33, 47, boxstyle="round,pad=0.6",
                                   facecolor="#F4F6FA", edgecolor="#3B6EA5", lw=2, ls="--")
    ax.add_patch(car_b)
    ax.add_patch(car_a)
    ax.text(30, 51.3, "CAR B — Power, Charging & Speed Control", ha="center", fontsize=11, fontweight="bold", color=MBTA_GREEN)
    ax.text(80.5, 51.3, "CAR A — Motorized Bogie & Front Lights", ha="center", fontsize=11, fontweight="bold", color="#2B547E")

    # Bellows bridge callout
    bellows = patches.FancyBboxPatch((57.8, 20), 5.4, 17, boxstyle="round,pad=0.3",
                                     facecolor="#E5E7EB", edgecolor=DARK_GRAY, lw=1.5)
    ax.add_patch(bellows)
    ax.text(60.5, 28.5, "Flexible\n26 AWG\nWire\nTunnel\n(Bellows)", ha="center", va="center", fontsize=7.5, fontweight="bold", color=DARK_GRAY)

    def draw_box(x, y, w, h, title, body, fc="#FFFFFF", ec=DARK_GRAY):
        box = patches.FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.4", facecolor=fc, edgecolor=ec, lw=1.8)
        ax.add_patch(box)
        ax.text(x + w/2, y + h - 2.0, title, ha="center", va="top", fontsize=9.5, fontweight="bold", color=ec)
        ax.text(x + w/2, y + h/2 - 1.3, body, ha="center", va="center", fontsize=8, color="#222222")

    # Components in Car B
    draw_box(5.5, 33, 18.5, 13.5, "Adafruit #4410",
             "Micro-Lipo USB-C\nCharger (500mA)\n\nUSB-C Port at\nRear Skirt Slot", fc="#EEF4FF", ec="#1D4ED8")
    draw_box(5.5, 11, 18.5, 14.5, "Adafruit #258",
             "3.7V 1200mAh LiPo\n(Built-in Protection)\n\nJST-PH 2-Pin Plug\n(62 × 34 × 6.2 mm)", fc="#FFFBEB", ec="#B45309")
    draw_box(31, 28, 22, 16, "1803BK PWM",
             "Low-Voltage Speed\nController (1.8-12V)\n\n• Click-OFF Roof Knob\n• 2A PPTC Reset Fuse\nIN+/IN-  |  OUT+/OUT-", fc="#ECFDF5", ec=MBTA_GREEN)
    draw_box(31, 9.5, 22, 13, "Car B LEDs",
             "• 2× Red 3mm Taillights\n   (220Ω resistor each)\n• 2× Warm White Cabin\n   (150Ω resistor each)", fc="#FEF2F2", ec="#B91C1C")

    # Components in Car A
    draw_box(68, 29, 25, 15, "Adafruit #3777",
             "Quiet Plastic TT Motor\n(1:48 Gear Ratio, 3-6V)\n\nDirect-Drive Front Bogie\n~180-220mA @ 3.7V", fc="#FEFCE8", ec="#A16207")
    draw_box(68, 9.5, 25, 14, "Car A LEDs",
             "• 2× Warm White 3mm\n   Headlights (100Ω each)\n• 2× Warm White Cabin\n   (150Ω each, backlit sign!)", fc="#FFF7ED", ec="#C2410C")

    # Wires: Red = +V, Black = GND, Orange = PWM+
    # Charger <-> Battery (JST-PH)
    ax.annotate("", xy=(14.7, 33), xytext=(14.7, 25.5), arrowprops=dict(arrowstyle="<->", color="#DC2626", lw=2.2))
    ax.text(15.6, 29.2, "JST-PH\nBAT+/GND", fontsize=7.5, color="#DC2626", fontweight="bold")

    # Charger BAT/GND pads -> 1803BK IN+/IN- (via master JST inline or direct)
    ax.plot([24, 31], [41.5, 41.5], color="#DC2626", lw=2.5)
    ax.plot([24, 31], [38.0, 38.0], color="#111827", lw=2.5)
    ax.text(27.5, 42.3, "BAT+ (3.7V)", ha="center", fontsize=7.5, color="#DC2626", fontweight="bold")
    ax.text(27.5, 36.4, "GND", ha="center", fontsize=7.5, color="#111827", fontweight="bold")

    # Switched 3.7V tap (after 1803BK power switch or separate mini slide switch) -> LEDs
    ax.plot([42, 42], [28, 22.5], color="#EA580C", lw=2.0)
    ax.plot([44, 44], [28, 22.5], color="#111827", lw=2.0)
    ax.text(36.5, 25.0, "Switched 3.7V\n(or PWM Bus)", ha="center", fontsize=7.2, color="#EA580C", fontweight="bold")

    # 1803BK OUT+/OUT- -> through Bellows -> Car A TT Motor
    ax.plot([53, 68], [37.5, 37.5], color="#EA580C", lw=2.6)
    ax.plot([53, 68], [34.0, 34.0], color="#111827", lw=2.6)
    ax.text(60.5, 39.2, "PWM Motor+", ha="center", fontsize=7.5, color="#EA580C", fontweight="bold")
    ax.text(60.5, 32.0, "Motor-", ha="center", fontsize=7.5, color="#111827", fontweight="bold")

    # LED Bus through Bellows -> Car A LEDs (2 wires shared or separate 2-wire LED pair)
    ax.plot([53, 68], [17.0, 17.0], color="#DC2626", lw=2.0, ls="-")
    ax.plot([53, 68], [14.0, 14.0], color="#111827", lw=2.0, ls="-")
    ax.text(60.5, 18.0, "LED +3.7V", ha="center", fontsize=7.2, color="#DC2626", fontweight="bold")
    ax.text(60.5, 12.2, "LED GND", ha="center", fontsize=7.2, color="#111827", fontweight="bold")

    # Bottom safety & runtime callout bar
    ax.text(50, 2.5,
            "SAFETY NOTE: Turn 1803BK roof knob fully OFF before plugging in USB-C charger!  •  "
            "Solder 500mA jumper on Adafruit #4410 for ~2.5hr full recharge  •  "
            "Total Run Current: ~240mA (~5 hrs on 1200mAh LiPo)",
            ha="center", va="center", fontsize=8.8, fontweight="bold", color=DARK_GRAY,
            bbox=dict(boxstyle="round,pad=0.4", facecolor="#FEF3C7", edgecolor="#D97706", lw=1.2))

    plt.tight_layout()
    out = os.path.join(RENDERS, "07_wiring_schematic.png")
    fig.savefig(out, dpi=180, facecolor="white")
    plt.close(fig)
    print(f"Generated {out}")

if __name__ == "__main__":
    build_track_blueprints()
    build_wiring_schematic()
