"""Small Skyrim SE plugin reader/writer helpers for the Duskwing Moth build.
Format: https://en.uesp.net/wiki/Skyrim_Mod:Mod_File_Format"""
import struct, zlib

# ---------- reading a master ----------
def walk(data, start, end, path=()):
    """Yield ('rec', sig, fid, flags, raw_bytes, path) for records; path = tuple of (gtype, label) groups."""
    i = start
    while i + 24 <= end:
        sig = data[i:i + 4]; size = struct.unpack_from('<I', data, i + 4)[0]
        if sig == b'GRUP':
            label = data[i + 8:i + 12]; gtype = struct.unpack_from('<i', data, i + 12)[0]
            yield from walk(data, i + 24, i + size, path + ((gtype, label),))
            i += size
        else:
            flags, fid = struct.unpack_from('<II', data, i + 8)
            yield sig.decode('latin1'), fid, flags, data[i:i + 24 + size], path
            i += 24 + size

def body(raw):
    flags = struct.unpack_from('<I', raw, 8)[0]
    b = raw[24:]
    return zlib.decompress(b[4:]) if flags & 0x40000 else b

def subs(b):
    p, big, out = 0, None, []
    while p + 6 <= len(b):
        t = b[p:p + 4].decode('latin1'); n = struct.unpack_from('<H', b, p + 4)[0]; p += 6
        if t == 'XXXX':
            big = struct.unpack_from('<I', b, p)[0]; p += n; continue
        if big is not None: n, big = big, None
        out.append((t, b[p:p + n])); p += n
    return out

class Master:
    def __init__(self, path):
        self.data = open(path, 'rb').read()
        hsize = struct.unpack_from('<I', self.data, 4)[0]
        self.start = 24 + hsize

    def find(self, wanted, types=None):
        """Return {fid: (sig, raw, path)} for the wanted FormIDs."""
        found = {}
        for sig, fid, flags, raw, path in walk(self.data, self.start, len(self.data)):
            if fid in wanted and (types is None or sig in types):
                found[fid] = (sig, raw, path)
                if len(found) == len(wanted): break
        return found

    def land_of(self, cell_fid):
        """The LAND record in a cell's children, or None."""
        for sig, fid, flags, raw, path in walk(self.data, self.start, len(self.data)):
            if sig == 'LAND' and any(g in (6, 9) and struct.unpack('<I', l)[0] == cell_fid for g, l in path):
                return raw
        return None

    def exterior_cell(self, world, gx, gy):
        """The CELL record of world `world` at grid (gx, gy)."""
        for sig, fid, flags, raw, path in walk(self.data, self.start, len(self.data)):
            if sig != 'CELL' or not path or path[0][1] != b'WRLD': continue
            if not any(g == 1 and struct.unpack('<I', l)[0] == world for g, l in path): continue
            if not any(g == 4 for g, l in path): continue           # not the world's persistent cell
            for t, v in subs(body(raw)):
                if t == 'XCLC' and struct.unpack_from('<ii', v) == (gx, gy):
                    return fid, raw
        raise KeyError(f'no cell {gx},{gy} in world {world:08X}')

def read_strings(path):
    """A .STRINGS file (zero-terminated strings): {id: bytes incl. the zero}."""
    d = open(path, 'rb').read()
    count, size = struct.unpack_from('<II', d, 0)
    base = 8 + 8 * count; out = {}
    for k in range(count):
        sid, off = struct.unpack_from('<II', d, 8 + 8 * k)
        e = d.index(b'\0', base + off)
        out[sid] = d[base + off:e + 1]          # raw bytes with the terminating zero, as the game reads them
    return out

def copy_record(raw, strings, drop=()):
    """Rewrite a master's record for a plain (not localized) plugin: FULL as text, uncompressed,
    without the subrecords in `drop`."""
    sig = raw[:4].decode(); flags, fid = struct.unpack_from('<II', raw, 8)
    out = []
    for t, v in subs(body(raw)):
        if t in drop: continue
        if t == 'FULL' and len(v) == 4:
            v = strings[struct.unpack('<I', v)[0]]
        out.append((t, v))
    return record(sig, fid, out, flags=flags & ~0x40000)

def land_heights(land_raw):
    """33 x 33 terrain heights (game units) of a LAND record, rows going north (+y), columns east (+x)."""
    for t, v in subs(body(land_raw)):
        if t == 'VHGT':
            off = struct.unpack_from('<f', v, 0)[0]
            d = struct.unpack_from('<1089b', v, 4)
            hs, row = [], off
            for r in range(33):
                row += d[r * 33]; h = row; line = [h * 8]
                for c in range(1, 33):
                    h += d[r * 33 + c]; line.append(h * 8)
                hs.append(line)
            return hs
    return None

