#!/usr/bin/env python3
"""Figure set for Broken Wings. Print-oriented, white surface, one accent hue.

Palette is the validated reference instance restricted to what a book page
needs: emphasis (accent + de-emphasis gray) and a validated 3-step ordinal
blue ramp. No categorical rainbow anywhere.
"""
import os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, FancyArrowPatch, FancyBboxPatch, Rectangle, Circle
from matplotlib.lines import Line2D

OUT = "/home/user/schoolhouse-mobile/book/figures"
os.makedirs(OUT, exist_ok=True)

SURFACE = "#ffffff"
INK = "#0b0b0b"
INK2 = "#52514e"
MUTED = "#898781"
GRID = "#e1e0d9"
BASE = "#c3c2b7"
ACCENT = "#2a78d6"        # categorical slot 1
ACCENT2 = "#eb6834"       # categorical slot 2 (validated all-pairs with slot 1)
DEEMPH = "#d8d7d1"        # de-emphasis gray
RAMP = ["#86b6ef", "#2a78d6", "#104281"]   # validated ordinal ramp

plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "font.size": 8.5,
    "figure.facecolor": SURFACE,
    "axes.facecolor": SURFACE,
    "savefig.facecolor": SURFACE,
    "axes.edgecolor": BASE,
    "axes.labelcolor": INK2,
    "xtick.color": MUTED,
    "ytick.color": MUTED,
    "text.color": INK,
    "axes.linewidth": 0.8,
})


def finish(fig, name):
    path = f"{OUT}/{name}.png"
    fig.savefig(path, dpi=200, bbox_inches="tight", pad_inches=0.12)
    plt.close(fig)
    print("wrote", path)


def bare(ax, yleft=True):
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    if not yleft:
        ax.spines["left"].set_visible(False)
    ax.tick_params(length=0)


# ---------------------------------------------------------------- figure 1
def fig_toll():
    """Deaths per accident, aboard and on the ground. Sources: chapters 2 and 4 to 10."""
    events = [
        ("1969  Nigeria Airways VC10, Lagos", 87, 0),
        ("1973  Pilgrim charter, Kano", 176, 0),
        ("1991  Nationair 2120, Jeddah", 261, 0),
        ("1992  Air Force C-130, Ejigbo", 159, 0),
        ("1996  ADC 086, Lagos lagoon", 144, 0),
        ("2002  EAS 4226, Kano", 73, 30),
        ("2005  Bellview 210, Lisa", 117, 0),
        ("2005  Sosoliso 1145, Port Harcourt", 108, 0),
        ("2006  ADC 053, Abuja", 96, 0),
        ("2012  Dana 992, Iju Ishaga", 153, 6),
        ("2013  Associated Airlines, Lagos", 16, 0),
        ("2026  Air Force ATR 42, Igbokoda", 25, 0),
    ]
    y = list(range(len(events)))[::-1]
    fig, ax = plt.subplots(figsize=(6.4, 4.3))
    ax.barh(y, [e[1] for e in events], height=0.6, color=ACCENT,
            edgecolor=SURFACE, linewidth=1.2, zorder=3, label="Aboard")
    ax.barh(y, [e[2] for e in events], left=[e[1] for e in events], height=0.6,
            color=ACCENT2, edgecolor=SURFACE, linewidth=1.2, zorder=3,
            label="On the ground")
    for yy, (n, v, g) in zip(y, events):
        ax.text(v + g + 5, yy, str(v + g), fontsize=7.8, color=INK, va="center")
    ax.set_yticks(y)
    ax.set_yticklabels([e[0] for e in events], fontsize=7.6, color=INK2)
    ax.set_xlim(0, 300)
    ax.set_xticks([0, 100, 200, 300])
    ax.set_xlabel("Deaths")
    ax.xaxis.grid(True, color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)
    bare(ax, yleft=False)
    ax.legend(loc="lower right", fontsize=7.6, frameon=False)
    ax.set_title("Twelve accidents, 1969 to 2026",
                 fontsize=9.5, color=INK, loc="left", pad=10)
    finish(fig, "fig-01-toll")


