# F0/F1/F3: *Index of Lost Things* (stages 70 to 75)

Build sheet, 18 Dec 2026 (plan t47, Part F). F1 was built on 19 Dec (see "Built"). The story (`quest.md`, "Stage 70 to 75: Index of Lost Things"): Urag gro-Shub gives the player a black book that keeps coming back to his shelf. Reading it pulls the player into Hermaeus Mora's Hall of Pinned Moths. The Hall itself is in [hall.md](hall.md).

## The stages

| Stage | What happens | Set by | Piece |
|---|---|---|---|
| 26 (quiet) | It was Urag who answered at stage 25 | the end of his stage 25 answer | F1 |
| 65 (built) | Jodanya has told the player about the book. From F1 on, the book also lies on Urag's counter | her last line | E6, F1 |
| 70 | Urag gives the player the book | the end of his talk | F1 |
| 72 | The player is in the Hall | arriving there | F3 |
| 73 (quiet) | The talk with Mora is over, the way out opens | his last line | F5 |
| 75 | Back again, and Luna's whisper has been heard | the end of the whisper | F6 |

## The book (F1)

**The player's book**, `MPM_MQ_IndexOfLostThings`: a new Book record with the story's text and the game's own Black Book model (`DLC02\Clutter\DLC2BlackBook01.nif`), weight 1 and value 2000 like the game's own.
- It gets **none** of Dragonborn's Black Book script (see "What F0 found"), and not the flag *Can't Be Taken*.
- It is a quest item through a new alias, `IndexBook` (**Optional**, **Quest Object**), so it can't be sold, dropped or lost. Stage 70 makes the book, puts it in the alias, then in the pack. That is how Solvig's letter to the Moth Priest is given in this quest, and it also works in a running save, where a new alias is empty.

**The book on the counter**, `MPM_MQ_IndexDeskRef`: the game's own *static* of the same book, `HighPolyDLC02BlackBook` (Dragonborn.esm 025A36). A static can be seen but not picked up, read, stolen or knocked over, so nobody can open it before Urag hands it over. One new reference, no new record.
- **Where:** on the empty stretch of Urag's counter, to the right of his hands as the player faces him: x 55, y 417, z 81.8, turned 345 degrees, in `WinterholdCollegeArcanaeum`. The height is set by hand: the static has no collision, so the Creation Kit's *F* (fall) sinks it into the wood.
- **When:** *Initially Disabled*. Stage 65 switches it on, stage 70 switches it off.
- If another mod hides it, nothing breaks: Urag still gives the book.

**Dragonborn.esm** becomes a master of the plugin. Every Special Edition has it.

## Urag's talk (F1)

A top-level topic in our quest, as his stage 25 answer is. His own records aren't changed.

- **The player:** "I've heard a black book turned up here."
- **Conditions:** the speaker is Urag, stage 65 is done, stage 70 isn't.

| Who hears it | Urag's responses (at most 150 characters each) |
|---|---|
| Only if stage 26 is done | "You again. First the herb-woman's heretics, now this. You keep strange reading." |
| Everyone | 1. "The black book? Good. Take it. I've thrown it into the Sea of Ghosts three times. Every morning it's back on the shelf. Dry." 2. "I've never been so insulted by a book." 3. "Take it away. If you bring it back, I'll break your arm." |

Two versions of the answer: the one with the extra line stands **first**, because the game takes the first whose conditions fit. Both end the talk and set stage 70. Not *Say Once*: the stage is what stops them, as everywhere in this quest.

**Stage 26:** Urag's old answer (0x00E) now also sets 26. A save where he answered before F1 has no 26, and he skips the extra line.

**Stage 70** has the story's journal text and the objective *Read Index of Lost Things*, with no marker: the book is in the pack. Its fragment completes objective 65, gives the book, and switches the counter's copy off. Jodanya's "The book will wait" stops at 70 already (E6).

## Built (F1, 19 Dec)

| What | Record |
|---|---|
| The book `MPM_MQ_IndexOfLostThings` | 0x1CA |
| The counter's copy `MPM_MQ_IndexDeskRef` | 0x1CB |
| Urag's branch `MPM_MQ_UragIndexBranch` (Top-Level) and topic `MPM_MQ_UragIndex` | 0x1CC, 0x1CD |
| His answer with "You again" (needs 26), then the one for everyone | 0x1CE, 0x1CF |
| The alias `IndexBook` (Optional, Quest Object) | 24 in `MPM_MQ_Quest` |

The fragments: stage 65 switches the copy on; stage 70 completes objective 65, gives the book, switches the copy off and shows objective 70. Urag's answer about Velenne (0x00E) sets 25, then 26; only its script changed. The Arcanaeum's own cell record in our plugin is the same as the game's and USSEP's.

