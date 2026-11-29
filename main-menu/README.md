# Moth Priest - Main Menu Logo

Replaces the dragon emblem on the main menu with a 3D carved stone tablet of a Moth Priestess. When the menu opens, the moth on the tablet wakes up and glows, using the crossfade where the vanilla emblem turns from silver to gold.

Meshes and textures only: no plugin, no scripts.

## Files in the mod (`mod/`)

| File | What |
|---|---|
| `meshes/interface/logo/logo.nif` | shown for a moment at startup |
| `meshes/interface/logo/logo01ae_animated.nif` | the main menu (plain stone, then the glowing moth) |
| `meshes/interface/logo/logo01ae.nif` | static copy the game also uses |
| `textures/MothPriest/MainMenu/tablet_d.dds` | diffuse, BC7, 2048 |
| `textures/MothPriest/MainMenu/tablet_n.dds` | normal map, specular in alpha, BC7, 2048 |
| `textures/MothPriest/MainMenu/tablet_g.dds` | glow map, BC1, 1024 |

## Building it (`source/`)

Needs Python 3 with `numpy`, `scipy` and `Pillow`, and Microsoft's `texconv`.

1. Extract the vanilla logo files from your own game (they stay on your PC, never in this repo):
   `python extract_vanilla.py "<Skyrim Special Edition>\Data" vanilla`
2. Build the meshes and the textures as PNG:
   `python build.py out vanilla`
3. Convert the textures to DDS with mipmaps:
   ```
   texconv -f BC7_UNORM -m 0 -y -o out tablet_d.png tablet_n.png
   texconv -f BC1_UNORM -m 0 -y -o out tablet_g.png
   ```
4. Copy the NIFs to `mod/meshes/interface/logo/` and the DDS files to `mod/textures/MothPriest/MainMenu/`.

Source pictures:

- `priestess-stone-rounded.png`: the carved stone priestess the tablet is built from.
- `moth-mask.png`: the moth shape that glows. It was recovered from the 0.1.0 glow map, so a rebuild matches the meshes byte for byte and the glow map within a fraction of a percent.

`nifio.py` reads and writes the NIFs, keeping every block we don't change byte for byte. `bsapkg/` is a small BSA reader used by `extract_vanilla.py`.

## Testing

Version 1.0.0. Built and tested in the Mod Dev profile first, then checked in the real main menu (Skyrim SE 1.7.104, Step SkyrimSE 3.0 build).