# ---------------------------------------------------------------- figure 2
def fig_cumulative():
    """Cumulative deaths as a step curve. The point is where it flattens."""
    pts = [(1969, 87), (1973, 176), (1991, 261), (1992, 158), (1996, 144),
           (2002, 148), (2005.0, 117), (2005.6, 108), (2006, 96),
           (2012, 153), (2013, 15), (2021.1, 7), (2021.5, 11)]
    xs, ys, run = [1965], [0], 0
    for x, d in pts:
        run += d
        xs += [x, x]
        ys += [ys[-1], run]
    xs.append(2026)
    ys.append(run)

    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    ax.plot(xs, ys, color=ACCENT, linewidth=1.8, solid_joinstyle="round", zorder=3)
    ax.axvline(2006.6, color=INK2, linewidth=1.0, linestyle=(0, (3, 2)), zorder=2)

    ax.annotate("Act of 2006", xy=(2006.6, 1300), xytext=(1988, 1560),
                fontsize=8, color=INK,
                arrowprops=dict(arrowstyle="-", color=MUTED, linewidth=0.8))
    ax.text(2013.5, 1620, "One catastrophe in\nthe seventeen years since",
            fontsize=8, color=INK2, va="center", linespacing=1.35)
    ax.text(1975, 700, "Seven catastrophes\nin fifteen years", fontsize=8,
            color=INK2, va="center", linespacing=1.35)

    ax.set_xlim(1965, 2026)
    ax.set_ylim(0, 1900)
    ax.set_yticks([0, 500, 1000, 1500])
    ax.set_ylabel("Cumulative dead")
    ax.yaxis.grid(True, color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)
    bare(ax)
    ax.set_title("The curve that stopped climbing", fontsize=9.5, color=INK,
                 loc="left", pad=10)
    finish(fig, "fig-02-cumulative")


# ---------------------------------------------------------------- figure 3
def fig_coverage():
    """Arithmetic, not data. Coverage decays as traffic outgrows headcount."""
    years = list(range(0, 11))
    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    for (g, colour) in zip([0.03, 0.05, 0.07], RAMP):
        cov = [100 / ((1 + g) ** y) for y in years]
        ax.plot(years, cov, color=colour, linewidth=1.8, zorder=3)
        ax.plot([years[-1]], [cov[-1]], "o", color=colour, markersize=5,
                markeredgecolor=SURFACE, markeredgewidth=1.2, zorder=4)
        ax.text(10.25, cov[-1], f"  traffic +{int(g*100)}% a year\n  coverage {cov[-1]:.0f}%",
                fontsize=7.6, color=INK2, va="center", linespacing=1.4)

    ax.set_xlim(0, 10)
    ax.set_ylim(45, 102)
    ax.set_xticks(years)
    ax.set_yticks([50, 60, 70, 80, 90, 100])
    ax.set_xlabel("Years with the inspectorate held flat")
    ax.set_ylabel("Effective coverage, percent")
    ax.yaxis.grid(True, color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)
    bare(ax)
    ax.set_title("What growth does to a plateau", fontsize=9.5, color=INK,
                 loc="left", pad=10)
    fig.subplots_adjust(right=0.74)
    finish(fig, "fig-03-coverage")


# ---------------------------------------------------------------- figure 4
def fig_chain():
    """Seven stages at eighty percent each. Product, not sum."""
    stages = ["Detection", "Dispatch", "Access", "Extrication",
              "Stabilization", "Transport", "Definitive\ncare"]
    vals, run = [], 100.0
    for _ in stages:
        run *= 0.8
        vals.append(run)

    fig, ax = plt.subplots(figsize=(6.4, 3.2))
    ax.bar(range(len(stages)), vals, width=0.62, color=ACCENT,
           edgecolor=SURFACE, linewidth=1.2, zorder=3)
    ax.axhline(80, color=INK2, linewidth=1.0, linestyle=(0, (3, 2)), zorder=4)
    ax.text(6.45, 82, "what each\nstage scores", fontsize=7.6, color=INK2,
            ha="right", va="bottom", linespacing=1.35)

    for i, v in enumerate(vals):
        ax.text(i, v + 2.2, f"{v:.0f}", fontsize=8, color=INK, ha="center")

    ax.set_xticks(range(len(stages)))
    ax.set_xticklabels(stages, fontsize=7.4, color=INK2, linespacing=1.3)
    ax.set_ylim(0, 100)
    ax.set_yticks([0, 25, 50, 75, 100])
    ax.set_ylabel("Survivors still reachable, percent")
    ax.yaxis.grid(True, color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)
    bare(ax)
    ax.set_title("Seven stages at eighty percent each leaves twenty one",
                 fontsize=9.5, color=INK, loc="left", pad=10)
    finish(fig, "fig-04-chain")


