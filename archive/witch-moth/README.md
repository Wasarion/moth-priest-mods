# Moth Priest - Witch Moth (retired)

**Retired on 2 Dec 2026, never released.** Replaced by [`duskwing-moth`](../duskwing-moth): the Dusk Wing got its own moth instead of a CACO retexture (no CACO permissions needed, works for everyone). Kept here as a record.

A new look for the **White Witch Moth** from Complete Alchemy & Cooking Overhaul (CACO): pale, dusty wings with dark veins that end in dots, like the moth in the Moth Priest emblem. Soft, slightly furry body and dark eyes.

Textures only. No plugin, no meshes, no scripts. It replaces CACO's two White Witch Moth textures, so it changes both the flying moth and the wing in your inventory.

Requirements: [Complete Alchemy & Cooking Overhaul](https://www.nexusmods.com/skyrimspecialedition/mods/19924) (the moth and its meshes come from CACO). Let this mod win the conflict with CACO.

## Files in the mod (`mod/`)

| File | What |
|---|---|
| `textures/ccor/critters/lepidoptera/fxmothwhitewitch.dds` | colour, 2048 x 2048, BC7, with CACO's wing shape in the alpha |
| `textures/ccor/critters/lepidoptera/fxmothwhitewitch_n.dds` | normal map, 1024 x 1024, BC7, specular in the alpha |

## How it was made (`source/`)

1. `takes/witch-moth-take1.png` and `take2.png` are AI pictures of our moth, painted onto CACO's texture layout (wings from take 1, head and body from take 2).
2. `python build.py <CACO fxmothwhitewitch.png>` makes the two textures in `source/out/`. Export CACO's own colour texture to PNG first; the script uses only its alpha (the wing shape). CACO's files are not in this repo.
   The steps: combine the takes and fit CACO's wing shape, pull the wing edges in a little so no pale rim shows, soften the veins and add warm shading at the wing roots and fine mottling, then build the normal map (CACO's layout: height from brightness, red and green flipped) and make the eyes dark with low specular.
3. Convert to DDS with texconv: `texconv -f BC7_UNORM -bc x -m 0` for the colour, the same for the normal map.

Lessons from v1 to v5: a strong normal map made the wings look like cardboard, the eyes turn white in game when their specular is high, and the wing edges need eroding or the old pale rim shows through.

## License

The textures and pictures: CC BY 4.0. `build.py`: MIT. The moth's wing shape (alpha) and UV layout are CACO's, by kryptopyr; check CACO's permissions before reuse.

## AI disclosure

The two takes were made with an AI image model (through Artlist). The build script was written by an AI (Claude, by Anthropic) under the author's direction, and every version was tested in the game.
