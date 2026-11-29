# Nexus page template (the Moth Priest family look)

Every Moth Priest family mod page uses this look (chosen 29 Nov 2026, first used on Main Menu Logo):

- **Color:** burgundy B, "Classic burgundy", about `#411d26` (gallery background `#3e1721`). The Moth Priest plugin itself keeps its green.
- **Lettering:** EB Garamond. Header title "Moth Priest" with the mod's name as subtitle.
- **Description:** Georgia text in cream `#e3d6b6`, links and labels in gold `#d4b97a`, section headings as pictures (moth icon, gold rule), a tagline box at the top.
- **Pictures:** header 1300×372 with the mod's own picture on the right; usually one gallery picture (1920×1080) that shows the mod in game.

Files:

- `make_pictures.py`: makes the header, tagline and headings for a mod (see the top of the file).
- `description.template.bbcode`: the description skeleton. Replace `MOD` with the mod's folder name.
- `heading-blank.png`, `tagline-blank.png`, `header-blank-1300x372.jpg`: the empty pictures.
- `EBGaramond-400.ttf`, `EBGaramond-500.ttf`: the font, under the SIL Open Font License (`EBGaramond-OFL.txt`).

The moth icon in the headings was made with an AI image model (Nano Banana 2, through Artlist).
