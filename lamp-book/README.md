# Moth Priest - What the Lamp Saw

One new book, "What the Lamp Saw" by Sha'veni of the Third Lamp: the story of Velenne, the Moth Priest who opened the sealed scroll, as told by her apprentice. About 1,150 words in five parts. On the last page, Sha'veni's own ink drawing of a moth.

Three copies are hidden in Skyrim, as if Sha'veni left them along the road:

- **The Arcanaeum** in Winterhold, on a shelf among the other books (free to take).
- **A Talos shrine** in the pine forest, among the offerings.
- **The Ancestor Glade** (Dawnguard), on the stones by the great tree.

No scripts, no changes to anything vanilla. A light plugin (ESL flagged ESP).

Requirements: Skyrim SE or AE with Dawnguard (every copy of the game has it today).

## Files in the mod (`mod/`)

| File | What |
|---|---|
| `Moth Priest - What the Lamp Saw.esp` | the book (BOOK `MPM_BookWhatTheLampSaw`, 0x800) and its three placed copies (0x801 Glade, 0x802 shrine, 0x803 Arcanaeum) |
| `textures/MothPriest/Book/shaveni_moth.png` | the ink moth on the last page, 512 x 256 with a see-through background |

Masters: Skyrim.esm, Update.esm, Dawnguard.esm. The book uses the vanilla journal model, so there are no new meshes. The moth picture is a PNG on purpose: book pages only show PNG pictures (a DDS shows a rainbow "img:" box), like the vanilla book pictures.

## How it was made (`source/`)

1. `book.txt` is the book text in Skyrim's book markup (handwritten font, centred part headings, and the moth on its own last page after a `[pagebreak]`).
   The moth: `pictures/ink-moth-take3.jpg` (an AI ink sketch of our moth as a young Khajiit would draw it) becomes `pictures/shaveni_moth.png` with `python make_moth.py`. With the MPM dev kit, `py mpm.py build lamp-book --apply` makes it straight into `mod/` and checks the mod (the recipe is `mod.json`; the first time it needs `--force`, as a rebuild differs from the shipped picture by a few colour levels).
2. `make_plugin.py` writes the first plugin with only the BOOK record: `python make_plugin.py <out folder>`.
3. The three copies were placed in the Creation Kit.
4. `esp_tools.py` cleaned each Creation Kit save: it removes vanilla references the Kit touched by accident and cells with nothing in them, renumbers new references into the light plugin range (the Kit does not), and fixes the header:
   `python esp_tools.py clean after-ck.esp out.esp --drop <FormIDs touched by accident>`
5. Two copies were then moved in game (hold E to grab, set down, read the spot with the console or devbench) and written back with
   `python esp_tools.py setpos in.esp out.esp <FormID> x y z rx ry rz`.
6. The third copy, at the shrine, stayed where it stood in the Creation Kit, half inside the rock, until 1.0.1. A rock in Skyrim has two shapes: the one you see, and an invisible one that you bump into (its collision). By the shrine the invisible one is up to 4 units higher (the book is about 18 units long). A book below it can be seen, but not picked up. Claude compared the two shapes in the rock's mesh (`RockL05.nif`) with a throwaway script, chose a spot where they are less than 1 unit apart, and wrote it with
   `python esp_tools.py setpos in.esp out.esp 03000802 -2865 -68376 3473.3 -0.0175 -0.0785 2.2`.
   To check it: start the game, load any save, and run `py mpm.py test lamp-book` from the MPM dev kit. The test goes to the shrine and presses E on the book. Don't save afterwards.
7. Later changes to the text go in with `python esp_tools.py settext in.esp out.esp 03000800 DESC book.txt`.

`python esp_tools.py dump plugin.esp` lists what a plugin contains.

## Lore

The book agrees with the Dusk Wing page: <https://wasarion.github.io/moth-priest-mods/>.
