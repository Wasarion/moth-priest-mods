# F0/F1/F3: *Index of Lost Things* (stages 70 to 75)

Build sheet, 18 Dec 2026 (plan t47, Part F). F1 and F3 were built on 19 Dec (see "Built (F1" and "Built (F3"), F6 on 20 Dec ("Luna's whisper on waking"). The story (`quest.md`, "Stage 70 to 75: Index of Lost Things"): a mage at the inn in Winterhold, Nelacar, gives the player a black book that Urag gro-Shub couldn't get rid of. Reading it pulls the player into Hermaeus Mora's Hall of Pinned Moths. The Hall itself is in [hall.md](hall.md).

## Changed on 29 Dec: the book is at the inn

In the first play-through (28 Dec) the quest stopped here: only students may enter the College, so most players never reach Urag in the Arcanaeum. Our tests had moved the player straight to Urag, so they never met the gate. Wasarion's decision: the player gets the book at the inn, the Frozen Hearth.

**Nelacar** (`01E7D5:Skyrim.esm`) hands it over. Nelacar is the game's own mage who lives there: once at the College, essential, and at home in the inn (every everyday package is for the inn, and so is the one from the College quest `MG05`). Urag stays in the Arcanaeum, because the game's own main quest needs him there. A player who does get in and asks Urag is sent on to Nelacar.

While the game's quest *The Black Star* has Nelacar in the middle of a talk of its own, that talk comes first. Ours is there again afterwards.

## The stages

| Stage | What happens | Set by | Piece |
|---|---|---|---|
| 26 (quiet) | It was Urag who answered at stage 25 | the end of his stage 25 answer | F1 |
| 65 (built) | Jodanya has told the player about the book. The book lies on the counter in Nelacar's room | her last line | E6, F1 |
| 70 | Nelacar gives the player the book | the end of his talk | F1 |
| 72 | The player is in the Hall | arriving there | F3 |
| 73 (quiet) | The talk with Mora is over, the way out opens | the answer to his offer in the black book | F5 |
| 75 | Back again, and Luna's whisper has been heard | the end of the whisper | F6 |

## The book (F1)

**The player's book**, `MPM_MQ_IndexOfLostThings`: a new Book record with the story's text and the game's own Black Book model (`DLC02\Clutter\DLC2BlackBook01.nif`), weight 1 and value 2000 like the game's own.
- It gets **none** of Dragonborn's Black Book script (see "What F0 found"), and not the flag *Can't Be Taken*.
- It is a quest item through a new alias, `IndexBook` (**Optional**, **Quest Object**), so it can't be sold, dropped or lost. Stage 70 makes the book, puts it in the alias, then in the pack. That is how Solvig's letter to the Moth Priest is given in this quest, and it also works in a running save, where a new alias is empty.

**The book on the counter**, `MPM_MQ_IndexDeskRef`: a book to look at only, so nobody can open it before Nelacar hands it over. It can't be picked up, read, stolen or knocked over.
- **Its base** is our own movable static `MPM_MQ_IndexCopy` (0x8EE), with the game's Black Book model. The game's own static of that book (`HighPolyDLC02BlackBook`) was used first, but a script can't move a static: "cannot be moved", says the Papyrus log.
- **Where:** it stands in the Arcanaeum, *Initially Disabled*. Stage 65 moves it to the counter in Nelacar's room, 241 west, 27 south and 82 up from the game's own marker `WinterholdNelacarRoomMarker` (024B7F), and switches it on. That is between the candle and the place where *The Black Star* puts Azura's Star for a moment. Stage 70 switches it off.
- **Why it is moved there:** a new reference in the inn would put the inn's cell into our plugin, and with it the inn's light and music. Many mods change those.
- If another mod hides it, nothing breaks: Nelacar still gives the book.

**Dragonborn.esm** becomes a master of the plugin. Every Special Edition has it.

## The talk (F1)

One top-level topic in our quest, `MPM_MQ_BlackBook`, for both Nelacar and Urag. The game's own records aren't changed.

- **The player:** "I've heard a black book turned up here."
- **Conditions:** the speaker, stage 65 is done, stage 70 isn't.

