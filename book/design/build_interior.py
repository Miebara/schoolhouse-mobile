#!/usr/bin/env python3
"""Typeset the interior of Broken Wings (6 x 9 in, one ink) from manuscript-accessible."""
from isbn import ISBN
import glob, os, re, sys
import typst
from PIL import Image
HERE = os.path.dirname(os.path.abspath(__file__)); BOOK = os.path.dirname(HERE); MS = BOOK + "/manuscript-accessible"
AUTHOR = "Miebara Rommel"; YEAR = "2026"
files = [MS + "/00-front-matter.md"] + [f for p in range(1, 5) for f in sorted(glob.glob(f"{MS}/part-{p}/*.md"))] + [MS + "/98-notes.md", MS + "/99-back-matter.md"]
SRC = {}
for f in glob.glob(MS + "/sources/*.md"):
    for l in open(f, encoding="utf-8"):
        m = re.match(r"\[\^([\w-]+)\]: (.+)", l)
        if m: SRC[m[1]] = m[2].strip()

def quotes(t):
    t = re.sub(r'(^|[\s(\[\u2018])"', "\\1\u201c", t); t = t.replace('"', "\u201d")
    t = re.sub(r"(^|[\s(\[\u201c])'", "\\1\u2018", t); return t.replace("'", "\u2019")
def esc(t): return re.sub(r"^(\d+)\.", r"\1\\.", re.sub(r"([\\#$*_`<>@~\[\]/=+\-])", r"\\\1", t))
CITE = re.compile(r"((?:\[\^[\w-]+\])+)")
def inline(t, cited):
    t = quotes(t); out = []
    for tok in CITE.split(t):
        if tok.startswith("[^"):
            ns = []
            for k in re.findall(r"\[\^([\w-]+)\]", tok):
                if k not in SRC: sys.exit("missing source " + k)
                ns.append(str(cited.setdefault(k, len(cited) + 1)))
            out.append("#nt[" + ",".join(ns) + "]")
        else:
            for s in re.split(r"(\*\*[^*]+\*\*|\*[^*]+\*)", tok):
                if s.startswith("**"): out.append("#strong[" + esc(s[2:-2]) + "]")
                elif s.startswith("*") and len(s) > 2: out.append("#emph[" + esc(s[1:-1]) + "]")
                else: out.append(re.sub(r"\b([A-Z][a-z\u2019]{4,})\b(?!\.[a-z])", r"#nh[\1]", esc(s)))   # not before ".ng", which would read as a field
    return "".join(out)
def lead(t, cited):
    """Open a chapter with its first words in small tracked capitals."""
    head = re.match(r"((?:[^\s\[]+ ){4})(.*)", t, re.S)
    if not head or "[^" in head[1] or re.search(r"[.!?]", head[1]): return inline(t, cited)
    q = quotes(t); w = q[:len(head[1])].rstrip()
    return "#lead[" + esc(w.upper()) + "] " + inline("\u0001" + t[len(head[1]):], cited).replace("\u0001", "")

out, notes, figs, photos = [], [], [], []
def table(rows, cited):
    cells = [[c.strip() for c in r.strip().strip("|").split("|")] for r in rows]
    cells = [r for r in cells if not all(set(c) <= set("-: ") for c in r)]
    n = len(cells[0]); fn = "tbl4" if n == 4 else "tbl2"
    out.append(f"#{fn}(" + ", ".join("[" + inline(c, cited) + "]" for r in cells for c in r) + ")\n")

