# Moth Priest Mods

A small family of Moth Priest themed mods for **Skyrim Special Edition**, by SilentSilo45 on Nexus Mods (Wasarion on GitHub, Mercury71 on the Step forum).

The Moth Priest plugin for Mod Organizer 2 lives in its own repo: [Wasarion/moth-priest](https://github.com/Wasarion/moth-priest).

## Mods

| Folder | Mod | Status | Nexus |
|---|---|---|---|
| [`main-menu`](main-menu) | Moth Priest - Main Menu Logo | 1.1.1 (with optional music) | [mods/201050](https://www.nexusmods.com/skyrimspecialedition/mods/201050) |
| [`lamp-book`](lamp-book) | Moth Priest - What the Lamp Saw (a lore book) | 1.0.0 | [mods/201106](https://www.nexusmods.com/skyrimspecialedition/mods/201106) |
| [`duskwing-moth`](duskwing-moth) | Moth Priest - Duskwing Moths (the Dusk Wing's own moth) | 1.0.0 | [mods/201596](https://www.nexusmods.com/skyrimspecialedition/mods/201596) |
| [`main-quest`](main-quest) | The Last Dusk (the Moth Priest quest, with voices and three endings) | 1.0.0 | [mods/207328](https://www.nexusmods.com/skyrimspecialedition/mods/207328) |

The trailer for The Last Dusk is on YouTube: [The Last Dusk - A Skyrim SE Quest Mod](https://www.youtube.com/watch?v=NY1AevKDLRA).

Planned later: a robe and accessories, a home, and a Moth Priest start for Alternate Start - Live Another Life.

## Lore

The lore of the Moth Priests, the order called the Dusk Wing, is on the family website: <https://wasarion.github.io/moth-priest-mods/> (source in [`docs`](docs)).

## How the repo is laid out

Each mod has its own folder:

- `mod/` is exactly what goes into the release zip (meshes, textures, plugins).
- `source/` holds the scripts and source pictures the mod files are built from.
- `docs/nexus/` holds the Nexus page text (BBCode) and its pictures.
- `CHANGELOG.md` has one section per version.

[`archive`](archive) keeps retired work that was never released (the Witch Moth, a CACO retexture replaced by the Duskwing Moth).

The root [`docs`](docs) folder is the family website, published with GitHub Pages. Its fonts are served from the site itself, not from Google Fonts.

The MPM dev kit, the command-line tools that check and pack the mods, has its own repo: [mpm-devkit](https://github.com/Wasarion/mpm-devkit). Run it on a mod folder here, e.g. `python mpm.py release <this repo>/duskwing-moth --check`.

When a Claude Code session opens in this repo, a session-start hook (`.claude/settings.json`, `.claude/hooks/session_start.py`) runs `mpm ready --fetch` and opens the kit's corner window. Claude reads what `ready` found before the first message: the tools, MO2's Mod Dev profile, this repo, each mod against MO2, the kit, SKSE and DevBench. Nothing is changed. Where the kit is on your PC goes in `.claude/settings.local.json`, which isn't committed: `{"env": {"MPM_KIT": "<the folder with mpm.py>"}}`. The hook's tests: `py -m unittest discover -s .claude/hooks`.

New Nexus pages start from [`templates/nexus`](templates/nexus): the family look (burgundy, EB Garamond, picture headings), a script that makes the header, tagline and headings, and a description skeleton.

Each mod has its own version number (semantic versioning, `MAJOR.MINOR.PATCH`). Release tags are `<mod>-v<version>`, for example `main-menu-v1.0.0`.

**Never commit Bethesda's own files** (vanilla meshes, textures or BSA extracts). The build scripts read them from a folder on your own PC.

## Wording and pictures

In text the figure is always the **Moth Priest** (neutral, one word for everyone). In pictures the Moth Priest is always shown as a woman.

## License

- Meshes, textures, pictures, music and book texts: [CC BY 4.0](LICENSES/CC-BY-4.0.md). Use them in your own mods, also changed, with credit to SilentSilo45 (Wasarion on GitHub). Not covered: the voices and the dock song in `main-quest/mod/Sound/`, which were made with Artlist.
- Scripts and code: [MIT](LICENSES/MIT.txt).

The meshes are built on Bethesda's original logo meshes: only our own geometry, textures and settings are covered by this license.

## AI disclosure

The pictures were made with an AI image model (the Duskwing Moth texture is painted by a script), and the music with AI music and voice models (through Artlist). The book text was written by an AI (Claude) from the author's story and choices. The build scripts were written by an AI (Claude, by Anthropic) under the author's direction, and every version was tested in the game.