| Who answers | Responses (at most 150 characters each) |
|---|---|
| Nelacar | "It would seem so." (0DBA26) Then stage 70, and in the topic `MPM_MQ_BlackBookCareful`: "Careful with that." (0B823F) |
| Urag | "Well all right. Here, I scribbled down the last place I'd heard about. Check it out, but be careful." (028A06) Then the player gets his slip of paper, if it isn't in the pack already (`MPM_MQ_UragSlip`): "The black book: Nelacar has it, at the Frozen Hearth. / I threw it in the sea three times. It came back." |

Since 30 Dec these are the game's own lines, in the people's own voices ([architecture.md](architecture.md), "Voice and sound"). The numbers are the lines' form IDs in `Skyrim.esm`. What the old lines told is on Urag's slip and in the journal.

Only Nelacar's answer sets a stage: his first line carries the script, and it runs when that line ends. None is *Say Once*: the stage is what stops them, as everywhere in this quest.

**Nelacar's first line was another one until 1 Jan 2027:** "It's about time someone arrived. Here, make sure this is handled properly." (03DD2D, from the College quest `MGR10`). In a new game with only Skyrim and this mod, the player's question wasn't there, so the quest stopped in Winterhold. The game hides a question, without any error, when the line its answer borrows isn't in the game's memory, and this one was missing in the fresh games we looked in. In one game out of three the question did show; why isn't known. "It would seem so." is one of the game's shared lines (topic type `IDAT`), recorded in his voice (`MaleElfHaughty`). The quest's other 24 borrowed lines were all there in the two new games we looked in, but the ones that aren't shared lines (Mora's, Urag's, Farengar's and one of Calixto's, among others) could in principle go missing the same way. **Borrow shared lines where possible, and try each borrowed line in a new game without other mods.**

**Stage 26:** Urag's answer about Velenne (0x00E) also sets 26. Nothing reads it since 30 Dec: his "You again" (0x1CE) is gone, because the game has no recorded line for it. The stage stays, for games already begun.

**Stage 70** has the story's journal text and the objective *Read Index of Lost Things*, with no marker: the book is in the pack. Its fragment completes objective 65, gives the book, and switches the counter's copy off. Jodanya's "The book will wait" stops at 70 already (E6).

## Built (F1, 19 Dec)

| What | Record |
|---|---|
| The book `MPM_MQ_IndexOfLostThings` | 0x1CA |
| The counter's copy `MPM_MQ_IndexDeskRef` | 0x1CB |
| The movable static of the copy, `MPM_MQ_IndexCopy` (29 Dec) | 0x8EE |
| The branch `MPM_MQ_BlackBookBranch` (Top-Level) and topic `MPM_MQ_BlackBook` (29 Dec: before, `MPM_MQ_UragIndexBranch` and `MPM_MQ_UragIndex`) | 0x1CC, 0x1CD |
| Urag's pointer, Nelacar's answer, Nelacar's second line (topic, line) | 0x8ED, 0x1CF, 0xF76, 0xF77 |
| Urag's slip `MPM_MQ_UragSlip` | 0xF75 |
| The alias `Nelacar` (before 29 Dec: `Urag`) | 23 in `MPM_MQ_Quest` |
| The alias `IndexBook` (Optional, Quest Object) | 24 in `MPM_MQ_Quest` |

The fragments: stage 65 moves the copy to the inn and switches it on; stage 70 completes objective 65, gives the book, switches the copy off and shows objective 70. Urag's answer about Velenne (0x00E) sets 25, then 26; only its script changed. The Arcanaeum's own cell record in our plugin is the same as the game's and USSEP's.

**A game already at 65 when this comes in** never sees the copy at the inn. The old copy stays on Urag's counter until stage 70, and the marker still points at Urag, who sends the player on to Nelacar. Nelacar gives the book all the same.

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

## Built (F3, 19 Dec)

| What | Record |
|---|---|
| Where the player arrives, `MPM_MQ_PinnedHallMarker`, at (0, 0, 0) in the Hall | 0x1D9 |
| The way back, `MPM_MQ_IndexReturnMarker` | 0x1DA |
| The quest `MPM_MQ_Index`, with `MPM_MQ_IndexScript` | 0x1DB |
| The book's script, `MPM_MQ_IndexBookScript` | on 0x1CA |
| Stage 72, its journal text and objective 72 *Find the keeper of the index* | in `MPM_MQ_Quest` |

