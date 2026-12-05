"""Turn Sha'veni's ink moth drawing into the book picture.

Reads pictures/ink-moth-take3.jpg (made with an AI image model from our modern moth, drawn as a
young Khajiit would with a quill), turns the paper see-through, keeps the ink as dark sepia,
makes the lines a little bolder so they survive at book size, and writes
pictures/shaveni_moth.png (512 x 256, RGBA). The source is kept as a JPEG, so a rebuild differs from the shipped PNG by a few colour levels.

Give another path to write it there instead: python make_moth.py <png> (mod.json's recipe does).
Copy it to mod/textures/MothPriest/Book/shaveni_moth.png. Book pictures must stay real PNG files:
the game's book page loads PNG directly (the vanilla book pictures are PNGs too) and shows a
rainbow "img:" box for a DDS. The book text points to it as img://Textures/MothPriest/Book/shaveni_moth.png.
"""
import os
import sys
import numpy as np
from PIL import Image, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
src = os.path.join(HERE, 'pictures', 'ink-moth-take3.jpg')
a = np.asarray(Image.open(src).convert('L')).astype(float)
paper, ink = np.percentile(a, 60), np.percentile(a, 0.5)
alpha = np.clip((paper - 8 - a) / (paper - 8 - ink), 0, 1) ** 0.8
x0, x1, y0, y1 = 130, 1946, 452, 1741  # the moth and its ink blots
A = Image.fromarray((alpha[y0:y1, x0:x1] * 255).astype('uint8'))
A = A.filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.GaussianBlur(1))
W, H = 512, 256
s = min(W / A.width, H / A.height) * 0.96
A = A.resize((int(A.width * s), int(A.height * s)), Image.LANCZOS)
mask = Image.new('L', (W, H), 0)
mask.paste(A, ((W - A.width) // 2, (H - A.height) // 2))
out = Image.new('RGBA', (W, H), (38, 26, 18, 0))
out.putalpha(mask)
target = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'pictures', 'shaveni_moth.png')
os.makedirs(os.path.dirname(os.path.abspath(target)), exist_ok=True)
out.save(target)
print('wrote', target)
