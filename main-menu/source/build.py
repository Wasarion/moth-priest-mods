"""Build [WIP] Moth Priest - Main Menu: logo.nif (3D stone tablet) + PNG textures for texconv."""
import struct, math, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage as ndi
sys.path.insert(0, os.path.dirname(__file__))
import nifio

# Usage: python build.py <out folder> <vanilla folder> [<png folder>]
#   The NIFs go in <out folder>; the PNGs too, or in <png folder> when given (mod.json's recipe uses that).
#   <vanilla folder> holds logo.nif, logo01ae.nif, logo01ae_animated.nif extracted with extract_vanilla.py.
#   Vanilla files are Bethesda's: never commit them.
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, 'priestess-stone-rounded.png')
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'out')
PNG_OUT = sys.argv[3] if len(sys.argv) > 3 else OUT
VAN_DIR = os.path.join(sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, 'vanilla'), '')
G = 176               # front grid
SIDE = 48.0           # tablet width in world units (the dragon is ~39 wide, ~74 high)
DEPTH = 0.12 * SIDE   # relief depth (preview B)
THICK = 0.14 * SIDE   # slab thickness behind the front
YAW, PITCH = math.radians(15), math.radians(-6)
CENTER = np.array([0.0, -1.0260615, 0.0584126])
TEX = 'textures\\MothPriest\\MainMenu\\'
os.makedirs(OUT, exist_ok=True)
os.makedirs(PNG_OUT, exist_ok=True)

# ---------- height map at 2048 ----------
img = Image.open(SRC).convert('RGBA').resize((2048, 2048), Image.LANCZOS)
A = np.asarray(img).astype(np.float32) / 255
rgb, alpha = A[..., :3], A[..., 3]
mask = alpha > 0.5
L = rgb @ np.array([0.299, 0.587, 0.114], np.float32)
big = ndi.gaussian_filter(L, 36); mid = ndi.gaussian_filter(L, 10); fine = ndi.gaussian_filter(L, 3.6)
h = 0.55 * big + 0.42 * (mid - big) * 2.2 + 0.03 * (fine - mid) * 2.0
h = (h - h[mask].min()) / (np.ptp(h[mask]) + 1e-6)
dist = ndi.distance_transform_edt(mask)
h = np.where(mask, h * np.clip(dist / 28.0, 0, 1) ** 0.6, 0).astype(np.float32)

def sample(arr, u, v):
    """bilinear sample, u,v in 0..1 (v=0 top)."""
    n = arr.shape[0] - 1
    return ndi.map_coordinates(arr, [np.clip(v, 0, 1) * n, np.clip(u, 0, 1) * n], order=1, mode='nearest')

# ---------- rounded-square outline (fitted to the picture's alpha) ----------
RAD = 0.165   # corner radius as fraction of width (from the alpha edge: 337 px of 2040 at the top row)
def outline_dist(theta):
    """distance from centre to the rounded square (half-width 0.5) along direction theta."""
    d = np.array([np.cos(theta), np.sin(theta)])
    # march: find t where point leaves the rounded rect
    lo, hi = np.zeros_like(theta), np.full_like(theta, 0.75)
    for _ in range(40):
        t = (lo + hi) / 2
        x, y = np.abs(d[0] * t), np.abs(d[1] * t)
        qx, qy = np.maximum(x - (0.5 - RAD), 0), np.maximum(y - (0.5 - RAD), 0)
        inside = (x <= 0.5) & (y <= 0.5) & (qx * qx + qy * qy <= RAD * RAD)
        lo = np.where(inside, t, lo); hi = np.where(inside, hi, t)
    return lo

# front grid: square [-0.5,0.5]^2 warped onto the rounded square
g = np.linspace(-0.5, 0.5, G)
gx, gy = np.meshgrid(g, g)                # gy: +up after flip below
gy = -gy
th = np.arctan2(gy, gx)
rs = np.maximum(np.abs(gx), np.abs(gy))   # square "radius"
sq_edge = 0.5 / np.maximum(np.abs(np.cos(th)), np.abs(np.sin(th)))
scale = np.where(rs > 0, outline_dist(th) / sq_edge, 1.0)
X, Y = gx * scale, gy * scale             # tablet plane, width 1
U, V = X + 0.5, 0.5 - Y                   # texture coords (v=0 top)
H = sample(h, U.ravel(), V.ravel()).reshape(G, G)
front = np.dstack([X * SIDE, Y * SIDE, H * DEPTH]).reshape(-1, 3)   # local: x right, y up, z towards viewer
front_uv = np.dstack([U, V]).reshape(-1, 2)
ftris = []
for j in range(G - 1):
    for i in range(G - 1):
        a, b, c, d = j * G + i, j * G + i + 1, (j + 1) * G + i, (j + 1) * G + i + 1
        ftris += [(a, c, b), (b, c, d)]