def terrain_z(hs, gx, gy, x, y):
    """Terrain height at (x, y) inside cell (gx, gy), bilinear between the 128-unit grid points."""
    fx = (x - gx * 4096) / 128.0; fy = (y - gy * 4096) / 128.0
    c0, r0 = min(int(fx), 31), min(int(fy), 31); tx, ty = fx - c0, fy - r0
    a = hs[r0][c0] * (1 - tx) + hs[r0][c0 + 1] * tx
    b = hs[r0 + 1][c0] * (1 - tx) + hs[r0 + 1][c0 + 1] * tx
    return a * (1 - ty) + b * ty

# ---------- writing ----------
def sub(t, data):
    if isinstance(data, str): data = data.encode('cp1252') + b'\0'
    if len(data) > 0xFFFF:
        return b'XXXX' + struct.pack('<HI', 4, len(data)) + t.encode() + struct.pack('<H', 0) + data
    return t.encode() + struct.pack('<H', len(data)) + data

def record(sig, fid, subrecords, flags=0):
    b = b''.join(sub(t, d) for t, d in subrecords)
    return sig.encode() + struct.pack('<IIIIHH', len(b), flags, fid, 0, 44, 0) + b

def group(label, gtype, content):
    if isinstance(label, int): label = struct.pack('<I', label & 0xFFFFFFFF)
    return b'GRUP' + struct.pack('<I', 24 + len(content)) + label + struct.pack('<iHHI', gtype, 0, 0, 0) + content

def tes4(masters, light=True, author='SilentSilo45', desc=''):
    subrecs = [('HEDR', struct.pack('<fiI', 1.71, 0, 0x800)), ('CNAM', author)]
    if desc: subrecs.append(('SNAM', desc))
    for m in masters:
        subrecs += [('MAST', m), ('DATA', b'\0' * 8)]
    return record('TES4', 0, subrecs, flags=0x200 if light else 0)

def set_count(plugin_bytes, n):
    """Write the number of records + groups into HEDR."""
    b = bytearray(plugin_bytes)
    i = b.index(b'HEDR') + 6
    struct.pack_into('<i', b, i + 4, n)
    return bytes(b)

def set_next_id(plugin_bytes, next_id):
    """Write the next object ID into HEDR: the ID the Creation Kit gives the next new record.
    It must come after our newest record (the CK writes the highest + 1 itself)."""
    b = bytearray(plugin_bytes)
    i = b.index(b'HEDR') + 6
    struct.pack_into('<I', b, i + 8, next_id)
    return bytes(b)

# ---------- VMAD (script data) ----------
def _ws(s): s = s.encode('cp1252'); return struct.pack('<H', len(s)) + s

def vmad_read(v):
    p = 0
    def u16():
        nonlocal p; x = struct.unpack_from('<H', v, p)[0]; p += 2; return x
    def ws():
        nonlocal p; n = u16(); x = v[p:p + n].decode('cp1252'); p += n; return x
    ver, objf, n = u16(), u16(), u16()
    def val(t):
        nonlocal p
        if t == 1:
            if objf == 2:
                p += 2; f = struct.unpack_from('<I', v, p + 2)[0]; p += 6
            else:
                f = struct.unpack_from('<I', v, p)[0]; p += 8
            return f
        if t == 2: return ws()
        if t == 3: x = struct.unpack_from('<i', v, p)[0]; p += 4; return x
        if t == 4: x = struct.unpack_from('<f', v, p)[0]; p += 4; return x
        if t == 5: x = bool(v[p]); p += 1; return x
        c = struct.unpack_from('<I', v, p)[0]; p += 4
        return [val(t - 10) for _ in range(c)]
    scripts = []
    for _ in range(n):
        name = ws(); st = v[p]; p += 1; pc = u16(); props = []
        for _ in range(pc):
            pn = ws(); t = v[p]; ps = v[p + 1]; p += 2
            props.append([pn, t, ps, val(t)])
        scripts.append([name, st, props])
    assert ver in (4, 5) and objf in (1, 2)
    return scripts, v[p:]          # the rest (fragments) is kept as is

def vmad_write(scripts, rest=b''):
    out = struct.pack('<HHH', 5, 2, len(scripts))
    def val(t, x):
        if t == 1: return struct.pack('<hhI', 0, -1, x)
        if t == 2: return _ws(x)
        if t == 3: return struct.pack('<i', x)
        if t == 4: return struct.pack('<f', x)
        if t == 5: return bytes([1 if x else 0])
        return struct.pack('<I', len(x)) + b''.join(val(t - 10, y) for y in x)
    for name, st, props in scripts:
        out += _ws(name) + bytes([st]) + struct.pack('<H', len(props))
        for pn, t, ps, x in props:
            out += _ws(pn) + bytes([t, ps]) + val(t, x)
    return out + rest

def vmad_set(scripts, name, value, add_type=None):
    """Set a script property; with add_type (1 object, 2 string, 3 int, 4 float, 5 bool) add it when missing."""
    for s in scripts:
        for p in s[2]:
            if p[0].lower() == name.lower():
                p[3] = value; return
    if add_type is None:
        raise KeyError(name)
    scripts[0][2].append([name, add_type, 1, value])