# ---------------------------------------------------------------- figure 5
def fig_microburst():
    """Schematic. Geometry above, the airspeed trap below."""
    fig, (a1, a2) = plt.subplots(2, 1, figsize=(6.4, 4.2),
                                 gridspec_kw={"height_ratios": [1.15, 1],
                                              "hspace": 0.42})
    # cloud
    for cx, cy, r in [(5.0, 8.4, 1.15), (6.1, 8.6, 0.95), (3.9, 8.6, 0.95),
                      (4.5, 8.9, 0.8), (5.6, 8.9, 0.8)]:
        a1.add_patch(Circle((cx, cy), r, facecolor="#eceae4",
                            edgecolor=BASE, linewidth=0.8, zorder=1))
    # downdraft
    for dx in (4.5, 5.0, 5.5):
        a1.add_patch(FancyArrowPatch((dx, 7.6), (dx, 3.4),
                                     arrowstyle="-|>", mutation_scale=9,
                                     color=ACCENT, linewidth=1.4, zorder=3))
    # outflow
    a1.add_patch(FancyArrowPatch((4.4, 3.1), (2.4, 3.1), arrowstyle="-|>",
                                 mutation_scale=9, color=ACCENT, linewidth=1.4))
    a1.add_patch(FancyArrowPatch((5.6, 3.1), (7.6, 3.1), arrowstyle="-|>",
                                 mutation_scale=9, color=ACCENT, linewidth=1.4))
    # flight path
    a1.plot([0.5, 3.0, 5.0, 6.6, 7.6], [3.9, 5.0, 4.5, 2.6, 1.2],
            color=INK, linewidth=1.8, zorder=4)
    a1.plot([0.5], [3.9], marker=(3, 0, -60), markersize=9, color=INK, zorder=5)
    a1.axhline(0.8, color=BASE, linewidth=1.2)
    a1.text(0.5, 0.25, "ground", fontsize=7.4, color=MUTED)

    a1.text(2.0, 5.5, "1  headwind\n    airspeed rises", fontsize=7.6,
            color=INK2, linespacing=1.4)
    a1.text(5.0, 2.55, "2  downdraft", fontsize=7.6, color=INK2,
            ha="center", va="top")
    a1.text(6.15, 3.9, "3  tailwind\n    airspeed collapses", fontsize=7.6,
            color=INK2, linespacing=1.4)
    a1.set_xlim(0, 10.2)
    a1.set_ylim(0, 10)
    a1.axis("off")
    a1.set_title("The microburst trap", fontsize=9.5, color=INK, loc="left")

    # airspeed trace
    x = [0, 1.2, 2.4, 3.4, 4.4, 5.4, 6.4, 7.4, 8.4]
    v = [100, 104, 112, 116, 108, 88, 72, 64, 60]
    a2.plot(x, v, color=ACCENT, linewidth=1.8, zorder=3)
    a2.axhline(100, color=BASE, linewidth=1.0, linestyle=(0, (3, 2)), zorder=2)
    a2.text(0.15, 107, "target speed", fontsize=7.4, color=MUTED,
            va="bottom")
    a2.annotate("speed rises", xy=(3.4, 116), xytext=(2.0, 124), fontsize=7.6,
                color=INK2,
                arrowprops=dict(arrowstyle="-", color=MUTED, linewidth=0.8))
    a2.annotate("speed is lost", xy=(7.4, 64), xytext=(5.0, 52),
                fontsize=7.6, color=INK2,
                arrowprops=dict(arrowstyle="-", color=MUTED, linewidth=0.8))
    a2.set_xlim(0, 10.2)
    a2.set_ylim(40, 136)
    a2.set_xticks([])
    a2.set_yticks([])
    a2.set_ylabel("Airspeed", color=INK2)
    a2.set_xlabel("Seconds, tens of them", color=INK2)
    for s in ("top", "right"):
        a2.spines[s].set_visible(False)
    finish(fig, "fig-05-microburst")


# ---------------------------------------------------------------- figure 6
def fig_pyramid():
    """Where airworthiness actually lives."""
    fig, ax = plt.subplots(figsize=(6.4, 3.6))
    tiers = [
        (0.0, 1.02, 9.6, 7.2, "Daily and transit checks",
         "hours of labour, every day", RAMP[0], INK, INK2),
        (1.02, 2.04, 7.2, 4.8, "Lettered checks",
         "overnight, every few weeks", RAMP[1], SURFACE, SURFACE),
        (2.04, 3.06, 4.8, 2.4, "Heavy checks",
         "weeks off the line", RAMP[2], SURFACE, SURFACE),
    ]
    for y0, y1, wb, wt, name, note, colour, c1, c2 in tiers:
        pts = [(5 - wb / 2, y0 + 0.05), (5 + wb / 2, y0 + 0.05),
               (5 + wt / 2, y1 - 0.05), (5 - wt / 2, y1 - 0.05)]
        ax.add_patch(Polygon(pts, closed=True, facecolor=colour,
                             edgecolor=SURFACE, linewidth=1.6, zorder=3))
        ax.text(5, (y0 + y1) / 2 + 0.14, name, fontsize=8.6, color=c1,
                ha="center", va="center", weight="bold", zorder=4)
        ax.text(5, (y0 + y1) / 2 - 0.22, note, fontsize=7.3, color=c2,
                ha="center", va="center", zorder=4)

    ax.text(0.0, -0.55,
            "The lower the tier, the more often the work is done.",
            fontsize=7.6, color=INK2, linespacing=1.5, va="top")
    ax.set_xlim(-0.2, 10.2)
    ax.set_ylim(-1.5, 3.5)
    ax.axis("off")
    ax.set_title("The maintenance pyramid", fontsize=9.5, color=INK,
                 loc="left", pad=6)
    finish(fig, "fig-06-pyramid")


