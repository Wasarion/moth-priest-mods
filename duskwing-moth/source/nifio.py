"""Tiny Skyrim SE NIF container reader/writer: keeps every block as raw bytes so a file can be
written back unchanged, and decodes/encodes BSTriShape vertex data (BS version 100)."""
import struct
from dataclasses import dataclass, field

@dataclass
class Nif:
    head: bytes            # magic line + version fields up to (excluding) the export strings
    export: list           # three export strings (bytes)
    types: list            # block type names
    index: list            # type index per block
    blocks: list           # raw bytes per block
    strings: list          # string table (bytes)
    max_len: int
    groups: list
    roots: list

def sized(b, p):
    n = struct.unpack_from("<I", b, p)[0]; return b[p + 4:p + 4 + n], p + 4 + n

def read(data: bytes) -> Nif:
    nl = data.index(b"\n") + 1
    p = nl + 4 + 1 + 4 + 4 + 4          # version, endian, user version, num blocks, bs version
    count = struct.unpack_from("<I", data, nl + 9)[0]
    head = data[:p]
    export = []
    for _ in range(3):
        n = data[p]; export.append(data[p + 1:p + 1 + n]); p += 1 + n
    nt = struct.unpack_from("<H", data, p)[0]; p += 2
    types = []
    for _ in range(nt):
        s, p = sized(data, p); types.append(s.decode())
    index = list(struct.unpack_from(f"<{count}H", data, p)); p += 2 * count
    sizes = struct.unpack_from(f"<{count}I", data, p); p += 4 * count
    ns, max_len = struct.unpack_from("<II", data, p); p += 8
    strings = []
    for _ in range(ns):
        s, p = sized(data, p); strings.append(s)
    ng = struct.unpack_from("<I", data, p)[0]; p += 4
    groups = list(struct.unpack_from(f"<{ng}I", data, p)); p += 4 * ng
    blocks = []
    for sz in sizes:
        blocks.append(data[p:p + sz]); p += sz
    nr = struct.unpack_from("<I", data, p)[0]; p += 4
    roots = list(struct.unpack_from(f"<{nr}i", data, p)); p += 4 * nr
    assert p == len(data), (p, len(data))
    return Nif(head, export, types, index, blocks, strings, max_len, groups, roots)

def write(n: Nif) -> bytes:
    out = bytearray(n.head[:-4 - 4 - 4 - 4])                       # up to num blocks
    # rebuild version fields: keep version/endian/user version, set block count, bs version
    out = bytearray(n.head)
    nl = out.index(b"\n") + 1
    struct.pack_into("<I", out, nl + 9, len(n.blocks))
    for s in n.export:
        out += bytes([len(s)]) + s
    out += struct.pack("<H", len(n.types))
    for t in n.types:
        out += struct.pack("<I", len(t)) + t.encode()
    out += struct.pack(f"<{len(n.index)}H", *n.index)
    out += struct.pack(f"<{len(n.blocks)}I", *[len(b) for b in n.blocks])
    out += struct.pack("<II", len(n.strings), max([len(s) for s in n.strings] + [0]))
    for s in n.strings:
        out += struct.pack("<I", len(s)) + s
    out += struct.pack("<I", len(n.groups)) + struct.pack(f"<{len(n.groups)}I", *n.groups)
    for b in n.blocks:
        out += b
    out += struct.pack("<I", len(n.roots)) + struct.pack(f"<{len(n.roots)}i", *n.roots)
    return bytes(out)

# ---- BSTriShape (SSE) ----
VF = {"vertex": 0, "uv": 1, "uv2": 2, "normal": 3, "tangent": 4, "colors": 5, "skinned": 6, "land": 7, "eye": 8, "fullprec": 10}

@dataclass
class TriShape:
    pre: bytes        # NiAVObject part (name .. collision)
    center: tuple
    radius: float
    skin: int
    shader: int
    alpha: int
    desc: int
    verts: list = field(default_factory=list)   # dicts
    tris: list = field(default_factory=list)

