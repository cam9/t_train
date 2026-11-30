#!/usr/bin/env python3
"""
Generates a high-resolution LEGO Creator Expert-style Visual Build Manual Poster:
  renders/10_lego_assembly_manual.png
Combines crisp numbered step cards, exact hardware callouts, pro-tips, and real CAD visuals.
"""
import os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.patches as patches
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RENDERS = os.path.join(ROOT, "renders")
OUT = os.path.join(RENDERS, "10_lego_assembly_manual.png")

MBTA_GREEN = "#00843D"
DARK_SLATE = "#1F2428"
LIGHT_BG   = "#F4F6F8"
CARD_BG    = "#FFFFFF"
ACCENT_RED = "#C82333"
ACCENT_GOLD = "#D99B00"
BORDER_GRAY = "#D0D7DE"


def draw_card(fig, ax, step_num, title, time_str, parts_list, instructions, tip_text, img_path=None):
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 100)
    ax.axis("off")

    # Card background with crisp border
    card = patches.FancyBboxPatch(
        (1, 1), 98, 98, boxstyle="round,pad=0.6,rounding_size=2.5",
        facecolor=CARD_BG, edgecolor=BORDER_GRAY, linewidth=1.6
    )
    ax.add_patch(card)

    # Top colored header strip
    hdr = patches.FancyBboxPatch(
        (1.6, 84.5), 96.8, 13.8, boxstyle="round,pad=0.3,rounding_size=2.0",
        facecolor=DARK_SLATE, edgecolor="none"
    )
    ax.add_patch(hdr)

    # Step number green badge (classic LEGO-style bold step circle/pill)
    badge = patches.FancyBboxPatch(
        (3.2, 86.4), 12.5, 10.0, boxstyle="round,pad=0.2,rounding_size=1.8",
        facecolor=MBTA_GREEN, edgecolor="none"
    )
    ax.add_patch(badge)
    ax.text(9.45, 91.4, f"{step_num}", color="white", fontsize=16, fontweight="bold",
            ha="center", va="center")

    ax.text(18.0, 93.4, title, color="white", fontsize=11.5, fontweight="bold", va="center")
    ax.text(18.0, 88.2, f"Est. Time: {time_str}", color="#B8C4CE", fontsize=8.5, va="center")

    # Parts box (LEGO-style inset parts inventory on left!)
    pbox = patches.FancyBboxPatch(
        (3.2, 46.0), 46.0, 35.5, boxstyle="round,pad=0.3,rounding_size=1.5",
        facecolor="#EDF3F8", edgecolor="#B6C6D6", linewidth=1.1
    )
    ax.add_patch(pbox)
    ax.text(5.2, 78.2, "PARTS NEEDED:", color=DARK_SLATE, fontsize=8.5, fontweight="bold", va="top")
    py = 73.0
    for item in parts_list:
        ax.text(5.2, py, f"• {item}", color="#24292F", fontsize=7.6, va="top")
        py -= 5.2

    # Embedded preview image on top-right
    if img_path and os.path.exists(img_path):
        im_ax = ax.inset_axes([0.515, 0.465, 0.455, 0.35])
        im = Image.open(img_path)
        im_ax.imshow(im)
        im_ax.set_xticks([])
        im_ax.set_yticks([])
        for sp in im_ax.spines.values():
            sp.set_edgecolor("#C0C8D0")
            sp.set_linewidth(1.0)

    # Numbered mini instructions
    iy = 42.2
    for idx, line in enumerate(instructions, 1):
        ax.text(4.0, iy, f"{idx}.", color=MBTA_GREEN, fontsize=8.5, fontweight="bold", va="top")
        ax.text(8.5, iy, line, color="#1F2328", fontsize=8.0, va="top")
        iy -= 7.2

    # Bottom Pro-Tip / Watch-Out Banner
    tbox = patches.FancyBboxPatch(
        (3.2, 3.5), 93.6, 10.5, boxstyle="round,pad=0.2,rounding_size=1.5",
        facecolor="#FFF8E1", edgecolor=ACCENT_GOLD, linewidth=1.1
    )
    ax.add_patch(tbox)
    ax.text(5.2, 8.75, f"PRO TIP:  {tip_text}", color="#6E4B00", fontsize=7.8,
            fontweight="bold", va="center")


