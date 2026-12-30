# What Jodanya won't send by moth (plan t46, piece E6, stage 65)

Build sheet, 18 Dec 2026. The story (`quest.md`, "Stage 65, what Jodanya won't send by moth"): in the library, once Luna and Jodanya have had their talk, Jodanya tells the player in person about the black book. The next step is Nelacar, at the inn in Winterhold. (Until 29 Dec it was Urag gro-Shub in the Arcanaeum; [index.md](index.md) says why it changed.)

**Stage numbers.** t46 wrote "stage 61 done" for this talk. E4 used 61 and 62, and the library scene ends on **63**, so the talk waits for **63**.

## The talk

The player talks to Jodanya (objective 60, "Speak with Jodanya", still points at her) and she begins by herself. The story gives the player no words here, so there is no player line to write.

A **Blocking** branch, `MPM_MQ_JodanyaWarningBranch`: its first topic takes the place of her greeting. The story has three paragraphs, so there are three topics, each going on to the next by itself (*Invisible Continue*). This is how the game's own `CW01RikkeGreet` (Legate Rikke in the Civil War) is made: Blocking, `IsInDialogueWithPlayer`, Invisible Continue.

| Topic | Jodanya's responses (at most 150 characters each) | Then |
|---|---|---|
| `MPM_MQ_JodanyaWarningMoths` (start) | 1. "There are things I won't trust to a whisper. Something patient has always listened in on the moths, and lately it has begun to answer." | goes on to the next |
| `MPM_MQ_JodanyaWarningBook` | 1. "My moths go where lamps burn. Libraries burn a great many. A black book has come to the College in Winterhold." 2. "No one put it there, and no one remembers it arriving. Urag, who keeps the library, has sent it down to the inn, to a mage named Nelacar." | goes on to the next |
| `MPM_MQ_JodanyaWarningDoors` | 1. "Books like that one are doors. Don't open it until you know who is waiting on the other side." 2. "You are going to open it anyway, of course. Everyone does." | **Goodbye**; end fragment: stage 65 |

- **Conditions** on all three: `GetIsID MPM_MQ_Jodanya`, `GetStageDone 63 == 1`, `GetStageDone 65 == 0`. The first also has `IsInDialogueWithPlayer == 1`, so she doesn't begin it at a player who only walks past (a Blocking start is also the Hello).
- **The pause** before "You'll open it anyway" is the gap between two responses. A longer one belongs in the recording.
- A player who walks away in the middle hears it from the start next time: only the last line sets the stage.

## Stage 65

- **Journal**: "Jodanya would not trust this to the moths, because something listens to them now. A black book has appeared at the College in Winterhold, and no one remembers it arriving. Urag gro-Shub has sent it down to the inn, the Frozen Hearth, to a mage named Nelacar. Jodanya told me not to open it until I know who is on the other side."
- **Objective 65**, "Ask Nelacar about the black book", on the `Nelacar` alias.
- **Fragment**, in this order:
  1. `SetObjectiveCompleted(60)`;
  2. `Alias_Nelacar.ForceRefTo(NelacarREF)` (the test saves hold a running quest, where a new alias is empty: rule 4);
  3. `SetObjectiveDisplayed(65)`;
  4. the copy of the black book is moved to Nelacar's counter, turned and switched on ([index.md](index.md)).
- **The `Nelacar` alias:** Unique Actor `Nelacar` (Skyrim.esm 01E7D5), **Optional** and **Allow Reserved**, as the game's main quest does with Urag (`MQ204` "Lorekeeper", `MQ205` "Urag"). Optional, so our quest still starts without him; Allow Reserved, so *The Black Star*, which uses Nelacar, doesn't stop ours. Nelacar's own records aren't changed. Nelacar is Essential in the game.

## After the talk

- **The door stays open** (question 5): stage 60 unlocked it and made the library public. Nothing locks it again.
- **Jodanya's greetings**, approved by Wasarion on 18 Dec. Her voice type is our own, so the game has no greeting for her. Both are in the quest's greetings topic (`MPM_MQ_LunaHellos`, which all our people share), for Jodanya once stage 65 is done; the game picks one at random:
  - "Winterhold is a long walk. The book will wait. That is what worries me." Only before stage 70, because the player has the book after that.
  - "Mind the lamps. Luna is still learning which ones are for people." No end.
- Luna has greetings of her own since 28 Dec (road.md, "What she says on the way").

## Tests (mod.json), from `MPM_E-Library`

1. **The warning:** the player talks to Jodanya; her five responses in order; stage 65; objective 60 completed, 65 shown; the alias `Nelacar` holds Nelacar. Then out of the library and back in through the door: it isn't locked, and the player isn't trespassing.
2. **She says it once:** talking to her again doesn't start the warning.
3. **The marker:** the player walks into the inn through its street door, and the objective's marker points at Nelacar (picture).
4. **The greetings:** neither is said before stage 65; after it, both are heard in ten talks.

## Voices

The five responses and the two greetings. Real voices since 30 Dec (`architecture.md`, "Voice and sound").

## Not in E6

- Nelacar's answer and the black book, *Index of Lost Things* (stage 70, Part F).

## Built (18 Dec 2026)

| Record | ID |
|---|---|
| branch `MPM_MQ_JodanyaWarningBranch` | 0x1C1 |
| topics `...WarningMoths`, `...WarningBook`, `...WarningDoors` | 0x1C2, 0x1C3, 0x1C4 |
| their lines: Moths, Book, Doors (script `TIF__050001C7`) | 0x1C6, 0x1C5, 0x1C7 |
| greetings "Winterhold is a long walk", "Mind the lamps" | 0x1C8, 0x1C9 |
| alias `Nelacar` (before 29 Dec: `Urag`) | alias 23 |

The header's next ID is 0xD82 again.
