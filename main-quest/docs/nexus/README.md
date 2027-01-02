# The Nexus Mods page (The Last Dusk - A Moth Priest Quest)

Published on 2 January 2027: <https://www.nexusmods.com/skyrimspecialedition/mods/207328>. On Nexus it is called just "The Last Dusk".

- `description.bbcode`: the full description, in BBCode. Paste it into the Nexus editor's BBCode view `[ ]`.
- `tagline.png` and `heading-*.png`: tagline and headings in the family burgundy (`templates/nexus/make_pictures.py`). They load from this folder on GitHub, so keep the names. New ones only show once the pull request with them is merged into `main`.
- `header-1300x372.jpg`: the page header: Luna at the lumber mill, faded into the burgundy. It says "The Last Dusk" and, under the line, "A Moth Priest adventure" (the other mods say "Moth Priest" and then their name). `make_pictures.py` makes only the plain burgundy header and writes over this file, so keep a copy before you run it again.
- `gallery/`: six pictures taken in the game, in the order they should have on the page. None of them shows an ending.

## Publishing a version, step by step

For 1.0.0, steps 1 to 5 and 7 are done. Step 6 comes right after the page. For the next version, put its number in place of 1.0.0.

1. Merge the pull request that sets version 1.0.0.
2. Build the zip, in the folder of the [MPM dev kit](https://github.com/Wasarion/mpm-devkit): `py mpm.py release <this repo>/main-quest`. It lands in `<this repo>/out/` as `Moth-Priest-The-Last-Dusk-1.0.0.zip`.
3. Try that zip in a clean game: a new game with only this mod, and once with the Unofficial Skyrim Special Edition Patch too.
4. Make the page on Nexus with the settings, text and pictures below, and upload the same zip.
5. Publish the page.
6. On GitHub, publish a release with the tag `main-quest-v1.0.0`. GitHub then builds the zip itself and attaches it.
7. Put the page's link in the [root README](../../../README.md), and change "In work" to "Published" for The Last Dusk in the website (`docs/index.html`, the list `mods`).

## Nexus settings

| Setting | What |
|---|---|
| Name | The Last Dusk |
| Version | 1.0.0 |
| Main file | `Moth-Priest-The-Last-Dusk-1.0.0.zip` (step 2) |
| Changelog | the points under 1.0.0 in [`CHANGELOG.md`](../../CHANGELOG.md) |
| Category | **Quests and Adventures** |
| Short description | "You read an old book, and a pale moth comes to you in the night when you are asleep. A fully voiced quest about a blind girl, a lost Elder Scroll and a hidden order of Moth Priests, with new places and three alternative endings." |
| Tags | Quests, Lore-Friendly, AI-Generated Content, AI Media |
| Requirements | none (Dawnguard and Dragonborn are part of Skyrim SE) |
| AI labels | yes: voices, music, texts, scripts, places, and pictures (the drawing in the book, the moth in the headings) |

On Luna's picture at the mill, and so in the header too, her moths were set out around her for the camera. The rest is as it looks in the game.

The moth in the headings was made with an AI image model (Nano Banana 2, through Artlist). The lettering is EB Garamond (SIL Open Font License).
