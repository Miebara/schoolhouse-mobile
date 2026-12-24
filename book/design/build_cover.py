#!/usr/bin/env python3
"""Full cover wrap for Broken Wings: back, spine, front. CMYK vector, 0.125 in bleed.
Change SPINE when the printer gives the thickness for its paper, then run again.
A jet with a wing torn off falls towards a black ground. The aircraft is a general rear engine
type drawn for this book and copies no airline or model."""
import math, os, random, sys
import typst
from shapely.geometry import Polygon, LineString, Point, box
from shapely.ops import unary_union
from shapely import affinity
HERE = os.path.dirname(os.path.abspath(__file__)); AUTHOR = "Miebara Rommel"
B, W, H = .125, 6.0, 9.0; PAGES = 224
SPINE = float(sys.argv[1]) if len(sys.argv) > 1 else round(PAGES * 0.0025, 3)   # cream book paper, inches
TW = 2 * W + SPINE + 2 * B; TH = H + 2 * B
FX = B + W + SPINE                                         # left edge of the front cover
ORANGE = "cmyk(0%, 72%, 96%, 0%)"; BLACK = "cmyk(60%, 45%, 45%, 95%)"; BONE = "cmyk(5%, 5%, 12%, 0%)"
INK = "cmyk(0%, 72%, 96%, 100%)"                            # black type on orange, with the orange kept under it
GROUND = 5.32                                              # top of the black ground, trim inches
# ---- the aircraft from above, nose at the top (0,0), then turned to fall
def both(p): return [p, affinity.scale(p, -1, 1, origin=(0, 0))]
prof = [(.39 * math.sin(t * math.pi / 60) ** .9, 1.05 * (1 - math.cos(t * math.pi / 60))) for t in range(31)] + [ (.39, 5.7), (.36, 6.2), (.29, 6.75), (.18, 7.25), (.06, 7.6), (0, 7.65)]
body = Polygon(prof + [(-x, y) for x, y in reversed(prof[1:-1])]).buffer(.05, 16).buffer(-.05, 16)
wing = Polygon([(.2, 2.75), (.55, 3.0), (4.15, 5.02), (4.28, 5.2), (4.28, 5.52), (4.15, 5.55), (1.55, 4.62), (.3, 4.55)])
tail = Polygon([(0, 6.95), (.2, 7.0), (1.62, 7.72), (1.68, 7.85), (1.66, 8.05), (.2, 7.72), (0, 7.72)])
eng = Polygon([(.47, 5.02), (.77, 5.02), (.80, 5.12), (.80, 5.95), (.72, 6.3), (.54, 6.3), (.46, 5.95), (.44, 5.12)])
pyl = Polygon([(.3, 5.3), (.5, 5.3), (.5, 5.9), (.3, 5.9)])
def torn(p, q, rough, depth, rnd):
    if depth == 0: return [p]
    m = ((p[0] + q[0]) / 2 + rnd.uniform(-rough, rough), (p[1] + q[1]) / 2 + rnd.uniform(-rough, rough) * .4)
    return torn(p, m, rough * .56, depth - 1, rnd) + torn(m, q, rough * .56, depth - 1, rnd)
rnd = random.Random(11)
st = [(1.85, 3.2), (2.0, 3.95), (1.72, 4.25), (1.9, 4.55), (1.7, 5.4)]
zig = [q for a, b in zip(st, st[1:]) for q in torn(a, b, .09, 4, rnd)] + [st[-1]]
near = Polygon([(-9, 3.2)] + zig + [(-9, 5.4)]); far = Polygon([(9, 3.2)] + zig + [(9, 5.4)])
broke, whole = wing, affinity.scale(wing, -1, 1, origin=(0, 0))
jet = unary_union([body, whole, broke.intersection(near)] + both(tail) + both(eng) + both(pyl))
lost = affinity.translate(affinity.rotate(broke.intersection(far), 17, origin=(3, 4.6)), .30, .72)
gaps = []                                                   # thin orange lines that give the shape its joints
for s in (1, -1):
    m = lambda x, y: (s * x, y)
    fl = [LineString([m(.42, 4.33), m(1.6, 4.4), m(4.2, 5.36)]), LineString([m(.42, 3.1), m(4.1, 5.14)]), LineString([m(.2, 7.55), m(1.62, 7.92)]), LineString([m(1.02, 3.35), m(1.0, 4.57)]), LineString([m(1.6, 3.68), m(1.6, 4.62)]), LineString([m(2.9, 4.42), m(2.82, 5.06)])]
    fl += [LineString([m(.39, 2.7), m(.39, 4.6)]), LineString([m(.46, 5.16), m(.78, 5.16)])]
    if s == 1:
        gaps += [l.intersection(near.union(box(-9, 5.3, 9, 9)).union(box(-9, -9, 1.6, 9))).intersection(jet) for l in fl]
        gaps += [affinity.translate(affinity.rotate(l.intersection(far).intersection(broke), 17, origin=(3, 4.6)), .30, .72) for l in fl[:6] if not l.intersects(box(-2, 6, 3, 9))]
    else: gaps += [l.intersection(jet) for l in fl]
SC, ROT, OX, OY = .64, 160, 4.12, 5.0                      # nose comes to rest just above the ground
put = lambda g: affinity.translate(affinity.rotate(affinity.scale(g, SC, SC, origin=(0, 0)), ROT, origin=(0, 0)), OX, OY)
out = []
def flat(g): return [] if g.is_empty else list(getattr(g, "geoms", [g]))
def poly(g, fill):
    for p in flat(g):
        if p.geom_type == "Polygon": out.append(f"#place(top + left, polygon(fill: {fill}, " + ", ".join(f"({x + FX:.4f}in, {y + B:.4f}in)" for x, y in p.exterior.coords) + "))")
