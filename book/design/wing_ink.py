"""The broken wing on the green cover, drawn like a white line engraving. Every tone is made of separate
cream strokes, wide where light falls on the metal and thin in the shade, each with a small tremble.
Original drawing of a general airliner wing. art(FX, B, SPINE) returns Typst lines. Inches throughout."""
import math, random
import numpy as np
from shapely.geometry import Polygon, LineString, Point, box
from shapely import contains_xy
UP = .34; TIP = 5.5
GROUND = "cmyk(82%, 36%, 62%, 59%)"; DEEP = "cmyk(84%, 45%, 66%, 74%)"; BONE = "cmyk(5%, 5%, 12%, 0%)"
rnd = random.Random(11); rg = np.random.default_rng(11)
_t = rg.uniform(-1, 1, (64, 64))
def noise(x, y=0.):
    """Smooth random field, about -1 to 1."""
    x, y = np.broadcast_arrays(np.asarray(x, float), np.asarray(y, float)); i, j = np.floor(x).astype(int), np.floor(y).astype(int); u, v = x - i, y - j
    u, v = u * u * (3 - 2 * u), v * v * (3 - 2 * v); g = lambda a, b: _t[a % 64, b % 64]
    return (g(i, j) * (1 - u) + g(i + 1, j) * u) * (1 - v) + (g(i, j + 1) * (1 - u) + g(i + 1, j + 1) * u) * v
# ---- the wing as a surface. s runs along the span, f from the front edge (0) to the back edge (1)
def LE(s): return 3.62 - UP + .52 * s + .012 * np.maximum(s, 0) ** 2 * .6
def TE(s): return np.where(s < 1.75, 6.38 - UP + .045 * s, 6.459 - UP + .20 * (s - 1.75) + .018 * np.maximum(s - 1.75, 0) ** 2)
def hump(f): f = np.clip(f, 0, 1); return 1.55 * (.2969 * np.sqrt(f) - .126 * f - .3516 * f ** 2 + .2843 * f ** 3 - .1036 * f ** 4)
def at(s, f):
    s, f = np.broadcast_arrays(np.asarray(s, float), np.asarray(f, float)); c = TE(s) - LE(s)
    return s - .13 * f * c * .45, LE(s) + f * c - .36 * c * (hump(f) - .0) + .36 * c * .02
def limits(s):                                                 # the rounded wing tip
    u = np.clip((s - 4.75) / (TIP - 4.75), 0, 1); k = 1 - np.sqrt(np.maximum(0, 1 - u ** 2.6)); return .62 * k, 1 - .34 * k
# ---- the parts
SLATS = [-1.2, .02, 1.25, 2.45, 3.72, 5.02]
FLAPS = [(-1.2, 1.70), (1.78, 3.56)]; AIL = (3.66, 4.92); SPOIL = [(.50, 1.08), (1.11, 1.69), (1.86, 2.38), (2.41, 2.93), (2.96, 3.48)]
RIBS = [-.95 + .47 * i for i in range(14)]
STAINS = [(rnd.uniform(-.5, 5.2), rnd.choice([.12, .60, .745, .30, .45]), rnd.uniform(.012, .05), rnd.uniform(.10, .30), rnd.uniform(.12, .34)) for _ in range(46)]
def tone(s, f, piece):
    """How much light, 0 to 1."""
    t = .985 - .55 * np.clip((f - .10) / .66, 0, 1) ** 1.35                       # the skin turns away from the light
    t = np.where(f < .085, .80 + .24 * np.exp(-((f - .034) / .024) ** 2), t)      # rounded front edge
    t = np.where((f >= .085) & (f < .106), 0., t)                                # the gap behind the slats
    pan = np.zeros_like(f)
    for i, a in enumerate(RIBS[:-1]):                                             # each panel has aged a little differently
        pan = np.where((s >= a) & (s < RIBS[i + 1]) & (f > .108) & (f < .60), _t[i, 5] * .055, pan)
    t = t + pan
    for i, (a, b) in enumerate(SPOIL):
        m = (s > a) & (s < b) & (f > .625) & (f < .738); t = np.where(m, .90 - 2.6 * (f - .625) + _t[i, 9] * .05, t)
    fl = f > .765; t = np.where(fl, .95 - .50 * np.clip((f - .775) / .225, 0, 1) ** .9, t)
    t = np.where((f > .742) & (f <= .775), .10 * 0 + .5 * np.clip((f - .768) / .007, 0, 1), t)       # shadow under the shroud
    for a in (1.74, 3.61): t = np.where(fl & (abs(s - a) < .035), .12, t)
    for s0, f0, w, ln, d in STAINS:                                               # oil and rain, drawn back by the air
        g = f - f0; t = t - np.where(g > 0, d * np.exp(-((s - s0) / w) ** 2) * np.exp(-np.maximum(g, 0) / ln), 0)
    t = t + .050 * noise(s * 2.1, f * 3.1) + .028 * noise(s * 7 + 9, f * 9)       # dents
    x, y = at(s, f); d = np.maximum(0, (x - EDGE(y)) if piece else (EDGE(y) - x)) # buckled skin beside the tear
    ph = noise(y * 2.2 + 3, 1.) * 2.6
    t = t + .24 * np.exp(-d / .20) * np.sin(d * 27 + ph * 2 + y * 5) - .10 * np.exp(-d / .5)
    if piece: t = t * .93 - .02
    return t - .10 * np.clip(-(s - .2) / 1.2, 0, 1)
