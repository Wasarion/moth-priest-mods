# Main quest: how it is built

Draft, 4 Dec 2026. The story decides; this file follows it. Open points are marked **Open**.

**Read this as the plan from the first week.** Parts with a later date were added when they were built. The rest can be out of date. Mani (Luna's father, dead in the story as it is now) and Shelur gra-Bagrakh were never built, and the ruin is a new place. In the table of quests below, only `MPM_MQ_Quest` and `MPM_MQ_SmallTalk` are in the plugin; the real list is the folder `source/spriggit/Moth Priest - The Last Dusk.esp/Quests/`. What happens in the quest now: [stages.md](stages.md).

## The plugin

- **One plugin**, light (ESL-flagged `.esp`): up to 4,095 new records (0x001 to 0xFFF; before plugin version 1.71 it was 2,048, from 0x800). On 31 Dec 2026 it has 2,807. If it ever grows past the limit, it becomes a full plugin before release.
- **Name:** *The Last Dusk - A Moth Priest Quest*; the plugin is `Moth Priest - The Last Dusk.esp` (since 1 Jan 2027; before that `Moth Priest - Main Quest.esp`).
- **Masters:** start with `Skyrim.esm`. The Creation Kit adds a master by itself when we use a record from another file:
  - `Update.esm`, `Dawnguard.esm` (the Ancestor Glade, the Moth Priest outfit);
  - `Dragonborn.esm` (Apocrypha, for the Hall).
- **Never change vanilla records** for places many mods touch (Morthal, the Arcanaeum, Solitude, Old Hroldan): add new references, markers and notes instead.

## The book and the moths are inside (29 Dec)

*What the Lamp Saw* and *Duskwing Moths* are small mods of their own. Until 29 Dec the main quest needed both. Wasarion's decision: players install one mod, so everything the two hold is now in `Moth Priest - The Last Dusk.esp`.

| What | In the small mod | Here |
|---|---|---|
| the dream effect, the wing, the moth, the moth list, the spawner | Duskwing Moth 0x800 to 0x804 | 0xEF4 to 0xEF8 |
| the placed spawners and their landing markers | Duskwing Moth 0x810 and up | 0xEF9 to 0xF3C |
| the book | What the Lamp Saw 0x800 | 0xF3D |
| its copies in the Glade, at the Talos shrine, in the Arcanaeum | What the Lamp Saw 0x801 to 0x803 | 0xF3E to 0xF40 |

- The EditorIDs are the same as before, and so are the files (meshes, textures, one script).
- **Moths don't push bodies** (30 Dec, Wasarion's play-through: a moth moved a body at the Talos shrine near Riverwood). The game's own moth mesh, which ours is a copy of, is in the collision group *Projectile*, and that one hits dead bodies. Ours is now in *NonCollidable* (the layer number in the mesh's `bhkRigidBody`, 6 to 15, in both places). The player still catches it with E; an arrow or a spell no longer kills it. The game's group made for this, *Critter*, was tried first: then E doesn't find the moth.
- **The moths at that shrine stay on its ledge** (30 Dec). They fly straight from flower to flower, up to 1000 units from their spawner, and some of the flowers are 400 units down the cliff or 500 up, so they flew through the ground. That spawner (0xEF9) now has its own `fLeashLength` 350: the flowers on the ledge. A save that has been at the shrine keeps the old distance.
- **The small mods stay** for players who only want the book or the moths. A change to one of them has to be made here too.
- **Players who have the small mods should switch them off** when they install the main quest. With both on, two books lie in the same place and only ours starts the quest, and there are twice as many moths.
- **Start a new game after the change.** A save made with the two small mods still loads without them, but a book or a wing in the pack is gone. If the quest was running in that save, a moth or a wing can be missing later, because the save remembers the old records.
- **USSEP's repairs are kept:** USSEP gives two cells by Movarth's Lair their location, and the Ancestor Glade its climate. The Duskwing Moth plugin copies these places without the repairs, ours has them.

## Names

Every record we make starts with **`MPM_MQ_`** (Moth Priest Mods, Main Quest), for example `MPM_MQ_Quest`, `MPM_MQ_Luna`, `MPM_MQ_LunaFollowPackage`. Scripts use the same prefix: `MPM_MQ_WhisperScript.psc` (the dev kit names the ones it writes after the quest: `MPM_MQ_Quest_SetStageOnRead`). That keeps our records together in the CK and xEdit, and no other mod uses the prefix.

## Quests