def avobject_len(b):
    p = 4                                         # name
    ne = struct.unpack_from("<I", b, p)[0]; p += 4 + 4 * ne
    p += 4                                        # controller
    p += 4                                        # flags (u32 for bsver > 26)
    p += 12 + 36 + 4                              # translation, rotation, scale
    p += 4                                        # collision
    return p

def has(desc, k):
    return (desc >> 44) >> VF[k] & 1

def read_trishape(b: bytes) -> TriShape:
    p = avobject_len(b)
    pre = b[:p]
    cx, cy, cz, r = struct.unpack_from("<4f", b, p); p += 16
    skin, shader, alpha = struct.unpack_from("<3i", b, p); p += 12
    desc = struct.unpack_from("<Q", b, p)[0]; p += 8
    nt, nv = struct.unpack_from("<HH", b, p); p += 4
    dsize = struct.unpack_from("<I", b, p)[0]; p += 4
    ts = TriShape(pre, (cx, cy, cz), r, skin, shader, alpha, desc)
    stride = (desc & 0xF) * 4
    for i in range(nv):
        q = p + i * stride; v = {}
        x, y, z, w = struct.unpack_from("<3f4s", b, q); q += 16; v["pos"] = (x, y, z); v["w"] = w
        if has(desc, "uv"):
            v["uv"] = struct.unpack_from("<2e", b, q); q += 4
        if has(desc, "normal"):
            v["n"] = b[q:q + 4]; q += 4
        if has(desc, "tangent"):
            v["t"] = b[q:q + 4]; q += 4
        if has(desc, "colors"):
            v["c"] = b[q:q + 4]; q += 4
        ts.verts.append(v)
    p += nv * stride
    for i in range(nt):
        ts.tris.append(struct.unpack_from("<3H", b, p)); p += 6
    psize = struct.unpack_from("<I", b, p)[0]; p += 4
    assert psize == 0 and p == len(b), (psize, p, len(b))
    assert dsize == nv * stride + nt * 6, (dsize, nv, stride, nt)
    return ts

def nb(x):  # float -1..1 -> byte
    return max(0, min(255, int(round((x + 1) * 127.5))))

def write_trishape(ts: TriShape, pos, uv, nrm, tan, btan, col=None) -> bytes:
    """pos/uv/nrm/tan/btan: lists of tuples; triangles in ts.tris."""
    desc = ts.desc
    stride = (desc & 0xF) * 4
    out = bytearray(ts.pre)
    import math
    xs = [p[0] for p in pos]; ys = [p[1] for p in pos]; zs = [p[2] for p in pos]
    c = ((min(xs) + max(xs)) / 2, (min(ys) + max(ys)) / 2, (min(zs) + max(zs)) / 2)
    r = max(math.dist(c, p) for p in pos)
    out += struct.pack("<4f", *c, r) + struct.pack("<3i", ts.skin, ts.shader, ts.alpha) + struct.pack("<Q", desc)
    nv, nt = len(pos), len(ts.tris)
    assert nv < 65536 and nt < 65536
    out += struct.pack("<HHI", nt, nv, nv * stride + nt * 6)
    for i in range(nv):
        v = bytearray()
        bx = btan[i][0] if has(desc, "tangent") else None
        v += struct.pack("<3f", *pos[i]) + (struct.pack("<f", bx) if bx is not None else b"\0\0\0\0")
        if has(desc, "uv"):
            v += struct.pack("<2e", *uv[i])
        if has(desc, "normal"):
            n = nrm[i]; v += bytes([nb(n[0]), nb(n[1]), nb(n[2]), nb(btan[i][1])])
        if has(desc, "tangent"):
            t = tan[i]; v += bytes([nb(t[0]), nb(t[1]), nb(t[2]), nb(btan[i][2])])
        if has(desc, "colors"):
            v += bytes(col[i]) if col else b"\xff\xff\xff\xff"
        assert len(v) == stride, (len(v), stride)
        out += v
    for t in ts.tris:
        out += struct.pack("<3H", *t)
    out += struct.pack("<I", 0)
    return bytes(out)
