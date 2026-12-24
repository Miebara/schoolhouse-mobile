#!/usr/bin/env python3
"""The orange cover, kept but not used. Full wrap: back, spine, front. CMYK vector, 0.125 in bleed.
Change SPINE when the printer gives the thickness for its paper, then run again.
A jet with a wing torn off falls towards a black ground. The aircraft is a general rear engine
type drawn for this book and copies no airline or model."""
import json, os, sys
from isbn import barcode
import typst
HERE = os.path.dirname(os.path.abspath(__file__)); AUTHOR = "Miebara Rommel"
B, W, H = .125, 6.0, 9.0; PAGES = 224
SPINE = float(sys.argv[1]) if len(sys.argv) > 1 else round(PAGES * 0.0025, 3)   # cream book paper, inches
TW = 2 * W + SPINE + 2 * B; TH = H + 2 * B
FX = B + W + SPINE                                         # left edge of the front cover
ORANGE = "cmyk(0%, 72%, 96%, 0%)"; BLACK = "cmyk(60%, 45%, 45%, 95%)"; BONE = "cmyk(5%, 5%, 12%, 0%)"
INK = "cmyk(0%, 72%, 96%, 100%)"                            # black type on orange, with the orange kept under it
GROUND = 5.32                                              # top of the black ground, trim inches
# ---- the aircraft, modelled and lit in jet_model.py and kept as flat vector tones
ART = os.environ.get("COVER_ART", "jet")                   # "wing" draws the second design, one broken wing
J = json.load(open(os.environ.get("ART_FILE", HERE + f"/figures/{ART}.json")))
FR, JX, JY = (8.1, -1.28, -1.02) if ART == "wing" else (7.9, -.78, -.98)                              # frame size and its corner, in trim inches
TONES = ["cmyk(45%, 55%, 60%, 80%)", "cmyk(28%, 70%, 80%, 62%)", "cmyk(12%, 78%, 98%, 26%)", BONE]
X, Y = lambda x: x * FR + JX + FX, lambda y: y * FR + JY + B
out = []
path = lambda r, close: f"curve.move(({X(r[0][0]):.4f}in, {Y(r[0][1]):.4f}in)), " + ", ".join(f"curve.line(({X(x):.4f}in, {Y(y):.4f}in))" for x, y in r[1:]) + (", curve.close(mode: \"straight\")" if close else "")
def area(ps, fill):
    for p in ps: out.append(f'#place(top + left, curve(fill: {fill}, fill-rule: "even-odd", ' + ", ".join(path(r, True) for r in p) + "))")
def stroke(ls, st):
    for l in ls: out.append(f"#place(top + left, curve(stroke: {st}, {path(l, False)}))")
area(J["silhouette"], BLACK)
for t, c in zip(J["tones"], TONES): area(t, c)
stroke(J["lines"], f'(paint: {ORANGE}, thickness: .5pt, cap: "round", join: "round")')
area([[p] for p in J["shapes"]], BLACK)
area(J["torn"], BONE)
stroke(J["tear"], f'(paint: {BONE}, thickness: {3.6 if ART == "wing" else 2.4}pt, cap: "round", join: "round")')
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
#bk(.6, 8.36, text(size: 10.5pt, weight: 500, tracking: .1em, fill: {ORANGE}, top-edge: "cap-height")[HISTORY  /  AVIATION  /  NIGERIA])
{barcode(B + W - .6 - 2.0, B + H - .5 - 1.2, 2.0, 1.2)}
'''
OUTN = HERE + ("/cover-orange" if ART == "jet" else f"/cover-orange-{ART}")
open(OUTN + ".typ", "w", encoding="utf-8").write(TPL)
typst.compile(OUTN + ".typ", output=OUTN + "-raw.pdf", font_paths=[HERE + "/fonts"], ignore_system_fonts=True)
print(f"cover {TW:.3f} x {TH:.3f} in, spine {SPINE} in")
