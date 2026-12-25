#!/usr/bin/env python3
"""Models and lights the falling jet on the cover. Needs Blender as a module (pip install bpy scikit-image scipy).
Writes figures/jet.json, the vector artwork that build_cover.py places. Run only to change the drawing.
With JET_SCENE=wing it draws one broken wing by itself, and writes figures/wing.json.
The aircraft is a general rear engine type, drawn for this book. It copies no airline or model."""
import bpy, bmesh, math, os, sys, json, random
import numpy as np
from mathutils import Vector, Matrix
HERE = os.path.dirname(os.path.abspath(__file__)); TMP = os.environ.get("JET_TMP", "/tmp")
RES = int(os.environ.get("JET_RES", "1100")); SOLO = os.environ.get("JET_SCENE") == "wing"; NAME = "wing" if SOLO else "jet"
bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
def mat(name, col, emit=False, rough=.5):
    m = bpy.data.materials.new(name); m.use_nodes = True; nt = m.node_tree; nt.nodes.clear(); o = nt.nodes.new("ShaderNodeOutputMaterial")
    n = nt.nodes.new("ShaderNodeEmission" if emit else "ShaderNodeBsdfPrincipled")
    n.inputs["Color" if emit else "Base Color"].default_value = (*col, 1)
    if not emit: n.inputs["Roughness"].default_value = rough
    if not emit: n.inputs["Specular IOR Level"].default_value = 0
    nt.links.new(n.outputs[0], o.inputs[0]); return m
SKIN = mat("skin", (.8, .8, .8), rough=.42); DARK = mat("dark", (.0, .0, .0), rough=1); TEAR = mat("tear", (0, 0, 1), True); GLASS = mat("glass", (0, 0, 0), rough=1)
def loft(name, rings, cap=True, close=True):
    """Join rings of points into a smooth skin."""
    bm = bmesh.new(); vs = [[bm.verts.new(p) for p in r] for r in rings]; n = len(rings[0])
    for a, b in zip(vs, vs[1:]):
        for i in range(n if close else n - 1): bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
    if cap: bm.faces.new(vs[0][::-1]); bm.faces.new(vs[-1])
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free(); ob = bpy.data.objects.new(name, me); sc.collection.objects.link(ob)
    for p in me.polygons: p.use_smooth = True
    me.materials.append(SKIN); return ob
interp = lambda x, t: np.interp(x, [a for a, _ in t], [b for _, b in t])
from scipy.interpolate import PchipInterpolator
curve = lambda t: PchipInterpolator([a for a, _ in t], [b for _, b in t])
# ---- fuselage
R0 = .47; L = 10.4
def rad(x):
    if x < 1.75: return R0 * (1 - (1 - x / 1.75) ** 2.05) ** .56
    return float(tailr(x))
tailr = curve([(1.75, R0), (6.9, R0), (7.6, .455), (8.4, .385), (9.2, .265), (9.9, .14), (10.4, .035)])
zc = curve([(0, -.13), (.35, -.075), (.9, -.025), (1.75, 0), (7.0, 0), (8.4, .07), (9.4, .17), (10.4, .27)])
xs = np.concatenate([1.75 * (1 - np.cos(np.linspace(.03, math.pi / 2, 40))), np.linspace(1.85, 10.4, 90)])
fus = loft("fuselage", [[(x, rad(x) * math.cos(a), float(zc(x)) + 1.04 * rad(x) * math.sin(a)) for a in np.linspace(0, 2 * math.pi, 72, endpoint=False)] for x in xs])
def foil(n=34, t=.12):
    u = (1 - np.cos(np.linspace(0, math.pi, n))) / 2
    y = 5 * t * (.2969 * np.sqrt(u) - .126 * u - .3516 * u ** 2 + .2843 * u ** 3 - .1036 * u ** 4)
    return [(a, b) for a, b in zip(u[::-1], y[::-1])] + [(a, -b * .8) for a, b in zip(u[1:-1], y[1:-1])]
