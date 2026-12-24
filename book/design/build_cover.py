#!/usr/bin/env python3
"""Full cover wrap for Broken Wings: back, spine, front. CMYK vector, 0.125 in bleed.
Change SPINE when the printer gives the thickness for its paper, then run again."""
import math, os, sys
import typst
SEED = 7
from shapely.geometry import Polygon, LineString, MultiPolygon
from shapely import affinity
HERE = os.path.dirname(os.path.abspath(__file__))
AUTHOR = "Miebara Rommel"
PAGES = 224
SPINE = float(sys.argv[1]) if len(sys.argv) > 1 else round(PAGES * 0.0025, 3)   # cream book paper, inches
B, W, H = 0.125, 6.0, 9.0
TW = 2 * W + SPINE + 2 * B; TH = H + 2 * B
FX = B + W + SPINE                       # left edge of the front cover
GROUND = "cmyk(82%, 36%, 62%, 59%)"; LINE = "cmyk(77%, 33%, 58%, 50%)"
BONE = "cmyk(5%, 5%, 12%, 0%)"; SHADE = "cmyk(14%, 12%, 22%, 3%)"; ORANGE = "cmyk(0%, 72%, 96%, 0%)"

# ---- the wing, in front cover inches, root at the spine
LE = lambda x: 3.62 + 0.52 * x                                    # leading edge
def TE(x): return 6.38 + 0.045 * x if x < 1.75 else 6.459 + 0.20 * (x - 1.75)   # trailing edge
R, T = -0.0, 5.32
chord = lambda x, f: LE(x) + f * (TE(x) - LE(x))
def strip(x0, x1, f0, f1, n=24):
    xs = [x0 + (x1 - x0) * i / n for i in range(n + 1)]
    return Polygon([(x, chord(x, f0)) for x in xs] + [(x, chord(x, f1)) for x in reversed(xs)])
tip = Polygon([(T, LE(T)), (T + .2, LE(T) + .2), (T + .25, LE(T) + .42), (T + .2, TE(T) + .03), (T, TE(T))])
whole = strip(R, T, 0, 1).union(tip.buffer(0.004))
wing = strip(R, 4.6, 0, 1).union(whole.buffer(-.12).buffer(.12, 32).intersection(Polygon([(4.5, 0), (9, 0), (9, 9), (4.5, 9)])))
# panels laid on the wing: slats, flaps, aileron, spoilers
G = .018
slats = [strip(a + (G if a else 0), b - G, .0, .085) for a, b in [(.0, 1.25), (1.25, 2.45), (2.45, 3.7), (3.7, 5.0)]]
flaps = [strip(a + (G if a else 0), b - G, .76, 1.0) for a, b in [(.0, 1.7), (1.78, 3.55)]]
ailer = [strip(3.63, 4.95, .74, 1.0)]
spoil = [strip(a + G, b - G, .63, .735) for a, b in [(.55, 1.1), (1.1, 1.7), (1.85, 2.4), (2.4, 2.95), (2.95, 3.5)]]
lines = [LineString([(x, chord(x, f)) for x in [R + (T - R) * i / 60 for i in range(61)]]) for f in (.11, .60)]
ribs = [LineString([(x, chord(x, .11)), (x - .10, chord(x - .10, .60))]) for x in [.45 + .47 * i for i in range(11)]]
rivets = [(x, chord(x, f)) for f in (.135, .575) for x in [.1 + .094 * i for i in range(56)]]

# ---- the fracture
import random
def torn(p, q, rough, depth, rnd):                               # midpoint displacement, a ragged metal edge
    if depth == 0: return [p]
    m = ((p[0] + q[0]) / 2 + rnd.uniform(-rough, rough), (p[1] + q[1]) / 2 + rnd.uniform(-rough, rough) * .35)
    return torn(p, m, rough * .56, depth - 1, rnd) + torn(m, q, rough * .56, depth - 1, rnd)
rnd = random.Random(SEED)
stops = [(3.42, 5.0), (3.47, 5.47), (3.24, 5.86), (3.36, 6.10), (3.06, 6.44), (3.10, 6.72), (3.0, 7.4)]
zig = [(3.42, 3.0)] + [q for a, b in zip(stops, stops[1:]) for q in torn(a, b, .062, 4, rnd)] + [(2.95, 7.6)]
inner = Polygon([(-1, 2)] + [(3.42, 2)] + zig + [(2.95, 8), (-1, 8)])
outer = Polygon([(8, 2), (3.42, 2)] + zig + [(2.95, 8), (8, 8)])
ANG, DX, DY = 11, .24, .30
move = lambda g: affinity.translate(affinity.rotate(g, ANG, origin=(3.2, 6.1)), DX, DY)
def halves(g): return [x for x in (g.intersection(inner), move(g.intersection(outer))) if not x.is_empty]

out = []
def flat(g): 
    if g.is_empty: return []
    return list(getattr(g, "geoms", [g]))
def poly(g, fill, ox=0, stroke="none", mirror=False):
    for p in flat(g):
        if p.geom_type != "Polygon": continue
        pts = [((-x if mirror else x) + ox, y + B) for x, y in p.exterior.coords]
        out.append(f"#place(top + left, polygon(fill: {fill}, stroke: {stroke}, " + ", ".join(f"({x:.4f}in, {y:.4f}in)" for x, y in pts) + "))")
def line(g, stroke, ox=0, mirror=False):
    for l in flat(g):
        if l.geom_type != "LineString": continue
        c = [((-x if mirror else x) + ox, y + B) for x, y in l.coords]
        out.append(f"#place(top + left, curve(stroke: {stroke}, curve.move(({c[0][0]:.4f}in, {c[0][1]:.4f}in)), " + ", ".join(f"curve.line(({x:.4f}in, {y:.4f}in))" for x, y in c[1:]) + "))")
