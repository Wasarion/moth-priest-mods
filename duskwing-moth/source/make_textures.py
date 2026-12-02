"""Duskwing Moth textures for the Duskwing meshes (made by make_meshes.py):
top half = fore wing + body (vanilla Luna Moth layout), bottom half = hind wing + tails.
Usage: python make_textures.py <vanilla fxmoth.dds or .png> <our CritterMothDuskwing.nif> <out dir>
Writes duskwing.png and duskwing_n.png; texconv makes the DDS (see README)."""
import sys, numpy as np
import uvread
from PIL import Image, ImageDraw, ImageFilter
from scipy import ndimage as ndi
W, H = 1024, 2048
P = lambda uv: np.array([uv[0] * W, uv[1] * H])
van = np.asarray(Image.open(sys.argv[1]).convert('RGB').resize((W, H // 2), Image.BICUBIC)).astype(float) / 255
uvj = uvread.wing_parts(sys.argv[2]); out = sys.argv[3]

def noise(scale, seed):
    r = np.random.default_rng(seed).random((H // scale + 3, W // scale + 3))
    im = Image.fromarray((r * 255).astype(np.uint8)).resize(((W // scale + 3) * scale, (H // scale + 3) * scale), Image.BICUBIC)
    return np.asarray(im)[scale:scale + H, scale:scale + W] / 255.0

def mask_of(tris):
    m = Image.new('L', (W, H), 0); d = ImageDraw.Draw(m)
    for t in tris: d.polygon([tuple(P(p)) for p in t], fill=255)
    return np.asarray(m) > 0
masks = {k: mask_of(uvj[k]['tris']) for k in ('fore', 'hind', 'tails')}
wing = masks['fore'] | masks['hind'] | masks['tails']
wing_d = ndi.binary_dilation(wing, iterations=14)

# 1 base: pale ivory, soft mottling, a little warmer toward the root
mott = 0.55 * noise(64, 1) + 0.3 * noise(16, 2) + 0.15 * noise(4, 3)
col = np.array([0.86, 0.83, 0.75])[None, None] * (0.90 + 0.16 * mott[..., None])

ink = Image.new('L', (W, H), 0); di = ImageDraw.Draw(ink)
edge = Image.new('L', (W, H), 0); de = ImageDraw.Draw(edge)
root_warm = np.zeros((H, W))
yy, xx = np.mgrid[0:H, 0:W].astype(float)

def wing_art(key, nveins, seed):
    w = uvj[key]; R = P(w['root'])
    border = [(P(a), P(b)) for a, b in w['border']]
    verts = np.array([p for e in border for p in e])
    tip = verts[np.argmax(np.linalg.norm(verts - R, axis=1))]
    def on_costa(p):
        v = tip - R; q = p - R; t = np.clip(q @ v / (v @ v), 0, 1)
        return np.linalg.norm(q - t * v) < 0.035 * W
    outer = []
    for a, b in border:
        mid = (a + b) / 2
        if np.linalg.norm(mid - R) < 0.10 * W: continue
        if key == 'fore' and on_costa(mid): continue
        de.line([tuple(a), tuple(b)], fill=255, width=3)
        outer.append((a, b))
    # points along the outer margin, evenly spaced by angle from the root
    pts = np.array([a + (b - a) * s for a, b in outer for s in np.linspace(0, 1, 40)])
    ang = np.arctan2(pts[:, 1] - R[1], pts[:, 0] - R[0])
    lo, hi = np.percentile(ang, 4), np.percentile(ang, 96)
    rng = np.random.default_rng(seed)
    for k, a in enumerate(np.linspace(lo, hi, nveins)):
        sel = np.abs(ang - a) < 0.05
        if not sel.any(): continue
        L = np.linalg.norm(pts[sel] - R, axis=1).min()
        end = R + (L - 0.07 * W) * np.array([np.cos(a), np.sin(a)])
        ctrl = (R + end) / 2 + rng.uniform(-0.03, 0.03) * W * np.array([-np.sin(a), np.cos(a)])
        cs = [tuple((1 - s) ** 2 * R + 2 * (1 - s) * s * ctrl + s ** 2 * end) for s in np.linspace(0.06, 1, 40)]
        for i in range(len(cs) - 1):
            di.line([cs[i], cs[i + 1]], fill=255, width=int(round(8 - 4 * i / len(cs))))
        r = 13; di.ellipse([end[0] - r, end[1] - r, end[0] + r, end[1] + r], fill=255)
    if key == 'fore':
        di.line([tuple(R + s * (tip - R)) for s in np.linspace(0.04, 1, 30)], fill=190, width=12)
    root_warm[:] = np.maximum(root_warm, np.clip(1 - np.hypot(xx - R[0], yy - R[1]) / (0.35 * W), 0, 1))

wing_art('fore', 8, 11)
wing_art('hind', 7, 12)
for a, b in uvj['tails']['border']:
    de.line([tuple(P(a)), tuple(P(b))], fill=255, width=3)

# warm grey-brown near the wing roots (the fluffy base)
col = col * (1 - 0.35 * root_warm[..., None]) + np.array([0.55, 0.47, 0.40]) * 0.35 * root_warm[..., None]
# veins
ink = np.asarray(ink.filter(ImageFilter.GaussianBlur(2.0))) / 255.0
col = col * (1 - 0.85 * ink[..., None]) + np.array([0.20, 0.16, 0.15]) * 0.85 * ink[..., None]
# dusk: the dark shade along the outer edges
dist = ndi.distance_transform_edt(np.asarray(edge) == 0) / W
dusk = np.clip(1 - dist / 0.17, 0, 1) ** 1.25 * (0.8 + 0.2 * noise(32, 5))
dusk = np.maximum(dusk, masks["tails"] * 0.75)
col = col * (1 - 0.92 * dusk[..., None]) + np.array([0.13, 0.09, 0.14]) * 0.92 * dusk[..., None]

# body, head, antennae (top half outside the wings): vanilla, made grey-brown
lum = np.zeros((H, W, 1)); lum[:H // 2] = van.mean(2, keepdims=True)
bodycol = 0.42 * lum * np.array([0.95, 0.86, 0.76]) + 0.07
head = (xx > 0.82 * W) & (yy > 0.21 * H) & (yy < 0.31 * H)
bodycol[head] *= 0.35
body = ~wing_d
col[body] = bodycol[body]
col = col.clip(0, 1)
Image.fromarray((col * 255).astype(np.uint8)).save(f'{out}/duskwing.png')

h = ndi.gaussian_filter(col.mean(2), 2.0) + 0.02 * noise(4, 9)
gy, gx = np.gradient(h)
nx, ny = -gx * 3.0 * 4, gy * 3.0 * 4
n = np.sqrt(nx ** 2 + ny ** 2 + 1)
spec = np.where(body, 0.05, 0.10)
nimg = np.dstack([(nx / n + 1) / 2, (ny / n + 1) / 2, (1 / n + 1) / 2, spec])
Image.fromarray((nimg * 255).astype(np.uint8), 'RGBA').resize((512, 1024), Image.LANCZOS).save(f'{out}/duskwing_n.png')
print('ok')