| EditorID | What | Starts |
|---|---|---|
| `MPM_MQ_Quest` | The main quest: stages, journal, objectives, the story's aliases | when the book is read |
| `MPM_MQ_Whisper` | Luna's call: at night a Duskwing Moth comes to the player and a dream gives the clues | at stage 10, runs until the player reaches Morthal |
| `MPM_MQ_Trail` | Asking about the Dusk Wing: lines for Urag gro-Shub, the court wizards and Lami that lead to Solvig | at stage 10 |
| `MPM_MQ_SmallTalk` (0xF5C) | One greeting topic with 20 short lines, picked at random: Solvig and Luna before stage 30, Solvig at the mill's hour (32), both while the letter is on its way (39, only from 06:00 to 19:00, so not right after the supper) and after the fight (53 to 58; the "only a scratch" lines only if she was hurt, 52), Solvig while Luna is in Solitude (60 until an ending), Aurelian before the quest. Its priority (55) is below the main quest's (60), so the quest's own lines come first | always (*Start Game Enabled*, so it is in the `.seq` file, see jodanya.md) |
| `MPM_MQ_Courier` | The fallback: Solvig's letter through the vanilla courier, some days after the start | at stage 10, if the player has not reached Morthal |
| `MPM_MQ_Luna` | Luna herself: her home life, her follower handling, her comments on the way | game start (in the SEQ file) |
| `MPM_MQ_Shelur` | Shelur: meeting her at Old Hroldan, her story, her follower handling | game start (in the SEQ file) |

Splitting it like this keeps each quest small and lets parts start and stop on their own: the courier quest can shut itself down the moment the player finds Morthal by another way.

## The way in (how the quest starts)

Reading *What the Lamp Saw* starts the quest. The book is a record of our own (0xF3D, see "The book and the moths are inside") with the game's own book script, `DefaultOnReadSetQuestStageNotAlias`, set to stage 10 (it does nothing once the quest has got that far, so reading it again does nothing). The text and look are the same as in the lamp-book mod. (Vanilla does the same: a script on the book.)