# back cover: the other wing, whole, as a drawing in the ground colour
BX = B + W
st = f".7pt + {LINE}"
for g in [wing] + slats + flaps + ailer + spoil: poly(g, "none", BX, st, mirror=True)
for l in lines + ribs: line(l, f".5pt + {LINE}", BX, mirror=True)
# spine: the root of the wing, carried across
def spinebox(f0, f1, fill, stroke="none", e=.012):
    y0, y1 = chord(0, f0), chord(0, f1)
    poly(Polygon([(-SPINE - (0 if fill == BONE else -e), y0), (0.01 if fill == BONE else 0, y0), (0.01 if fill == BONE else 0, y1), (-SPINE - (0 if fill == BONE else -e), y1)]), fill, FX, stroke)
spinebox(0, 1, BONE); spinebox(0, .085, SHADE); spinebox(.76, 1, SHADE)
for f in (.085, .11, .60, .76): line(LineString([(-SPINE, chord(0, f)), (0, chord(0, f))]), f".55pt + {GROUND}", FX)
# front cover: the broken wing
for g in halves(wing): poly(g, BONE, FX)
for g in slats + flaps + ailer + spoil:
    for h in halves(g): poly(h, SHADE, FX, f".55pt + {GROUND}")
for l in lines + ribs:
    for h in halves(l): line(h, f".55pt + {GROUND}", FX)
from shapely.geometry import Point
for x, y in rivets:
    for i, part in enumerate((inner, outer)):
        p = Point(x, y)
        if wing.contains(p) and part.contains(p) and p.distance(LineString(zig)) > .05:
            q = p if i == 0 else move(p)
            out.append(f"#place(top + left, dx: {q.x + FX - .008:.4f}in, dy: {q.y + B - .008:.4f}in, circle(radius: .008in, fill: {GROUND}))")
# the torn faces, in the orange of a flight recorder
tear = LineString(zig).intersection(wing)
for l in (tear, move(tear)):
    line(l, f'(paint: {ORANGE}, thickness: 1.7pt, cap: "butt", join: "miter")', FX)

TPL = f'''
#set document(title: "Broken Wings. Cover", author: "{AUTHOR}")
#set page(width: {TW}in, height: {TH}in, margin: 0pt, fill: {GROUND})
#set text(font: "Source Serif 4", fill: {BONE}, lang: "en", region: "gb", hyphenate: false)
#set par(justify: false)
#let disp = "Libre Caslon Display"
#let sans(b, size: 11pt, fill: {BONE}, t: .12em) = text(font: "Barlow", stretch: 75%, weight: 500, size: size, tracking: t, fill: fill, upper(b))
#let at(x, y, b) = place(top + left, dx: x * 1in, dy: y * 1in, b)
{chr(10).join(out)}
// front
#at({FX + .56}, {B + .62}, par(leading: 27pt, text(font: disp, size: 99pt, tracking: -.012em)[Broken \\ #h(.05in)Wings]))
#at({FX + .6}, {B + 7.55}, text(size: 15pt, style: "italic")[A History of Aviation Crises in Nigeria])
#at({FX + .6}, {B + 8.08}, sans(size: 21pt, t: .1em)[{AUTHOR}])
// spine, reads from head to foot
#place(top + left, dx: {B + W}in, dy: 0in, box(width: {SPINE}in, height: {TH}in, align(center + horizon, rotate(90deg, reflow: true,
  box(width: {TH - 1.3}in, height: {SPINE}in, align(horizon, grid(columns: (auto, 1fr, auto), align: horizon,
    text(font: disp, size: 25pt)[Broken Wings], [], sans(size: 13pt)[{AUTHOR}])))))))
// back
#at({B + .62}, {B + .72}, block(width: 4.8in)[
  #par(leading: 9pt, text(font: disp, size: 26pt)[The tyres were too low. \\ Somebody changed the numbers.])
  #v(.2in)
  #set text(size: 11.2pt)
  #set par(leading: .66em, spacing: 1.05em)
  In July 1991 an old DC-8 hired to carry Nigerian pilgrims home took off from Jeddah on soft tyres and caught fire. All 261 on board died.

  That was one of the twelve accidents told in this book. Together they killed more than 1,400 people, from the fog at Lagos in 1969 to a swamp at Igbokoda in October 2026. {AUTHOR} follows the paper they left behind, in accident reports, court rulings and diplomatic cables, and sets beside it the words that survivors, widows and ministers spoke in public.

  Around the crashes runs another story, of Nigeria Airways, closed in 2003 with its workers still unpaid, of a regulator that won the highest American safety grade in 2010 and had to defend it, and of crash reports, like the one on the Hercules lost at Ejigbo in 1992, that families have never been allowed to read.

  Every fact that matters carries a source. Where the trail stops, the book says so.
])
#at({B + .62}, {B + 8.0}, line(length: .5in, stroke: 1.7pt + {ORANGE}))
#at({B + .62}, {B + 8.17}, sans(size: 9.5pt)[History  /  Aviation  /  Nigeria])
#at({B + W - .55 - 2.0}, {B + H - .5 - 1.2}, rect(width: 2in, height: 1.2in, fill: cmyk(0%, 0%, 0%, 0%)))
'''
open(HERE + "/cover.typ", "w", encoding="utf-8").write(TPL)
typst.compile(HERE + "/cover.typ", output=HERE + "/cover-raw.pdf", font_paths=[HERE + "/fonts"], ignore_system_fonts=True)
print(f"cover {TW:.3f} x {TH:.3f} in, spine {SPINE} in")
