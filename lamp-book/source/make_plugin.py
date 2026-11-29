"""Write the first version of the book plugin: one BOOK record, light (ESL) flagged, master Skyrim.esm.

Usage: python make_plugin.py <out folder>
The three placed copies are added afterwards in the Creation Kit, which saves into the same plugin
(and adds Dawnguard.esm as a master for the Ancestor Glade copy). After that, the plugin in mod/ is the
Creation Kit's file, not this script's.

The record copies a vanilla journal's look (Clutter\\Books\\JournalLowPoly01.nif, bounds, inventory art and
the VendorItemBook keyword), as on Skyrim.esm's TG03HamelynsJournal, because Sha'veni wrote the book by hand.
"""
import os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
PLUGIN = 'Moth Priest - What the Lamp Saw.esp'
EDID = 'MPM_BookWhatTheLampSaw'
TITLE = 'What the Lamp Saw'
FORMID = 0x01000800                      # first light-plugin object ID, master index 1 (after Skyrim.esm)
FORM_VERSION = 44                       # Skyrim SE


def sub(sig, data):
    assert len(data) < 0x10000
    return sig.encode() + struct.pack('<H', len(data)) + data


def zstr(s):
    return s.encode('cp1252') + b'\0'


def record(sig, flags, formid, body):
    return sig.encode() + struct.pack('<IIIIHH', len(body), flags, formid, 0, FORM_VERSION, 0) + body


def group(label, payload):
    return b'GRUP' + struct.pack('<I', 24 + len(payload)) + label.encode() + struct.pack('<IIHH', 0, 0, 0, 0) + payload


def main(out):
    text = open(os.path.join(HERE, 'book.txt'), encoding='utf-8').read().rstrip('\n')
    text = text.replace('’', "'").replace('“', '"').replace('”', '"').replace('\r\n', '\n')
    body = b''.join([
        sub('EDID', zstr(EDID)),
        sub('OBND', bytes.fromhex('fafff7ff0000060008000100')),
        sub('FULL', zstr(TITLE)),
        sub('MODL', zstr('Clutter\\Books\\JournalLowPoly01.nif')),
        sub('MODT', bytes.fromhex('02000000080000000000000083e805a264647300b5139f09030e562964647300b5139f09a83708c1'
                                  '64647300262c333b9ac3d74964647300b5139f09cd6472c964647300b5139f09f4c8a2a364647300'
                                  'b5139f093338cb5c64647300b5139f09a18c404b64647300b5139f09')),
        sub('DESC', zstr(text)),
        sub('KSIZ', struct.pack('<I', 1)),
        sub('KWDA', struct.pack('<I', 0x000937A2)),                        # VendorItemBook (Skyrim.esm)
        sub('DATA', struct.pack('<BBHIIf', 0, 0, 0, 0xFFFFFFFF, 50, 1.0)), # normal book, teaches nothing, value 50
        sub('INAM', struct.pack('<I', 0x000B7E3D)),                        # inventory art of the vanilla journals
        sub('CNAM', zstr('')),
    ])
    book = record('BOOK', 0, FORMID, body)
    tes4 = b''.join([
        sub('HEDR', struct.pack('<fII', 1.71, 1, 0x801)),
        sub('CNAM', zstr('SilentSilo45')),
        sub('SNAM', zstr('Moth Priest - What the Lamp Saw. A book by Sha\'veni of the Third Lamp.')),
        sub('MAST', zstr('Skyrim.esm')),
        sub('DATA', struct.pack('<Q', 0)),
    ])
    data = record('TES4', 0x200, 0, tes4) + group('BOOK', book)   # 0x200 = light plugin (ESL flag)
    os.makedirs(out, exist_ok=True)
    open(os.path.join(out, PLUGIN), 'wb').write(data)
    print(PLUGIN, len(data), 'bytes; book text', len(text), 'characters')


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'out'))