for f in files:
    lines = open(f, encoding="utf-8").read().split("\n"); cited = {}; buf = []; tab = []; title = None; first = False; after = False
    base = os.path.basename(f)
    if base.startswith("00"):
        lines = lines[next(i for i, l in enumerate(lines) if l.startswith("# A Note")):]
    def flush():
        global after, first
        if tab: table(tab, cited); tab.clear()
        if not buf: return
        t = " ".join(x.strip() for x in buf).strip(); buf.clear()
        if not t: return
        if re.match(r"\*\*.+?\*\*", t) and base.startswith("99"): out.append("#entry[" + inline(t, cited) + "]\n"); return
        body = lead(t, cited) if first else inline(t, cited)
        out.append(("#flushp[" + body + "]\n") if (first or after) else body + "\n"); first = after = False
    for l in lines:
        ph = re.match(r'!\[(.*)\]\((figures/photos/\S+) "(.*)"\)$', l.strip())
        if ph:
            flush(); w = Image.open(f"{BOOK}/{ph[2]}"); wid = min(4.45, w.width / 200, 3.7 * w.width / w.height)      # never larger than the picture can bear
            photos.append(ph[2]); out.append(f'#photo("../{ph[2]}", [{esc(quotes(ph[1]))}], [{esc(quotes(ph[3]))}], {wid:.2f}in)\n'); continue
        im = re.match(r"!\[(.*)\]\((.+)\)", l.strip())
        if l.startswith("|"): tab.append(l); continue
        if im:
            flush(); name = os.path.basename(im[2]).replace(".png", ".pdf"); cap = im[1]; figs.append(cap)
            short = quotes(re.match(r"(.+?\.)(\s|$)", cap)[1])
            pos = "none" if "map" in name else "auto"
            out.append(f'#fig("{name}", [{esc(quotes(cap))}], [{esc(short)}], {len(figs)}, pos: {pos})\n'); after = after; continue
        if l.startswith("# "):
            flush(); h = quotes(l[2:].strip())
            m = re.match(r"PART (\w+)\. (.+)", h)
            if m: out.append(f"#part[{m[1]}][{esc({"BEFORE THE CRASHES":"Before the Crashes","THE CRASHES":"The Crashes","THE PATTERNS":"The Patterns","WHAT COMES NEXT":"What Comes Next"}[m[2]])}]\n"); continue
            m = re.match(r"Chapter (\d+)\. (.+)", h)
            if h.startswith("Introduction."): out.append("#mainmatter()\n")
            if m: out.append(f"#chapter([{m[1]}], [{esc(m[2])}])\n"); title = title or f"Chapter {m[1]}. {m[2]}"
            else:
                m = re.match(r"(Introduction|Before Takeoff|Afterword|Appendix \w)\. (.+)", h)
                k, tt = (m[1], m[2]) if m else ("", h)
                out.append(f"#chapter([], [{esc(tt)}], kicker: [{k}]{", first: true" if k == "Introduction" else ""}{", compact: true" if "Places" in tt else ""})\n"); title = title or h
            first = not base.startswith("99") or "Acknow" in h; after = True; continue
        if l.startswith("## "): flush(); out.append("#section[" + esc(quotes(l[3:].strip())) + "]\n"); after = True; continue
        if l.strip() in ("", "---"): flush(); continue
        if tab: flush()
        buf.append(l)
    flush()
    if cited:
        t = "Front matter" if base.startswith("00") else "Appendices" if base.startswith("99") else title
        notes.append((t, cited))

def srctext(s):
    r = ""
    for tok in re.split(r"(https?://\S+)", s):
        if tok.startswith("http"):
            tail = re.search(r"[).,;]*$", tok)[0]; tail = tail if "(" not in tok else ""; u = tok[:len(tok) - len(tail)]
            r += f'#url("{u}")' + esc(tail)
        else: r += esc(quotes(tok))
    return r
out.append("#chapter([], [Sources by Chapter], kicker: [])\n#srcs[\n")
for t, c in notes:
    out.append(f"#srchead[{esc(quotes(t))}]\n" + "".join(f"#src({n}, [{srctext(SRC[k])}])\n" for k, n in c.items()))
out.append("]\n")
body = "\n".join(out)