class Surf:
    """A wing or tailplane, given leading edge, chord, thickness and height against span."""
    def __init__(s, le, ch, th, zz, tip): s.le, s.ch, s.th, s.zz, s.tip = [interp_f(le), interp_f(ch), interp_f(th), interp_f(zz), tip]
    def pt(s, side, y, f, up=0):
        c = s.ch(y); return Vector((s.le(y) + f * c, side * y, s.zz(y) + up))
    def build(s, name, side, y0, F=lambda t: foil(t=t)):
        ys = list(np.linspace(y0, s.tip - .22, 40)) + [s.tip - .22 + .22 * math.sin(a) for a in np.linspace(.12, 1.5, 12)]
        rings = []
        for y in ys:
            k = max(0, (y - (s.tip - .22)) / .22); sq = math.sqrt(max(1e-4, 1 - k * k)); c = s.ch(y) ; x0 = s.le(y) + c * (1 - sq) * .55; c2 = c * (.45 + .55 * sq) * (1 if k == 0 else 1)
            rings.append([(x0 + u * c2, side * y, s.zz(y) + v * c2 * (1 if k == 0 else sq)) for u, v in F(s.th(y))])
        return loft(name, rings)
def interp_f(t): return lambda y: float(np.interp(y, [a for a, _ in t], [b for _, b in t]))
WING = Surf([(0, 3.72), (.45, 4.02), (4.45, 6.18)], [(0, 2.45), (.45, 2.2), (1.45, 1.62), (4.45, .62)], [(0, .125), (4.45, .10)], [(0, -.27), (4.45, .10)], 4.45)
TAIL = Surf([(0, 9.55), (1.72, 10.42)], [(0, 1.12), (1.72, .52)], [(0, .095), (1.72, .09)], [(0, 2.13), (1.72, 2.10)], 1.72)
wl, wr = WING.build("wing_l", 1, .05), WING.build("wing_r", -1, .05)
tl, tr = TAIL.build("tail_l", 1, 0), TAIL.build("tail_r", -1, 0)
# fin, with the small bullet where the tailplane sits
fin = loft("fin", [[(8.05 + .92 * k * 1.75 - .35 * max(0, .18 - k) * 5 + u * (2.05 - .85 * k + .35 * max(0, .18 - k) * 5), v * (2.05 - .85 * k), .22 + 1.93 * k) for u, v in foil(t=.095)] for k in np.linspace(0, 1, 24)])
bul = loft("bullet", [[(9.35 + 1.55 * t, .085 * math.sin(math.pi * t) ** .6 * math.cos(a) + 1e-4 * math.cos(a), 2.14 + .1 * math.sin(math.pi * t) ** .6 * math.sin(a)) for a in np.linspace(0, 2 * math.pi, 24, endpoint=False)] for t in np.linspace(.01, .99, 30)])
# fairing where wing meets body
fair = loft("fairing", [[(3.45 + 3.25 * t, (.30 + .28 * math.sin(math.pi * t) ** .7) * math.cos(a), -.26 + (.05 + .22 * math.sin(math.pi * t) ** .7) * math.sin(a)) for a in np.linspace(0, 2 * math.pi, 40, endpoint=False)] for t in np.linspace(.01, .99, 40)])
# engines, open at the front, with a dark throat and a tail pipe
nac = curve([(0, .272), (.05, .300), (.3, .325), (.9, .33), (1.5, .30), (2.05, .215)])
eng = []
EX, EY, EZ = 6.75, .93, .17
for s in (1, -1):
    ang = np.linspace(0, 2 * math.pi, 56, endpoint=False)
    ring = lambda x, r: [(EX + x, s * EY + r * math.cos(a), EZ + r * math.sin(a)) for a in ang]
    e = loft("eng", [ring(.42, .235), ring(.12, .245), ring(.02, .258), ring(-.012, .272), ring(0, .285)] + [ring(x, float(nac(x))) for x in np.linspace(.04, 2.05, 40)] + [ring(2.04, .195), ring(1.8, .19)], cap=False); eng.append(e)
    d = loft("fan", [ring(.40, .24), ring(.401, .001)], cap=False); d.data.materials[0] = DARK
    d = loft("pipe", [ring(1.85, .195), ring(1.851, .001)], cap=False); d.data.materials[0] = DARK
    loft("spin", [[(EX + .16 + .26 * t, s * EY + .075 * math.sqrt(t) * math.cos(a), EZ + .075 * math.sqrt(t) * math.sin(a)) for a in ang] for t in np.linspace(.01, 1, 10)])
    loft("pylon", [[(EX + .22 + u * 1.5, s * y, EZ + v * 1.5) for u, v in foil(t=.085)] for y in (.25, .66)])
