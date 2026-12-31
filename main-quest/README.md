# Moth Priest - Main Quest (working name)

A quest mod for Skyrim Special Edition about the Dusk Wing, a small order of Moth Priests. The quest is called *The Last Dusk*.

You find an old book, *What the Lamp Saw*. The night after you read it, a pale moth comes to you and a voice whispers: "Who reads the Lamp?" The trail leads to Morthal, to a blind girl called Luna who sees through her moths, and to a Scroll that Hermaeus Mora wants as well.

**Status (31 Dec 2026):** the whole quest is built, from the book to three endings, and every line you can hear has a voice. It is **not released yet**. What is left: one more play-through by hand, the mod's real name, the Nexus page, and a try of the finished zip in a clean game.

The name is a working name. The real one must be chosen before the first release: saves remember a plugin by its file name, so that name can't change afterwards.

## What you need

- Skyrim Special Edition, the latest version, with Dawnguard and Dragonborn (every copy has them today).
- Nothing else. The mod uses no SKSE. *What the Lamp Saw* and the *Duskwing Moths* are inside it.
- **If you have those two as mods of their own, switch them off and start a new game.** With both on, two books lie in the same place and only one of them starts the quest.

## What is in the mod

- One long quest with its own journal, letters, books and three endings.
- New people: Luna and her mother Solvig in Morthal, Jodanya the lamplighter in Solitude, the Moth Priest Aurelian Sevo at the Ancestor Glade, and Brother Ulpius and Brother Severan of the Cult of the Ancestor Moth.
- New places: Solvig's house in Morthal, a hidden library under Solitude's lighthouse, the Hall of Pinned Moths in Apocrypha, and the Dwarven ruin Kagr-Bthar south of Windhelm.
- A song that the Argonian dockworkers sing in Windhelm.
- Duskwing Moths that fly at night. Catch one, and you get a wing for alchemy.

**Not in the mod:** Shelur gra-Bagrakh (an old Orc Moth Priest who could travel with you), the Dusk Wing's own outfit, and spells. They are ideas for later. Some older pages in `docs/design/` still speak of Shelur as if she were here.

## The story in short (spoilers)

1. **The book.** Its three copies lie in the Arcanaeum, at a Talos shrine in the pine forest near Riverwood, and in the Ancestor Glade. Reading one starts the quest. A dream, a note from a scholar or a letter by courier leads to Morthal.
2. **Morthal.** Luna waits at the lumber mill at dusk. You take a letter from her to Aurelian Sevo. When you come back, the Cult is at her door.
3. **Solitude.** Luna travels with you to a lamp that burns at noon, and to Jodanya's hidden library.
4. **Winterhold.** Nelacar at the inn has a black book. Reading it takes you to Hermaeus Mora.
5. **Windhelm.** The dockworkers' song leads to a Dwemer lexicon, and the lexicon opens Kagr-Bthar. The Scroll is in its deepest room.
6. **The choice.** Give the open Scroll to Hermaeus Mora (ending A), bring it to Luna and Jodanya (ending B), or give Hermaeus Mora the Scroll in its closed casing (ending C).

Every step, with what sets it off, is in [`stages.md`](docs/design/stages.md).

## What is in this folder

| Path | What |
|---|---|
| `mod/` | Exactly what goes into the release zip: the plugin, the faces of our people, the moths' meshes and textures, the voice files of our own people and the dock song (`Sound/Voice/`), and the scripts (`Scripts/`, with their source in `Source/Scripts/`). |
| `source/spriggit/` | The plugin as text, one file for each record, so a pull request shows what changed. |
| `source/layouts/` | The plan of the ruin's walls, piece by piece. |
| `source/make_pinned_moth.py` | Makes the pinned moth for the Hall from our own moth mesh. |
| `source/make_plugin.py` | Made the empty plugin on the first day. Not needed any more. |
| `docs/design/` | How it is built. Begin with [`stages.md`](docs/design/stages.md). Most other pages are about one piece of the quest, for example [`night.md`](docs/design/night.md) or [`library.md`](docs/design/library.md). [`architecture.md`](docs/design/architecture.md) has the plan from the first week, with newer notes added. |
| `dialogue/` | The first dialogue and stages as text, from before the plugin was edited in the Creation Kit. Only for reading and checking: don't build the plugin from it. |
| `mod.json` | What the MPM dev kit needs to know: how the mod is checked, and its tests in the game. |
| `CHANGELOG.md` | What changed, and when. |

## How a big quest mod works (the short version)

A small mod like *What the Lamp Saw* is one record (a book) and three placed copies. A quest mod is many records that work together:

1. **The plugin** (`.esp`) holds the records. It doesn't hold pictures, sounds or scripts; it points at them by path or name.
2. **Quests** are the heart. A quest has **stages** (10, 20, 22 and so on), which can have a journal text and code that runs when the stage is set. It has **objectives** (the lines you tick off, with markers on the map) and **aliases**: named slots that are filled with a real thing while the quest runs ("Luna", "the Scroll").
3. **People**: one record describes Luna, and one placed reference puts her in Morthal. Her **AI packages** tell her what to do and when: sleep, sit at the mill, follow the player.
4. **Dialogue**: topics with lines. Each line has **conditions** (who says it, at which stage) and can run a small script that, for example, sets the next stage. **Scenes** play several lines in order, with actions in between.
5. **Places and things**: new rooms, doors, books and letters.
6. **Scripts** (the language is called Papyrus): the glue for what records can't do on their own.
7. **Voices**: each spoken line of ours is a sound file with lip movement (`.fuz`), in a folder named after the plugin and the voice.
8. **The SEQ file** (`Seq/`) lists the quests that run from the start of the game and have dialogue, so that their lines work from the first second.

## Working on it

The checks and tests come from the [MPM dev kit](https://github.com/Wasarion/mpm-devkit). `<this repo>` is the folder where you have this repository:

```
py mpm.py release <this repo>/main-quest --check
py mpm.py test <this repo>/main-quest --list
```

The first one checks the mod's files and changes nothing. The second one lists the tests; running them needs the game and our test saves.

## Voices

- **Our own people**, and the whispers in the Hall of Pinned Moths, have AI voices (see below).
- **The game's own people** (Urag, Farengar, Lami, Nelacar, Calixto, Shahvee, Hermaeus Mora and Morthal's townspeople) speak lines that are already in the game. The mod only points at those lines and holds no sound file of Bethesda's. What such a line can't say is on a note, a song sheet or a page of the black book.

## AI disclosure

- **Voices:** Luna, Solvig, Jodanya, Aurelian, Brother Ulpius, Brother Severan, Velenne and the whispers of the pinned moths have AI voices, made with Artlist's AI voice generator.
- **The song** on Windhelm's docks was made with Artlist too: a music model for the tune and the crew, and an AI voice for the singer.
- **Texts, scripts and places** were made with an AI (Claude, by Anthropic), from the author's story and choices and under the author's direction.

The author chose the voices and the song. No voice of an actor from the game was copied.
