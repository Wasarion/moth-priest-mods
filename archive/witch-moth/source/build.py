"""Build the White Witch Moth textures for Moth Priest - Witch Moth.

Input:
  takes/witch-moth-take1.png   AI repaint of the whole sheet (wings, body, legs), 2048
  takes/witch-moth-take2.png   AI repaint, used only for the head (the eyes)
  <caco>.png                   CACO's own fxmothwhitewitch.dds saved as PNG (512, RGBA); only its
                               alpha (the outline of each part) is used, so the new picture fits
                               CACO's mesh. It is not in this repo: export it from your own CACO,
                               e.g. texconv -ft png -f R8G8B8A8_UNORM fxmothwhitewitch.dds

Output (next to this script, in out/):
  fxmothwhitewitch.png    2048 diffuse with alpha
  fxmothwhitewitch_n.png  1024 normal map, specular in alpha
Then: texconv -f BC7_UNORM -bc x -m 0 -o ../mod/textures/ccor/critters/lepidoptera out/*.png

The steps are the ones tested in game on 29 Nov 2026 (versions 1 to 5):
  1. take 1 with take 2's head, CACO's outline scaled to 2048, colour padded past the edges
  2. wing outlines pulled in 7 px so the painted dark edge is the real edge
  3. softer warm-grey veins, warm shading at the wing root, light mottling, darker margins
  4. deep black eyes
  5. soft normal map with faint scale grain, low shine, matte eyes
Normal map direction follows CACO's own (height = brightness, R = -dx, G = -dy).

Usage: python build.py <caco fxmothwhitewitch.png>
Needs Python 3 with numpy, scipy and Pillow. MIT license.
"""
import os
import sys

import numpy as np
from PIL import Image, ImageFilter
from scipy import ndimage

HERE = os.path.dirname(os.path.abspath(__file__))
N, M = 2048, 1024


def u8(a):
    return np.clip(a, 0, 255).astype('uint8')


def step1(caco):
    orig = Image.open(caco).convert('RGBA')
    A = np.asarray(orig.getchannel('A').resize((N, N), Image.LANCZOS)).astype(float) / 255
    t1 = np.asarray(Image.open(os.path.join(HERE, 'takes', 'witch-moth-take1.png')).convert('RGB')).astype(float)
    t2 = np.asarray(Image.open(os.path.join(HERE, 'takes', 'witch-moth-take2.png')).convert('RGB')).astype(float)
    head = np.zeros((N, N))
    head[0:500, 0:560] = 1
    head = np.asarray(Image.fromarray(u8(head * 255)).filter(ImageFilter.GaussianBlur(6))).astype(float) / 255
    rgb = t1 * (1 - head[..., None]) + t2 * head[..., None]
    inside = A > 0.5
    _, (iy, ix) = ndimage.distance_transform_edt(~inside, return_indices=True)
    img = rgb[iy, ix]
    img[inside] = rgb[inside]
    return u8(np.dstack([img, A * 255]))


def step2(a):
    rgb = a[..., :3].astype(float)
    A = a[..., 3].astype(float) / 255
    inside = A > 0.5
    er = ndimage.binary_erosion(inside, iterations=7)
    wing = np.zeros_like(inside)
    wing[540:, :] = True
    A2 = ndimage.gaussian_filter(np.where(wing, er, inside).astype(float), 1.0)
    return u8(np.dstack([rgb, A2 * 255]))