# ---- the break in the left wing
if SOLO:                                                      # keep the wing, and give it the rails that carry its flaps
    for o in list(sc.collection.objects):
        if o is not wl: bpy.data.objects.remove(o)
    RAILS = [loft("rail", [[(WING.le(y) + WING.ch(y) * (.52 + .68 * t), y + .066 * math.sin(math.pi * t) ** .42 * math.cos(a), WING.zz(y) - .10 + .08 * math.sin(math.pi * t) ** .42 * math.sin(a)) for a in np.linspace(0, 2 * math.pi, 28, endpoint=False)] for t in np.linspace(.004, .996, 40)]) for y in (.98, 1.72, 2.42)]
rnd = random.Random(5)
def ragged(p, q, r, d): 
    if d == 0: return [p]
    m = ((p[0] + q[0]) / 2 + rnd.uniform(-r, r), (p[1] + q[1]) / 2 + rnd.uniform(-r, r) * .5)
    return ragged(p, m, r * .55, d - 1) + ragged(m, q, r * .55, d - 1)
CUT = [(2.0, 1.95), (5.02, 2.12), (5.45, 1.93), (5.8, 2.16), (6.12, 1.98), (9.0, 2.1)]          # x, y
if SOLO: CUT = [(2.0, 2.78), (5.28, 2.98), (5.62, 2.72), (5.86, 3.02), (6.1, 2.80), (6.3, 2.96), (9.0, 2.88)]
pts = [q for a, b in zip(CUT, CUT[1:]) for q in ragged(a, b, .075, 4)] + [CUT[-1]]
def cutter(outward):
    far = 9 if outward else -9
    poly_ = pts + [(9.0, far), (2.0, far)]
    c = loft("cut", [[(x, y, z) for x, y in poly_] for z in (-2, 2)]); c.data.materials[0] = TEAR
    for p in c.data.polygons: p.use_smooth = False
    c.hide_render = True; return c
def cut(ob, c):
    m = ob.modifiers.new("b", "BOOLEAN"); m.object = c; m.operation = "DIFFERENCE"; m.solver = "EXACT"; m.material_mode = "TRANSFER"
    dg = bpy.context.evaluated_depsgraph_get(); me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg)); ob.modifiers.clear(); ob.data = me
