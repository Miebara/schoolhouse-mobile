"""The ISBN, used on the copyright page and in the barcode. THIS ONE IS A PLACEHOLDER, all zeros.
Put the real number here, hyphens included, then rebuild the interior, the cover and finish.py."""
ISBN = "978-0-00-000000-2"
D = [int(c) for c in ISBN if c.isdigit()]
assert len(D) == 13 and sum(d * (3 if i % 2 else 1) for i, d in enumerate(D)) % 10 == 0, "ISBN check digit is wrong"
L = "0001101 0011001 0010011 0111101 0100011 0110001 0101111 0111011 0110111 0001011".split()
R = ["".join("10"[int(b)] for b in c) for c in L]
G = [c[::-1] for c in R]
P = "LLLLLL LLGLGG LLGGLG LLGGGL LGLLGG LGGLLG LGGGLL LGLGLG LGLGGL LGGLGL".split()[D[0]]
BARS = "101" + "".join((L if p == "L" else G)[d] for p, d in zip(P, D[1:7])) + "01010" + "".join(R[d] for d in D[7:]) + "101"
assert len(BARS) == 95
def barcode(x, y, w, h):
    """EAN 13 at full size in a white box, black ink only. Inches from the corner of the sheet."""
    M = .33 / 25.4; K, WHITE = "cmyk(0%, 0%, 0%, 100%)", "cmyk(0%, 0%, 0%, 0%)"
    x0 = x + (w - 113 * M) / 2 + 11 * M; top, short = y + .27, .70
    o = [f"#place(top + left, dx: {x}in, dy: {y}in, rect(width: {w}in, height: {h}in, fill: {WHITE}))"]
    i = 0
    while i < 95:
        j = i
        while j < 95 and BARS[j] == BARS[i]: j += 1
        if BARS[i] == "1":
            guard = i < 3 or 45 <= i < 50 or i >= 92
            o.append(f"#place(top + left, dx: {x0 + i * M:.5f}in, dy: {top}in, rect(width: {(j - i) * M:.5f}in, height: {short + (.065 if guard else 0)}in, fill: {K}))")
        i = j
    t = lambda cx, cy, wd, s, sz: f'#place(top + left, dx: {cx - wd / 2:.5f}in, dy: {cy}in, box(width: {wd:.5f}in, align(center, text(font: "Barlow", stretch: 75%, size: {sz}pt, weight: 500, fill: {K}, top-edge: "cap-height", bottom-edge: "baseline")[{s}])))'
    o.append(t(x + w / 2, y + .10, w, "ISBN " + ISBN, 10.5))
    dy = top + short + .035
    o.append(t(x0 - 6 * M, dy, .12, D[0], 10))
    for k in range(6): o += [t(x0 + (6.5 + 7 * k) * M, dy, .12, D[1 + k], 10), t(x0 + (53.5 + 7 * k) * M, dy, .12, D[7 + k], 10)]
    return "\n".join(o)