def main():
    fig = plt.figure(figsize=(20, 24), dpi=160, facecolor=LIGHT_BG)

    # Top Title Banner
    title_ax = fig.add_axes([0.02, 0.935, 0.96, 0.052])
    title_ax.set_xlim(0, 100)
    title_ax.set_ylim(0, 100)
    title_ax.axis("off")
    banner = patches.FancyBboxPatch(
        (0.2, 5), 99.6, 90, boxstyle="round,pad=0.3,rounding_size=2.0",
        facecolor=MBTA_GREEN, edgecolor="none"
    )
    title_ax.add_patch(banner)
    # Iconic T circle on left (aspect-compensated for 19.2" x 1.25" banner!)
    circ = patches.Ellipse((3.6, 50), width=4.6, height=70.0, facecolor="white", edgecolor="#111111", linewidth=2.5)
    title_ax.add_patch(circ)
    title_ax.text(3.6, 49, "T", color="#111111", fontsize=22, fontweight="bold", ha="center", va="center")
    title_ax.text(8.5, 62, "MBTA GREEN LINE TYPE 7 (#3656) — VISUAL BUILD MANUAL",
                  color="white", fontsize=20, fontweight="bold", va="center")
    title_ax.text(8.5, 28, "1:64 Scale Motorized Christmas Train  •  Single-Extruder Prusa MINI+  •  8 Easy Bags / Steps  •  ~2.5 hrs Build Time",
                  color="#DDF5E6", fontsize=11.5, va="center")

    steps = [
        (
            1, "TRACK LOOP & FLOOR CHECK", "15 min",
            [
                "12x R250 Curves + 2x 140mm Straights",
                "  (6.1 ft starter oval; or +2 str = 7.0 ft)",
                "220-grit sandpaper / hobby knife",
                "Optional: Low-tack painter's tape",
                "Optional (Bell): 2x 6x2mm magnets",
            ],
            [
                "Snap all track dovetails together flat on floor or table.",
                "Run fingertip across every rail joint — sand any tiny lip flush.",
                "If placing on plush carpet/tree skirt, tape under every 3rd joint.",
                "Bell Add-On: Tape 2x magnets 40 mm apart under one straight tie!",
            ],
            "Print Plate 0 FIRST (1 straight + 1 curve) to verify smooth dovetail fit!",
            os.path.join(RENDERS, "06_track_layout_blueprints.png"),
        ),
        (
            2, "ASSEMBLE ALL 3 BOGIES (TRUCKS)", "30 min",
            [
                "2x bogie_trailing_x2 + bogie_powered L/R",
                "10x 683ZZ bearings + 5x Ø3x32mm rods",
                "10x idler_wheel + 2x drive_wheel",
                "2x 12x1.5mm O-rings + Adafruit #3777 TT",
                "3x M3x25mm bolts + 3x M3 nylocs + 3x M3 nuts",
            ],
            [
                "Press 683ZZ bearings into Center & Rear bogies, insert 3mm axles + wheels.",
                "Stretch O-rings onto drive wheels; seat TT motor at 26° in bogie_powered_L.",
                "Sandwich bogie_powered_R with 3x M3x25mm bolts; press drive wheels on shaft.",
                "Set inner flange spacing to 19.8–20.0 mm; touch TT leads to 3.7V to test roll!",
            ],
            "All wheel flanges face INWARD toward bogie spine! Drop M3 nuts into pivot traps!",
            os.path.join(RENDERS, "05_train_mechanical_cutaway.png"),
        ),
        (
            3, "MATE 2-SECTION CHASSIS & BELLOWS", "15 min",
            [
                "chassis_car_a + chassis_car_b",
                "articulation_bellows (8-pleat arch)",
                "2x M3x12mm bolts + washers (end bogies)",
                "1x M3x16mm bolt + washer (center Jacobs)",
                "3–4x US Nickels (15–20g ballast for Car A!)",
            ],
            [
                "Bolt Front Powered Bogie into Car A Pivot Arch (M3x12); back off 1/4 turn!",
                "Bolt Rear Trailing Bogie under Car B (M3x12); back off 1/4 turn!",
                "Stack Center Jacobs Bogie + Car B tongue + Car A tongue + Bellows (M3x16).",
                "Tape 3 US nickels flat on Car A front floor -> push-test whole oval by hand!",
            ],
            "Never over-tighten kingpin bolts! 1/4-turn play = butter-smooth R250 curves!",
            os.path.join(RENDERS, "02_train_side_profile.png"),
        ),
        (
            4, "WIRE POWER, PWM KNOB & 8x LEDs", "45 min",
            [
                "Adafruit #258 1200mAh LiPo + #4410 USB-C",
                "1803BK PWM Controller + pwm_shelf_car_b",
                "6x Warm White 3mm LEDs (100Ω/150Ω)",
                "2x Red 3mm LEDs (220Ω) + 26 AWG wire",
                "Velcro strap + heat-shrink tubing",
            ],
            [
                "Bridge 500mA jumper on #4410 USB-C charger; seat in Car B rear cradle.",
                "Strap LiPo flat in Car B bay; drop 1803BK into pwm_shelf above it.",
                "Wire LEDs to 1803BK switched 3.7V (before PWM) so lights never flicker!",
                "Pass flexible 26 AWG motor/LED wires through center bellows with S-slack.",
            ],
            "Run a 10-minute motorized chassis lap test BEFORE putting the body shells on!",
            os.path.join(RENDERS, "07_wiring_schematic.png"),
        ),
        (
            5, "OPTIONAL: REAL SOLENOID BRASS BELL!", "25 min",
            [
                "bell_solenoid_mount_car_b_optional.stl",
                "Adafruit #2776 Solenoid + #4654 5V Boost",
                "Adafruit #5648 MOSFET Driver (built-in diode!)",
                "Ø23–33mm spun brass bike-bell dome + M3 bolt",
                "14mm glass reed switch (under Car B floor)",
            ],
            [
                "Unscrew brass dome from mini bike bell; bolt loosely onto cradle standoff.",
                "Seat #2776 solenoid in cradle with plunger tip ~1.5 mm from bell rim.",
                "Wire 3.7V -> #4654 5V Boost -> #5648 MOSFET -> Solenoid (reed triggers IN).",
                "Drop cradle into Car B open rear bay; roll over twin magnets -> DING-DING!",
            ],
            "100% modular add-on! Skip for Day 1 if rushing for Dec 21 & drop in anytime!",
            os.path.join(RENDERS, "05_train_mechanical_cutaway.png"),
        ),
        (
            6, "CLICK-TOGETHER BODY & LASER WINDOWS", "35 min",
            [
                "body_green_car_a/b + 2x body_white_upper",
                "roof_silver_car_a/b + Dark Charcoal trim",
                "Laser-cut 1.5mm smoked acrylic windows",
                "  (OR 4x printed white diffuser strips)",
                "CA Gel glue + 8x M3x8mm body screws",
            ],
            [
                "Click Green lower + White upper; tack internal seam with tiny dots of CA gel.",
                "Snap in curved Sign Pods, Curved Bumpers, Roof Panels & optional Cab Mirrors.",
                "Drop smoked laser acrylic (or printed diffusers) + front Cab Bulkhead inside!",
                "Bolt bodies to chassis (8x M3x8mm). Press LEDs into headlights & roof clips.",
            ],
            "DO NOT GLUE THE SILVER ROOFS! They snap on/off by hand for battery access!",
            os.path.join(RENDERS, "04_train_exploded_multicolor.png"),
        ),
        (
            7, "ROOFTOP HARDWARE, DECALS & WREATH", "25 min",
            [
                "pantograph_z_arm + pantograph_shoe",
                "hvac_speed_knob + Wreath + Red Bow",
                "Printed 300-DPI Decal Sheet (100% scale!)",
                "Museum Putty (for removable wreath)",
                "Optional: Chrome + Red/Green paint pens",
            ],
            [
                "Glue Z-pantograph (knee facing rearward) onto Car A roof; click shoe on top.",
                "Snap Car B roof on; press disguised HVAC Speed Knob onto 1803BK shaft.",
                "Slide 20lb paper 'D RIVERSIDE' / 'NORTH POLE EXP' signs behind sign pods!",
                "Apply 'T' roundels, '3656' numbers, blue badge, red door stripe & front wreath!",
            ],
            "Verify 50.0mm calibration bar on decal printout BEFORE cutting your stickers!",
            os.path.join(RENDERS, "03_train_front_nose_wreath.png"),
        ),
        (
            8, "CHRISTMAS EVE LAUNCH & FIRST LAP!", "10 min",
            [
                "USB-C cable + standard 5V wall brick",
                "Isopropyl alcohol wipe (for railheads)",
                "Completed MBTA Type 7 (#3656) Train!",
            ],
            [
                "Plug USB-C into Car B rear bumper -> Red LED = charging, Green = full (~2.5h).",
                "Wipe railheads lightly with alcohol for crisp O-ring traction.",
                "Turn Car B's circular HVAC Roof Knob clockwise until CLICK-ON + gentle cruise!",
                "Enjoy ~4.5–5 hours of glowing, whispering Boston Green Line magic!",
            ],
            "Wheels slipping? Wipe rails & add 1 more nickel inside Car A front floor!",
            os.path.join(RENDERS, "08_train_decorated_cad.png"),
        ),
    ]

    # 4 rows x 2 columns grid
    margin_x = 0.02
    gap_x = 0.015
    card_w = (1.0 - 2 * margin_x - gap_x) / 2.0
    top_y = 0.922
    bot_y = 0.015
    gap_y = 0.012
    card_h = (top_y - bot_y - 3 * gap_y) / 4.0

    for idx, data in enumerate(steps):
        row = idx // 2
        col = idx % 2
        x0 = margin_x + col * (card_w + gap_x)
        y0 = top_y - (row + 1) * card_h - row * gap_y
        ax = fig.add_axes([x0, y0, card_w, card_h])
        draw_card(fig, ax, *data)

    fig.savefig(OUT, dpi=160, facecolor=LIGHT_BG)
    plt.close(fig)
    print(f"Generated {OUT}")


if __name__ == "__main__":
    main()