This is set up in the Creation Kit (7 Dec 2026). Before that, the dev kit's `dialogue build` wrote our own script for it, `MPM_MQ_Quest_SetStageOnRead`, now removed. Copy the book's text in again after changing it in lamp-book, so our book has the new text. The quest itself is `Start: when a stage is set, once` (it waits for the book and never runs twice) and `Type: main` (the journal's main tab), and its alias `Luna` makes her essential while it runs; all in the same file.

Then three ways lead to Luna, so nobody gets stuck (decided 4 Dec 2026):
1. **Moth Whisper:** the next night, a Duskwing Moth near the player, a whisper, a dream with the clues (marsh, mill, moons in still water). Morthal becomes the objective.
2. **Solvig's trail:** asking scholars about the Dusk Wing.
3. **Courier:** Solvig's letter after a few days.

## Characters

| Who | Record | Notes |
|---|---|---|
| Luna | `MPM_MQ_Luna` (NPC_) | Nord woman, 16, blind, with a blindfold (29 Dec: the game's `DLC1ClothesMothPriestBlindfold`, put on by `MPM_MQ_LunaBlindfoldScript`; not in her outfit, because a changed outfit leaves her without clothes in a save that already knows her); Morthal; protected, unique; her own voice type, `MPM_LunaVoice` (30 Dec) |
| Solvig, Mani | `MPM_MQ_Solvig`, `MPM_MQ_Mani` | Luna's parents in Morthal (**Open**: are they alive in 4E 201) |
| Shelur gra-Bagrakh | `MPM_MQ_Shelur` | old Orc woman, two one-handed axes; Old Hroldan; old Orc female voice type, so every vanilla follower line works |

**One follower at a time.** A global variable, `MPM_MQ_ActiveCompanion` (0 none, 1 Luna, 2 Shelur), is set when one of them joins and cleared when she leaves. The "come with me" line of each has the condition "the other one is not with you". Both use our own follow packages through their quest aliases, not the vanilla follower quest, so the story controls them and they work beside follower frameworks.

## Places (from the story)

Morthal (Luna's home, the marsh where she went blind, the Movarth's Lair spot), the Arcanaeum (Urag), Solitude (the Dusk Wing hideout, mod t19), the dungeon where the Scroll waits (**Open**: new or vanilla), Old Hroldan (Shelur). New interiors are new CELL records; in vanilla places we only add references.

## Scripts we expect

| Script | On | Does |
|---|---|---|
| `DefaultOnReadSetQuestStageNotAlias` (the game's own) | the book | `OnRead`: start the quest (stage 10), once |
| `MPM_MQ_WhisperScript` | the whisper quest | waits for night, places a Duskwing Moth near the player, plays the whisper, shows the dream |
| stage and dialogue fragments | quests, lines, scenes | written by the dev kit from `dialogue/` (or the Creation Kit); their sources are in `mod/Source/Scripts` |

All tunable numbers (days before the courier, hours of the night) are global variables, so they can be changed in game without compiling.

## Voice and sound

- Luna, Jodanya, Brother Ulpius, Aurelian, Solvig and Velenne each have a voice type of their own (`MPM_LunaVoice` and so on, 30 Dec). With a vanilla voice type, a shout in a fight or small talk would come in a game actor's voice in between. The price: they have no such generic lines at all, only the ones we write. So Solvig, Luna and Aurelian have small talk for most of the times when none of the quest's lines fits: the quest `MPM_MQ_SmallTalk` in the table of quests above. E still brings no answer from Solvig between 40 and 53 and between 58 and 60, from Luna between 32 and 35 outside her talks, and from both in the evening and at night while the letter is on its way.
- Their lines are AI voices (Artlist), chosen by Wasarion. The `.fuz` files are in `mod/Sound/Voice/`. The dock song is AI-made too. So are Brother Severan's one line (`MPM_SeveranVoice`) and the three strange whispers in the Hall of Pinned Moths. Since 31 Dec **every line that the player can hear has a voice**. The stand-ins (Windows' own speech, on the PC only) that are left belong to lines nobody says: the leader's lines of the dock song in a woman's voice.
- Five of the game's own people speak **the game's own lines** in this quest (30 Dec): Urag, Farengar, Lami, Nelacar and Calixto. Each of our answers points at a whole line of the game's (*Share Response Data From Info* in the CK), so it has the person's own voice and our mod holds no file of Bethesda's. What such a line can't tell is on a piece of paper that the player gets: `MPM_MQ_SolvigNote` and `MPM_MQ_UragSlip`.
- **Morthal's townspeople** answer the question about Luna at the mill (0x15) with the game's "Of course." (`0DBA22`, 31 Dec). It is one of the game's shared lines, recorded in all 13 voices that they have. A line of ours would need 13 recordings, so the question tells what the answer can't.
- **Hermaeus Mora** speaks the game's own lines too (30 Dec), and his black book tells the rest: see [hall.md](hall.md), "His words".
- **Shahvee** and the other Argonians on Windhelm's docks answer the player with the game's own lines (30 Dec), and the song sheet tells the story: see [windhelm.md](windhelm.md). Their song is a recording (31 Dec): see windhelm.md, "The song (G1)".
- **Asked about Velenne** (branch `MPM_MQ_ScholarsBranch`, from stage 10, each person once; Urag and Farengar until 30, Lami until 35, because she lives in Morthal and 30 comes as soon as the player gets there), they give the player Solvig's note (0xF74), if it isn't in the pack already, and set stage 25:

| Who | Line, with its form ID in `Skyrim.esm` |
|---|---|
| Urag | "I don't know who told you that, but I'll do what I can. What we do have are plenty of books." (0E3025), then "It's all in this note." (0DBA27) |
| Farengar | "Yes, yes. What is it? We're all very busy here..." (03F520), then "It's all in this note." |
| Lami | "It's all in this note." |

- An answer borrows one line. For a second line, the first answer is an *Invisible Continue* that links to a small topic with the second one (`MPM_MQ_ScholarsNote`, 0xF72). Lines from the game's scenes can't be borrowed: we tried one, and the player's question was no longer offered.
- Shelur starts with a vanilla voice type, so generic lines work. Story lines are new: recorded or generated (marked as AI), turned into `.fuz` with `mpm voice`.
- Whispers and moth echoes: the menu music's whisper style, short, subtitled.

## From the writing workspace to the mod

Each story in `dusk-wing-writer/stories/<nn>-<slug>/` gives `quest.md` (stages, journal, dialogue) and `books/` (book and note texts in Skyrim markup). Those become records here. When story and quest disagree, the quest wins for gameplay and the story for tone.

## Building and checking

1. Write the story and `stages.md` (done together, before any building).
2. Build in steps, each testable on its own: the way in (book, stage 10, whisper), Morthal and Luna, the journey, the finale.
3. After each step: Check for Errors (xEdit), `record_conflicts` on the places we touch, `check_seq`, and a test in the Mod Dev profile with DevBench (`setstage`, `getstage`, journal), on a new game and with Alternate Start.
4. Keep the plugin in the repo as text too (Spriggit, `mpm spriggit`), so every change shows in a pull request.

## Open points

- Shelur's voice type; Solvig and Mani alive or not.
- The dungeon: a new one or a vanilla one with our additions.
- Whether the outfit (t16) and the spells (t25) are separate mods (masters) or part of this one.
- Shelur's place in the story: how the player meets her, and her role.