def step3(a):
    rgb = a[..., :3].astype(float) / 255
    A = a[..., 3].astype(float) / 255
    yy, xx = np.mgrid[0:N, 0:N]
    lum = rgb.mean(2)
    wingzone = (yy > 540) & (xx < 1900) & ~((xx > 1250) & (yy > 1500))
    rootw = np.zeros((N, N))
    for x, y, r in [(1835, 1335, 700), (1185, 1495, 620)]:
        rootw = np.maximum(rootw, np.clip(1 - np.hypot(xx - x, yy - y) / r, 0, 1) ** 1.6)
    dark = np.clip((0.45 - lum) / 0.35, 0, 1)[..., None]
    rgb2 = rgb * (1 - dark * 0.55) + np.array([0.36, 0.30, 0.27]) * dark * 0.55
    k = (rootw * 0.55)[..., None] * wingzone[..., None]
    rgb2 = rgb2 * (1 - k) + np.array([0.62, 0.55, 0.47]) * k
    rng = np.random.default_rng(3)
    cl = sum(ndimage.zoom(rng.normal(0, 1, (N // s, N // s)), s, order=3) * w for s, w in [(64, 1.0), (16, 0.5), (4, 0.25)])
    cl = (cl - cl.mean()) / cl.std()
    rgb2 = rgb2 * (1 + 0.06 * cl[..., None] * wingzone[..., None])
    d = ndimage.distance_transform_edt(A > 0.5)
    edge = np.clip(1 - d / 60, 0, 1)[..., None] * wingzone[..., None]
    rgb2 = rgb2 * (1 - 0.18 * edge)
    return u8(np.dstack([np.clip(rgb2, 0, 1) * 255, A * 255]))


def normal_map(a):
    l2 = np.asarray(Image.fromarray(a[..., :3]).convert('L').resize((M, M), Image.LANCZOS)).astype(float) / 255
    Am = np.asarray(Image.fromarray(a[..., 3]).resize((M, M), Image.LANCZOS)).astype(float) / 255
    noise = ndimage.gaussian_filter(np.random.default_rng(5).normal(0, 1, (M, M)), 0.7) * 0.03
    h = ndimage.gaussian_filter(l2, 2.5) + noise
    dx = ndimage.sobel(h, axis=1) * 1.2
    dy = ndimage.sobel(h, axis=0) * 1.2
    L = np.sqrt(dx ** 2 + dy ** 2 + 1)
    n = np.dstack([(-dx / L * .5 + .5) * 255, (-dy / L * .5 + .5) * 255, (1 / L * .5 + .5) * 255])
    spec = (Am > 0.5) * (10 + 18 * np.clip((l2 - 0.6) / 0.4, 0, 1))
    return u8(np.dstack([n, spec]))


def step4_eyes(a, n):
    a = a.astype(float)
    rgb = a[..., :3] / 255
    lum = rgb.mean(2)
    eyes = np.zeros(lum.shape, bool)
    eyes[100:330, 60:520] = True
    eyes &= lum < 0.32
    lab, cnt = ndimage.label(eyes)
    sizes = ndimage.sum(eyes, lab, range(1, cnt + 1))
    keep = np.isin(lab, [i + 1 for i, s in enumerate(sizes) if s > 800])
    m = ndimage.gaussian_filter(ndimage.binary_dilation(keep, iterations=3).astype(float), 2)[..., None]
    rgb2 = rgb * (1 - m * 0.85) + np.array([0.02, 0.02, 0.03]) * m * 0.85
    hl = (lum > 0.55) & ndimage.binary_dilation(keep, iterations=2)
    rgb2[hl] = rgb[hl]
    a[..., :3] = np.clip(rgb2, 0, 1) * 255
    km = np.asarray(Image.fromarray(u8(ndimage.binary_dilation(keep, iterations=3) * 255)).resize((M, M))) > 128
    n = n.copy()
    n[..., 3][km] = 8  # matte: any real shine turns the black eyes white in game
    return a.astype('uint8'), n


def main(caco):
    a = step3(step2(step1(caco)))
    n = normal_map(a)
    a, n = step4_eyes(a, n)
    out = os.path.join(HERE, 'out')
    os.makedirs(out, exist_ok=True)
    Image.fromarray(a, 'RGBA').save(os.path.join(out, 'fxmothwhitewitch.png'))
    Image.fromarray(n, 'RGBA').save(os.path.join(out, 'fxmothwhitewitch_n.png'))
    print('wrote', out)


if __name__ == '__main__':
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
