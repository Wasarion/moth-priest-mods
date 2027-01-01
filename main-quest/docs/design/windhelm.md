# G0 to G3: the song, Shahvee and the lexicon (stages 80 to 85)

Build sheet, 20 Dec 2026 (plan t48, Part G); G1 to G3 are built (see each section). "What G0 found" was checked in the game's files and in the running game. The story is `quest.md`, "Stage 80 to 87: Windhelm", and `books/the-blind-one-who-walked.md`, both in dusk-wing-writer. The fight on the bridge (stage 87) has its own sheet, [bridge](bridge.md).

## The stages

| Stage | What happens | Set by | Piece |
|---|---|---|---|
| 75 (built) | Luna's whisper. Objective 75 points at Shahvee | the end of the whisper | F6 |
| 80 | The Argonians sing about a blind girl off a boat | the end of the first verse and chorus, or Shahvee's answer or the song sheet if one of them comes first | G1, G2 |
| 82 | The player learns Kota-Wasseek's story | Shahvee's answer, or reading the song sheet | G2 |
| 85 | The player has the lexicon | getting it, whichever way | G3 |

## What G0 found

**The docks by day (10:30).** Scouts-Many-Marshes walks back and forth with a crate. Neetrenaza hammers at a bench, Shahvee works at her tanning rack, Stands-In-Shallows carries between the quay and the far end.

| Who | Reference | Works around | Hours |
|---|---|---|---|
| Scouts-Many-Marshes | 0x01B140 | (138639, 33804) to (140589, 33685) | 8 to 20 |
| Neetrenaza | 0x01B13F | (139392, 34359) to (140540, 34880) | 9 to 19 |
| Stands-In-Shallows | 0x01B142 | (139953, 34853) to (142382, 36480) | 9 to 21 |
| Shahvee | 0x01B141 | (138889, 33669) | 9 to 21 |

They can be 3,500 units apart. The game drops subtitles beyond about 1,200 units (F4), so the one who **leads** the song must be near the player. Neetrenaza has the middle of the quay.

**The Argonian Assemblage** (door on the docks 0x0A17DE, cell 0x016776):
- The door was **locked** at 9:30, at 10:30 and at 22:30. Unlocked by script, it lets the player in, but it was locked again later. The lock isn't on the door's record in the game's files.
- Inside at night the player is **trespassing**, and soon has a bounty of 5 gold. The cell belongs to the Argonians' faction. With `Cell.SetPublic(True)` there was no trespass and no bounty.

**Calixto's house** (cell 0x016787): a shelf at (1616, −1504) holds his Dwarven bowls and cups. The board under them, at height 62, is empty but for a lantern at its right end. The lexicon belongs there. His door (0x016961) was open at 11 and locked at 21.

**His door without USSEP** (1 Jan 2027): the game's own schedule for him, `CalixtoRunsHisShop10x7` (035EA8), doesn't unlock the door. It is open at first, is locked from the first evening on, and then stays locked, so a player would have to pick the lock to get the lexicon. USSEP repairs it with the package flag *Unlock doors at package start*. Our plugin holds the same package with the same flag, and nothing else in it is changed. USSEP's own copy has the same flag; it also clears one package flag (0x100) that the Creation Kit gives no name to, as far as we know. With both mods on, ours is used if it loads last, and his door opens either way.

**The crates on the pier**, at (140750, 33600): Scouts passes them on every round. The song sheet goes there.

**USSEP** changes Calixto, his house and *Blood on the Ice*, and moves clutter on the docks. It changes none of the four dockworkers.

**Names:** no record of ours is called Bridge, DockSong, Lexicon, Severan or Elders yet, and nobody in Skyrim, Dawnguard or Dragonborn is called Severan or Tullo.

## The song (G1)

Built 20 Dec. What is in the plugin:

**The quest** `MPM_MQ_DockSong` (priority 60, not start-game enabled): stopped by stage 85 (G3). Its aliases are the four dockworkers, each *Unique Actor*, *Optional* and *Allow Reserved*, so a dead or missing singer never stops it, plus three empty ones the script fills: `Leader`, `Answer1`, `Answer2`. No script property points at a dockworker (F6).

**Started by the box, not by stage 75.** `MPM_MQ_DocksTrigger` starts the quest when the player walks in, from stage 75 until 85. This way a save already past stage 75 also gets the song. The box is a copy of the Hall's whisper trigger (a box placed by dragging `defaultBlankTrigger` has no size to set): centre 140500, 34750, size 4000 by 3900 by 800, so x 138500 to 142500 and y 32800 to 36700. The gate above the docks and the bridge are outside it. Script: `MPM_MQ_DocksTriggerScript`.