# ---- the tear
def ragged(p, q, r, d, R):
    if d == 0: return [p]
    m = ((p[0] + q[0]) / 2 + R.uniform(-r, r), (p[1] + q[1]) / 2 + R.uniform(-r, r) * .4); return ragged(p, m, r * .58, d - 1, R) + ragged(m, q, r * .58, d - 1, R)
STOPS = [(3.55, 3.0), (3.47, 4.9), (3.44, 5.20), (3.33, 5.38), (3.37, 5.55), (3.12, 5.74), (3.27, 5.83), (3.22, 5.98), (2.98, 6.12), (3.06, 6.28), (2.90, 6.42), (2.92, 7.6)]
ZIG = []
for k, (a, b) in enumerate(zip(STOPS, STOPS[1:])): ZIG += ragged(a, b, .0 if k in (0, len(STOPS) - 2) else .050, 4, rnd)
ZIG.append(STOPS[-1]); _zy = np.array([p[1] for p in ZIG]); _zx = np.array([p[0] for p in ZIG]); _o = np.argsort(_zy)
EDGE = lambda y: np.interp(y, _zy[_o], _zx[_o])
INNER = Polygon([(-3, 2)] + ZIG + [(-3, 8)]).buffer(0); OUTER = Polygon([(9, 2)] + ZIG + [(9, 8)]).buffer(0)
A, DX, DY, CX, CY = math.radians(15), .56, .30, 3.2, 5.76
def move(P): P = np.asarray(P, float) - (CX, CY); return np.c_[P[:, 0] * math.cos(A) - P[:, 1] * math.sin(A) + CX + DX, P[:, 0] * math.sin(A) + P[:, 1] * math.cos(A) + CY + DY]
# ---- pen
layers = []                                                    # (colour, [outline, ...])
def ink(colour):
    if not layers or layers[-1][0] != colour: layers.append((colour, []))
    return layers[-1][1]
def brush(P, w, colour, piece=0, rough=0.):
    """One stroke with its own changing width, given in inches."""
    P = np.asarray(P, float); w = np.broadcast_to(np.asarray(w, float), (len(P),))
    if len(P) < 2: return
    if piece: P = move(P)
    d = np.gradient(P, axis=0); n = np.c_[-d[:, 1], d[:, 0]] / np.maximum(np.hypot(*d.T), 1e-9)[:, None]
    if rough: w = w * (1 + rough * rg.uniform(-1, 1, len(P)))
    ink(colour).append(np.r_[P + n * w[:, None] / 2, (P - n * w[:, None] / 2)[::-1]])
def shape(P, colour, piece=0): ink(colour).append(move(P) if piece else np.asarray(P, float))
def runs(m):
    m = np.r_[False, m, False].astype(int); d = np.diff(m); return list(zip(np.where(d == 1)[0], np.where(d == -1)[0]))
def pen(P, w, colour, piece=0, clip=None):
    """A drawn line, pressed unevenly and never quite straight."""
    P = np.asarray(P, float); L = np.r_[0, np.cumsum(np.hypot(*np.diff(P, axis=0).T))]
    if L[-1] < .01: return
    q = np.linspace(0, L[-1], max(4, int(L[-1] / .02))); P = np.c_[np.interp(q, L, P[:, 0]), np.interp(q, L, P[:, 1])]; k = rnd.uniform(0, 50)
    P = P + np.c_[noise(q * 3 + k, 1.), noise(q * 3 + k, 7.)] * .0045
    W = w * (1 + .38 * noise(q * 4 + k, 3.)) * np.clip(np.minimum(q, L[-1] - q) / .03 + .45, 0, 1)
    ok = np.ones(len(P), bool) if clip is None else contains_xy(clip, P[:, 0], P[:, 1])
    for a, b in runs(ok):
        if b - a > 1: brush(P[a:b], W[a:b], colour, piece)