# ---------------------------------------------------------------- figure 7
def fig_triangle():
    """Three states, three corners, nobody in the middle."""
    fig, ax = plt.subplots(figsize=(6.0, 3.9))
    pts = [(5.0, 8.4), (1.4, 1.6), (8.6, 1.6)]
    ax.add_patch(Polygon(pts, closed=True, facecolor="#f4f3ef",
                         edgecolor=BASE, linewidth=1.2, zorder=1))
    labels = [
        (5.0, 8.9, "CANADA", "held the operating certificate", "center", 1),
        (1.2, 1.0, "SAUDI ARABIA", "held the runway", "center", 0),
        (8.8, 1.0, "NIGERIA", "held the passengers,\nthe brand, the contract",
         "center", 0),
    ]
    for x, y, head, note, ha, top in labels:
        ax.plot([x], [8.4 if top else 1.6], "o", color=ACCENT, markersize=8,
                markeredgecolor=SURFACE, markeredgewidth=1.4, zorder=4)
        if top:
            ax.text(x, y + 0.62, head, fontsize=8.4, color=INK, ha=ha,
                    va="bottom", weight="bold")
            ax.text(x, y + 0.48, note, fontsize=7.4, color=INK2, ha=ha,
                    va="top", linespacing=1.4)
        else:
            ax.text(x, y, head, fontsize=8.4, color=INK, ha=ha, va="top",
                    weight="bold")
            ax.text(x, y - 0.42, note, fontsize=7.4, color=INK2, ha=ha,
                    va="top", linespacing=1.4)

    ax.text(5.0, 4.4, "261 people", fontsize=11.5, color=INK, ha="center",
            weight="bold")
    ax.text(5.0, 3.7, "on board", fontsize=8, color=INK2,
            ha="center")
    ax.set_xlim(0, 10)
    ax.set_ylim(-0.6, 10.4)
    ax.axis("off")
    ax.set_title("The accountability triangle, Flight 2120",
                 fontsize=9.5, color=INK, loc="left")
    finish(fig, "fig-07-triangle")


# ---------------------------------------------------------------- figure 8
def fig_sorting():
    """How the world's old aircraft found Kano."""
    fig, ax = plt.subplots(figsize=(6.4, 3.4))
    stops = [
        (1.1, "0 yr", "Flagship fleet", "own hangars, full programme"),
        (3.3, "12 yr", "Charter operator", "maintenance outsourced"),
        (5.5, "20 yr", "Second and third tier", "records change custody"),
        (7.7, "25 yr", "Naira earner in Lagos", "worth less than one engine"),
    ]
    ys = [3.4, 2.7, 2.0, 1.3]
    for (x, age, name, note), y in zip(stops, ys):
        ax.plot([x], [y], "o", color=ACCENT, markersize=8,
                markeredgecolor=SURFACE, markeredgewidth=1.4, zorder=4)
        ax.text(x + 0.28, y + 0.13, name, fontsize=8.2, color=INK, va="bottom")
        ax.text(x + 0.28, y - 0.12, note, fontsize=7.3, color=INK2, va="top")
        ax.text(x - 0.22, y, age, fontsize=7.3, color=MUTED, ha="right",
                va="center")

    for i in range(3):
        ax.add_patch(FancyArrowPatch((stops[i][0] + 0.16, ys[i] - 0.08),
                                     (stops[i + 1][0] - 0.16, ys[i + 1] + 0.08),
                                     arrowstyle="-|>", mutation_scale=9,
                                     color=BASE, linewidth=1.2, zorder=2))

    ax.text(0.0, 0.35,
            "Price falls with age. So does the capacity of each new owner to keep\n"
            "the promise. The market sorts the asset to whoever will spend least on it.",
            fontsize=7.6, color=INK2, linespacing=1.45)
    ax.set_xlim(0, 10.6)
    ax.set_ylim(0, 4.3)
    ax.axis("off")
    ax.set_title("The sorting machine", fontsize=9.5, color=INK, loc="left")
    finish(fig, "fig-08-sorting")