**A game already past 65 when F1 comes in** never sees the copy on the counter. Urag gives the book all the same.

## The pull (F3)

**Once the player closes the book** (Wasarion's choice, 18 Dec), not as it opens. `OnRead` comes as the book opens, and `Utility.Wait` stands still while a menu is open. So a short wait after `OnRead` ends only when the book is closed, with no menu tricks.

The steps are Dragonborn's own (`DLC2BookDungeonControllerScript`), in its order:

1. Wait 1.5 seconds. Is the player fighting, sitting, or without control? Then nothing happens, with the game's own messages: `DLC2BookFailureCombatMSG` (01FF37, "You can't read this while in combat.") or `DLC2BookFailureGenericMSG` (01FF38, "You are unable to concentrate on what you're reading.").
2. Take the controls away. Wait 2 seconds if a weapon was drawn.
3. Remember the place: a marker of our own moves to the player. (Dragonborn uses `TamrielMarker`, which is its own. We don't touch it.)
4. Third person, the tentacles (`DLC2ApocryphaBookWarpArmor`, `IdleDLC2TentacleWarpBook`), the screen effect `DLC2ApocryphaBookEnter` and its sound, 5 seconds.
5. Black (`FadeToBlackHoldImod`), tentacles off, move to the Hall, and `DLC2ApocryphaBookExit` fades in. Controls back. Stage 72.

**The way out** is the same book, read in the Hall: the player can't be hurt, `DLC2ApocryphaRewardBookEnter` for 1.5 seconds, back to the marker, `DLC2ApocryphaRewardBookExit` for 3 seconds. Dragonborn then puts the weapons in both hands right again, and so do we.

**Every path that takes the controls must give them back.** F3 tests the way out first.

**When the book does what:**

| Where and when | Reading it |
|---|---|
| Outside the Hall, stage 70 to 74 | pulls the player in |
| In the Hall | brings the player back |
| After stage 75 | opens as a normal book, until a later part |

**Ours differs from Dragonborn in two ways, on purpose:** it works anywhere, and it doesn't ask the game for an autosave.

It all lives in a small quest of our own, `MPM_MQ_Index`, with new scripts.

## What F0 found

**USSEP and the Black Book scripts.** Both versions were decompiled and compared, function by function. The book's script, the controller, its player script and the Mora script of *At the Summit of Apocrypha* work **the same** with and without USSEP. One differs: `DLC2HermaeusMoraFaceFXScript` (Mora's faces). USSEP checks that each of its eight face slots is filled before switching it off. So F5 **fills all eight**, and the bug can't happen for players without USSEP either.

**The Arcanaeum in the Step list** (379 plugins, read as files, the profile not touched). On or at Urag's counter: the game's candles, wine and inkwell (left), the two *Discerning the Transmundane* books (x -34 and -63), and the Creation Club's Exotic Arrows at the far right (x 97 and 112). USSEP, USCCCP and Relighting Skyrim change references that are already there. AI Overhaul adds markers on the floor. **Nothing new stands at x 0 to 80**, and a picture from the game shows that stretch empty.

**Names.** Nothing in Skyrim, Dawnguard, Dragonborn or USSEP begins with `MPM_`, and the books, places, people and talking activators there have no "Index of Lost Things", "Pinned Moth" or "Pinned Hall".

**One of the game's Black Books, read in our Hall** (from its script, **not tried in the game**). Our Hall is neither Solstheim nor Apocrypha, so:
- **the first reading** takes the controls, moves nobody, gives the controls back, makes an **autosave**, and sets that book's own quest stage;
- **later readings** are refused, with a shake of the screen.

The player can't get stuck. It wasn't tried live because of that autosave: our tests never save.

## The test save

`MPM_F-Arcanaeum` (in `mod.json`): stage 65, beside Urag, by day. Made once, from `MPM_E-Library` and Jodanya's warning. It was made **before** F1, so stage 65 ran without the counter's copy: tests that need to see the copy start from `MPM_E-Library`, or switch it on first.

## Tests for F1

1. **The counter:** from `MPM_E-Library`, after Jodanya's warning the copy is on the counter (picture), and can't be activated.
2. **The talk without 26:** his three responses in order; stage 70; objective 65 completed, 70 shown; the book in the pack, held by `IndexBook`; the counter's copy gone.
3. **The talk with 26:** "You again" comes first, then the same.
4. **Only once:** the topic is gone after stage 70.
5. **His stage 25 answer** sets 25 and 26.
6. **Jodanya** no longer says "The book will wait" after 70.

All six pass (19 Dec). They are in `mod.json`, with (F1) in their names.