def fade(s, k): return np.clip((s + .90 + .20 * _t[k % 64, 33]) / .42, 0, 1) ** .7                    # on the back cover the drawing dies away
GAP = .0235
def hatch(piece):
    clip = OUTER if piece else INNER; lo, hi = (2.9, TIP - .004) if piece else (-1.25, 3.75)
    for k, s0 in enumerate(np.arange(lo, hi, GAP)):
        a, b = limits(s0); f = np.linspace(a, b, max(12, int((b - a) * 150)))
        s = s0 + .0028 * noise(f * 5 + k * .37, k * .9) ; x, y = at(s, f)
        w = GAP * np.clip(tone(s, f, piece), 0, 1.0) * 1.03 * (1 + .07 * noise(f * 24, k * 1.7)) * fade(s, k)
        ok = contains_xy(clip, x, y) & (w > .0062)
        if s0 < -.50:                                                                 # unfinished strokes at the left end
            q = min(1, (-.50 - s0) / .40); ok &= (f > q * .20 * abs(_t[k % 64, 50])) & (f < 1 - q * .55 * abs(_t[k % 64, 51])) & (noise(f * 6, k * 3.3) > -1.1 + q * .75)
        for i, j in runs(ok):
            if j - i > 2: brush(np.c_[x, y][i:j], w[i:j], BONE, piece)
def span(f, a, b, n=120): s = np.linspace(a, b, n); return np.c_[at(s, np.full(n, f))]
def across(s, a, b, n=40): f = np.linspace(a, b, n); return np.c_[at(np.full(n, s), f)]
def rails(piece):
    """The streamlined housings that carry the flaps, seen past the back edge."""
    for s0 in (() if piece else (.62, 1.98, 2.74)):
        c = float(TE(np.array(s0)) - LE(np.array(s0))); x0, y0 = map(float, at(s0, .985)); L = .30 * (c / 2.4) ** .5 + .06; hw = .098 * (c / 2.4) ** .4
        lean = -.10
        for k, t in enumerate(np.arange(0, 1, GAP * .8 / L)):
            h = hw * (1 - t ** 2.6) ** .8; u = np.linspace(-1, 1, 14); y = y0 + t * L + .035 * (1 - u ** 2); x = x0 + lean * t * L + u * h
            brush(np.c_[x, y], GAP * .8 * np.clip(.62 - .42 * u - .30 * t + .3 * (t > .30) - .50 * np.exp(-(t * L / .05) ** 2) + .05 * noise(u * 3, k), .20, .95), BONE, piece)