lost = wl.copy(); lost.data = wl.data.copy(); sc.collection.objects.link(lost)
c1, c2 = cutter(True), cutter(False); cut(wl, c1); cut(lost, c2)
for c in (c1, c2): bpy.data.objects.remove(c)
P = Vector((5.6, 3.2, 0))
LOST = Matrix.Translation(P + Vector((.10, .78, .10))) @ Matrix.Rotation(math.radians(24), 4, "Z") @ Matrix.Rotation(math.radians(-24), 4, "X") @ Matrix.Rotation(math.radians(10), 4, "Y") @ Matrix.Translation(-P)
if SOLO:
    P = Vector((5.9, 3.5, 0)); LOST = Matrix.Translation(P + Vector((.10, .52, .12))) @ Matrix.Rotation(math.radians(-15), 4, "Z") @ Matrix.Rotation(math.radians(-14), 4, "X") @ Matrix.Rotation(math.radians(8), 4, "Y") @ Matrix.Translation(-P)
    # the ends of the spars, left standing out of the tear
    for x, a, b, t in ((5.60, 2.55, 3.17, 24), (5.98, 2.55, 3.07, 17)):
        o = loft("spar", [[(x + dx + math.tan(math.radians(t)) * (y - a), y + jag * dx * 1.6 + jag * dz * .8, WING.zz(y) + dz) for dx, dz in ((-.026, -.03), (.026, -.03), (.026, .03), (-.026, .03))] for y, jag in ((a, 0), (b, .6))])
        for q in o.data.polygons: q.use_smooth = False
        o.data.materials[0] = TEAR
lost.matrix_world = LOST
# ---- camera and light: seen from above, a little to one side, falling away nose down
def look(cam, at, roll):
    d = (at - cam.location).normalized(); q = d.to_track_quat("-Z", "Y"); cam.matrix_world = Matrix.Translation(cam.location) @ q.to_matrix().to_4x4() @ Matrix.Rotation(roll, 4, "Z")
cd = bpy.data.cameras.new("c"); cam = bpy.data.objects.new("c", cd); sc.collection.objects.link(cam); sc.camera = cam
AIM = Vector((5.4, 2.55, 0)) if SOLO else Vector((5.4, .25, .3))
V = [float(v) for v in os.environ.get("JET_VIEW", "4.6,7.5,13.5,-170" if SOLO else "8.5,-5.0,15.5,61").split(",")]
cam.location = Vector(V[:3]); cd.lens = 92 if SOLO else 40; cd.sensor_width = 36
look(cam, AIM, 0); bpy.context.view_layer.update()
# turn the picture so that the nose points down and to the right
from bpy_extras.object_utils import world_to_camera_view as w2c
sc.render.resolution_x = sc.render.resolution_y = RES
a, b = w2c(sc, cam, Vector((0, 0, -.1))), w2c(sc, cam, Vector((9, 0, .2)))
cur = math.atan2(a.y - b.y, a.x - b.x)
look(cam, AIM, cur - math.radians(-V[3])); bpy.context.view_layer.update()
def sun(name, d, e, ang):
    l = bpy.data.lights.new(name, "SUN"); l.energy = e; l.angle = math.radians(ang); o = bpy.data.objects.new(name, l); sc.collection.objects.link(o)
    o.matrix_world = cam.matrix_world.to_3x3().to_4x4() @ Vector(d).to_track_quat("Z", "Y").to_matrix().to_4x4()   # given in the picture: right, up, towards us
sun("key", (-.70, .62, .25) if SOLO else (.80, .62, .34), 3.4, 3)
sun("rim", (.9, -.1, .05) if SOLO else (-.9, .2, -.15), 1.2, 3)
w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (.03, .03, .03, 1)
sc.render.engine = "CYCLES"; sc.cycles.samples = 24; sc.cycles.use_denoising = True; sc.render.film_transparent = True
sc.view_settings.view_transform = "Raw"; sc.render.image_settings.file_format = "OPEN_EXR"; sc.render.image_settings.color_depth = "32"
sc.render.filepath = TMP + "/jet.exr"; REUSE = os.environ.get("JET_REUSE") and os.path.exists(TMP + f"/{NAME}.npy")     # trace again without a new render
if REUSE: A = np.load(TMP + f"/{NAME}.npy"); RES = A.shape[0]
else:
    bpy.ops.render.render(write_still=True)
    im = bpy.data.images.load(TMP + "/jet.exr"); A = np.array(im.pixels[:], dtype=np.float32).reshape(RES, RES, 4)[::-1]
    np.save(TMP + f"/{NAME}.npy", A)
