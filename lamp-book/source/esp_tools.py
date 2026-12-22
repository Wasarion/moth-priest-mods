"""Small fixes for a Skyrim SE plugin after a Creation Kit save.

The Creation Kit gives new references FormIDs outside the light plugin
range, can touch vanilla references by accident, and saves cells with
nothing in them. This script fixes those three things and can set a
reference's position and rotation (for example one read in game).

    python esp_tools.py dump   plugin.esp
    python esp_tools.py clean  plugin.esp out.esp [--drop 001067F5 020048DD]
    python esp_tools.py setpos plugin.esp out.esp 03000802 x y z rx ry rz
    python esp_tools.py settext plugin.esp out.esp 03000800 DESC book.txt

clean: removes the listed records (full FormIDs as they appear in the
file), removes cells whose reference group is empty, renumbers this
plugin's own records above 0xFFF into the free light-plugin range, and
fixes the record count and next object ID in the header.
setpos: rotation in radians, as the game and xEdit store it.
settext: replaces a text subrecord (for example a book's DESC) with a file's text.

MIT license. Written by Claude (Anthropic) for SilentSilo45.
"""
import struct
import sys
import zlib


def parse(d, a, b):
    items = []
    i = a
    while i < b:
        size = struct.unpack('<I', d[i + 4:i + 8])[0]
        if d[i:i + 4] == b'GRUP':
            items.append({'grup': d[i:i + 24], 'children': parse(d, i + 24, i + size)})
            i += size
        else:
            items.append({'rec': bytearray(d[i:i + 24 + size])})
            i += 24 + size
    return items


def fid(item):
    return struct.unpack('<I', item['rec'][12:16])[0]


def set_fid(item, value):
    item['rec'][12:16] = struct.pack('<I', value)


def serialize(items):
    out = b''
    for it in items:
        if 'rec' in it:
            out += bytes(it['rec'])
        else:
            body = serialize(it['children'])
            head = bytearray(it['grup'])
            head[4:8] = struct.pack('<I', 24 + len(body))
            out += bytes(head) + body
    return out


def records(items):
    for it in items:
        if 'rec' in it:
            yield it
        else:
            yield from records(it['children'])


def subrecords(rec):
    i = 24
    while i < len(rec):
        length = struct.unpack('<H', rec[i + 4:i + 6])[0]
        yield bytes(rec[i:i + 4]), i + 6, length
        i += 6 + length


def load(path):
    d = open(path, 'rb').read()
    head_size = struct.unpack('<I', d[4:8])[0]
    header = bytearray(d[:24 + head_size])
    masters = [bytes(header[o:o + n]).rstrip(b'\0').decode()
               for sig, o, n in subrecords(header) if sig == b'MAST']
    return header, parse(d, 24 + head_size, len(d)), masters


def count_groups(items):
    return sum(1 + count_groups(it['children']) for it in items if 'grup' in it)


def save(path, header, items):
    count = sum(1 for _ in records(items)) + count_groups(items)    # the header counts the groups too
    own = [fid(r) & 0xFFFFFF for r in records(items)]
    next_id = max([0x800] + [f + 1 for f in own if f <= 0xFFF])
    for sig, o, n in subrecords(header):
        if sig == b'HEDR':
            version = struct.unpack('<f', header[o:o + 4])[0]
            header[o:o + 12] = struct.pack('<fII', version, count, next_id)
    open(path, 'wb').write(bytes(header) + serialize(items))
    print(f'wrote {path}: {count} records and groups, next object id {next_id:#x}')


def drop(items, formids):
    out = []
    for it in items:
        if 'rec' in it and fid(it) in formids:
            continue
        if 'grup' in it:
            it['children'] = drop(it['children'], formids)
        out.append(it)
    return out


def prune(items):
    """Remove empty groups and CELL records whose child group ended up empty."""
    for it in items:
        if 'grup' in it:
            it['children'] = prune(it['children'])
    out = []
    k = 0
    while k < len(items):
        it = items[k]
        nxt = items[k + 1] if k + 1 < len(items) else None
        if 'rec' in it and it['rec'][:4] == b'CELL' and nxt and 'grup' in nxt \
                and not any(True for _ in records(nxt['children'])):
            k += 2
            continue
        if 'grup' in it and not any(True for _ in records(it['children'])):
            k += 1
            continue
        out.append(it)
        k += 1
    return out


def renumber(items, own_index):
    own = [r for r in records(items) if fid(r) >> 24 == own_index]
    used = {fid(r) & 0xFFFFFF for r in own}
    free = (i for i in range(0x800, 0x1000) if i not in used)
    for r in own:
        if fid(r) & 0xFFFFFF > 0xFFF:
            new = (own_index << 24) | next(free)
            print(f'renumber {fid(r):08X} -> {new:08X}')
            set_fid(r, new)


def dump(items, depth=0):
    for it in items:
        if 'rec' in it:
            r = it['rec']
            if struct.unpack('<I', r[8:12])[0] & 0x40000:  # compressed record
                r = r[:24] + zlib.decompress(bytes(r[28:]))
            names = [bytes(r[o:o + n]).rstrip(b'\0').decode('ascii', 'replace')
                     for sig, o, n in subrecords(r) if sig == b'EDID']
            extra = ''
            for sig, o, n in subrecords(r):
                if sig == b'DATA' and r[:4] in (b'REFR', b'ACHR'):
                    extra = ' pos=(%.1f, %.1f, %.1f) rot=(%.2f, %.2f, %.2f)' % struct.unpack('<6f', r[o:o + 24])
            print('  ' * depth + f'{bytes(r[:4]).decode()} {fid(it):08X} {" ".join(names)}{extra}')
        else:
            dump(it['children'], depth + 1)


def main(argv):
    cmd = argv[1]
    header, items, masters = load(argv[2])
    if cmd == 'dump':
        print('masters:', ', '.join(masters))
        dump(items)
    elif cmd == 'clean':
        ids = {int(x, 16) for x in argv[argv.index('--drop') + 1:]} if '--drop' in argv else set()
        items = prune(drop(items, ids))
        renumber(items, len(masters))
        save(argv[3], header, items)
    elif cmd == 'setpos':
        target = int(argv[4], 16)
        values = [float(v) for v in argv[5:11]]
        for r in records(items):
            if fid(r) == target:
                for sig, o, n in subrecords(r['rec']):
                    if sig == b'DATA':
                        r['rec'][o:o + 24] = struct.pack('<6f', *values)
        save(argv[3], header, items)
    elif cmd == 'settext':
        target, sig = int(argv[4], 16), argv[5].encode()
        text = open(argv[6], 'rb').read().replace(b'\r\n', b'\n') + b'\0'
        for r in records(items):
            if fid(r) == target:
                rec = r['rec']
                for s, o, n in subrecords(rec):
                    if s == sig:
                        rec[o - 2:o + n] = struct.pack('<H', len(text)) + text
                        break
                rec[4:8] = struct.pack('<I', len(rec) - 24)
        save(argv[3], header, items)
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main(sys.argv)
