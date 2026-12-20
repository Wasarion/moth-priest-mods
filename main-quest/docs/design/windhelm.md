# G0 to G3: the song, Scouts-Many-Marshes and the lexicon (stages 80 to 85)

Build sheet, 20 Dec 2026 (plan t48, Part G). Nothing here is built yet; "What G0 found" was checked in the game's files and in the running game. The story is `quest.md`, "Stage 80 to 87: Windhelm", and `books/the-blind-one-who-walked.md`, both in dusk-wing-writer. The fight on the bridge (stage 87) has its own sheet, [bridge](bridge.md).

## The stages

| Stage | What happens | Set by | Piece |
|---|---|---|---|
| 75 (built) | Luna's whisper. Objective 75 points at Scouts-Many-Marshes | the end of the whisper | F6 |
| 80 | The Argonians sing about a blind girl off a boat | the end of the first verse and chorus, or Scouts's talk if the player asks first | G1, G2 |
| 82 | Scouts tells Kota-Wasseek's story | his answer about the speaking-thing | G2 |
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

**The crates on the pier**, at (140750, 33600): Scouts passes them on every round. The song sheet goes there.

**USSEP** changes Calixto, his house and *Blood on the Ice*, and moves clutter on the docks. It changes none of the four dockworkers.

**Names:** no record of ours is called Bridge, DockSong, Lexicon, Severan or Elders yet, and nobody in Skyrim, Dawnguard or Dragonborn is called Severan or Tullo.

## The song (G1)

Built 20 Dec. What is in the plugin:

**The quest** `MPM_MQ_DockSong` (priority 60, not start-game enabled): stopped by stage 85 (G3). Its aliases are the four dockworkers, each *Unique Actor*, *Optional* and *Allow Reserved*, so a dead or missing singer never stops it, plus three empty ones the script fills: `Leader`, `Answer1`, `Answer2`. No script property points at a dockworker (F6).

**Started by the box, not by stage 75.** `MPM_MQ_DocksTrigger` starts the quest when the player walks in, from stage 75 until 85. This way a save already past stage 75 also gets the song. The box is a copy of the Hall's whisper trigger (a box placed by dragging `defaultBlankTrigger` has no size to set): centre 140500, 34750, size 4000 by 3900 by 800, so x 138500 to 142500 and y 32800 to 36700. The gate above the docks and the bridge are outside it. Script: `MPM_MQ_DocksTriggerScript`.

**When they sing** (`MPM_MQ_DockSongScript`, it looks every 4 seconds): the player is in the box, it is between 9 and 19, the player isn't fighting or talking, and a leader can sing. The leader is the nearest of the three men within 1000 units who is alive, loaded, awake and not in a scene or a fight. The answerers are the nearest others, Shahvee too, within 4000. Shahvee never leads: she has another voice.

**The scenes** `MPM_MQ_DockSongScene1` to `3`, one per verse: dialogue actions only, no packages, so the men go on hauling while they sing (checked in the game). The leader's lines have a forced subtitle; the answers "Ho!" don't. The end of verse 1 sets stage 80 (its last line's end fragment). Then verses 2 and 3. If the player walks off, fights or stage 85 comes, the verse stops; next time the song begins again at verse 1. After the whole song it rests 3 game hours.

**Stage 80:** journal entry, objective 75 completed, objective 80 *Ask Scouts-Many-Marshes about the song* on his alias.

**The sheet** `MPM_MQ_DockSongSheet` (*The Blind One Who Walked*): a book with the story's full text, on a crate at 140795, 33690. Nobody owns it: free to take.

**Voices:** chanted stand-ins (Windows' voice) on the PC only. A sung recording can replace them later.

**Tested in the game** (`mod.json`, from `MPM_G-Docks`): the song by day with stage 80, no song at night, walking off and back, another leader when Neetrenaza is dead, no song when all three men are dead. By hand also: a talk with Scouts pauses the song; nothing more after the whole song (the rest); nothing at the gate. Not tested: stage 85 stopping the song (it comes in G3). Known: a "Ho!" from far away may show no subtitle.

## Scouts-Many-Marshes (G2)

A topic in `MPM_MQ_Quest`, from stage 75 until 82 is done. His vanilla record, favour and training stay as they are.

| Player says | He says | Then |
|---|---|---|
| "What is that song about?" (80 done), or "What do your people know about the Black Marsh and a blind girl?" (80 not done) | "The song? Old as the docks. Older…", then "Later a trader of ours came up the road…" | sets 80 if it isn't |
| "What happened to it?" | Calixto alive: "Someone was hungry…" / dead: "When the Butcher's things were sold off…", and he gives the lexicon | sets 82; dead: also 85 |
| "Where did she go?" | "South. Where the water falls, to the stone-folk's door…" | |

- Each answer is split, 150 characters at most.
- **The teller** is an alias, Protected from stage 75: Scouts, or if he is dead Neetrenaza, or Stands-In-Shallows.
- **At night** he is in the Assemblage. From 75 until 82 the quest keeps the cell public and unlocks the door when the player comes onto the docks (the same trigger). The unlocking is repeated, because the door locks itself again. At 82 the cell becomes private again; by then nobody needs to go in.

## The lexicon (G3)

**The item** `MPM_MQ_Lexicon`, *Dwemer Lexicon*: a new Misc Item with the game's model `Clutter\Dwemer\DweLexiconCubeRunes01.nif`. Never the game's own item: *Discerning the Transmundane* (`DA04`) and *Unfathomable Depths* (`MS04`) look for theirs. The alias `Lexicon` is *Optional* and *Quest Object*, so it can't be sold or dropped.

**On display:** one new reference on the empty board, about (1612, −1490, 62), owned by Calixto and *Initially Disabled*. Stage 82 switches it on if he is alive. Beside it the card: "Dwarven lexicon. Origin: the docks. Purpose: unknown."

**Ways to get it**, and all of them set 85:

| Way | How |
|---|---|
| Buy | "I'll take it. (500 gold)" |
| Persuade | "It was meant for a reader. I'm the reader. (Persuade)", Speech 50 (`SpeechAverage`), then 200 gold |
| Steal | take it from the shelf |
| From Scouts | Calixto is dead before 82, or dies while it is still on the shelf. The shelf's copy goes when Scouts gives it |

There is only ever one lexicon. **To check in G3:** whether the game keeps Calixto essential in a plain save. The files give him an essential alias in `MS11PreEssentializing`, but `IsEssential` said no while he wasn't loaded.

**Objective 85** points at the waterfall under Broken Helm Hollow (Wasarion, 20 Dec).

## The test save

`MPM_G-Docks` (in `mod.json`): stage 75, 10 in the morning, by the gate above the docks and outside the song's trigger. Made once, from `MPM_F-Hall`: the deal is set by the console, the rest is the game's own. For G1 to G3. Tests set after it need no stage of their own: stage 75 has already run in it, so what stage 75 will do from G1 on (start the song's quest, fill the teller) the tests must do themselves.