**How it fits together.** The book only tells the quest that it was opened. The quest does the rest: it waits for the book to close, asks whether the player may go, and then pulls the player in or brings the player back. It looks at where the player is (`MPM_MQ_PinnedHallLocation`), not at a note of its own, so it can't get out of step.

**Choices made while building:**
- **The quest isn't Start Game Enabled.** The book starts it the first time it is read, so it works in a game that is already running.
- **The return marker starts beside Urag's counter in the Arcanaeum.** Someone who gets into the Hall without the book (the console) still has a way out.
- **It refuses inside Dragonborn's own Apocrypha.** Otherwise our book could take the player out of the middle of one of the game's Black Books.
- **Switched-off fast travel doesn't count as "without control"**, as it does in Dragonborn outside Solstheim. Survival Mode keeps it off all the time.
- **A second reading while the first is handled does nothing.**
- **The weapon is checked after the book is closed**, when the controls are taken.
- **The messages are the game's own message boxes**, with an OK to press.
- **No stuck player without the book:** it is a quest item, so it can't be dropped, sold or stored.

**Followers stay behind**, as in Dragonborn, and are there when the player comes back. Nothing had to be built for that: the game doesn't bring them along. Dragonborn also plays a short scene with the follower; ours doesn't.

## Luna's whisper on waking (F6, 20 Dec)

The player has made the deal (73) and reads the way out. A few quiet seconds later a Duskwing Moth comes close, and Luna whispers in the player's head: "Swamp-folk sing in the cold city. The moths heard them." The end of the whisper sets stage 75: the journal, objective 73 completed, and objective 75 *Ask the Argonians of Windhelm about Black Marsh*, with its marker on Scouts-Many-Marshes. The moth flies off.

| What | Record |
|---|---|
| The quest `MPM_MQ_Waking`, with `MPM_MQ_WakingScript` | 0x299 |
| The scene `MPM_MQ_WakingScene` (in `MPM_MQ_Quest`), its topic and line | 0x29A, 0x29C, 0x29B |
| Stage 75, its journal text, objective 75, the alias `ScoutsManyMarshes` (25; since 30 Dec it holds Shahvee, and keeps its name for running saves) | in `MPM_MQ_Quest` |

**How it goes.** Stage 73 starts `MPM_MQ_Waking`. It looks at the player every 1.5 seconds, and whispers after three quiet looks in a row: out of the Hall, not fighting, in control, and in no talk (`MPM_MQ_TalkCheck`, as for the first whisper, A2). If something stops the whisper, it comes again at the next quiet moment. Stage 75 sends the moth away, and the quest stops.

**The voice** is made as in A2: the XMarker in `WhisperMarker`, through `SOMDialogue2D`, with a forced subtitle.

**Choices made while building:**
- **A new quest and script**, not more code in the first whisper's. A running save keeps the old script's state.
- **Scouts-Many-Marshes isn't changed**, nor Shahvee, who took his place on 30 Dec. A script property that points straight at him made the CK copy him and his cell (the Argonian Assemblage) into our plugin: he isn't persistent in the game, and the CK makes him so. Instead `MPM_MQ_Waking` has an alias, Unique Actor, which the game fills when the quest starts. Stage 75 passes him on to the Main Quest's own alias, which is empty in a game that was already running.
- **If he is dead, the alias stays empty:** objective 75 shows without a marker. What happens then is for Part G.
- **The book always works in the Hall** (`BookWorks` in `MPM_MQ_IndexScript`). Outside, it pulls at stages 70 to 74 only. A player who goes back in just as the whisper ends must still get out.
- **The player can catch the moth** while Luna whispers, and gets its wings. Stage 75 comes all the same.

## What F0 found

**USSEP and the Black Book scripts.** Both versions were decompiled and compared, function by function. The book's script, the controller, its player script and the Mora script of *At the Summit of Apocrypha* work **the same** with and without USSEP. One differs: `DLC2HermaeusMoraFaceFXScript` (Mora's faces). USSEP checks that each of its eight face slots is filled before switching it off. So F5 **fills all eight**, and the bug can't happen for players without USSEP either.

