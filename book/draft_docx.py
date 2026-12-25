#!/usr/bin/env python3
"""Word copy of the draft chapter on the private airlines."""
import re, os
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
H = os.path.dirname(os.path.abspath(__file__)) + "/"
t = open(H + "drafts/airlines-that-disappeared.md").read(); N = dict(l.split("|", 1) for l in open(H + "drafts/notes.txt").read().splitlines())
d = Document(); s = d.styles["Normal"]; s.font.name = "Georgia"; s.font.size = Pt(11); s.paragraph_format.space_after = Pt(8); s.paragraph_format.line_spacing = 1.2
for n in ("Heading 1", "Heading 2"):
    x = d.styles[n]; x.font.name = "Georgia"; x.font.color.rgb = RGBColor(0, 0, 0); f = x.element.rPr.rFonts
    for a in list(f.attrib): del f.attrib[a]
    f.set(qn("w:ascii"), "Georgia"); f.set(qn("w:hAnsi"), "Georgia")
def box(x):
    c = d.add_table(rows=1, cols=1); c.style = "Table Grid"; c = c.rows[0].cells[0]
    sh = OxmlElement("w:shd"); sh.set(qn("w:val"), "clear"); sh.set(qn("w:fill"), "E8E8E8"); c._tc.get_or_add_tcPr().append(sh)
    r = c.paragraphs[0].add_run(x); r.italic = True; r.font.size = Pt(10); d.add_paragraph().paragraph_format.space_after = Pt(2)
box("DRAFT. Not yet part of the book. Five of the eight parts are here. All of it comes from published reports, and no interview has been held. The grey boxes show where your field work goes.")
num = {}
for b in re.split(r"\n\s*\n", t):
    b = b.strip()
    if not b: continue
    if b[:2] == "# ": d.add_heading(b[2:], 1); continue
    if b[:3] == "## ": d.add_heading(b[3:], 2); continue
    if b[:2] == "<<": box(b[2:-2]); continue
    p = d.add_paragraph(); prev = False
    b = re.sub(r'(^|[\s(])"', r"\1“", b).replace('"', "”")
    for k in re.split(r"(\[\^[\w-]+\])", b):
        if not k: continue
        if k[:2] == "[^":
            i = num.setdefault(k[2:-1], len(num) + 1); r = p.add_run(("," if prev else "") + str(i)); r.font.superscript = True; prev = True
        else: p.add_run(k); prev = False
d.add_heading("Before this goes into the book", 2)
for x in ["Write to Jimoh Ibrahim, the United Bank for Africa, Ahmed Kuru, Johnson Arumemi-Ikhide, the Chanchangi family, the Central Bank and the Bank of Industry. Give each of them the words above that concern them and 21 days to answer.",
 "Get the judgment in suit NICN/LA/481/2012, the letter of 9 July 2010 and the list of loans.",
 "Find out from the 53 workers of Chanchangi and the five who sued Air Nigeria what they were paid.",
 "Let a media lawyer read the parts on the fund, on Air Nigeria and on Arik. The Arik trial goes on, so check the latest hearing on the day the book goes to print.",
 "When the chapter goes in, the same passages must come out of the present Chapters 13, 14 and 16."]:
    d.add_paragraph(x, style="List Bullet").paragraph_format.space_after = Pt(3)
d.add_heading("Sources", 2)
for k, i in num.items():
    p = d.add_paragraph(); p.paragraph_format.space_after = Pt(3); p.paragraph_format.line_spacing = 1; p.paragraph_format.left_indent = Inches(.3); p.paragraph_format.first_line_indent = Inches(-.3)
    p.add_run(f"{i}. {N[k]}").font.size = Pt(8.5)
d.save(H + "Broken Wings - Draft Chapter 13 Private Airlines.docx")
