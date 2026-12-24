"""Studio picture of the book, standing on a violet to orange backdrop. Needs bpy.
python mockup.py front.png out.png [width] [samples]. front.png is the trimmed front cover.
The book is the paperback at its true size, 6 x 9 in with a spine of 0.56 in."""
import sys, math, os
import bpy, numpy as np
from mathutils import Vector
FRONT, OUT = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
WID = int(sys.argv[3]) if len(sys.argv) > 3 else 600; SAMP = int(sys.argv[4]) if len(sys.argv) > 4 else 48
HEI = round(WID * 1.4142)
W, H, T, BD = 6.0, 9.0, .56, .013                    # width, height, whole thickness, thickness of the card
bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
def mat(name, col, rough=.5, img=None, spec=.11):
    m = bpy.data.materials.new(name); m.use_nodes = True; n = m.node_tree.nodes; l = m.node_tree.links; b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*col, 1); b.inputs["Roughness"].default_value = rough; b.inputs["Specular IOR Level"].default_value = spec
    if img:
        t = n.new("ShaderNodeTexImage"); t.image = img; t.interpolation = "Cubic"; l.new(t.outputs[0], b.inputs["Base Color"])
    return m
def mesh(name, V, F, m, uv=None, smooth=False):
    me = bpy.data.meshes.new(name); me.from_pydata(V, [], F); me.update()
    o = bpy.data.objects.new(name, me); sc.collection.objects.link(o); me.materials.append(m)
    if uv:
        u = me.uv_layers.new()
        for lp in me.loops: u.data[lp.index].uv = uv(me.vertices[lp.vertex_index].co)
    if smooth: me.shade_smooth()
    return o
def box(name, x0, x1, y0, y1, z0, z1, m, uv=None, bev=0.):
    V = [(x, y, z) for x in (x0, x1) for y in (y0, y1) for z in (z0, z1)]
    o = mesh(name, V, [(0, 1, 3, 2), (4, 6, 7, 5), (0, 4, 5, 1), (2, 3, 7, 6), (0, 2, 6, 4), (1, 5, 7, 3)], m, uv)
    if bev:
        b = o.modifiers.new("b", "BEVEL"); b.width = bev; b.segments = 4; b.harden_normals = False
    return o
cover = bpy.data.images.load(FRONT)
_p = np.array(cover.pixels[:3]); black = tuple(np.where(_p > .04045, ((_p + .055) / 1.055) ** 2.4, _p / 12.92))      # the cloth takes the colour of the cover
Mc, Mb = mat("cover", black, .42, cover), mat("cloth", black, .42)
# front cover, with the crease of a paperback beside the spine and a slight lift at the open edge
R = .005; lift = lambda x: -.050 * max(0, (x - 1.2) / (W - 1.2)) ** 2.4; prof = [(0, BD), (0, R)] + [(R - R * math.cos(a), R - R * math.sin(a)) for a in np.linspace(.3, math.pi / 2, 5)]
gx = np.r_[np.linspace(.12, .44, 21), np.linspace(.6, W - .03, 60)]; prof += [(float(x), .006 * math.exp(-((x - .27) / .022) ** 2) + lift(x)) for x in gx]
prof += [(W - R + R * math.sin(a), lift(W) + R - R * math.cos(a)) for a in np.linspace(0, math.pi / 2, 6)] + [(W, lift(W) + BD)]
n = len(prof); V = [(x, y, z) for z in (R, H - R) for x, y in prof]; F = [(i, i + 1, n + i + 1, n + i) for i in range(n - 1)]
# rounded head and foot of the board
def rim(z0, sgn):
    global V, F
    base = 0 if sgn < 0 else n; prev = list(range(base, base + n))
    for a in np.linspace(0, math.pi / 2, 5)[1:]:
        k = len(V); d = R * (1 - math.cos(a)); V += [(x, max(y, y + d * (y < BD - .002)), z0 + sgn * R * math.sin(a)) for x, y in prof]; new = list(range(k, k + n))
        F += [(prev[i], prev[i + 1], new[i + 1], new[i]) for i in range(n - 1)]; prev = new
    F.append(tuple(prev))
rim(R, -1); rim(H - R, 1)
mesh("front", V, F, Mc, lambda c: (min(max(c.x / W, .002), .998), min(max(c.z / H, .002), .998)), True)
box("back", 0, W, T - BD, T, 0, H, Mb, bev=.004)
box("spine", -.004, BD, .004, T - .004, 0, H, Mb, bev=.004)
# the block of pages: every sheet a slightly different line
rg = np.random.default_rng(4)
def sheets(name, w, h, along):
    N = 74; a = rg.normal(0, 1, N); lines = np.interp(np.linspace(0, N, w), np.arange(N), a)
    fine = np.where((np.arange(w) * N / w) % 1 < .34, -1., .30); g = .78 + .055 * lines + .15 * fine
    P = np.repeat(g[None], h, 0) + rg.normal(0, .012, (h, w)); P *= 1 - .10 * np.abs(np.linspace(-1, 1, w)) ** 6
    A = np.ones((h, w, 4), np.float32); A[..., :3] = (P[..., None] * np.array([1.0, .975, .85])).clip(0, 1)
    im = bpy.data.images.new(name, w, h); im.colorspace_settings.name = "sRGB"; im.pixels.foreach_set(A.ravel()); im.pack(); return im