def line(g, stroke):
    for l in flat(g):
        if l.geom_type == "LineString":
            c = [(x + FX, y + B) for x, y in l.coords]
            out.append(f"#place(top + left, curve(stroke: {stroke}, curve.move(({c[0][0]:.4f}in, {c[0][1]:.4f}in)), " + ", ".join(f"curve.line(({x:.4f}in, {y:.4f}in))" for x, y in c[1:]) + "))")
poly(put(jet), BLACK); poly(put(lost), BLACK)
for g in gaps: line(put(g), f".6pt + {ORANGE}")
edge = LineString(zig)
line(put(edge.intersection(broke)), f'(paint: {BONE}, thickness: 3.6pt, cap: "butt", join: "miter")')
line(put(affinity.translate(affinity.rotate(edge.intersection(broke), 17, origin=(3, 4.6)), .30, .72)), f'(paint: {BONE}, thickness: 3.6pt, cap: "butt", join: "miter")')
TPL = f'''
#set document(title: "Broken Wings. Cover", author: "{AUTHOR}")
#set page(width: {TW}in, height: {TH}in, margin: 0pt, fill: {ORANGE})
#set text(font: "Barlow", stretch: 75%, weight: 600, fill: {BONE}, lang: "en", region: "gb", hyphenate: false)
#let at(x, y, b) = place(top + left, dx: (x + {FX}) * 1in, dy: (y + {B}) * 1in, b)
{chr(10).join(out)}
#place(top + left, dy: {GROUND + B}in, rect(width: 100%, height: {TH - GROUND - B}in, fill: {BLACK}))
#let fit(s, w) = context {{ let m = measure(text(size: 100pt, top-edge: "cap-height", bottom-edge: "baseline", s)).width; text(size: 100pt * (w * 1in / m), top-edge: "cap-height", bottom-edge: "baseline", s) }}
#at(.55, 5.68, fit("BROKEN WINGS", 4.9))
#at(.55, 6.88, text(size: 27.2pt, weight: 500, top-edge: "cap-height")[A History of Aviation Crises in Nigeria])
#at(.55, 8.15, text(size: 27pt, weight: 500, tracking: .06em, top-edge: "cap-height", upper[{AUTHOR}]))
// spine, reads from head to foot, black on orange and then bone on black
#let sp(y, h, al, b) = place(top + left, dx: {B + W}in, dy: y * 1in, box(width: {SPINE}in, height: h * 1in, align(center + horizon, rotate(90deg, reflow: true, box(width: h * 1in, height: {SPINE}in, align(al + horizon, b))))))
#sp({B + .55}, {GROUND - .55}, left, text(size: 37pt, fill: {BLACK}, top-edge: "cap-height", bottom-edge: "baseline")[BROKEN WINGS])
#sp({B + GROUND + .36}, {H - GROUND - .36 - .55}, left, text(size: 18pt, weight: 500, tracking: .06em, top-edge: "cap-height", bottom-edge: "baseline", upper[{AUTHOR}]))
// back
#let bk(x, y, b) = place(top + left, dx: (x + {B}) * 1in, dy: (y + {B}) * 1in, b)
#bk(.6, .62, block(width: 4.8in)[
  #set text(fill: {INK})
  #par(leading: 9pt, text(size: 29pt, fill: {BLACK}, top-edge: "cap-height")[The tyres were too low. \\ Somebody changed the numbers.])
  #v(.2in)
  #set text(font: "Source Serif 4", stretch: 100%, weight: 400, size: 11.4pt)
  #set par(leading: .66em, spacing: 1.5em)
  #text(size: 12.8pt)[In July 1991 a specialist at Accra checked the tyres of an old DC-8 hired from the Canadian airline Nationair, and wrote two low pressures on a form in blue ink. Later, higher figures were written over them in black. Four days after the check the aircraft left Jeddah with Nigerian pilgrims on board. Its tyres failed, fire broke out, and nobody on board survived.]

  This book tells the story of that flight and of others Nigeria has lost, from the fog at Lagos in 1969 to a swamp at Igbokoda in October 2026. It also follows the fall of Nigeria Airways, closed in 2003 with its workers unpaid, and the fate of the report on the air force Hercules that crashed at Ejigbo in 1992, which has never been published.
])
#bk(.6, 5.72, par(leading: 8pt, text(size: 21pt, weight: 500, top-edge: "cap-height")[Every fact that matters carries a source. \\ Where the trail stops, the book says so.]))
#bk(.6, 8.36, text(size: 10.5pt, weight: 500, tracking: .1em, fill: {ORANGE}, top-edge: "cap-height")[HISTORY  /  AVIATION  /  NIGERIA])
#bk({W - .6 - 2.0}, {H - .5 - 1.2}, rect(width: 2in, height: 1.2in, fill: cmyk(0%, 0%, 0%, 0%)))
'''
open(HERE + "/cover.typ", "w", encoding="utf-8").write(TPL)
typst.compile(HERE + "/cover.typ", output=HERE + "/cover-raw.pdf", font_paths=[HERE + "/fonts"], ignore_system_fonts=True)
print(f"cover {TW:.3f} x {TH:.3f} in, spine {SPINE} in")