# ---------------------------------------------------------------- figure 9
def fig_successors():
    """National carrier attempts. Dates and sources are in chapter 16."""
    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    rows = [
        (1958, 2003.4, "Nigeria Airways, 1958 to 2003", ACCENT),
        (2001, 2002.75, "Air Nigeria, blocked 2002, never flew", DEEMPH),
        (2002.75, 2003.4, "Nigerian Global, rejected 2003, never flew", DEEMPH),
        (2003.5, 2004.7, "Nigerian Eagle, 2003 to 2004, never flew", DEEMPH),
        (2005.5, 2012.7, "Virgin Nigeria, later Air Nigeria, 2005 to 2012", ACCENT),
        (2018.55, 2024.6, "Nigeria Air, 2018 to 2024, never flew", DEEMPH),
    ]
    for k, (x0, x1, name, colour) in enumerate(rows):
        y = len(rows) - k
        ax.add_patch(Rectangle((x0, y - 0.22), max(x1 - x0, 0.7), 0.44, facecolor=colour,
                               edgecolor=MUTED if colour == DEEMPH else SURFACE,
                               linewidth=0.7, zorder=3))
        left = x0 > 1990
        ax.text(x0 - 0.8 if left else x1 + 0.8, y, name, fontsize=7.9, color=INK,
                va="center", ha="right" if left else "left",
                bbox=dict(facecolor=SURFACE, edgecolor="none", pad=1.2), zorder=2)
    ax.set_xlim(1955, 2027)
    ax.set_ylim(0.4, len(rows) + 0.6)
    ax.set_xticks([1960, 1980, 2000, 2020])
    ax.set_yticks([])
    ax.xaxis.grid(True, color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)
    for sp in ("top", "right", "left"):
        ax.spines[sp].set_visible(False)
    ax.tick_params(length=0)
    ax.set_title("Blue flew. Grey never did.", fontsize=9.5, color=INK, loc="left", pad=10)
    finish(fig, "fig-09-successors")


