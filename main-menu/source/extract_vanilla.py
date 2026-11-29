r"""Extract the vanilla logo meshes and textures the main menu build starts from.

Usage: python extract_vanilla.py "<Skyrim Special Edition>\Data" <out folder>
The extracted files are Bethesda's: keep them out of the repo (see .gitignore).
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from bsapkg import bsa

WANT = {
    "Skyrim - Meshes1.bsa": ["meshes\\interface\\logo\\logo.nif",
                             "meshes\\interface\\logo\\logo01ae.nif",
                             "meshes\\interface\\logo\\logo01ae_animated.nif",
                             "meshes\\loadscreenart\\loadscreenlogo.nif"],
    "Skyrim - Textures5.bsa": ["textures\\interface\\objects\\logo02_d.dds",
                               "textures\\interface\\objects\\logo02_n.dds",
                               "textures\\interface\\objects\\logo01ae_d.dds"],
}

data_dir, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)
for arc, files in WANT.items():
    p = os.path.join(data_dir, arc)
    idx = {e.path.lower(): e for e in bsa.read_index(p)}
    for f in files:
        e = idx.get(f)
        if not e:
            print("missing", f)
            continue
        data = bsa.read_file(p, e)
        open(os.path.join(out, os.path.basename(f)), "wb").write(data)
        print(f, len(data))