TPL = r'''
#let author = "@AUTHOR@"
#set document(title: "Broken Wings. A History of Aviation Crises in Nigeria", author: author)
#let ink = luma(0)
#let serif = "Source Serif 4"
#let disp = "Libre Caslon Display"
#let sans = "Barlow"
#let label(b, size: 8.2pt) = text(font: sans, size: size, weight: 500, tracking: .12em, upper(b))
#let running = state("running", none)
#set text(font: serif, size: 10.15pt, lang: "en", region: "gb", stretch: 75%, fill: ink, hyphenate: true)
#set smartquote(enabled: false)
#set par(justify: true, leading: .66em, spacing: .66em, first-line-indent: 1.25em)
#let nh(b) = text(hyphenate: false, b)
#let isopen(p) = query(<open>).any(m => m.location().page() == p)
#let isblank(p) = {
  let ends = query(<end>).filter(m => m.location().page() < p)
  if ends.len() == 0 { return false }
  if p > query(<fin>).first().location().page() { return true }
  let e = ends.last().location().page()
  let o = query(<open>).filter(m => m.location().page() > e)
  o.len() > 0 and o.first().location().page() > p
}
#set page(width: 6in, height: 9in, margin: (inside: .88in, outside: .67in, top: .88in, bottom: .92in),
  header-ascent: 38%, footer-descent: 38%, numbering: "i",
  header: context {
    let p = here().page()
    if p < 7 or isopen(p) or isblank(p) { return }
    if calc.even(p) { align(left, label[Broken Wings]) } else { align(right, label(running.get())) }
  },
  footer: context {
    let p = here().page()
    if p < 7 or isblank(p) or query(<nofolio>).any(m => m.location().page() == p) { return }
    let n = counter(page).display()
    align(if calc.even(p) { left } else { right }, text(font: sans, size: 9.5pt, weight: 500, n))
  })
#let nt(b) = h(0pt, weak: true) + super(typographic: false, size: .62em, baseline: -.46em, text(font: serif, b))
#let lead(b) = text(size: .84em, tracking: .07em, b)
#let flushp(b) = par(first-line-indent: 0pt, b)
#let turn(to) = { [#metadata(none)<end>]; pagebreak(weak: false, to: to) }
#let mainmatter() = { turn("odd"); counter(page).update(1); [#metadata(none)<main>] }
#let fresh = state("fresh", false)
#let part(n, t) = {
  turn("odd"); running.update(t)
  [#metadata(none)<open>#metadata(none)<nofolio>]
  [#metadata((kind: "part", n: n, t: t))<toc>]
  v(2.05in)
  align(center, { label(size: 10pt)[Part #n]; v(.16in); line(length: .5in, stroke: .6pt); v(.12in)
    par(justify: false, leading: 13pt, text(font: disp, size: 33pt, hyphenate: false, t)) })
}
#let chapter(n, t, kicker: [], first: false, compact: false) = {
  if not first { turn("odd") }
  running.update(t)
  [#metadata(none)<open>]
  [#metadata((kind: "ch", n: n, t: t, k: kicker))<toc>]
  if not compact { v(.62in) }
  if n != [] { text(font: disp, size: 46pt, n); v(.02in) } else if kicker != [] { label(size: 10pt, kicker); v(.08in) }
  line(length: .5in, stroke: .6pt); v(.1in)
  par(justify: false, first-line-indent: 0pt, leading: 10pt, text(font: disp, size: 25pt, hyphenate: false, t))
  v(if compact { .12in } else { .42in })
}
#let section(t) = block(above: 1.75em, below: .85em, sticky: true, breakable: false,
  par(justify: false, first-line-indent: 0pt, text(font: serif, size: 11pt, weight: 600, hyphenate: false, t)))
#let fig(file, cap, short, n, pos: auto) = {
  let b = block(width: 100%, breakable: false, align(left, { [#metadata((n: n, t: short))<fig>]
    align(center, image("figures/" + file, width: if n == 1 { 95% } else { 100% })); v(.55em)
    par(justify: false, first-line-indent: 0pt, leading: .5em, text(font: sans, size: 9pt, hyphenate: false, [#text(weight: 600)[Figure #n.] #cap])) }))
  if pos == none { b } else { place(pos, float: true, clearance: 1.5em, b) }
}
#let photo(file, cap, credit, w) = place(auto, float: true, clearance: 1.5em, block(width: 100%, breakable: false, align(left, { [#metadata(none)<photo>]
  align(center, image(file, width: w)); v(.5em)
  align(if w < 3.6in { center } else { left }, block(width: calc.max(w, 3.4in), align(left, { par(justify: false, first-line-indent: 0pt, leading: .5em, text(font: sans, size: 9pt, hyphenate: false, cap)); v(.35em)
    par(justify: false, first-line-indent: 0pt, leading: .45em, text(font: sans, size: 7.6pt, fill: luma(30%), hyphenate: false, credit)) }))) })))
#let cell(b, w: 400) = block(breakable: false, par(justify: false, first-line-indent: 0pt, leading: .45em, text(font: sans, size: 9pt, weight: w, hyphenate: false, b)))
#let tbl4(..c) = { v(.6em); table(columns: (1.05fr, 1.25fr, 1.35fr, 1.1fr), inset: (x: 4pt, y: 5pt), stroke: none, align: left + top,
  table.hline(stroke: .8pt), table.header(..c.pos().slice(0, 4).map(b => cell(b, w: 600))), table.hline(stroke: .5pt),
  ..c.pos().slice(4).chunks(4).map(r => (cell(r.at(0), w: 600), ..r.slice(1).map(cell), table.hline(stroke: .3pt + luma(55%)))).flatten()); v(.6em) }
#let tbl2(..c) = table(columns: (1.15in, 1fr), inset: (x: 0pt, y: 3.6pt), column-gutter: 9pt, stroke: none, align: left + top,
  ..c.pos().slice(2).chunks(2).map(r => (par(justify: false, first-line-indent: 0pt, leading: .45em, text(font: sans, size: 9.4pt, weight: 600, hyphenate: false, r.at(0))),
    par(justify: false, first-line-indent: 0pt, leading: .52em, text(size: 9.2pt, r.at(1))))).flatten())
#let entry(b) = block(below: .75em, breakable: false, par(justify: false, first-line-indent: 0pt, hanging-indent: 1em, leading: .56em, text(size: 9.6pt, b)))
#let srcs(b) = b
#let srchead(t) = block(above: 1.6em, below: .7em, sticky: true, text(font: serif, size: 9.6pt, weight: 600, t))
#let url(u) = link(u, text(size: .96em, u.replace(regex("([/?&=._%-])"), m => m.captures.at(0) + "\u{200B}")))
#let src(n, b) = block(below: .36em, breakable: true, grid(columns: (1.75em, 1fr), text(font: sans, size: 7.9pt, weight: 500, str(n)),
  par(justify: false, first-line-indent: 0pt, leading: .42em, text(font: serif, size: 7.5pt, hyphenate: false, b))))

// ---------- preliminaries
#set par(first-line-indent: 0pt)
#v(2.3in)
#align(center, text(font: disp, size: 23pt)[Broken Wings])
#pagebreak() #pagebreak()
#v(1.35in)
#align(center)[
  #par(leading: 24pt, text(font: disp, size: 60pt)[Broken \ Wings])
  #v(.2in) #line(length: .5in, stroke: .6pt) #v(.16in)
  #text(size: 13pt, style: "italic")[A History of Aviation Crises in Nigeria]
  #v(2.35in)
  #text(font: sans, size: 14pt, weight: 500, tracking: .12em, upper(author))
]
#pagebreak()
#v(1fr)
#[#set text(size: 8.4pt); #set par(justify: false, leading: .55em, spacing: 1em)
Copyright © @YEAR@ #author

All rights reserved. No part of this book may be reproduced, stored or transmitted in any form or by any means without the written permission of the author, except for brief quotations in reviews and in scholarly work.

First edition

ISBN @ISBN@

The charts and diagrams were drawn for this book. Map outlines are from Natural Earth, which is in the public domain.

The photographs belong to the people and archives named beside them, or are in the public domain. They are listed at the back with the terms on which they are used. The Creative Commons photographs are printed here in black and white and keep their own licences.

This book reports on accidents, inquiries and court cases from published sources, which are listed at the back. An allegation or a charge is not a finding of guilt.

Set in Source Serif, Libre Caslon Display and Barlow Condensed.]
#pagebreak()
#v(2.2in)
#align(center, block(width: 3.1in, par(justify: false, leading: .75em, text(size: 11.5pt, style: "italic", hyphenate: false)[For the passengers, the crews and the people on the ground, and for the families who are still asking.])))
#[#metadata(none)<end>] #pagebreak() #pagebreak()
#[#metadata(none)<open>]
#v(.1in)
#text(font: disp, size: 25pt)[Contents]
#v(.12in)
#context {
  let row(l, m, size: 10pt, ind: 0pt) = block(above: .53em, below: .53em, link(m.location(), grid(columns: (1fr, auto), column-gutter: 10pt, l,
    text(font: sans, size: 10pt, weight: 500, numbering(m.location().page-numbering(), ..counter(page).at(m.location()))))))
  for m in query(<toc>) {
    let e = m.value
    if e.kind == "part" { block(above: 1.35em, below: .75em, sticky: true, breakable: false, label(size: 8.6pt)[Part #e.n. #e.t]) }
    else if e.n != [] { row(grid(columns: (1.9em, 1fr), text(font: sans, weight: 500, e.n), e.t), m) }
    else { row(if e.k != [] and e.k != [] [#e.k. #e.t] else [#e.t], m) }
  }
  pagebreak()
  block(above: 1.35em, below: .75em, sticky: true, label(size: 8.6pt)[Maps, charts and diagrams])
  for m in query(<fig>) { row(par(justify: false, leading: .45em, text(size: 8.8pt)[#m.value.t]), m) }
}
#set par(first-line-indent: 1.25em)
@BODY@
#[#metadata(none)<end>#metadata(none)<fin>]
@PAD@
#[#metadata(none)<last>]
'''
typ = TPL.replace("@AUTHOR@", AUTHOR).replace("@YEAR@", YEAR).replace("@ISBN@", ISBN).replace("@BODY@", body)
typ = typ.replace("#mainmatter()", '#turn("odd")\n#set page(numbering: "1")\n#counter(page).update(1)\n#[#metadata(none)<main>]')
import pikepdf
def compile_(pad):
    open(HERE + "/interior.typ", "w", encoding="utf-8").write(typ.replace("@PAD@", "#pagebreak()\n" * pad))
    typst.compile(HERE + "/interior.typ", output=HERE + "/interior-raw.pdf", root=BOOK, font_paths=[HERE + "/fonts"], ignore_system_fonts=True)
    return len(pikepdf.open(HERE + "/interior-raw.pdf").pages)
if __name__ == "__main__":
    n = compile_(0); total = -(-n // 8) * 8                # sections of sixteen pages, with a half section at the end
    got = compile_(total - n)
    assert got == total, (n, got)
    print("text pages", n, "total", got, "figures", len(figs), "photographs", len(photos), "notes", sum(len(c) for _, c in notes))