**When they sing** (`MPM_MQ_DockSongScript`, it looks every 4 seconds): the player is in the box, it is between 9 and 19, the player isn't fighting or talking, and a leader can sing. The leader is the nearest of the three men within 1000 units who is alive, loaded, awake and not in a scene or a fight. The answerers are the nearest others, Shahvee too, within 4000. Shahvee never leads: she has another voice.

**The scenes** `MPM_MQ_DockSongScene1` to `3`, one per verse: dialogue actions only, no packages, so the men go on hauling while they sing (checked in the game). The leader's lines have a forced subtitle; the answers "Ho!" don't. The end of verse 1 sets stage 80 (its last line's end fragment). Then verses 2 and 3. If the player walks off, fights or stage 85 comes, the verse stops; next time the song begins again at verse 1. After the whole song it rests 3 game hours.

**Stage 80:** journal entry, objective 75 completed, objective 80 *Ask Shahvee about the song* on her alias.

**The sheet** `MPM_MQ_DockSongSheet` (*The Blind One Who Walked*): a book with the song, and since 30 Dec the story on its back, on a crate at 140795, 33690. Nobody owns it: free to take.

**The recording (31 Dec).** AI-made with Artlist and chosen by Wasarion: a music model made the tune and the crew, and the AI voice "Shadow" sings the verses on that tune. The crew joins in the choruses. It is one song of two minutes, cut into the lines of the three scenes, so each line has its subtitle and the song can stop anywhere.

- The files are in `mod/Sound/Voice/`: 14 for the leader (`MaleArgonian`) and 28 for the "Ho!"s (`MaleArgonian` and `FemaleArgonian`, so Shahvee can answer too).
- **"Ho!" and the leader's next line play at the same time**, in the same phase of the scene. In the recording the "Ho!" falls on the beat right before the line, so the leader's file starts with a silence of that length. If you change one of the two, change the other.
- **The game waits about 0.65 seconds between two lines** (measured 31 Dec). So up to that much of the silence at the end of each line is cut away, and each verse keeps its beat. Between two verses the men rest for about 5 seconds, because the script looks at the docks every 4 seconds (`LookEvery`) before it starts the next one.
- The singer sings "a bundle **all** wrapped in reeds", so the subtitle and the song sheet say it too.
- The leader's lines for a woman's voice are never used, because only the three men lead. They have no recording.

**Tested in the game** (`mod.json`, from `MPM_G-Docks`): the song by day with stage 80, no song at night, walking off and back, another leader when Neetrenaza is dead, no song when all three men are dead. By hand also: a talk with Scouts pauses the song; nothing more after the whole song (the rest); nothing at the gate. Stage 85 stopping the song is tested in G3's tests. Known: a "Ho!" from far away may show no subtitle.

With the recording (31 Dec) two of these tests were run again: the whole song by day, and walking off and coming back. The others were not.

## Shahvee tells the story (G2)

Built 20 Dec with Scouts-Many-Marshes and stand-in voices. Changed 30 Dec: now **Shahvee** tells it, with lines the game already has in her voice, and the story itself is on the back of the song sheet. Her vanilla record and her own favour stay as they are.

**The talk**, in `MPM_MQ_Quest` (Player Dialogue tab), two Top-Level branches. The records keep their first names (`MPM_MQ_Scouts…`):

| Player says (topic) | She says (the game's own line) | Then |
|---|---|---|
| "What is that song about?" (`MPM_MQ_ScoutsSong`): stage 80 done, stage below 85 | "It's all in this note." (0DBA27) | gives the sheet, if the player hasn't got one, and sets 82 (`TIF__060002D5`); offers the two questions below |
| "Do your people know of a blind girl from Black Marsh?" (`MPM_MQ_ScoutsMarsh`): stage 75 done, 80 not done | the same | the same, and sets 80 first (`TIF__060002D7`) |
| "I'm going south, to the stone-folk's door." (`MPM_MQ_ScoutsWhereWent`): only Shahvee | "Be careful!" (06CB2C) | nothing |
| "Do you still have the speaking-thing?" (`MPM_MQ_ScoutsWhatHappened`): only Shahvee, and only if Calixto is dead (`GetDeadCount Calixto > 0`) | "Of course." (0DBA22) | gives the lexicon, which sets 85 (`TIF__060002D9`) |

- **The sheet's back** has the story in Shahvee's hand: Kota-Wasseek's name, where the stone-folk's door is, what the speaking-thing is, that Calixto has it now, and that she will buy it back if anything happens to him.
- **Reading the sheet is enough.** It lies on a crate by the pier, so a player may read it without asking anybody. From stage 75 on, reading it sets 80 and 82 too (`MPM_MQ_DockSongSheetScript`). Both ways go through `KnowStory` in `MPM_MQ_LexiconAliasScript`.
- **If Calixto is dead already**, asking or reading sets only 80. Objective 80 keeps pointing at Shahvee and the Assemblage stays open, until she (or one of the men) gives the lexicon. That sets 82 and 85 together.
- **If Shahvee is dead**, Scouts-Many-Marshes, Neetrenaza or Stands-In-Shallows answers. "It's all in this note." is recorded for their voice too (`MaleArgonian`). The other two lines aren't, so they don't have those questions. If Calixto is dead as well, they give the lexicon together with the sheet (`TellStory`).
- After stage 82 "What is that song about?" stays on offer until 85, so the player can come back when Calixto is dead.
- Three lines that fit better don't work: 056551 (about a Dwemer ruin), 02B99E ("Free me of my burden") and 02266A ("Please take the Lexicon."). The question isn't offered. All three belong to *Unfathomable Depths* (`MS04`). See [hall.md](hall.md), "Which lines can be borrowed".
- Every answer has `GetIsID` for who may say it, AND `GetIsAliasRef Teller`.

**The teller**, the alias `Teller` (26) of `MPM_MQ_Quest`: Optional and **Protected** (only the player can kill her), empty at first. A new alias in a quest that is already running stays empty in old saves, so a script fills it, not the quest's start.

**The box** `MPM_MQ_DocksTrigger` has a second script, `MPM_MQ_DocksTellerScript` (beside G1's `MPM_MQ_DocksTriggerScript`). Each time the player comes onto the docks:
- from stage 75 until 85 it picks the teller from the song quest's aliases: Shahvee, or if she is dead Scouts-Many-Marshes, Neetrenaza, or else Stands-In-Shallows. In a save from before 30 Dec Shahvee takes over from Scouts here;
- from stage 75 until 82 it makes the Argonian Assemblage public and unlocks its door (`0x0A17DE`), so the player can find her there at night without trespassing. The door locks itself again later, so this is done each time.
After stage 82 the next arrival on the docks makes the Assemblage private again.

**The markers** of objectives 75 and 80 are the alias `ScoutsManyMarshes` (25) and the teller. Alias 25 holds Shahvee now. It keeps its old name, because a running save would lose a renamed one. In a save from before 30 Dec it still holds Scouts, so the marker points at him too, until the lexicon is found.

**Objective 82** *Get the Dwemer lexicon from Calixto's House of Curiosities*: since G3 its marker is the lexicon on display (alias `Lexicon`). Journal entry 82: Kota-Wasseek's story, and that the song says she went south, to where the water falls.

**Voices:** the game's own lines, borrowed, not copied ([architecture.md](architecture.md), "Voice and sound"). Scouts's recorded story went with this change.

**Tested in the game** (`mod.json`, from `MPM_G-Docks`): Shahvee by day (the sheet, the door, stage 82, no second sheet, a deadly blow doesn't kill her); Calixto dead (she gives the lexicon); Shahvee and Calixto dead (Scouts gives both); the sheet read from its crate, with Calixto alive and dead; at night in the Assemblage (no bounty). **Not tested:** Neetrenaza and Stands-In-Shallows as tellers.

## The lexicon (G3)

Built 21 Dec. What is in the plugin:

**The item** `MPM_MQ_Lexicon` (0x2DF), *Dwemer Lexicon*: a copy of the game's *Runed Lexicon* (`DA04DweLexiconCubeRunes01`), with its model `Clutter\Dwemer\DweLexiconCubeRunes01.nif`. A new record, so *Discerning the Transmundane* (`DA04`) and *Unfathomable Depths* (`MS04`) never take it for theirs.

**On display** in Calixto's House of Curiosities: `MPM_MQ_LexiconDisplayRef` (0x2E1) at (1612, −1478, 66) on the free end of the board under his Dwarven bowls (Ysgramor's Soup Spoon and a lantern stand on the same board), and its card `MPM_MQ_LexiconCardRef` (0x2E2, the book `MPM_MQ_LexiconCard`, *Display Card*: "Dwarven lexicon. / Origin: the docks. / Purpose: unknown.") in front of it. Both new references, owned by Calixto, *Initially Disabled*, no respawn. His own displays aren't touched. The cell record in our plugin is only the copy the CK needs for the two references (the same as USSEP's).

**The alias `Lexicon`** (27) of `MPM_MQ_Quest`: *Optional* and *Quest Object* (it can't be sold or dropped), empty at first, with the script `MPM_MQ_LexiconAliasScript` (its properties auto-filled):
- **Stage 82** calls `Show()` before objective 82 is shown: if Calixto is alive, the lexicon and its card are switched on and the alias holds the lexicon, so objective 82's marker points at the shelf.
- **Taken from the shelf** (stolen, seen or not): the alias's `OnContainerChanged` sets stage 85. The lexicon in the pack is the shelf's own.
- **Bought** (`Sell`) or **given by the Argonians** (`Give`): a new lexicon is placed, held by the alias and put in the pack, and stage 85 is set. Stage 85 then switches the shelf's copy and its card off (`Finish`). So there is only ever one.

**Calixto's talk**, in `MPM_MQ_Quest`, branch `MPM_MQ_CalixtoBranch` (Top-Level). Every answer has `GetIsID Calixto`:

| Player says (topic) | Conditions | Calixto says | Then |
|---|---|---|---|
| "I'm looking for a Dwemer lexicon." (`MPM_MQ_CalixtoLexicon`) | stage 82 done, 85 not done | "Feast your eyes on my strange and wondrous collection of curiosities." (0E14D3) | offers the four below |
| "I'll take it. (500 gold)" (`MPM_MQ_CalixtoBuy`) | 83 not done; the player has 500 gold | "Gold solves most problems, doesn't it?" (0E0CC1) | takes 500 gold, gives the lexicon (`TIF__060002EA`) |
| the same | 83 not done; less gold | the game's own "I'm sorry, but you don't seem to have enough gold to pay for that." (shared from `PlayerHouseDecorateBroke`, recorded for his voice, `MaleOldKindly`) | nothing |
| "I'll take it. (200 gold)" (`MPM_MQ_CalixtoBuyLow`) | 83 done; 200 gold, or the same "not enough gold" | "For that price? Sure." (0E0CC2), or the same "not enough gold" | 200 gold (`TIF__060002EC`) |
| "It was meant for a reader, and I'm the reader. (Persuade)" (`MPM_MQ_CalixtoPersuade`) | 83 not done; the player's Speech ≥ `SpeechAverage` (50) | "Persistent, aren't you? Oh, very well. Who am I to stand in the way of curiosity?" (053324) | quiet stage 83, Speech XP through the game's `DialogueFavorGeneric` (`TIF__060002EE`); offers the 200 gold answer |
| the same | 83 not done; less Speech | "Very well, just let me know when you have the necessary funds." (0C6E2A) | offers the 500 gold answer again; the player may try again |
| "Another time." (`MPM_MQ_CalixtoLeave`) | | (nothing) | ends the talk |

**Calixto dead.** Shahvee's answer to *Do you still have the speaking-thing?* (`TIF__060002D9`, G2) gives the lexicon (`Give`) and so sets 85. It is on offer after *What is that song about?*, so it covers both cases: Calixto dead before 82, and Calixto dying while the lexicon is still on the shelf (then the player can also just take it there).

**Stage 85** (journal "I have the speaking-thing: a Dwemer lexicon. The song says Kota-Wasseek went south from Windhelm, to the stone-folk's door where the water falls."): objective 82 done, objective 85 *Find the Dwarven door where the water falls, south of Windhelm* shown. Its marker is the alias `Waterfall` (28), filled here with Broken Helm Hollow's map marker (`016219`, the game's own, persistent), about 1,100 units from the waterfall; Part H can point it at the door. The marker is found with `Game.GetFormFromFile`, so no property points at a vanilla reference. Stage 85 also stops the song's quest (G1), and clears the teller (whoever it was is no longer Protected).

**Quiet stage 83:** Calixto was talked down to 200 gold.

**Voices:** since 30 Dec all of Calixto's lines are the game's own, recorded for his voice `MaleOldKindly` ([architecture.md](architecture.md), "Voice and sound"; the numbers above are their form IDs in `Skyrim.esm`). "Another time." has no answer.

**Calixto is essential** in the game until *Blood on the Ice* (`MS11PreEssentializing`); the tests that kill him stop that quest first, as G2's did.

**Tested in the game** (`mod.json`, from `MPM_G-Docks`), nine tests: bought for 500 (gold taken, the shelf's copy and card gone, the song stopped, objectives 82 done and 85 shown); not enough gold, and *Another time*; persuaded, then 200; persuasion refused; taken from the shelf with Calixto away, and with him beside the player; Calixto dying after 82 (Shahvee gives it); Calixto's own museum tour still works; the Assemblage is private again after 82 (door locked, trespassing). G2's Calixto-dead test now also checks the lexicon and 85. **Not tested:** the bounty for a theft Calixto sees (the test picks the lexicon up by script, and the game gave no bounty for that; a pick-up by hand wasn't tried); the voices (stand-ins only).

## The test save

`MPM_G-Docks` (in `mod.json`): stage 75, 10 in the morning, by the gate above the docks and outside the song's trigger. Made once, from `MPM_F-Hall`: the deal is set by the console, the rest is the game's own. For G1 to G3. Tests set after it need no stage of their own: stage 75 has already run in it, so what stage 75 will do from G1 on (start the song's quest, fill the teller) the tests must do themselves.
