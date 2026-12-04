"""Builds "Moth Priest - Duskwing Moth.esp" (light plugin) from vanilla records as templates.
Usage: python make_plugin.py <game Data folder> <strings folder> <spawns.json> <out .esp>
  <strings folder>: skyrim_english.strings, update_english.strings and dawnguard_english.strings (python mpm.py vanilla "strings/*_english.strings" --out ...)

Records (all new ones in the light range 0x800-0xFFF):
  0x800 MGEF  MPM_DuskDreams              Dusk Dreams: a dream visual + whispers (script effect)
  0x801 INGR  MPM_DuskwingMothWing        Duskwing Moth Wing: Dusk Dreams, Invisibility, Fortify Illusion, Fear
  0x802 ACTI  MPM_CritterMothDuskwing     the moth (vanilla critterMoth script, Luna Moth as template)
  0x803 FLST  MPM_critterDuskwingTypes    what the spawner spawns
  0x804 ACTI  MPM_critterSpawnDuskwing    night spawner (vanilla critterspawn script), 20:00-05:00, 4 moths, in any weather
  0x810+ REFR spawners and their landing markers, placed in the cells listed in spawns.json
Cells are overridden only to hold our spawners (the CELL record is copied unchanged from its master)."""
import sys, os, json, struct
import espw

MASTERS = ['Skyrim.esm', 'Update.esm', 'Dawnguard.esm']   # Dawnguard: the Ancestor Glade
OWN = 0x03000000
MGEF, INGR, ACTI, FLST, SPWN, REF0 = (OWN | x for x in (0x800, 0x801, 0x802, 0x803, 0x804, 0x810))

# vanilla forms we use
LUNA_ACTI, LUNA_WING, SPAWN_TPL, FORTIFY_ILL = 0x2221E, 0x727DF, 0xD96C2, 0x3EB27
INVISIBILITY, FEAR = 0x3EB3D, 0x73F20
LANDING = 0x22201                # CritterLandingMarker_Small (in the moths' plant list)
DREAM_IMAD = 0xE3CBC            # dunSleepingTreeCampISMD (the Sleeping Tree sap)
WHISPERS = 0x21705              # QSTWordWallWhisper2DLPSD
KW_BENEFICIAL = 0xF8A4E         # MagicAlchBeneficial

