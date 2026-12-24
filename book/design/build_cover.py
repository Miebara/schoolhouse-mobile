#!/usr/bin/env python3
"""Full cover wrap for Broken Wings: back, spine, front. The wing is drawn in wing_ink.py. CMYK vector, 0.125 in bleed.
Change SPINE when the printer gives the thickness for its paper, then run again."""
import os, sys
import typst
from isbn import barcode
from wing_ink import art
HERE = os.path.dirname(os.path.abspath(__file__))
AUTHOR = "Miebara Rommel"
PAGES = 224
SPINE = float(sys.argv[1]) if len(sys.argv) > 1 else round(PAGES * 0.0025, 3)   # cream book paper, inches
B, W, H = 0.125, 6.0, 9.0
TW = 2 * W + SPINE + 2 * B; TH = H + 2 * B
FX = B + W + SPINE                       # left edge of the front cover
GROUND = "cmyk(82%, 36%, 62%, 59%)"; LINE = "cmyk(77%, 33%, 58%, 50%)"
BONE = "cmyk(5%, 5%, 12%, 0%)"; SHADE = "cmyk(14%, 12%, 22%, 3%)"

out = art(FX, B, SPINE, down=.74)                  # the wing, drawn in wing_ink.py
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
#at({FX + .6}, {B + 3.93}, text(size: 18.7pt, style: "italic")[A History of Aviation Crises in Nigeria])
#at({FX + .6}, {B + 8.2}, sans(size: 29pt, t: .08em)[{AUTHOR}])
// spine, reads from head to foot
#place(top + left, dx: {B + W}in, dy: 0in, box(width: {SPINE}in, height: {TH}in, align(center + horizon, rotate(90deg, reflow: true,
  box(width: {TH - 1.3}in, height: {SPINE}in, align(horizon, grid(columns: (auto, 1fr, auto), align: horizon,
    text(font: disp, size: 25pt)[Broken Wings], [], sans(size: 15pt, t: .08em)[{AUTHOR}])))))))
// back
#at({B + .62}, {B + .72}, block(width: 4.75in)[
  #par(leading: 9pt, text(font: disp, size: 26pt)[The tyres were too low. \\ Somebody changed the numbers.])
  #v(.16in)
  #set par(leading: .66em, spacing: 1.55em)
  #text(size: 12.6pt)[In July 1991 a specialist at Accra checked the tyres of an old DC-8 hired from the Canadian airline Nationair, and wrote two low pressures on a form in blue ink. Later, higher figures were written over them in black. Four days after the check the aircraft left Jeddah with Nigerian pilgrims on board. Its tyres failed, fire broke out, and nobody on board survived.]

  #set text(size: 11.2pt)
  This book tells the story of that flight and of others Nigeria has lost, from the fog at Lagos in 1969 to a swamp at Igbokoda in October 2026. It also follows the fall of Nigeria Airways, closed in 2003 with its workers unpaid, and the fate of the report on the air force Hercules that crashed at Ejigbo in 1992, which has never been published.

  #v(.2in)
  #sans(size: 9.5pt)[The author]
  #v(-.05in)
  #text(size: 11.2pt)[Miebara Rommel is the author of _Broken Wings_, a history built from accident reports, court rulings, diplomatic cables and the work of newspaper reporters who were there. Rommel looks past the last minutes of each flight to the tyres, logbooks, licences and budgets behind it.]
])
#at({B + .62}, {B + 8.0}, line(length: .5in, stroke: 1pt + {BONE}))
#at({B + .62}, {B + 8.17}, sans(size: 9.5pt)[History  /  Aviation  /  Nigeria])
{barcode(B + W - .55 - 2.0, B + H - .5 - 1.2, 2.0, 1.2)}
'''
open(HERE + "/cover.typ", "w", encoding="utf-8").write(TPL)
typst.compile(HERE + "/cover.typ", output=HERE + "/cover-raw.pdf", font_paths=[HERE + "/fonts"], ignore_system_fonts=True)
print(f"cover {TW:.3f} x {TH:.3f} in, spine {SPINE} in")