def torn_inside(piece):
    """What the break uncovers: the dark hollow of the wing, its spars, and a few wires."""
    sg = -1 if piece else 1; R = random.Random(8 + piece)
    y0, y1 = float(at(3.44, .03)[1]) + .05, float(at(2.98, .74)[1])
    ys = np.linspace(y0, y1, 160); e = EDGE(ys); k = np.sin(np.linspace(0, math.pi, 160)) ** .45
    far = e + sg * k * (.110 + .050 * noise(ys * 5, 20 + piece) + .035 * noise(ys * 17, 30 + piece))
    hole = np.r_[np.c_[e - sg * .05, ys], np.c_[far, ys][::-1]]; body = Polygon(hole).buffer(0); shape(hole, DEEP, piece)
    for n, y in enumerate(np.arange(y0 - .3, y1 + .3, .024)):                       # dim light on the inner face
        x = np.linspace(2.5, 4.0, 200); Y = y + .30 * (x - 3.2); m = contains_xy(body, x, Y)
        for i, j in runs(m):
            if j - i > 3: brush(np.c_[x, Y][i:j], np.linspace(.0066, .0105, j - i)[::sg], BONE, piece)
    pen(np.c_[far, ys], .010, BONE, piece)                                           # lip of the lower skin
    for f, ln, h in ((.20, .34, .085), (.60, .25, .078)) if not piece else ((.23, .20, .070), (.58, .27, .064)):
        t = np.linspace(0, 1, 60); xx = np.linspace(2.6, 3.8, 200); X, Y = at(xx, np.full(200, f)); q = int(np.argmin(abs(EDGE(Y) - X)))
        x, y = float(X[q]), float(Y[q]) + .02; sl = .40
        up = np.array([(x + sg * (-.03 + (ln + .03) * u), y + sg * sl * (-.03 + (ln + .03) * u)) for u in t])
        d = up[-1]; end = [(d[0] - sg * .030, d[1] + h * .22), (d[0] + sg * .035, d[1] + h * .40), (d[0] - sg * .015, d[1] + h * .62), (d[0] + sg * .012, d[1] + h * .8)]
        shape(np.r_[up + (0, -.012), end, (up + (0, h + .012))[::-1]], DEEP, piece); shape(np.r_[up, end, (up + (0, h))[::-1]], BONE, piece)
        pen(up + (0, h * .24), .0075, GROUND, piece); pen(up + (0, h * .80), .0075, GROUND, piece)
        for u in range(16, 56, 11): shape([(up[u][0] + h * .17 * math.cos(v), up[u][1] + h * .52 + h * .17 * math.sin(v)) for v in np.linspace(0, 6.0, 14)], GROUND, piece)
    for y, a, b, c in ((5.62, .20, .36, .03), (5.70, .13, .27, -.03), (5.90, .16, .31, .02)) if not piece else ((5.72, .12, .26, .02),):   # wires
        x = float(EDGE(y)); q = np.linspace(0, 1, 40); brush(np.c_[x + sg * a * np.sin(q * 1.8) + c * np.sin(q * 4.4), y + b * q ** 1.7 - .06 * np.sin(q * 3)], .0095 * (1 - .25 * q), BONE, piece)
def petals(piece):
    """Skin peeled up along the break."""
    sg = -1 if piece else 1
    for y, h, a, up in ((5.45, .085, .10, .075), (5.96, .075, .085, .06)) if not piece else ((5.40, .06, .07, .06), (5.86, .075, .09, .05)):
        ys = np.linspace(y - h, y + h, 13); base = np.c_[EDGE(ys) - sg * .012, ys]; tx, ty = float(EDGE(y)) + sg * a, y - up
        q = np.linspace(0, 1, 9)[1:]; lo = np.c_[base[-1, 0] + (tx - base[-1, 0]) * q + sg * .02 * np.sin(q * math.pi), base[-1, 1] + (ty - base[-1, 1]) * q ** 1.4]
        shape(np.r_[base, lo], BONE, piece)
        for v in (.35, .55, .75): b = base[int(v * 12)]; pen([b + (sg * .010, 0), ((b[0] + tx) / 2, (b[1] + ty) / 2 + .012 * v)], .0062, GROUND, piece)
def details(piece):
    c = OUTER.buffer(-.012) if piece else INNER.buffer(-.012); lo, hi = (2.9, 5.32) if piece else (-.70, 3.8); K = GROUND
    l = lambda P, w=.0085: pen(P, w, K, piece, c)
    l(span(.128, lo, hi), .006); l(span(.600, lo, hi), .0095); l(span(.092, lo, hi), .012)
    l(span(.742, lo, 4.95), .012)
    for s in RIBS:
        if lo < s < 5.2: l(across(s, .112, .598), .0095)
    for s in SLATS[1:-1]: l(across(s, .0, .10), .020)
    for a, b in SPOIL:
        o = lambda: rnd.uniform(-.006, .012)
        l(span(.625, a - o(), b + o(), 30)); l(span(.734, a - o(), b + o(), 30), .012); l(across(a, .622, .74)); l(across(b, .622, .74), .012)
        for q in (.25, .75): l(across(a + (b - a) * q, .612, .640), .016)              # hinges
    for a, b in ((3.60, 3.60), (3.68, 3.68), (4.92, 4.92), (1.70, 1.70), (1.78, 1.78)): l(across(a, .752, 1.0), .011)
    l(span(.885, 3.98, 4.55, 40), .008); l(across(3.98, .885, 1)); l(across(4.55, .885, 1))   # trim tab
    l(span(.845, lo, 3.55), .0065)
    for f, st in ((.140, .052), (.152, .052), (.582, .052), (.612, .052), (.792, .085)):      # rivets
        for s in np.arange(lo, min(hi, 5.1), st):
            x, y = map(float, at(s + rnd.uniform(-.003, .003), f)); r = rnd.uniform(.0040, .0062)
            if c.contains(Point(x, y)): shape([(x + r * math.cos(q) * rnd.uniform(.8, 1.2), y + r * math.sin(q)) for q in np.linspace(0, 5.6, 7)], K, piece)
    for s in RIBS:
        for f in np.arange(.175, .57, .0235):
            for o in (-.020, .020):
                x, y = map(float, at(s + o, f)); r = rnd.uniform(.0036, .0054)
                if lo < s < 5.0 and c.contains(Point(x, y)): shape([(x + r * math.cos(q), y + r * math.sin(q)) for q in np.linspace(0, 5.6, 7)], K, piece)
    for s, f, a, b in ((.28, .37, .115, .052), (1.62, .36, .105, .048), (2.56, .36, .095, .044), (4.02, .36, .075, .034)):     # tank covers
        q = np.linspace(.2, 6.6, 50); x, y = map(float, at(s, f)); P = np.c_[x + a * np.cos(q), y + a * .30 * np.cos(q) + b * np.sin(q)]; l(P, .0095)
        for z in np.linspace(0, 6.28, 12, endpoint=False):
            X, Y = x + a * .80 * math.cos(z), y + a * .24 * math.cos(z) + b * .78 * math.sin(z)
            if c.contains(Point(X, Y)): shape([(X + .0045 * math.cos(v), Y + .0045 * math.sin(v)) for v in np.linspace(0, 5.6, 6)], K, piece)
