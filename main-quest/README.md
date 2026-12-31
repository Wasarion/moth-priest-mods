# Moth Priest - Main Quest (working name)

The Dusk Wing's main quest: the player reads *What the Lamp Saw*, is called to Morthal by Luna, a young blind Moth Priest, and helps her find the Scroll of the Last Dusk before Hermaeus Mora does. Shelur gra-Bagrakh, an old Orc Moth Priest, is part of the story too, and can travel with the player when Luna is not.

**Status:** foundation, and Luna placed (6 Dec 2026): she stands in Morthal and has her first lines (a draft). Reading *What the Lamp Saw* starts the quest (tried in game, 6 Dec). On 7 Dec the plugin was checked and fixed in the Creation Kit: Luna belongs to Morthal (factions, an AI package, a persistent reference), and the objectives point at her. From now on the plugin is edited in the Creation Kit, and its text in `source/spriggit/` shows each change. Stages 10 to 27 have the story's journal and objectives (piece A1, 7 Dec), and on the first night after reading, the whisper sets stage 20 (piece A2, 7 Dec; it needs the Duskwing Moth plugin). The next whole sleep after that brings the dream and sets stage 22, and the player wakes with a Duskwing Moth Wing (piece A3, 7 Dec). Nothing sets 25 or 27 yet: the scholars and the courier come next (plan t41). The story is written first, in the writing workspace (the private repo `dusk-wing-writer`); this folder turns it into a mod.

The name is a working name. Choose the real one before the first release (plugin names should not change after that, because saves remember them).

## What is in this folder

| Path | What |
|---|---|
| `docs/design/architecture.md` | How the mod is built: every kind of record, the quests, the scripts, the masters, the names. Read this first. |
| `docs/design/stages.md` | Every stage the plugin has: what happens, what sets it, its journal and its objective. |
| `source/make_plugin.py` | Writes the empty starting plugin. After the first Creation Kit save, the plugin in `mod/` is the Creation Kit's file. |
| `source/make_pinned_moth.py` | Makes the pinned moth for the Hall of Pinned Moths (`mod/Meshes/MothPriest/MainQuest/PinnedDuskwingMoth.nif`) from our own Duskwing Moth mesh. |
| `dialogue/` | The quest's dialogue and stages as text: `luna.md` (Luna's lines), `stages.md` (the quest's start, the book that starts it, its aliases, stages, journal and objectives), `ids.json` (the form IDs the build gave, kept between builds). `py mpm.py dialogue build main-quest --apply` builds them into the plugin and compiles their scripts; then copy the build into `mod/`. `py mpm.py build main-quest --apply` checks the text (`mod.json` is the recipe). |
| `mod/` | Exactly what goes into the release zip: the plugin, Luna's face (`Meshes/`, `Textures/`, exported by the CK), and the compiled scripts (`Scripts/`; their sources in `Source/Scripts/`, where the CK reads them: the stage and dialogue fragments and the book's script, all written by the dev kit). The voice files of our own characters, and the dock song, are in `Sound/Voice/`; five of the game's own people speak lines of the game's own; one line has no voice yet: what Morthal's townspeople answer about Luna. |
| `CHANGELOG.md` | One section per version. |

## How a big quest mod works (the short version)

A small mod like the lamp book is one record (a BOOK) and three placed copies. A quest mod is many records that work together:

1. **The plugin** (`.esp`) holds the records. It does not hold pictures, sounds or scripts; it points at them by path or name.
2. **Quests** (QUST) are the heart. A quest has **stages** (10, 20, 30...), each with a journal line and code that runs when the stage is set. It has **objectives** (the markers on your map) and **aliases**: named slots that are filled with a real thing when the quest runs ("Luna", "the book", "the moth near the player"). Dialogue, packages and scenes hang on aliases, so they only exist while the quest needs them.
3. **People**: an NPC record (NPC_) describes Luna once; a placed reference (ACHR) puts her in Morthal. Her **AI packages** (PACK) tell her what to do and when: sleep, sandbox in her parents' house, follow the player.
4. **Dialogue**: topics (DIAL) with lines (INFO). Each line has **conditions** (who says it, at which stage) and can run a small script (a "fragment") that, for example, sets the next stage. **Scenes** (SCEN) play several lines in order, with actions in between.
5. **Places and things**: new rooms (CELL), markers where the quest points (REFR), books and notes (BOOK), the Scroll, the rewards.
6. **Scripts** (Papyrus): the glue for what records cannot do on their own, like "when this book is read, start the quest". The Creation Kit writes the stage and dialogue fragments; we write the rest by hand.
7. **Voice and sound**: every spoken line is a sound file (`.fuz`: audio + lip movement) under `Sound/Voice/<plugin>/<voice type>/`. Whispers and the moth echoes are short sounds.
8. **The SEQ file** (`Seq/<plugin>.seq`) lists the quests that start with the game and have dialogue, so their lines work from the first second. `make_seq` and `check_seq` in Moth Priest handle it.

Most of it is built in the **Creation Kit** (quests, dialogue, scenes, AI, placing things), some in **xEdit** (bulk changes and checks), and the scripts with **Papyrus** (compiled by Moth Priest's `compile_papyrus`).

## Characters

- **Luna**: the heart of the story; she follows the player during the quest.
- **Shelur gra-Bagrakh**: part of this mod, not a separate follower mod (decided 4 Dec 2026). She has her place in the story and can be recruited when Luna is not with the player: only one of them follows at a time.

## Requirements (planned)

Skyrim Special Edition with Dawnguard and Dragonborn, and nothing else: *What the Lamp Saw* (the quest starts when you read it) and the *Duskwing Moths* are inside this mod. If you have those two as mods of their own, switch them off. The outfit and the spells are planned as part of the family; whether they are separate mods or included is decided later.

## AI disclosure

The voices of Luna, Jodanya, Brother Ulpius, Aurelian, Solvig, Velenne and Brother Severan, and the whispers of the pinned moths, are AI voices, made with Artlist's AI voice generator. The song on Windhelm's docks was made with Artlist too: a music model for the tune and the crew, and an AI voice for the singer. The author chose the voices and the song. No voice of an actor from the game was copied.