# outline ring = the grid's border, walked around
ring = [(0, i) for i in range(G)] + [(j, G - 1) for j in range(1, G)] + [(G - 1, i) for i in range(G - 2, -1, -1)] + [(j, 0) for j in range(G - 2, 0, -1)]
ring_idx = [j * G + i for j, i in ring]
# start the ring at the bottom middle (hidden low on the tablet) instead of the top-left corner,
# and close it with a duplicate vertex so the side texture never wraps backwards across one quad
k0 = ring.index((G - 1, G // 2)); ring_idx = ring_idx[k0:] + ring_idx[:k0]
R = len(ring_idx)
rp = front[ring_idx]
rpc = np.vstack([rp, rp[:1]])                    # closed: R + 1 points
side_top = rpc.copy(); side_bot = rpc.copy(); side_bot[:, 2] = -THICK
per = np.concatenate([[0], np.cumsum(np.linalg.norm(np.diff(rpc, axis=0), axis=1))]); per /= per[-1]
# the side shows plain frame stone: a band inside the top frame, repeated 6 times round the tablet
su = 0.12 + 0.76 * ((per * 6) % 1.0)
side_uv_top = np.stack([su, np.full(R + 1, 0.040)], 1)
side_uv_bot = np.stack([su, np.full(R + 1, 0.085)], 1)
# back: fan around the centre
back_ring = rp.copy(); back_ring[:, 2] = -THICK
back_c = np.array([[0, 0, -THICK]])
back_uv = np.vstack([np.stack([0.5 + 0.08 * back_ring[:, 0] / SIDE, 0.04 - 0.02 * back_ring[:, 1] / SIDE], 1), [[0.5, 0.04]]])

P = [front]; UVs = [front_uv]; T = [np.array(ftris)]; off = len(front)
P += [side_top, side_bot]; UVs += [side_uv_top, side_uv_bot]
st = []
for k in range(R):
    a, b, c, d = off + k, off + k + 1, off + (R + 1) + k, off + (R + 1) + k + 1
    st += [(a, b, c), (b, d, c)]
T.append(np.array(st)); off += 2 * (R + 1)
P += [back_ring, back_c]; UVs += [back_uv]
bt = [(off + R, off + (k + 1) % R, off + k) for k in range(R)]
T.append(np.array(bt)); off += R + 1
P = np.vstack(P).astype(np.float64); UV = np.vstack(UVs); TR = np.vstack(T)
# orientation check: front faces +z (towards viewer in local)
def face_normals(P, TR):
    e1 = P[TR[:, 1]] - P[TR[:, 0]]; e2 = P[TR[:, 2]] - P[TR[:, 0]]
    return np.cross(e1, e2)
fn = face_normals(P, TR)
nf = len(ftris)
if fn[:nf, 2].mean() < 0:   # flip all winding if the front points away
    TR = TR[:, [0, 2, 1]]; fn = -fn
ns = len(st); bs = slice(nf + ns, None); ss = slice(nf, nf + ns)
if fn[bs, 2].mean() > 0:
    TR[bs] = TR[bs][:, [0, 2, 1]]
cen = P[TR[ss]].mean(1); rad = cen.copy(); rad[:, 2] = 0
if np.mean(np.sum(face_normals(P, TR)[ss] * rad, 1)) < 0:
    TR[ss] = TR[ss][:, [0, 2, 1]]
fn = face_normals(P, TR); cen = P[TR[ss]].mean(1); rad = cen.copy(); rad[:, 2] = 0
print('front +z', fn[:nf, 2].mean() > 0, 'sides out', np.mean(np.sum(fn[ss] * rad, 1)) > 0, 'back -z', fn[bs, 2].mean() < 0)

# per-vertex normals and tangent frame (stored tangent = dP/dv, stored bitangent = dP/du; checked on vanilla)
N = np.zeros_like(P); TU = np.zeros_like(P); TV = np.zeros_like(P)
e1 = P[TR[:, 1]] - P[TR[:, 0]]; e2 = P[TR[:, 2]] - P[TR[:, 0]]
d1 = UV[TR[:, 1]] - UV[TR[:, 0]]; d2 = UV[TR[:, 2]] - UV[TR[:, 0]]
det = d1[:, 0] * d2[:, 1] - d2[:, 0] * d1[:, 1]; det = np.where(np.abs(det) < 1e-12, 1e-12, det)
dPdu = (e1 * d2[:, 1:2] - e2 * d1[:, 1:2]) / det[:, None]
dPdv = (e2 * d1[:, 0:1] - e1 * d2[:, 0:1]) / det[:, None]
for k in range(3):
    np.add.at(N, TR[:, k], fn); np.add.at(TU, TR[:, k], dPdu); np.add.at(TV, TR[:, k], dPdv)
nz = lambda a: a / (np.linalg.norm(a, axis=1, keepdims=True) + 1e-12)
N = nz(N)
TU = nz(TU - N * np.sum(TU * N, 1, keepdims=True)); TV = nz(TV - N * np.sum(TV * N, 1, keepdims=True))

# local (x right, y up, z to viewer) -> world (x right, z up, front towards -y = the camera), turned, placed
def to_w(a):
    return np.stack([a[:, 0], -a[:, 2], a[:, 1]], 1)
cy, sy, cp, sp = math.cos(YAW), math.sin(YAW), math.cos(PITCH), math.sin(PITCH)
Rz = np.array([[cy, -sy, 0], [sy, cy, 0], [0, 0, 1]]); Rx = np.array([[1, 0, 0], [0, cp, -sp], [0, sp, cp]])
M = Rz @ Rx
WORLD_C = np.array([23.8072509765625, 15.638671875, 0.0])
Pw = to_w(P) @ M.T + WORLD_C; Nw = to_w(N) @ M.T; TUw = to_w(TU) @ M.T; TVw = to_w(TV) @ M.T

def shape_xform(block):
    pre = nifio.avobject_len(block)
    t = np.array(struct.unpack_from('<3f', block, pre - 4 - 52)); R = np.array(struct.unpack_from('<9f', block, pre - 4 - 40)).reshape(3, 3)
    sc = struct.unpack_from('<f', block, pre - 4 - 4)[0]
    return t, R, sc

def set_shader(nif, k, glow):
    sb = bytearray(nif.blocks[k]); p = 0
    struct.pack_into('<I', sb, p, 2 if glow else 0); p += 4
    p += 4; ne = struct.unpack_from('<I', sb, p)[0]; p += 4 + 4 * ne; p += 4
    f1, f2 = struct.unpack_from('<II', sb, p)
    f2 = (f2 | (1 << 6)) if glow else (f2 & ~(1 << 6))
    struct.pack_into('<II', sb, p, f1, f2); p += 8
    struct.pack_into('<4f', sb, p, 0.0, 0.0, 1.0, 1.0); p += 16   # UV offset 0,0 and scale 1,1 (vanilla logo.nif has 2,1)
    p += 4
    struct.pack_into('<3ff', sb, p, 1.0, 0.93, 0.78, 0.9); p += 16
    p += 12
    struct.pack_into('<f', sb, p, 8.0); p += 4
    p += 12
    struct.pack_into('<f', sb, p, 0.06); p += 4
    nif.blocks[k] = bytes(sb)

def set_textures(nif, k, glow):
    tb = nif.blocks[k]; cnt = struct.unpack_from('<i', tb, 0)[0]
    paths = [TEX + 'tablet_d.dds', TEX + 'tablet_n.dds', (TEX + 'tablet_g.dds') if glow else ''] + [''] * (cnt - 3)
    nif.blocks[k] = struct.pack('<i', cnt) + b''.join(struct.pack('<I', len(x)) + x.encode() for x in paths)

def replace_shape(nif, k, glow):
    ts = nifio.read_trishape(nif.blocks[k])
    t, R, sc = shape_xform(nif.blocks[k])
    loc = lambda a, pos=False: (((a - t) if pos else a) @ R) / (sc if pos else 1.0)   # R^T applied: a @ R
    Pl = loc(Pw, True); Nl = nz(loc(Nw)); TUl = nz(loc(TUw)); TVl = nz(loc(TVw))
    ts.tris = [tuple(int(x) for x in tri) for tri in TR]
    nif.blocks[k] = nifio.write_trishape(ts, [tuple(p) for p in Pl], [tuple(u) for u in UV], [tuple(n) for n in Nl],
                                         [tuple(x) for x in TVl], [tuple(b) for b in TUl])
    shader, tex = ts.shader, None
    set_shader(nif, shader, glow)
    sb = nif.blocks[shader]; p = 4 + 4; ne = struct.unpack_from('<I', sb, p)[0]; p += 4 + 4 * ne + 4 + 8 + 16
    tex = struct.unpack_from('<i', sb, p)[0]
    set_textures(nif, tex, glow)
    return Pl

# shape blocks: logo.nif shape 2 (start-up), logo01ae.nif shape 1 (static), logo01ae_animated.nif 19 = silver (first), 22 = gold (after the change)
for fname, shapes in (('logo.nif', {2: True}), ('logo01ae.nif', {1: True}), ('logo01ae_animated.nif', {19: False, 22: True})):
    nif = nifio.read(open(VAN_DIR + fname, 'rb').read())
    for k, glow in shapes.items():
        Pl = replace_shape(nif, k, glow)
        print(fname, k, 'glow' if glow else 'plain', 'local bounds', Pl.min(0).round(1), Pl.max(0).round(1))
    open(os.path.join(OUT, fname), 'wb').write(nifio.write(nif))
print('verts', len(Pw), 'tris', len(TR), 'world bounds', Pw.min(0).round(1), Pw.max(0).round(1))

# ---------- textures ----------
lum = L
flat = ndi.gaussian_filter(lum, 60)
diff = np.clip(0.5 * rgb + 0.5 * rgb / (flat[..., None] * 1.3 + 0.3), 0, 1) * 1.02
grey = diff @ np.array([0.299, 0.587, 0.114])
diff = (0.55 * diff + 0.45 * grey[..., None]) * np.array([1.0, 0.91, 0.78]) * 0.82   # warmer grey-brown, darker, less green
rim = np.clip(dist / 60.0, 0, 1)                    # 0 at the outer edge, 1 from 60 px in
diff = diff * (0.80 + 0.20 * rim ** 0.7)[..., None]  # tone down the light painted along the rim
fill = np.where(mask[..., None], diff, diff[mask].mean(0))
Image.fromarray((np.clip(fill, 0, 1) * 255).astype(np.uint8)).save(os.path.join(PNG_OUT, 'tablet_d.png'))
# normal map from the fine part of the height only (the mesh carries the big shapes); +y = up in the picture
hf = (fine - mid) * 1.0 + 0.35 * (mid - big)
gy_, gx_ = np.gradient(hf * 2048 * 0.02)
nm = np.dstack([-gx_, gy_, np.ones_like(hf)]); nm /= np.linalg.norm(nm, axis=2, keepdims=True)
spec = np.clip(0.06 + 0.15 * (L - 0.4), 0.02, 0.15)
nimg = np.dstack([(nm + 1) / 2, spec])
Image.fromarray((np.clip(nimg, 0, 1) * 255).astype(np.uint8), 'RGBA').save(os.path.join(PNG_OUT, 'tablet_n.png'))
# glow: the moth, soft
mm = np.asarray(Image.open(os.path.join(HERE, 'moth-mask.png')).convert('L')) > 127   # hand-traced moth
mm = np.asarray(Image.fromarray(mm.astype(np.uint8) * 255).resize((2048, 2048), Image.LANCZOS)).astype(np.float32) / 255
gl = ndi.gaussian_filter(mm, 3) * 0.55 + ndi.gaussian_filter(mm, 18) * 0.25
glow = np.dstack([gl, gl * 0.95, gl * 0.85])
Image.fromarray((np.clip(glow, 0, 1) * 255).astype(np.uint8)).resize((1024, 1024), Image.LANCZOS).save(os.path.join(PNG_OUT, 'tablet_g.png'))
print('textures written')