# ---------------------------------------------------------------- map
def fig_map():
    """Twelve accidents, numbered as in the table after chapter 10. Outlines from
    Natural Earth (public domain). Crash positions are approximate, set from the
    distances and place names in the reports."""
    import json
    from matplotlib.patches import Polygon as Poly
    with open(f"{OUT}/outlines.json") as f:
        land = json.load(f)
    fig = plt.figure(figsize=(7.2, 8.9))
    top = fig.add_axes([0.02, 0.33, 0.96, 0.66])
    lag = fig.add_axes([0.02, 0.02, 0.56, 0.31])
    jed = fig.add_axes([0.62, 0.02, 0.36, 0.31])
    SEA, OTHER, HOME = "#eef3f8", "#f4f3ef", "#ffffff"

    def base(ax, x0, x1, y0, y1):
        ax.set_facecolor(SEA)
        for name, rings in land.items():
            for r in rings:
                ax.add_patch(Poly(r, closed=True, zorder=2 if name == "Nigeria" else 1,
                                  facecolor=HOME if name == "Nigeria" else OTHER,
                                  edgecolor=MUTED if name == "Nigeria" else BASE,
                                  linewidth=1.0 if name == "Nigeria" else 0.5))
        ax.set_xlim(x0, x1); ax.set_ylim(y0, y1)
        ax.set_aspect(1.01)
        ax.set_xticks([]); ax.set_yticks([])

    def crash(ax, x, y, label, lx, ly, ha="left"):
        ax.plot([x, lx], [y, ly], color=INK2, linewidth=0.7, zorder=5)
        ax.scatter([x], [y], s=46, color=ACCENT2, edgecolor=SURFACE, linewidth=1.0, zorder=6)
        ax.annotate(label, (lx, ly), xytext=(3 if ha == "left" else -3, 0),
                    textcoords="offset points", fontsize=8, ha=ha, va="center",
                    color=INK, zorder=7, linespacing=1.3)

    def town(ax, x, y, name, dx=5, dy=0, ha="left"):
        ax.scatter([x], [y], s=11, color=INK2, zorder=4)
        ax.annotate(name, (x, y), xytext=(dx, dy), textcoords="offset points",
                    fontsize=7.6, color=INK2, ha=ha, va="center", zorder=4)

    base(top, 2.2, 15.2, 3.7, 14.3)
    for x, y, n, dx, dy, ha in [
        (7.263, 9.007, "Abuja", 6, -4, "left"),
        (8.525, 12.048, "Kano", -6, 0, "right"), (6.950, 5.015, "Port Harcourt", -5, 9, "center"),
        (7.562, 6.474, "Enugu", 5, 0, "left"), (5.600, 6.317, "Benin City", 5, 4, "left"),
        (4.494, 8.440, "Ilorin", 5, 0, "left"), (7.320, 10.696, "Kaduna", 5, 0, "left"),
        (8.869, 9.640, "Jos", 5, 0, "left"), (5.207, 12.916, "Sokoto", 5, 0, "left"),
        (13.081, 11.855, "Maiduguri", -5, 0, "right")]:
        town(top, x, y, n, dx, dy, ha)
    crash(top, 8.53, 12.03, "2  Pilgrim charter, 1973\n6  EAS 4226, 2002", 9.3, 12.5)
    crash(top, 7.26, 8.97, "9  ADC 053, 2006", 5.75, 9.55, "right")
    crash(top, 6.95, 5.015, "8  Sosoliso 1145, 2005", 7.35, 4.15)
    crash(top, 4.80, 6.35, "12  Air force ATR 42,\nIgbokoda, 2026", 4.6, 5.15, "right")
    for x, y, n in [(4.0, 10.6, "BENIN"), (9.0, 13.75, "NIGER"), (13.6, 7.1, "CAMEROON"),
                    (10.2, 8.35, "NIGERIA"), (14.75, 13.0, "CHAD")]:
        if n == "BENIN": x, y = 2.55, 9.4
        top.text(x, y, n, fontsize=7.5 if n != "NIGERIA" else 11, color=MUTED, ha="center",
                 rotation=90 if n == "BENIN" else 0, zorder=3)
    top.text(3.2, 4.0, "Gulf of Guinea", fontsize=8, color=MUTED, style="italic", ha="center")
    top.add_patch(Rectangle((2.95, 6.28), 1.2, 0.66, fill=False, edgecolor=INK, linewidth=0.9, zorder=8))
    top.text(2.95, 7.03, "Lagos, enlarged below", fontsize=7.6, color=INK, ha="left", zorder=8)
    top.plot([12.9, 12.9 + 200 / 109.0], [4.1, 4.1], color=INK2, linewidth=1.4)
    top.text(12.9 + 100 / 109.0, 4.22, "200 km", fontsize=7.4, color=INK2, ha="center")

    base(lag, 2.80, 4.18, 6.27, 6.97)
    town(lag, 3.321, 6.577, "", 0, 0, "left")
    lag.plot([3.321, 3.40], [6.577, 6.625], color=INK2, linewidth=0.7, zorder=4)
    lag.text(3.405, 6.63, "Lagos airport", fontsize=7.6, color=INK2, va="center", zorder=4)
    crash(lag, 3.30, 6.81, "7  Bellview 210, Lisa, 2005", 3.50, 6.88)
    crash(lag, 3.345, 6.70, "1  Nigeria Airways VC10, 1969", 3.50, 6.79)
    crash(lag, 3.315, 6.67, "10  Dana 992, Iju Ishaga, 2012", 3.50, 6.70)
    crash(lag, 3.85, 6.60, "5  ADC 086, 1996", 3.80, 6.49)
    crash(lag, 3.29, 6.55, "4  Air force C-130,\nEjigbo, 1992", 3.20, 6.47, "right")
    crash(lag, 3.325, 6.60, "11  Associated\nAirlines, 2013", 3.20, 6.67, "right")
    lag.plot([3.95, 3.95 + 20 / 110.0], [6.31, 6.31], color=INK2, linewidth=1.4)
    lag.text(3.95 + 10 / 110.0, 6.325, "20 km", fontsize=7.4, color=INK2, ha="center")
    lag.set_title("Around Lagos", fontsize=8.5, loc="left", color=INK, pad=4)

    base(jed, -1, 46, -2, 38.5)
    crash(jed, 39.157, 21.68, "3  Nationair 2120,\nJeddah, 1991", 24, 33.5, "center")
    jed.texts[-1].set_position((0, 9))
    jed.text(8.2, 9.2, "Nigeria", fontsize=7.6, color=INK2, ha="center", zorder=5)
    jed.set_title("Outside Nigeria", fontsize=8.5, loc="left", color=INK, pad=4)
    finish(fig, "fig-10-map")


# ---------------------------------------------------------------- wing helpers
def _airfoil(chord, thick=0.13, camber=0.035, n=80):
    """NACA four digit outline, leading edge at the origin, pointing left."""
    import numpy as np
    x = (1 - np.cos(np.linspace(0, np.pi, n))) / 2
    yt = 5 * thick * (0.2969 * np.sqrt(x) - 0.126 * x - 0.3516 * x**2 + 0.2843 * x**3 - 0.1036 * x**4)
    yc = np.where(x < .4, camber / .16 * (.8 * x - x**2), camber / .36 * (.2 + .8 * x - x**2))
    xs = np.concatenate([x, x[::-1]]); ys = np.concatenate([yc + yt, (yc - yt)[::-1]])
    return xs * chord, ys * chord


