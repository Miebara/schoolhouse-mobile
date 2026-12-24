#!/usr/bin/env python3
"""Black ink versions of the book figures, drawn at the width they print (4.45 in).
Reuses the drawings in figures/make_figures.py with a grey palette and larger type."""
import os, re, sys, glob
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager
from matplotlib.axes import Axes
import pikepdf
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "../figures"))
import make_figures as m
for f in glob.glob(HERE + "/fonts/*.ttf"): font_manager.fontManager.addfont(f)
import dataclasses                        # let the semibold cut answer to "bold"
font_manager.fontManager.ttflist = [
    dataclasses.replace(e, name="Barlow Condensed", weight=700) if e.name == "Barlow Condensed SemiBold" else e
    for e in font_manager.fontManager.ttflist]
plt.rcParams.update({"font.family": "Barlow Condensed", "pdf.fonttype": 42})
m.ACCENT, m.ACCENT2, m.DEEMPH = "#262626", "#8c8c8c", "#dcdcdc"
m.INK, m.INK2, m.MUTED, m.GRID, m.BASE = "#000000", "#262626", "#5a5a5a", "#dddddd", "#9a9a9a"
m.RAMP = ["#c8c8c8", "#6a6a6a", "#262626"]
W = 4.45
HEIGHT = {"fig_toll": 3.5, "fig_microburst": 3.9, "fig_pyramid": 2.5, "fig_successors": 2.9,
          "fig_map": 5.75, "fig_forces": 2.25, "fig_stall": 2.0, "fig_approach": 2.1, "fig_cycle": 2.9}
SCALE = 1.0
cur = [None]
_sub, _fig, _text, _ann, _title = plt.subplots, plt.figure, Axes.text, Axes.annotate, Axes.set_title
def subplots(*a, **k): k["figsize"] = (W, HEIGHT[cur[0]]); return _sub(*a, **k)
def figure(*a, **k):
    if cur[0] == "fig_map": k["figsize"] = (W, HEIGHT[cur[0]])
    return _fig(*a, **k)
plt.subplots, plt.figure = subplots, figure
# the caption carries the title, so panel titles are kept only where they name a part of the figure
KEEP = {"fig_stall", "fig_map"}
def title(self, s, *a, **k): return _title(self, s, *a, **k) if cur[0] in KEEP else None
Axes.set_title = title
MOVE = {"the beams guide\nthe aircraft down": (2.3, 1.98), "Drag": (4.8, .66), "the air resists": (4.8, .3),
        "Thrust": (-4.75, .66), "the engines push": (-4.75, .3), "Lift": (.2, 1.62), "the wing holds it up": (.2, 1.22),
        "Weight": (.2, -1.42), "gravity pulls it down": (.2, -1.82), "ground": (.5, -.35)}
DROP = {"The lower the tier, the more often the work is done."}
def text(self, x, y, s, *a, **k):
    if s in DROP: return None
    if s in MOVE: x, y = MOVE[s]
    k["linespacing"] = 1.05
    return _text(self, x, y, s, *a, **k)
Axes.text = text
def annotate(self, s, xy, xytext=None, **k):
    k["linespacing"] = 1.05
    if cur[0] == "fig_map" and s[:1].isdigit():
        k["bbox"] = dict(facecolor="white", edgecolor="none", pad=.6, alpha=1) if s.startswith(("2 ", "8 ")) else None
        if s.startswith("3 "): xy = (24, 28.5)
    return _ann(self, s, xy, xytext=xytext, **k)
Axes.annotate = annotate
_scatter = Axes.scatter
def scatter(self, x, y, s=20, **k):
    if cur[0] == "fig_map":
        big = s > 20
        k.update(color="black" if big else "white", edgecolor="white" if big else "black", linewidth=.9 if big else .8); s = 34 if big else 9
    return _scatter(self, x, y, s=s, **k)
Axes.scatter = scatter
_plot = Axes.plot
def plot(self, *a, **k):
    if len(a) > 1 and isinstance(a[1], list) and a[1] == [21.68, 33.5]: a = (a[0], [21.68, 25.6])
    if k.get("marker") == (3, 0, -60): k["marker"] = (3, 0, -82)
    return _plot(self, *a, **k)
Axes.plot = plot
def grey(path):
    pdf = pikepdf.open(path, allow_overwriting_input=True)
    def conv(stream):
        out = []
        for ops, op in pikepdf.parse_content_stream(stream):
            if str(op) in ("rg", "RG"):
                r, g, b = map(float, ops); y = .299 * r + .587 * g + .114 * b
                y = round(y, 3); ops = [pikepdf.Object.parse(str(y).encode())]; op = pikepdf.Operator("g" if str(op) == "rg" else "G")
            out.append((ops, op))
        return pikepdf.unparse_content_stream(out)
    for pg in pdf.pages:
        pg.Contents = pdf.make_stream(conv(pg))
        for x in (pg.Resources.get("/XObject") or {}).values():
            if x.get("/Subtype") == "/Form": x.write(conv(x))
    pdf.save(path)
def finish(fig, name):
    p = f"{HERE}/figures/{name}.pdf"
    fig.savefig(p, bbox_inches="tight", pad_inches=0.02); plt.close(fig); grey(p); print(name)
m.finish = finish
_src = open(m.__file__).read()
if __name__ == "__main__":
    for n in HEIGHT:
        cur[0] = n; getattr(m, n)()
