"""Duskwing Moth meshes: copies of the vanilla Luna Moth critter and moth wing with
(1) our texture paths and (2) the hind wings moved to their own half of the texture,
so each wing gets its own edge shading. Nothing else in the files changes.
Usage: python make_meshes.py <vanilla folder> <out folder>
The vanilla folder holds crittermothgreen.nif and mothwing01.nif, directly or in subfolders
(as `mpm vanilla` writes them: meshes/critters/moths/..., meshes/clutter/ingredients/...)."""
import sys, os, struct
import nifio

TEX = 'textures\\MothPriest\\Duskwing\\'
def remap(u, v):
    if u < 0:                       # hind wings and tails (the vanilla mesh wraps them to negative u)
        return u + 1.0, 0.5 + v / 2
    return u, v / 2                 # fore wings, body, head, antennae

def patch_vertices(buf, desc, stride, start, count):
    b = bytearray(buf)
    assert nifio.has(desc, 'uv')
    for i in range(count):
        q = start + i * stride + 16          # SSE: 3 floats + bitangent X, then UV (2 halves)
        u, v = struct.unpack_from('<2e', b, q)
        struct.pack_into('<2e', b, q, *remap(u, v))
    return bytes(b)

def set_textures(n, k, paths):
    tb = n.blocks[k]; cnt = struct.unpack_from('<i', tb, 0)[0]
    paths = paths + [''] * (cnt - len(paths))
    n.blocks[k] = struct.pack('<i', cnt) + b''.join(struct.pack('<I', len(x)) + x.encode() for x in paths)

def build(src, dst, backlight):
    n = nifio.read(open(src, 'rb').read())
    types = [n.types[k] for k in n.index]
    for i, t in enumerate(types):
        b = n.blocks[i]
        if t == 'BSTriShape':
            p = nifio.avobject_len(b) + 16
            skin, shader, alpha = struct.unpack_from('<3i', b, p); p += 12
            desc = struct.unpack_from('<Q', b, p)[0]; p += 8
            nt, nv = struct.unpack_from('<HH', b, p); p += 4
            ds = struct.unpack_from('<I', b, p)[0]; p += 4
            if ds:
                n.blocks[i] = patch_vertices(b, desc, (desc & 0xF) * 4, p, nv)
            else:
                part = struct.unpack_from('<3i', n.blocks[skin], 0)[1]
                sp = n.blocks[part]
                npart, dsz, vsz = struct.unpack_from('<3I', sp, 0)
                vd = struct.unpack_from('<Q', sp, 12)[0]
                n.blocks[part] = patch_vertices(sp, vd, vsz, 20, dsz // vsz)
        elif t == 'BSShaderTextureSet':
            d = TEX + 'duskwing.dds'
            set_textures(n, i, [d, TEX + 'duskwing_n.dds'] + ([''] * 5 + [d] if backlight else []))
    data = nifio.write(n)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    open(dst, 'wb').write(data)

def find(folder, name):
    for top, _, files in os.walk(folder):
        for f in files:
            if f.lower() == name:
                return os.path.join(top, f)
    sys.exit(f'{name} is not in {folder} (extract it with mpm vanilla)')

if __name__ == '__main__':
    van, out = sys.argv[1], sys.argv[2]
    build(find(van, 'crittermothgreen.nif'), os.path.join(out, 'meshes', 'MothPriest', 'Duskwing', 'CritterMothDuskwing.nif'), True)
    build(find(van, 'mothwing01.nif'), os.path.join(out, 'meshes', 'MothPriest', 'Duskwing', 'MothWingDuskwing.nif'), False)
    print('ok')