def outline(piece):
    c = OUTER if piece else INNER; hi = 4.76 if piece else 3.8; lo = 2.9 if piece else -.62
    for f, w in ((.0, .016), (1.0, .013)): pen(span(f, lo + (.10 if f and not piece else 0), hi, 200), w, BONE, piece, c)
    if piece:
        s = 4.75 + (TIP - 4.75) * np.sin(np.linspace(0, math.pi / 2, 50)); a, b = limits(s); pen(np.r_[np.c_[at(s, a)], np.c_[at(s, b)][::-1]], .014, BONE, piece)
        for q in (3.9, 4.18, 4.44, 4.70):                                             # static wicks
            x, y = map(float, at(q, 1.0)); pen([(x, y), (x + .012, y + .085)], .0075, BONE, piece)
def edge(piece):
    """The torn edge, a thin bright line of bare metal."""
    y0, y1 = (float(at(3.42, 0.0)[1]), float(at(3.05, 1.0)[1])); P = np.array([p for p in ZIG if y0 - .01 <= p[1] <= y1 + .02])
    L = np.r_[0, np.cumsum(np.hypot(*np.diff(P, axis=0).T))]; q = np.arange(0, L[-1], .008)
    P = np.c_[np.interp(q, L, P[:, 0]), np.interp(q, L, P[:, 1])]; brush(P, .012 * (1 + .55 * noise(q * 7, 50 + piece * 5)) * np.clip(np.minimum(q, L[-1] - q) / .06 + .3, 0, 1), BONE, piece)
def debris():
    R = random.Random(3)
    for x, y, r in ((3.86, 5.12, .040), (3.60, 5.42, .020), (3.42, 6.36, .046), (3.30, 6.72, .024), (3.97, 4.92, .018), (3.56, 6.62, .015)):
        n = R.choice((4, 5)); a0 = R.uniform(0, 6); P = np.array([(x + r * R.uniform(.55, 1.25) * math.cos(a0 + 6.28 * i / n), y + r * .7 * R.uniform(.5, 1.2) * math.sin(a0 + 6.28 * i / n)) for i in range(n)])
        shape(P, BONE)
        if r > .028: pen([P[0], P[2]], .007, GROUND)
def art(FX, B, SPINE, down=0.):
    layers.clear()
    for piece in (0, 1):
        rails(piece); torn_inside(piece); hatch(piece); details(piece); outline(piece); petals(piece); edge(piece)
    debris(); out = []; n = 0
    for col, ps in layers:
        c = []
        for P in ps:
            n += 1; P = [(x + FX, y + B + down) for x, y in P]
            c.append(f"curve.move(({P[0][0]:.4f}in,{P[0][1]:.4f}in))," + ",".join(f"curve.line(({x:.4f}in,{y:.4f}in))" for x, y in P[1:]) + ',curve.close(mode:"straight")')
        for i in range(0, len(c), 60): out.append(f"#place(top + left, curve(fill: {col}, fill-rule: \"non-zero\", " + ",".join(c[i:i + 60]) + "))")
    print("strokes", n); return out
