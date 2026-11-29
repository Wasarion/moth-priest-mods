"""Make the Nexus page pictures for a Moth Priest family mod, in the family burgundy.

Usage (from the repo root):
  python templates/nexus/make_pictures.py <mod folder> "<Subtitle for the header>" "<Tagline>" "<Heading 1>" "<Heading 2>" ...

Example:
  python templates/nexus/make_pictures.py main-menu "Main Menu Logo" "A carved stone tablet in place of the dragon" "What's in it" "Install"

Writes into <mod folder>/docs/nexus/:
  header-1300x372.jpg   "Moth Priest" + subtitle on the blank header (add the mod's own picture on the right yourself)
  tagline.png           the tagline in the double-bordered box
  heading-<slug>.png    one per heading, with the moth icon and a gold rule
Needs Python 3 with Pillow.
"""
import os, re, sys
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
FONT = os.path.join(HERE, 'EBGaramond-%s.ttf')
TEXT = (247, 236, 206)                      # headings and tagline
RULE, RULE_D = (193, 166, 119), (99, 98, 81)
CREAM, SUB, HRULE = (233, 222, 196), (205, 194, 170), (190, 176, 140)   # header


def slug(s):
    return re.sub(r'[^a-z0-9]+', '-', s.lower().replace('’', '').replace("'", '')).strip('-')


def heading(text):
    im = Image.open(os.path.join(HERE, 'heading-blank.png')).convert('RGBA')
    d = ImageDraw.Draw(im)
    f = ImageFont.truetype(FONT % '500', 44)
    d.text((92, 56), text, font=f, fill=TEXT, anchor='ls')
    x = int(92 + d.textlength(text, font=f) + 28)
    d.line([(x, 47), (970, 47)], fill=RULE_D); d.line([(x, 48), (970, 48)], fill=RULE); d.line([(x, 49), (970, 49)], fill=RULE_D)
    return im


def tagline(text):
    im = Image.open(os.path.join(HERE, 'tagline-blank.png')).convert('RGBA')
    ImageDraw.Draw(im).text((500, 57), text, font=ImageFont.truetype(FONT % '400', 41), fill=TEXT, anchor='ms')
    return im


def header(subtitle):
    im = Image.open(os.path.join(HERE, 'header-blank-1300x372.jpg')).convert('RGB')
    d = ImageDraw.Draw(im)
    t = ImageFont.truetype(FONT % '500', 92)
    d.text((96, 186), 'Moth Priest', font=t, fill=CREAM, anchor='ls')
    d.line([(98, 210), (98 + max(d.textlength('Moth Priest', font=t), 470), 210)], fill=HRULE, width=2)
    d.text((98, 258), subtitle, font=ImageFont.truetype(FONT % '400', 36), fill=SUB, anchor='ls')
    return im


if __name__ == '__main__':
    mod, subtitle, tag, *heads = sys.argv[1:]
    out = os.path.join(mod, 'docs', 'nexus'); os.makedirs(out, exist_ok=True)
    header(subtitle).save(os.path.join(out, 'header-1300x372.jpg'), quality=93)
    tagline(tag).save(os.path.join(out, 'tagline.png'), optimize=True)
    for h in heads:
        p = os.path.join(out, 'heading-%s.png' % slug(h)); heading(h).save(p, optimize=True); print(p)