pg = sheets("pages", 1800, 256, 0); Mp = mat("pages", (.8, .75, .65), .85, pg)
p0, p1, X, m = BD, T - BD, W - .012, .006; tv = lambda y: (y - p0) / (p1 - p0)
q = np.linspace(0, 1, 25); bow = [(X - .0 * math.sin(math.pi * t), p0 + (p1 - p0) * t) for t in q]      # the trimmed fore edge
V = [(x, y, z) for z in (m, H - m) for x, y in bow]; k = len(bow)
mesh("fore", V, [(i, i + 1, k + i + 1, k + i) for i in range(k - 1)], Mp, lambda c: (tv(c.y), c.z / H), True)
for z in (m, H - m): mesh("end", [(BD, p0, z), (BD, p1, z)] + [(x, y, z) for x, y in reversed(bow)], [tuple(range(k + 2))], Mp, lambda c: (tv(c.y), c.x / W))
# floor that only receives the shadow
fl = mesh("floor", [(-80, -80, 0), (80, -80, 0), (80, 80, 0), (-80, 80, 0)], [(0, 1, 2, 3)], mat("floor", (.23, .17, .42), .9)); fl.is_shadow_catcher = True
def area(name, loc, size, power, col, aim=(3, .5, 4)):
    L = bpy.data.lights.new(name, "AREA"); L.size = size; L.energy = power; L.color = col; o = bpy.data.objects.new(name, L); o.location = loc
    o.rotation_euler = (Vector(aim) - Vector(loc)).to_track_quat("-Z", "Y").to_euler(); sc.collection.objects.link(o)
area("key", (-27, -19, 24), 8, 18800, (1, .97, .94)); area("side", (32, 3, 13), 8, 5600, (1, .95, .90)); area("warm", (-16, -20, 1.5), 9, 1800, (1, .55, .33))
w = bpy.data.worlds.new("w"); sc.world = w; w.use_nodes = True; w.node_tree.nodes["Background"].inputs[0].default_value = (.42, .36, .66, 1); w.node_tree.nodes["Background"].inputs[1].default_value = .42
C = bpy.data.cameras.new("c"); cam = bpy.data.objects.new("c", C); sc.collection.objects.link(cam); sc.camera = cam
az, el, D, aim = math.radians(35), math.radians(15), 44, Vector((3.15, .25, 4.25))
cam.location = aim + D * Vector((math.sin(az) * math.cos(el), -math.cos(az) * math.cos(el), math.sin(el))); cam.rotation_euler = (aim - cam.location).to_track_quat("-Z", "Y").to_euler()
C.sensor_fit = "VERTICAL"; C.angle = 2 * math.atan(14.8 / 2 / D)
r = sc.render; r.engine = "CYCLES"; r.resolution_x, r.resolution_y = WID, HEI; r.film_transparent = True; r.filepath = OUT + ".layer.png"; r.image_settings.file_format = "PNG"; r.image_settings.color_mode = "RGBA"; r.image_settings.color_depth = "16"
sc.view_settings.view_transform = "Standard"; c = sc.cycles; c.samples = SAMP; c.use_denoising = True; c.max_bounces = 4; c.use_adaptive_sampling = True; c.adaptive_threshold = .03
bpy.ops.render.render(write_still=True)
# ---- the backdrop, and the book laid over it
from skimage import io
L = io.imread(OUT + ".layer.png"); L = L / np.iinfo(L.dtype).max; al = L[..., 3:]; y, x = np.mgrid[0:HEI, 0:WID]; u, v = x / WID, y / HEI
s = lambda t: t * t * (3 - 2 * t); mix = lambda a, b, t: a + (b - a) * t[..., None]; col = lambda *c: np.array(c) / 255
G = mix(col(84, 72, 166), col(62, 48, 140), s(u)); G = mix(G, col(150, 122, 190), np.exp(-(((u - .30) / .55) ** 2 + ((v - .60) / .26) ** 2)) * .75)
G = mix(G, col(246, 150, 104), s(np.clip((v - .52) * 1.55 + (.42 - u) * .75, 0, 1)) * .95)
G = G * (1 - .10 * np.clip(np.hypot(u - .5, v - .5) - .35, 0, 1))[..., None]
out = L[..., :3] * al + G * (1 - al)
out += rg.normal(0, .0045, out.shape[:2])[..., None]                                    # a trace of grain stops the gradient from banding
io.imsave(OUT, (out.clip(0, 1) * 255 + .5).astype(np.uint8)); os.remove(OUT + ".layer.png"); print("saved", OUT, WID, HEI)
