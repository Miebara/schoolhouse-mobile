#!/usr/bin/env python3
"""The earlier green cover, kept but not used. Full wrap: back, spine, front. CMYK vector, 0.125 in bleed.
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
UP = .34                                 # the wing is lifted clear of the subtitle
LE = lambda x: 3.62 - UP + 0.52 * x                                    # leading edge
def TE(x): return 6.38 - UP + 0.045 * x if x < 1.75 else 6.459 - UP + 0.20 * (x - 1.75)   # trailing edge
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
stops = [(x, y - UP) for x, y in stops]
zig = [(3.42, 3.0 - UP)] + [q for a, b in zip(stops, stops[1:]) for q in torn(a, b, .062, 4, rnd)] + [(2.95, 7.6 - UP)]
inner = Polygon([(-1, 2)] + [(3.42, 2)] + zig + [(2.95, 8), (-1, 8)])
outer = Polygon([(8, 2), (3.42, 2)] + zig + [(2.95, 8), (8, 8)])
ANG, DX, DY = 12, .37, .33
move = lambda g: affinity.translate(affinity.rotate(g, ANG, origin=(3.2, 6.1 - UP)), DX, DY)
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
# spine, and a torn stub that runs on to the back so that a small drift of the fold does not show
STUB = .30
srnd = random.Random(4)
y0, y1 = LE(0), TE(0)
edge = [q for a, b in zip([(-STUB + .05, y0), (-STUB - .06, y0 + .8), (-STUB + .05, y0 + 1.5), (-STUB - .04, y0 + 2.2)], [(-STUB - .06, y0 + .8), (-STUB + .05, y0 + 1.5), (-STUB - .04, y0 + 2.2), (-STUB + .03, y1)]) for q in torn(a, b, .05, 4, srnd)] + [(-STUB + .03, y1)]
stub = Polygon([(x - SPINE, y) for x, y in edge] + [(.01, y1), (.01, y0)])
poly(stub, BONE, FX)
band = lambda f0, f1: stub.intersection(Polygon([(-3, chord(0, f0)), (0, chord(0, f0)), (0, chord(0, f1)), (-3, chord(0, f1))]))
poly(band(0, .085), SHADE, FX); poly(band(.76, 1), SHADE, FX)
for f in (.085, .11, .60, .76): line(LineString([(-3, chord(0, f)), (0, chord(0, f))]).intersection(stub), f".55pt + {GROUND}", FX)
line(LineString([(x - SPINE, y) for x, y in edge]), f'(paint: {ORANGE}, thickness: 3.6pt, cap: "butt", join: "miter")', FX)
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
        if wing.contains(p) and part.contains(p) and p.distance(LineString(zig)) > .07:
            q = p if i == 0 else move(p)
            out.append(f"#place(top + left, dx: {q.x + FX - .008:.4f}in, dy: {q.y + B - .008:.4f}in, circle(radius: .008in, fill: {GROUND}))")
# the torn faces, in the orange of a flight recorder
tear = LineString(zig).intersection(wing)
for l in (tear, move(tear)):
    line(l, f'(paint: {ORANGE}, thickness: 4.2pt, cap: "butt", join: "miter")', FX)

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
#at({FX + .56}, {B + .56}, par(leading: 31pt, text(font: disp, size: 121pt, tracking: -.012em)[Broken \\ #h(.05in)Wings]))
#at({FX + .6}, {B + 7.13}, par(leading: 9.5pt, text(size: 27pt, style: "italic")[A History of Aviation \\ Crises in Nigeria]))
#at({FX + .6}, {B + 8.2}, sans(size: 29pt, t: .08em)[{AUTHOR}])
// spine, reads from head to foot
#place(top + left, dx: {B + W}in, dy: 0in, box(width: {SPINE}in, height: {TH}in, align(center + horizon, rotate(90deg, reflow: true,
  box(width: {TH - 1.3}in, height: {SPINE}in, align(horizon, grid(columns: (auto, 1fr, auto), align: horizon,
    text(font: disp, size: 25pt)[Broken Wings], [], sans(size: 17pt, t: .08em)[{AUTHOR}])))))))
// back
#at({B + .62}, {B + .72}, block(width: 4.75in)[
  #par(leading: 9pt, text(font: disp, size: 26pt)[The tyres were too low. \\ Somebody changed the numbers.])
  #v(.16in)
  #set par(leading: .66em, spacing: 1.55em)
  #text(size: 12.6pt)[In July 1991 a specialist at Accra checked the tyres of an old DC-8 hired from the Canadian airline Nationair, and wrote two low pressures on a form in blue ink. Later, higher figures were written over them in black. Four days after the check the aircraft left Jeddah with Nigerian pilgrims on board. Its tyres failed, fire broke out, and all 261 people died.]

  #set text(size: 11.2pt)
  That is one of the twelve accidents told here, from the fog at Lagos in 1969 to a swamp at Igbokoda in October 2026. Together they killed more than 1,400 people. The book also follows the fall of Nigeria Airways, closed in 2003 with its workers unpaid, and the fate of the report on the air force Hercules that crashed at Ejigbo in 1992, which has never been published.

  #text(style: "italic", size: 12.6pt)[Every fact that matters carries a source. \\ Where the trail stops, the book says so.]
])
#at({B + .62}, {B + 8.0}, line(length: .5in, stroke: 1.7pt + {ORANGE}))
#at({B + .62}, {B + 8.17}, sans(size: 9.5pt)[History  /  Aviation  /  Nigeria])
#at({B + W - .55 - 2.0}, {B + H - .5 - 1.2}, rect(width: 2in, height: 1.2in, fill: cmyk(0%, 0%, 0%, 0%)))
'''
open(HERE + "/cover-green.typ", "w", encoding="utf-8").write(TPL)
typst.compile(HERE + "/cover-green.typ", output=HERE + "/cover-green-raw.pdf", font_paths=[HERE + "/fonts"], ignore_system_fonts=True)
print(f"cover {TW:.3f} x {TH:.3f} in, spine {SPINE} in")