**The Arcanaeum in the Step list** (379 plugins, read as files, the profile not touched). On or at Urag's counter: the game's candles, wine and inkwell (left), the two *Discerning the Transmundane* books (x -34 and -63), and the Creation Club's Exotic Arrows at the far right (x 97 and 112). USSEP, USCCCP and Relighting Skyrim change references that are already there. AI Overhaul adds markers on the floor. **Nothing new stands at x 0 to 80**, and a picture from the game shows that stretch empty.

**Names.** Nothing in Skyrim, Dawnguard, Dragonborn or USSEP begins with `MPM_`, and the books, places, people and talking activators there have no "Index of Lost Things", "Pinned Moth" or "Pinned Hall".

**One of the game's Black Books, read in our Hall** (from its script, **not tried in the game**, F3 neither). Our Hall is neither Solstheim nor Apocrypha, so:
- **the first reading** takes the controls, moves nobody, gives the controls back, makes an **autosave**, and sets that book's own quest stage;
- **later readings** are refused, with a shake of the screen.

The player can't get stuck. It wasn't tried live because of that autosave: our tests never save.

## The test save

`MPM_F-Arcanaeum` (in `mod.json`): stage 65, beside Urag, by day. Made once, from `MPM_E-Library` and Jodanya's warning. It was made **before** F1, so stage 65 ran without the counter's copy: tests that need to see the copy start from `MPM_E-Library`, or switch it on first. The tests of F3 to F6 still begin beside Urag: they are about the book, not about where it was given.

## Tests for F1

1. **In through the inn's door** (29 Dec): from `MPM_E-Library`, after Jodanya's warning, the player goes in from the street. Objective 65 points at Nelacar, the copy is on the counter (picture) and can't be activated.
2. **Nelacar's talk:** both lines in order; stage 70; objective 65 completed, 70 shown; the book in the pack, held by `IndexBook`; the copy gone.
3. **Urag's pointer:** his line, and his slip in the pack. No book, no stage.
4. **Only once:** the topic is gone after stage 70.
5. **Urag, Farengar and Lami on Velenne:** each gives the answer and the note, but the player gets only one note. Urag's sets 25 and 26.
6. **Jodanya** no longer says "The book will wait" after 70.

All six passed on 19 Dec, when Urag still gave the book. The first four are new since 29 Dec. They are in `mod.json`, with (F1) in their names.

## Tests for F3

`MPM_F-Hall` (in `mod.json`) is the second test save of Part F: stage 72, just arrived in the Hall, the return marker beside Urag. Made once, from `MPM_F-Arcanaeum`. For F4 to F6.

Four tests in `mod.json`, with (F3) in their names:

1. **The pull and the way back:** stage 72, objectives 70 and 72, the tentacles gone, all controls back, and the player beside Urag again.
2. **Out before talking to Mora, in again, and out with a weapon drawn.**
3. **In a fight:** the game's message, and the player stays.
4. **Sitting:** the same.

The kit can't press keys in the pack. Test 1, 3 and 4 put the book on the floor with a script and read it there, which runs the book's own script. Where a test is in the Hall, it calls the quest's `BookRead`.

Tried by hand as well (19 Dec), with the book **read from the pack**: the pull and the way back, sitting, in a fight, with a sword drawn, with a follower, and on Solstheim. There, Dragonborn's *The Winds of Change* took the player to its own Apocrypha and back, and our book refused in the middle of it.

## Tests for F6

Five tests in `mod.json`, with (F6) in their names, from `MPM_F-Hall` with stage 73 set by the console:

1. **Back in the Arcanaeum:** nothing is heard while the player is still in the Hall. Outside, the whisper, stage 75 and its objectives, Shahvee in the alias, and the quest has stopped. The book does nothing more.
2. **Outdoors**, in Morthal.
3. **In a fight** with a frost troll: no whisper until the troll is dead.
4. **In a talk** with Urag: no whisper until the talk is over.
5. **Stage 75 while the player is in the Hall:** the book still brings the player out.

Catching the moth during the whisper was tried by hand.

## The whole of Part F (F7)

One more test in `mod.json`, with (F7) in its name, plays Part F from `MPM_F-Arcanaeum` without a single `setstage`: Nelacar's talk (70; Urag's until 29 Dec), the pull (72), the run past the cases, Mora's talk (73), the way out, Luna's whisper (75). On 20 Dec it passed, with all the tests of F1 to F6 and E6, and a new test of the first whisper (A2), which had only been tried by hand before.
