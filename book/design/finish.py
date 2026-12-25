#!/usr/bin/env python3
"""Turn the raw PDFs into the three delivered files."""
import os, sys, copy
import pikepdf
from pikepdf import Name, Array, Dictionary, Operator
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
HERE = os.path.dirname(os.path.abspath(__file__)); OUT = os.path.dirname(HERE) + "/print"; os.makedirs(OUT, exist_ok=True)
from build_cover import PAGES, SPINE, B, W, H, TW, TH
def grey(pdf):
    """Every fill and stroke in the interior becomes DeviceGray, so it prints in black ink alone."""
    seen, odd = set(), set()
    def conv(s):
        out = []
        for ops, op in pikepdf.parse_content_stream(s):
            o = str(op)
            if o in ("cs", "CS"): 
                continue
            if o in ("sc", "scn", "SC", "SCN", "rg", "RG", "k", "K"):
                v = [float(x) for x in ops]
                if len(v) == 3: v = [.299 * v[0] + .587 * v[1] + .114 * v[2]]
                elif len(v) == 4: v = [max(0, 1 - v[3] - (.3 * v[0] + .59 * v[1] + .11 * v[2]))]
                elif len(v) != 1: odd.add(o)
                ops = [pikepdf.Object.parse(f"{v[0]:.3f}".encode())]; op = Operator("g" if o.islower() else "G")
            out.append((ops, op))
        return pikepdf.unparse_content_stream(out)
    def forms(res):
        for x in ((res or {}).get("/XObject") or {}).values():
            if x.objgen in seen: continue
            seen.add(x.objgen)
            if x.get("/Subtype") == "/Form": x.write(conv(x)); forms(x.get("/Resources"))
            elif x.get("/ColorSpace") == Name.DeviceGray: pass
            elif int(x.get("/BitsPerComponent")) == 8 and str(x.get("/Filter")) == "/DCTDecode" and b"\xff\xc0" in x.read_raw_bytes() and x.read_raw_bytes().split(b"\xff\xc0", 1)[1][7] == 1: x.ColorSpace = Name.DeviceGray      # a photograph with one channel
            else: odd.add("image")
    for pg in pdf.pages: pg.Contents = pdf.make_stream(conv(pg)); forms(pg.get("/Resources"))
    for pg in pdf.pages:
        if "/ColorSpace" in pg.Resources: del pg.Resources["/ColorSpace"]
    assert not odd, odd
box = lambda a, b, c, d: Array([round(x * 72, 3) for x in (a, b, c, d)])
# 1 interior for the printer
pdf = pikepdf.open(HERE + "/interior-raw.pdf"); grey(pdf); n = len(pdf.pages); assert n == PAGES, "set PAGES in build_cover.py to %d" % n
for pg in pdf.pages:
    pg.TrimBox = pg.BleedBox = pg.MediaBox
pdf.save(HERE + "/interior-grey.pdf")
for pg in pdf.pages:
    if "/Annots" in pg: del pg["/Annots"]
pdf.save(OUT + "/Broken Wings - Print Interior.pdf")
# 2 cover for the printer
cov = pikepdf.open(HERE + "/cover-raw.pdf"); c = cov.pages[0]
c.MediaBox = c.BleedBox = box(0, 0, TW, TH); c.TrimBox = box(B, B, TW - B, TH - B)
cov.save(OUT + "/Broken Wings - Print Cover.pdf")
# 3 the whole book in one file for reading
bk = pikepdf.open(HERE + "/interior-grey.pdf")
for x0, at in ((B + W + SPINE, 0), (B, None)):
    src = pikepdf.open(HERE + "/cover-raw.pdf")
    if at == 0: bk.pages.insert(0, src.pages[0])
    else: bk.pages.append(src.pages[0])
    pg = bk.pages[0 if at == 0 else -1]
    pg.MediaBox = pg.CropBox = pg.TrimBox = pg.BleedBox = box(x0, B, x0 + W, B + H)
bk.Root.PageLabels = Dictionary(Nums=Array([0, Dictionary(P=pikepdf.String("Cover")), 1, Dictionary(S=Name.r), 13, Dictionary(S=Name.D), n + 1, Dictionary(P=pikepdf.String("Back cover"))]))
bk.save(OUT + "/Broken Wings - Complete Book.pdf")