def fig_forces():
    """Four forces, schematic. Lengths of arrows are equal in level flight."""
    fig, ax = plt.subplots(figsize=(6.2, 3.1))
    from matplotlib.patches import Ellipse
    ax.add_patch(Ellipse((0, 0), 5.6, 0.72, facecolor=DEEMPH, edgecolor=MUTED, linewidth=0.9, zorder=3))
    ax.add_patch(Polygon([(1.9, 0.2), (2.75, 0.2), (3.05, 1.25), (2.65, 1.25)], closed=True,
                         facecolor=DEEMPH, edgecolor=MUTED, linewidth=0.9, zorder=2))
    ax.add_patch(Polygon([(-0.75, -0.1), (0.75, -0.1), (1.35, -0.38), (0.85, -0.38)], closed=True,
                         facecolor=BASE, edgecolor=MUTED, linewidth=0.9, zorder=4))
    def arrow(x0, y0, x1, y1):
        ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle="-|>", mutation_scale=15,
                                     color=ACCENT, linewidth=2.2, zorder=5))
    arrow(0, 0.42, 0, 1.9); arrow(0, -0.45, 0, -1.93)
    arrow(-2.95, 0, -4.6, 0); arrow(3.05, 0, 4.7, 0)
    ax.text(0.2, 1.6, "Lift", fontsize=10, weight="bold"); ax.text(0.2, 1.27, "the wing holds it up", fontsize=8, color=INK2)
    ax.text(0.2, -1.45, "Weight", fontsize=10, weight="bold"); ax.text(0.2, -1.78, "gravity pulls it down", fontsize=8, color=INK2)
    ax.text(-4.75, 0.42, "Thrust", fontsize=10, weight="bold"); ax.text(-4.75, 0.17, "the engines push", fontsize=8, color=INK2)
    ax.text(4.8, 0.42, "Drag", fontsize=10, weight="bold", ha="right"); ax.text(4.8, 0.17, "the air resists", fontsize=8, color=INK2, ha="right")
    ax.set_xlim(-5, 5); ax.set_ylim(-2.1, 2.1); ax.set_aspect("equal"); ax.axis("off")
    finish(fig, "fig-11-forces")


def fig_stall():
    """Wing below and beyond the critical angle, schematic airflow."""
    import numpy as np
    fig, axes = plt.subplots(1, 2, figsize=(7.2, 2.9))
    for ax, deg, title, sub in [(axes[0], 6, "Below the limit", "the air follows the top of the wing"),
                                (axes[1], 24, "Past the limit", "the air breaks away and the wing stalls")]:
        a = np.radians(-deg); c = 3.0
        xs, ys = _airfoil(c)
        R = lambda x, y: (x * np.cos(a) - y * np.sin(a), x * np.sin(a) + y * np.cos(a))
        X, Y = R(xs - .3 * c, ys)
        ax.fill(X, Y, facecolor=DEEMPH, edgecolor=INK2, linewidth=1.0, zorder=4)
        le = R(-.3 * c, 0); te = R(.7 * c, 0)
        def flow(pts):
            pts = np.array(pts, float)
            s = np.linspace(0, 1, len(pts)); u = np.linspace(0, 1, 160)
            k = np.polyfit(s, pts[:, 0], min(4, len(pts) - 1)), np.polyfit(s, pts[:, 1], min(4, len(pts) - 1))
            qx, qy = np.polyval(k[0], u), np.polyval(k[1], u)
            ax.plot(qx, qy, color=ACCENT, linewidth=1.4, zorder=3)
            ax.add_patch(FancyArrowPatch((qx[-6], qy[-6]), (qx[-1], qy[-1]), arrowstyle="-|>",
                                         mutation_scale=9, color=ACCENT, linewidth=1.4, zorder=3))
        n = np.linspace(0, 1, 7)
        def over(h):
            top = [R((f - .3) * c, (0.13 * np.sin(np.pi * min(1, f ** .6)) + .02) * c + h) for f in (0.12, .4, .7, 1.0)]
            return [(-3.6, le[1] + .12 + h * .9), (-2.2, le[1] + .16 + h)] + top + [(3.7, te[1] - .28 + h * .8)]
        if deg < 10:
            flow(over(.12)); flow(over(.42)); 
            flow([(-3.6, -.28), (-1.6, -.30), (.4, -.42), (2.2, -.62), (3.7, -.86)])
        else:
            flow([(-3.6, le[1] - .1), (-2.2, le[1] + .12), (-1.0, le[1] + .52), (.6, le[1] + .72), (2.2, le[1] + .72), (3.7, le[1] + .66)])
            flow([(-3.6, le[1] + .3), (-2.2, le[1] + .46), (-1.0, le[1] + .84), (.6, le[1] + 1.04), (2.2, le[1] + 1.04), (3.7, le[1] + 1.0)])
            flow([(-3.6, le[1] - .62), (-1.8, le[1] - .72), (0, -.72), (te[0], te[1] - .38), (3.7, te[1] - .62)])
            for x, y, r in [(.55, .62, .2), (1.35, .35, .27), (2.25, .1, .3), (3.0, -.45, .26), (1.95, .85, .17), (3.05, .55, .22)]:
                th = np.linspace(.3, 1.75 * np.pi + .3, 60); rr = r * np.linspace(1, .35, 60)
                ax.plot(x + rr * np.cos(th), y + rr * np.sin(th), color=ACCENT2, linewidth=1.3, zorder=3)
        ax.set_title(title, fontsize=9.5, weight="bold", loc="left", pad=14)
        ax.text(0, 1.02, sub, transform=ax.transAxes, fontsize=8, color=INK2)
        ax.set_xlim(-3.7, 3.8); ax.set_ylim(-1.9, 2.1); ax.set_aspect("equal"); ax.axis("off")
    fig.subplots_adjust(wspace=0.06)
    finish(fig, "fig-12-stall")


