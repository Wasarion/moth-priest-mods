# Moth Priest - Duskwing Moths

The Duskwing Moth, the moth of the Dusk Wing: pale wings with a dark "dusk" shade along the edges and dark veins ending in dots, like the moth on the Moth Priest emblem.

The mod is called *Duskwing Moths* (it adds many); the moth itself is the *Duskwing Moth*. The plugin keeps its 1.0.0 name, `Moth Priest - Duskwing Moth.esp`, so saves keep working.

- **Where:** at night (20:00 to 05:00), in any weather (Morthal's fog counts as snow in some weather mods), by the Talos shrine in the pine forest, in the Ancestor Glade (where copies of *What the Lamp Saw* lie), and in and around Morthal.
- **Catch one** for a **Duskwing Moth Wing**: Dusk Dreams, Invisibility, Fortify Illusion, Fear.
- **Dusk Dreams** (eat a wing): a short dream vision (the Sleeping Tree's), faint whispers and one whispered line.

A light plugin (ESL flagged ESP). Needs Dawnguard (the Ancestor Glade). Vanilla moth behaviour, vanilla effects and sounds; only the texture, the wing ingredient and the dream effect are new. No CACO needed.

## Files in the mod (`mod/`)

| File | What |
|---|---|
| `Moth Priest - Duskwing Moth.esp` | MGEF `MPM_DuskDreams` 0x800, INGR `MPM_DuskwingMothWing` 0x801, ACTI `MPM_CritterMothDuskwing` 0x802 (vanilla `critterMoth` script), FLST 0x803, ACTI `MPM_critterSpawnDuskwing` 0x804 (vanilla `critterspawn`, 20:00-05:00, 4 moths, any weather), and from 0x810 the placed spawners with their landing markers |
| `Scripts/MPM_DuskDreamsEffect.pex` (+ `Source/Scripts/…psc`) | the whispers and the whispered line of Dusk Dreams |
| `meshes/MothPriest/Duskwing/CritterMothDuskwing.nif`, `MothWingDuskwing.nif` | the vanilla Luna Moth and moth wing, with our texture paths and the hind wings on their own half of the texture |
| `textures/MothPriest/Duskwing/duskwing.dds`, `duskwing_n.dds` | 1024 x 2048 colour, 512 x 1024 normal map (BC7) |

The plugin overrides the cells the spawners stand in, copied unchanged from the masters (like the lore book), so it should load early: LOOT does that.

## How it is built (`source/`)

`py mpm.py build duskwing-moth --apply` (the MPM dev kit) runs steps 1 and 4 below and then `release --check`, from the recipe in `mod.json`, and only what changed since the last build. Steps 2 and 3 are still done by hand.

1. `python make_meshes.py <vanilla folder> <out>`: copies of `crittermothgreen.nif` and `mothwing01.nif` (extract them with `mpm vanilla`). Only the texture paths and the hind wings' UVs change.
2. `python make_textures.py <vanilla fxmoth.dds> <out>/meshes/MothPriest/Duskwing/CritterMothDuskwing.nif <out>`: the texture, painted from the mesh's own wing outlines (pale base, veins with dots from the wing root, the dusk shade along the outer edges, a grey-brown body). Then `texconv -f BC7_UNORM -bc x -m 0` for both PNGs.
3. Compile `MPM_DuskDreamsEffect.psc` (Moth Priest's `compile_papyrus`).
4. `python make_plugin.py <game Data> <strings folder> spawns.json "<out>/Moth Priest - Duskwing Moth.esp"`: builds every record from vanilla templates read from the masters (Luna Moth, Luna Moth Wing, the night insect spawner, Fortify Illusion). `<strings folder>` holds `skyrim_english.strings`, `update_english.strings` and `dawnguard_english.strings` (from `mpm vanilla "strings/*_english.strings"`).

`spawns.json` lists the spawners. Vanilla moths only fly between plants on their list or invisible landing markers (`CritterLandingMarker_Small`) within 1000 units of their spawner, and a moth that finds no free spot (none farther than 300 units from you) removes itself. So each outdoor spawner gets landing markers: hand-placed ones (stand there in game and read the position) and `auto_landing` ones in a ring, put on the ground from the cell's own terrain data and skipped under water.

`render.py` draws a mesh with a texture from above, for checking a texture without the game.

## Lore

The Dusk Wing took this moth as its sign; the original Cult of the Ancestor Moth keeps the Ancestor Moth. <https://wasarion.github.io/moth-priest-mods/>

## License and AI disclosure

Meshes, textures and the script: CC BY 4.0 / MIT, as the rest of the repo. The meshes are Bethesda's moth meshes with our changes; only our changes are covered. The texture is painted by `make_textures.py`, and the build scripts and the Papyrus script were written by an AI (Claude, by Anthropic) under the author's direction, and tested in the game.