def main(data_dir, strings_dir, spawns_path, out_path):
    strings = {m: espw.read_strings(os.path.join(strings_dir, m[:-4].lower() + '_english.strings')) for m in MASTERS}
    sky = espw.Master(os.path.join(data_dir, 'Skyrim.esm'))
    tpl = sky.find({LUNA_ACTI, LUNA_WING, SPAWN_TPL, FORTIFY_ILL})
    subs = {fid: espw.subs(espw.body(raw)) for fid, (sig, raw, path) in tpl.items()}
    def first(fid, t): return next(v for s, v in subs[fid] if s == t)

    # MGEF: Dusk Dreams (copied from Fortify Illusion, made a no-magnitude script effect)
    d = bytearray(first(FORTIFY_ILL, 'DATA'))
    struct.pack_into('<I', d, 0x00, 0x2 | 0x400 | 0x800 | 0x400000)   # Recover, No Magnitude, No Area, Power Affects Duration
    struct.pack_into('<f', d, 0x04, 2.0)       # base cost
    struct.pack_into('<I', d, 0x08, 0)         # related form
    struct.pack_into('<i', d, 0x0C, -1)        # skill
    struct.pack_into('<I', d, 0x40, 1)         # archetype: Script
    struct.pack_into('<i', d, 0x44, -1)        # actor value
    struct.pack_into('<i', d, 0x58, -1)        # second actor value
    struct.pack_into('<I', d, 0x84, DREAM_IMAD)
    vm = espw.vmad_write([['MPM_DuskDreamsEffect', 0, [['Whispers', 1, 1, WHISPERS]]]])
    mgef = espw.record('MGEF', MGEF, [
        ('EDID', 'MPM_DuskDreams'), ('VMAD', vm), ('FULL', 'Dusk Dreams'),
        ('MDOB', first(FORTIFY_ILL, 'MDOB')),
        ('KSIZ', struct.pack('<I', 1)), ('KWDA', struct.pack('<I', KW_BENEFICIAL)),
        ('DATA', bytes(d)), ('SNDD', first(FORTIFY_ILL, 'SNDD')),
        ('DNAM', 'Dusk visions and faint whispers for <dur> seconds.')])

    # INGR: the wing (Luna Moth Wing as template)
    def efit(mag, area, dur): return struct.pack('<fII', mag, area, dur)
    ingr = espw.record('INGR', INGR, [
        ('EDID', 'MPM_DuskwingMothWing'), ('OBND', first(LUNA_WING, 'OBND')),
        ('FULL', 'Duskwing Moth Wing'),
        ('KSIZ', first(LUNA_WING, 'KSIZ')), ('KWDA', first(LUNA_WING, 'KWDA')),
        ('MODL', 'MothPriest\\Duskwing\\MothWingDuskwing.nif'),
        ('DATA', struct.pack('<If', 10, 0.1)), ('ENIT', first(LUNA_WING, 'ENIT')),
        ('EFID', struct.pack('<I', MGEF)), ('EFIT', efit(0, 0, 10)),
        ('EFID', struct.pack('<I', INVISIBILITY)), ('EFIT', efit(0, 0, 4)),
        ('EFID', struct.pack('<I', FORTIFY_ILL)), ('EFIT', efit(4, 0, 60)),
        ('EFID', struct.pack('<I', FEAR)), ('EFIT', efit(1, 0, 30))])

    # ACTI: the moth
    scripts, rest = espw.vmad_read(first(LUNA_ACTI, 'VMAD'))
    espw.vmad_set(scripts, 'lootable', INGR)
    moth = espw.record('ACTI', ACTI, [
        ('EDID', 'MPM_CritterMothDuskwing'), ('VMAD', espw.vmad_write(scripts, rest)),
        ('OBND', first(LUNA_ACTI, 'OBND')), ('FULL', 'Duskwing Moth'),
        ('MODL', 'MothPriest\\Duskwing\\CritterMothDuskwing.nif'),
        ('PNAM', first(LUNA_ACTI, 'PNAM')), ('RNAM', 'Catch'), ('FNAM', first(LUNA_ACTI, 'FNAM'))])

    flst = espw.record('FLST', FLST, [('EDID', 'MPM_critterDuskwingTypes'), ('LNAM', struct.pack('<I', ACTI))])

    # ACTI: the night spawner
    scripts, rest = espw.vmad_read(first(SPAWN_TPL, 'VMAD'))
    espw.vmad_set(scripts, 'CritterTypes', FLST)
    espw.vmad_set(scripts, 'fStartSpawnTime', 20.0)
    espw.vmad_set(scripts, 'fEndSpawnTime', 5.0)
    espw.vmad_set(scripts, 'iMaxCritterCount', 4)
    espw.vmad_set(scripts, 'bSpawnInPrecipitation', True, add_type=5)   # fly in rain, snow and fog too (Morthal's fog counts as snow)
    spawner = espw.record('ACTI', SPWN, [
        ('EDID', 'MPM_critterSpawnDuskwing'), ('VMAD', espw.vmad_write(scripts, rest)),
        ('OBND', first(SPAWN_TPL, 'OBND')), ('MODL', first(SPAWN_TPL, 'MODL')),
        ('PNAM', first(SPAWN_TPL, 'PNAM')), ('FNAM', first(SPAWN_TPL, 'FNAM'))], flags=0x04800000)

    # spawners in cells
    spawns = json.load(open(spawns_path, encoding='utf-8'))
    masters = {'Skyrim.esm': sky}
    for m in MASTERS[1:]:
        masters[m] = espw.Master(os.path.join(data_dir, m))

    def latest(fid, types):
        """The winning version of a master record among our masters (the last one that has it)."""
        for m in reversed(MASTERS):
            if fid >> 24 > MASTERS.index(m): continue          # a form of a later master
            hit = masters[m].find({fid}, types)
            if hit:
                return espw.copy_record(hit[fid][1], strings[m], drop=('RNAM', 'OFST', 'CLSZ'))
        raise KeyError(f'{fid:08X}')
    land_cache = {}
    def ground(world, x, y):
        """Terrain height and the cell's water height at (x, y), from the winning LAND record."""
        gx, gy = int(x // 4096), int(y // 4096)
        if (world, gx, gy) not in land_cache:
            hs = water = None
            for m in reversed(MASTERS):
                try:
                    cfid, craw = masters[m].exterior_cell(world, gx, gy)
                except KeyError:
                    continue
                if water is None:
                    for t, v in espw.subs(espw.body(craw)):
                        if t == 'XCLW': water = struct.unpack('<f', v)[0]
                land = masters[m].land_of(cfid)
                if land:
                    hs = espw.land_heights(land); break
            land_cache[(world, gx, gy)] = (hs, water, gx, gy)
        hs, water, gx, gy = land_cache[(world, gx, gy)]
        return espw.terrain_z(hs, gx, gy, x, y), water

    def world_water(world):
        for m in reversed(MASTERS):
            if world >> 24 > MASTERS.index(m): continue
            hit = masters[m].find({world}, {'WRLD'})
            if hit:
                for t, v in espw.subs(espw.body(hit[world][1])):
                    if t == 'DNAM': return struct.unpack_from('<ff', v)[1]
        return None

    def auto_landing(s):
        """Landing markers in a ring around an exterior spawner, on the terrain, never under water."""
        import math, random
        a = s['auto_landing']; rnd = random.Random(a.get('seed', 1))
        world = int(s['world'], 16); out = []
        for k in range(a['count']):
            ang = 2 * math.pi * (k + rnd.random() * 0.6) / a['count']
            r = rnd.uniform(a.get('min', 250), a.get('max', 850))
            x, y = s['pos'][0] + r * math.cos(ang), s['pos'][1] + r * math.sin(ang)
            z, water = ground(world, x, y)
            if water is None or water > 1e6:                      # no cell water: the world's default water height
                water = world_water(world)
            if a.get('water_check', True) and water is not None and z < water + 5: continue
            out.append([round(x, 1), round(y, 1), round(z + 12, 1)])
        return out

    interiors, worlds = {}, {}
    fid = REF0
    for s in spawns['spawns']:
        m = masters[s['master']]
        landing = s.get('landing', []) + (auto_landing(s) if 'auto_landing' in s else [])
        print(f"{s['name']}: spawner + {len(landing)} landing markers")
        for base, (x, y, z) in [(SPWN, s['pos'])] + [(LANDING, p) for p in landing]:
            refr = espw.record('REFR', fid, [('NAME', struct.pack('<I', base)), ('DATA', struct.pack('<6f', x, y, z, 0, 0, 0))])
            fid += 1
            if 'world' in s:
                world = int(s['world'], 16)
                gx, gy = int(x // 4096), int(y // 4096)
                wkey = (s['master'], world)
                if wkey not in worlds:
                    worlds[wkey] = {'raw': latest(world, {'WRLD'}), 'cells': {}}
                cells = worlds[wkey]['cells']
                if (gx, gy) not in cells:
                    cfid, craw = m.exterior_cell(world, gx, gy)
                    cells[(gx, gy)] = {'fid': cfid, 'raw': latest(cfid, {'CELL'}), 'refs': []}
                cells[(gx, gy)]['refs'].append(refr)
            else:
                cfid = int(s['cell'], 16)
                if cfid not in interiors:
                    interiors[cfid] = {'raw': latest(cfid, {'CELL'}), 'refs': []}
                interiors[cfid]['refs'].append(refr)

    def cell_block(cfid, raw, refs):
        return raw + espw.group(cfid, 6, espw.group(cfid, 9, b''.join(refs)))

    out = b''
    out += espw.group(b'MGEF', 0, mgef)
    out += espw.group(b'INGR', 0, ingr)
    out += espw.group(b'ACTI', 0, moth + spawner)
    out += espw.group(b'FLST', 0, flst)
    if interiors:
        blocks = {}
        for cfid, c in interiors.items():
            obj = cfid & 0xFFFFFF
            blocks.setdefault(obj % 10, {}).setdefault((obj // 10) % 10, []).append(cell_block(cfid, c['raw'], c['refs']))
        content = b''.join(espw.group(b, 2, b''.join(espw.group(sb, 3, b''.join(cs)) for sb, cs in sorted(sbs.items())))
                           for b, sbs in sorted(blocks.items()))
        out += espw.group(b'CELL', 0, content)
    if worlds:
        content = b''
        for (mname, world), w in worlds.items():
            blocks = {}
            for (gx, gy), c in w['cells'].items():
                blocks.setdefault((gx >> 5, gy >> 5), {}).setdefault((gx >> 3, gy >> 3), []).append(cell_block(c['fid'], c['raw'], c['refs']))
            inner = b''
            for (bx, by), sbs in sorted(blocks.items()):
                sub_g = b''.join(espw.group(struct.pack('<hh', sy, sx), 5, b''.join(cs)) for (sx, sy), cs in sorted(sbs.items()))
                inner += espw.group(struct.pack('<hh', by, bx), 4, sub_g)
            content += w['raw'] + espw.group(world, 1, inner)
        out += espw.group(b'WRLD', 0, content)

    header = espw.tes4(MASTERS, light=True, desc='Moth Priest - Duskwing Moth')
    plugin = header + out
    n = sum(1 for _ in espw.walk(plugin, len(header), len(plugin))) + plugin.count(b'GRUP')   # records + groups
    plugin = espw.set_count(plugin, n)
    plugin = espw.set_next_id(plugin, fid & 0xFFFFFF)   # fid: the first ID after our last reference
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    open(out_path, 'wb').write(plugin)
    print(f'wrote {out_path}: {len(plugin)} bytes, {fid - REF0} placed references')

if __name__ == '__main__':
    main(*sys.argv[1:5])