# ---- fine lines, worked out on the surface and kept where the camera can see them
dg = bpy.context.evaluated_depsgraph_get()
def visible(p):
    d = (p - cam.location); hit, loc, *_ = sc.ray_cast(dg, cam.location, d.normalized()); return not hit or (loc - cam.location).length > d.length - .05
def project(ps, M=None):
    runs, cur_ = [], []
    for p in ps:
        q = M @ p if M else p
        if q is not None and visible(q): v = w2c(sc, cam, q); cur_.append((v.x, 1 - v.y))
        else:
            if len(cur_) > 1: runs.append(cur_)
            cur_ = []
    if len(cur_) > 1: runs.append(cur_)
    return runs
up = lambda S, y, f: .5 * S.ch(y) * 2 * .5 * 0 + 5 * S.th(y) * S.ch(y) * (.2969 * math.sqrt(f) - .126 * f - .3516 * f * f + .2843 * f ** 3 - .1036 * f ** 4) + .004
def on(S, side, a, b, n=90): return [S.pt(side, y, f, up(S, y, f)) for y, f in zip(np.linspace(a[0], b[0], n), np.linspace(a[1], b[1], n))]
def cy(x):                                                    # where the break runs, for a given x
    return float(np.interp(x, [q[0] for q in sorted(pts)], [q[1] for q in sorted(pts)]))
marks = [((.62, .135), (4.2, .135)), ((.62, .70), (1.42, .70)), ((1.42, .70), (4.2, .73)), ((1.42, .70), (1.42, 1)), ((2.95, .72), (2.95, 1)), ((2.99, .72), (2.99, 1)), ((4.02, .73), (4.02, 1)),
         ((.95, .57), (1.35, .57)), ((.95, .57), (.95, .70)), ((1.55, .58), (2.85, .60)), ((1.55, .58), (1.55, .70)), ((2.2, .59), (2.2, .715)), ((2.85, .60), (2.85, .72)),
         ((1.45, 0.0), (1.45, .135)), ((2.45, 0.0), (2.45, .135)), ((3.4, 0.0), (3.4, .135))]
lines = []
for a, b in marks:
    lines += project(on(WING, -1, a, b))
    ps = on(WING, 1, a, b); near = [p if p.y < cy(p.x) - .03 else None for p in ps]; far = [p if p.y > cy(p.x) + .03 else None for p in ps]
    split = lambda q: [list(g) for k, g in __import__("itertools").groupby(q, lambda p: p is not None) if k]
    for g in split(near): lines += project(g)
    for g in split(far): lines += project(g, LOST)
tear = []
edge = []
for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
    for k in range(4):
        x, y = x0 + (x1 - x0) * k / 4, y0 + (y1 - y0) * k / 4; f = (x - WING.le(y)) / WING.ch(y)
        if .004 < f < .996: edge.append(WING.pt(1, y, f, up(WING, y, f) + .01))
