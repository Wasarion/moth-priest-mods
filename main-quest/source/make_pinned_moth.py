"""The pinned Duskwing Moth for the Hall of Pinned Moths (piece F2): our own moth from
duskwing-moth/, held still with its wings spread, with a thin silver pin through its body.

Its place and tilt are those of the velvet inside the game's small tilted glass case
(DisplayCaseSmAngled01): in the Creation Kit, give the moth the same position and rotation
as its case and it lies right. The moth uses the textures of Duskwing Moths, which the Main
Quest needs anyway, and the pin uses the game's own silverware texture (by name only).

Usage: python make_pinned_moth.py
Needs only Python's standard library. Reads duskwing-moth/mod, writes main-quest/mod."""
import math, os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(REPO, 'duskwing-moth', 'source'))
import nifio
import uvread

MOTH = os.path.join(REPO, 'duskwing-moth', 'mod', 'meshes', 'MothPriest', 'Duskwing', 'CritterMothDuskwing.nif')
OUT = os.path.join(REPO, 'main-quest', 'mod', 'Meshes', 'MothPriest', 'MainQuest', 'PinnedDuskwingMoth.nif')
TILT = math.atan2(8.2 - 1.7, 8.5 + 9.5)   # the slope of the case's velvet: 6.5 up over 18
VELVET = 5.35                             # its height in the middle of the case (y 0)
LIFT = 0.75                               # the body is 0.63 thick below its middle: just above the velvet
CENTRE = 2.0                              # the tails are longer than the head: move it up to the middle
# vertex, uv, normal, tangent: 28 bytes a vertex
DESC = 0x1B00000650407


def tilt(v):
    """Turn about x by the velvet's slope."""
    x, y, z = v
    c, s = math.cos(TILT), math.sin(TILT)
    return x, y * c - z * s, y * s + z * c


def moth():
    """The moth's shape as it rests, without its bones: one list per kind of data."""
    n = nifio.read(open(MOTH, 'rb').read())
    _, _, tris = uvread.shapes(MOTH)[0]
    part = next(b for k, b in zip(n.index, n.blocks) if n.types[k] == 'NiSkinPartition')
    _, size, stride = struct.unpack_from('<3I', part, 0)
    pos, uv, nrm, tan, bit = [], [], [], [], []
    signed = lambda b: b / 127.5 - 1
    for q in range(20, 20 + size, stride):
        x, y, z, bx, u, v = struct.unpack_from('<4f2e', part, q)
        nx, ny, nz, by, tx, ty, tz, bz = map(signed, part[q + 20:q + 28])
        px, py, pz = tilt((x, y + CENTRE, z + LIFT))
        pos.append((px, py, pz + VELVET)); uv.append((u, v))
        nrm.append(tilt((nx, ny, nz))); tan.append(tilt((tx, ty, tz))); bit.append(tilt((bx, by, bz)))
    return pos, uv, nrm, tan, bit, tris


def pin():
    """A needle through the thorax with a small round head."""
    rings = [(0.07, -0.7), (0.07, 4.0), (0.34, 4.15), (0.45, 4.45), (0.34, 4.75), (0.02, 4.9)]   # radius, height
    side = 8
    pos, uv, nrm, tan, bit, tris = [], [], [], [], [], []
    for k, (r, h) in enumerate(rings):
        up = (0, 0, -0.7, 0, 0.7, 1)[k]
        for i in range(side):
            a = 2 * math.pi * i / side
            flat = math.sqrt(1 - up * up)
            px, py, pz = tilt((r * math.cos(a), 1.2 + CENTRE + r * math.sin(a), h + LIFT))
            pos.append((px, py, pz + VELVET)); uv.append((0.5 + 0.02 * i / side, 0.5 + 0.004 * h))
            nrm.append(tilt((flat * math.cos(a), flat * math.sin(a), up)))
            tan.append(tilt((-math.sin(a), math.cos(a), 0))); bit.append(tilt((0, 0, 1)))
    for k in range(len(rings) - 1):
        for i in range(side):
            a, b = k * side + i, k * side + (i + 1) % side
            tris += [(a, b, b + side), (a, b + side, a + side)]
    return pos, uv, nrm, tan, bit, tris


def node(name, children):
    """A root node at 0, 0, 0 with nothing on it but its shapes."""
    unit = struct.pack('<9f', 1, 0, 0, 0, 1, 0, 0, 0, 1)
    b = struct.pack('<iIiI3f', name, 0, -1, 14, 0, 0, 0) + unit + struct.pack('<fi', 1, -1)
    return b + struct.pack(f'<I{len(children)}iI', len(children), *children, 0)


def shape(name, shader, data):
    pos, uv, nrm, tan, bit, tris = data
    unit = struct.pack('<9f', 1, 0, 0, 0, 1, 0, 0, 0, 1)
    pre = struct.pack('<iIiI3f', name, 0, -1, 14, 0, 0, 0) + unit + struct.pack('<fi', 1, -1)
    ts = nifio.TriShape(pre, (0, 0, 0), 0, -1, shader, -1, DESC, [], tris)
    return nifio.write_trishape(ts, pos, uv, nrm, tan, bit)


def textures(*paths):
    paths = list(paths) + [''] * (9 - len(paths))
    return struct.pack('<i', 9) + b''.join(struct.pack('<I', len(p)) + p.encode() for p in paths)


def main():
    n = nifio.read(open(MOTH, 'rb').read())
    kind = [n.types[k] for k in n.index]
    look = bytearray(n.blocks[kind.index('BSLightingShaderProperty')])
    flags = struct.unpack_from('<I', look, 16)[0]
    struct.pack_into('<I', look, 16, flags & ~2)                  # no longer moved by bones
    struct.pack_into('<i', look, 40, 3)                           # its texture set
    metal = bytearray(look)
    struct.pack_into('<I', metal, 20, 0x8001)                     # an ordinary one-sided surface
    struct.pack_into('<i', metal, 40, 6)
    d = 'textures\\MothPriest\\Duskwing\\'
    s = 'textures\\clutter\\common\\silverware'
    n.strings = [b'PinnedDuskwingMoth', b'Moth', b'Pin']
    n.types = ['BSFadeNode', 'BSTriShape', 'BSLightingShaderProperty', 'BSShaderTextureSet']
    n.index = [0, 1, 2, 3, 1, 2, 3]
    n.blocks = [node(0, [1, 4]),
                shape(1, 2, moth()), bytes(look),
                next(b for k, b in zip(kind, n.blocks) if k == 'BSShaderTextureSet'),
                shape(2, 5, pin()), bytes(metal), textures(s + '.dds', s + '_n.dds')]
    n.groups, n.roots = [], [0]
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, 'wb') as f:
        f.write(nifio.write(n))
    print(os.path.relpath(OUT, REPO))


if __name__ == '__main__':
    main()
