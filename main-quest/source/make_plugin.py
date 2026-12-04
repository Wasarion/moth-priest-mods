"""Write the empty starting plugin for the main quest: a header only, light (ESL) flagged, master Skyrim.esm.

Usage: python make_plugin.py <out folder>
Open it in the Creation Kit as the active file and build from there; the Creation Kit adds the other
masters (Update, Dawnguard, the lamp book, the Duskwing Moths) by itself when we use their records.
After the first Creation Kit save, the plugin in mod/ is the Creation Kit's file, not this script's.
"""
import os, struct, sys

PLUGIN = 'Moth Priest - Main Quest.esp'          # working name: choose the real one before the first release
FORM_VERSION = 44                                # Skyrim SE


def sub(sig, data):
    return sig.encode() + struct.pack('<H', len(data)) + data


def zstr(s):
    return s.encode('cp1252') + b'\0'


def main(out):
    tes4 = b''.join([
        sub('HEDR', struct.pack('<fII', 1.71, 0, 0x800)),   # version, no records yet, next object ID 0x800
        sub('CNAM', zstr('SilentSilo45')),
        sub('SNAM', zstr('Moth Priest - the Dusk Wing main quest (work in progress).')),
        sub('MAST', zstr('Skyrim.esm')),
        sub('DATA', struct.pack('<Q', 0)),
    ])
    data = b'TES4' + struct.pack('<IIIIHH', len(tes4), 0x200, 0, 0, FORM_VERSION, 0) + tes4   # 0x200 = light
    os.makedirs(out, exist_ok=True)
    open(os.path.join(out, PLUGIN), 'wb').write(data)
    print(PLUGIN, len(data), 'bytes')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), 'out'))