tear = project([p - Vector((0, .012, 0)) for p in edge]) + project([p + Vector((0, .012, 0)) for p in edge], LOST)
shapes = []
if not SOLO:
    for s in (1, -1):
        for a, b in [((.12, .68), (1.6, .68)), ((1.6, .68), (1.6, 1)), ((.12, .68), (.12, 1))]: lines += project(on(TAIL, s, a, b))
    def ringline(x, k=1.006): return [Vector((x, k * rad(x) * math.cos(t), float(zc(x)) + 1.04 * k * rad(x) * math.sin(t))) for t in np.linspace(0, 2 * math.pi, 140)]
    for x in (1.62, 6.6): lines += project(ringline(x))
    for s in (1, -1):
        for x in (.30, 1.45): lines += project([Vector((EX + x, s * EY + (float(nac(x)) + .004) * math.cos(t), EZ + (float(nac(x)) + .004) * math.sin(t))) for t in np.linspace(0, 2 * math.pi, 120)])
    # cabin windows, cockpit glass and the front door, as small shapes on the skin
    def skin(x, t, k=1.004): return Vector((x, k * rad(x) * math.cos(t), float(zc(x)) + 1.04 * k * rad(x) * math.sin(t)))
    def patch(corners, k=5):
        ps = []
        for (x0, t0), (x1, t1) in zip(corners, corners[1:] + corners[:1]):
            for i in range(k): ps.append(skin(x0 + (x1 - x0) * i / k, t0 + (t1 - t0) * i / k))
        n_ = (ps[len(ps) // 3] - ps[0]).cross(ps[2 * len(ps) // 3] - ps[0]).normalized(); d_ = (cam.location - ps[0]).normalized()
        if abs(n_.dot(d_)) > .30 and sum(visible(p) for p in ps) > len(ps) * .8: shapes.append([(v.x, 1 - v.y) for v in (w2c(sc, cam, p) for p in ps)])
    for s in (1, -1):
        T = lambda t: t if s == 1 else math.pi - t
        for i in range(33):
            x = 2.02 + .145 * i
            c = [(x + .036 * math.cos(q) * (abs(math.cos(q)) ** -.3 if abs(math.cos(q)) > .01 else 1), T(.36 + .085 * math.sin(q))) for q in np.linspace(0, 2 * math.pi, 14, endpoint=False)]
            patch(c, 1)
        patch([(.60, T(1.50)), (.46, T(1.18)), (.70, T(1.10)), (.80, T(1.50))]); patch([(.455, T(1.12)), (.50, T(.72)), (.78, T(.74)), (.70, T(1.04))]); patch([(.53, T(.67)), (.70, T(.42)), (.90, T(.50)), (.80, T(.69))])
# ---- from light to flat tones, traced as outlines
from scipy.ndimage import gaussian_filter, distance_transform_edt
from skimage.measure import find_contours, approximate_polygon
from shapely.geometry import Polygon
from shapely.ops import unary_union
al, blue = A[..., 3], (A[..., 2] > .6) & (A[..., 0] < .2)
def trace(field, q, sm):
    f = np.pad(gaussian_filter(field, sm), 2); g = Polygon()
    ps = [Polygon(approximate_polygon(c, .22)[:, ::-1]).buffer(0) for c in find_contours(f, q) if len(c) > 12]
    for p in sorted(ps, key=lambda p: -p.area): g = g.symmetric_difference(p)
    return g
k = RES / 2800
sil = trace(al.astype(float), .5, .7)
torn_ = trace(np.where(blue, 1., 0), .5, .8 * k)
ok = (al > .98) & ~blue; idx = distance_transform_edt(~ok, return_distances=False, return_indices=True)
lum = np.clip(A[..., 0], 0, 1)[tuple(idx)]
def keep(g, m): return unary_union([Polygon(p.exterior, [h for h in p.interiors if Polygon(h).area > m]) for p in getattr(g, "geoms", [g]) if p.geom_type == "Polygon" and p.area > m])
tones = [keep(trace(lum, q, sm * k).intersection(sil), m * k * k) for q, sm, m in ((.064 if SOLO else .052, 11, 2500), (.10, 5, 900), (.30, 2.6, 260), (.60, 2.6, 260))]
def enc(g): return [[[(round((x - 1.5) / RES, 6), round((y - 1.5) / RES, 6)) for x, y in r.coords] for r in [p.exterior, *p.interiors]] for p in getattr(g, "geoms", [g]) if p.geom_type == "Polygon"]
rd = lambda ls: [[(round(x, 6), round(y, 6)) for x, y in l] for l in ls]
json.dump({"silhouette": enc(sil), "tones": [enc(t) for t in tones], "torn": enc(torn_), "tear": rd(tear), "lines": rd(lines), "shapes": rd(shapes)}, open(HERE + f"/figures/{NAME}.json" if RES > 2000 else TMP + f"/{NAME}.json", "w"))
print("bounds", [round(v / RES, 3) for v in sil.bounds], "shapes", len(shapes))