def fig_approach():
    """General landing approach with a published minimum height. Not to scale."""
    fig, ax = plt.subplots(figsize=(7.0, 3.0))
    ax.plot([0, 10], [0, 0], color=INK2, linewidth=1.2)
    ax.add_patch(Rectangle((8.1, -0.1), 1.9, 0.1, facecolor=INK2, edgecolor="none"))
    ax.text(9.05, -0.4, "runway", fontsize=8.5, color=INK2, ha="center")
    f = lambda x: (8.5 - x) * 0.40
    ax.plot([0.4, 5.6], [f(0.4), f(5.6)], color=ACCENT, linewidth=2.2)
    ax.add_patch(FancyArrowPatch((5.6, f(5.6)), (8.5, 0.0), arrowstyle="-|>", mutation_scale=13,
                                 color=ACCENT, linewidth=2.2))
    ax.plot([3.4, 9.9], [f(5.6)] * 2, color=MUTED, linewidth=1, linestyle=(0, (4, 3)))
    ax.add_patch(FancyArrowPatch((5.6, f(5.6)), (9.3, 2.75), connectionstyle="arc3,rad=0.22",
                                 arrowstyle="-|>", mutation_scale=13, color=ACCENT2, linewidth=2.2))
    ax.scatter([5.6], [f(5.6)], s=50, color=INK, zorder=5)
    ax.text(2.2, 1.75, "the beams guide\nthe aircraft down", fontsize=8.5, color=INK, ha="right", va="center")
    ax.text(3.3, f(5.6), "minimum height", fontsize=8.5, color=INK, weight="bold", ha="right", va="center")
    ax.text(9.3, 2.9, "runway not in sight, climb away", fontsize=8.5, color=INK, ha="right")
    ax.text(5.9, 0.28, "runway in sight, land", fontsize=8.5, color=INK, ha="right")
    ax.set_xlim(0, 10.1); ax.set_ylim(-0.6, 3.5); ax.axis("off")
    finish(fig, "fig-13-approach")


def fig_cycle():
    import numpy as np
    fig, ax = plt.subplots(figsize=(5.6, 3.7))
    items = [(0, 1.45, "Look for danger", "reports, inspections, near misses"),
             (2.5, 0, "Judge it", "how bad, and how likely"),
             (0, -1.45, "Act on it", "somebody named must answer"),
             (-2.5, 0, "Check that it worked", "and look again")]
    for x, y, a, b in items:
        ax.add_patch(FancyBboxPatch((x - 1.75, y - .38), 3.5, .76, boxstyle="round,pad=0,rounding_size=0.12",
                                    facecolor="#e9f1fb", edgecolor=ACCENT, linewidth=1.1, zorder=3))
        ax.text(x, y + .11, a, ha="center", va="center", fontsize=9.5, weight="bold", zorder=4)
        ax.text(x, y - .16, b, ha="center", va="center", fontsize=7.8, color=INK2, zorder=4)
    for p0, p1 in [((1.9, 1.4), (2.7, .5)), ((2.7, -.5), (1.9, -1.4)),
                   ((-1.9, -1.4), (-2.7, -.5)), ((-2.7, .5), (-1.9, 1.4))]:
        ax.add_patch(FancyArrowPatch(p0, p1, connectionstyle="arc3,rad=-0.28", arrowstyle="-|>",
                                     mutation_scale=14, color=INK2, linewidth=1.5))
    ax.set_xlim(-4.4, 4.4); ax.set_ylim(-2, 2); ax.axis("off")
    finish(fig, "fig-14-safety-cycle")


if __name__ == "__main__":
    for f in (fig_toll, fig_microburst, fig_pyramid, fig_triangle, fig_sorting,
              fig_successors, fig_map, fig_forces, fig_stall, fig_approach, fig_cycle):
        f()
