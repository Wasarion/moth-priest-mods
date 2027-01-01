# The Nexus Mods page (The Last Dusk - A Moth Priest Quest)

- `description.bbcode`: the full description, in BBCode. Paste it into the Nexus editor's BBCode view `[ ]`.
- `tagline.png` and `heading-*.png`: tagline and headings in the family burgundy (`templates/nexus/make_pictures.py`). They load from this folder on GitHub, so keep the names. They only show once the pull request with them is merged into `main`.
- `header-1300x372.jpg`: the page header: Luna at the lumber mill, faded into the burgundy. `make_pictures.py` makes only the plain burgundy header and writes over this file, so keep a copy before you run it again.
- `gallery/`: six pictures taken in the game, in the order they should have on the page. None of them shows an ending.

Nexus settings:

| Setting | What |
|---|---|
| Name | The Last Dusk - A Moth Priest Quest |
| Version | 1.0.0 |
| Main file | `Moth-Priest-The-Last-Dusk-1.0.0.zip`, which `mpm release` builds from `mod/` |
| Changelog | the points under 1.0.0 in [`CHANGELOG.md`](../../CHANGELOG.md) |
| Category | **Quests and Adventures** |
| Short description | "Read an old book, and a pale moth comes to you in the night. A voiced quest about a blind girl, a lost Elder Scroll and a hidden order of Moth Priests, with new places and three endings. No SKSE." |
| Tags | Quests, Lore-Friendly, Dungeons, Voice Acting (pick the nearest ones Nexus offers) |
| Requirements | none (Dawnguard and Dragonborn are part of Skyrim SE) |
| AI labels | yes: voices, music, texts, scripts, places, and pictures (the drawing in the book, the moth in the headings) |

On Luna's picture at the mill, and so in the header too, her moths were set out around her for the camera. The rest is as it looks in the game.

The moth in the headings was made with an AI image model (Nano Banana 2, through Artlist). The lettering is EB Garamond (SIL Open Font License).
