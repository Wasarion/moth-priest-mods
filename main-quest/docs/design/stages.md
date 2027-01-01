# Main quest: stages

The quest `MPM_MQ_Quest` (*The Last Dusk*), as it is in the plugin on 31 Dec 2026 (Parts A to I). The journal lines and objectives are the story's own (`quest.md` in the writing workspace); their full text is in the plugin's text, `source/spriggit/`. All stages are built.

Stage numbers leave gaps, so new stages can go in between later, as vanilla quests do. A **quiet** stage has no journal entry: it only marks that something has happened.

| Stage | What happens | Set by | Journal | Objective shown | Piece |
|---|---|---|---|---|---|
| 0 | Not started | | | | |
| 10 | The player reads *What the Lamp Saw* | the book's script (`DefaultOnReadSetQuestStageNotAlias`) | yes | 10 *Learn more about Velenne the Unlit and her followers* | A1 |
| 20 | The first night after reading: a Duskwing Moth, and the whisper "Who reads the Lamp?" | the end of `MPM_MQ_WhisperScene` | yes | 20 *Find a bed and sleep* | A2 |
| 22 | The dream: with the next whole sleep after 20. A player who goes to bed before the moth has come, in a sleep that touches the night (20:00 to 5:00), hears the whisper in the sleep (that sets 20) and the dream right after it | the end of `MPM_MQ_DreamScene`; the player alias script if the scene breaks off | yes | 22 *Find the place from the dream* (Morthal) | A3 |
| 25 | A scholar (Urag, Farengar or Lami) hands over Solvig's note | the end of their answer | yes | 25 *Speak to Solvig in Morthal* | A4 |
| 26 | Quiet: it was Urag who answered at 25. Nothing reads it since 30 Dec | the end of Urag's answer | | | F1 |
| 27 | The courier brings Solvig's letter, if nothing else led the player to Morthal | picking up the letter | yes | 25 *Speak to Solvig in Morthal* | A5 |
| 30 | The player reaches Morthal | `MPM_MQ_PlayerAliasScript` (the player's location) | yes, two versions: with or without the dream (22) | 30 *Meet Luna at the lumber mill at dusk* | A6 |
| 32 | Luna at the mill, and her question about the book | the end of her talk | yes, two versions: with or without the dream (22) | 32 *Wait with Luna until dark* | B4 |
| 35 | Full dark: the moths cover Luna and Velenne speaks | the last line of `MPM_MQ_DuskScene` | yes | 36 *Ask Aurelian Sevo at the Ancestor Glade*, and 37 *Have supper at Solvig's house* (Solvig) | B5 |
| 37 | Solvig has given the soup and *A Letter for the Moth Priest* | `MPM_MQ_SolvigAliasScript` | yes (29 Dec) | 37 completed | B6 |
| 38 | Quiet: Luna's line about the letter is said | the end of her line | | | B6 |
| 39 | Quiet: Solvig's answer is said | the end of her line | | | B6 |
| 40 | The Moth Priest keeps Luna's letter and says no | the end of his talk | yes | 40 *Return to Luna in Morthal* | C3 |
| 45 | Optional: the player reads his copy of the letter to the Cult | the letter's script (as the book's) | yes | 45 *Warn Luna in Morthal* (in place of 40) | C4 |
| 50 | The player comes in sight of the house: Brother Ulpius and his hired swords are at the door | the trigger `MPM_MQ_AmbushTrigger` | yes | 50 *Defend Luna and Solvig* | C5, C6 |
| 51 | Quiet: the two lines are said, the fight starts | the end of `MPM_MQ_AmbushScene`; at once if Ulpius was attacked from afar first | | | C6 |
| 52 | Quiet: Solvig goes down (she lives), and Luna throws Wing Dust | `MPM_MQ_SolvigFightScript` | | | C6 |
| 53 | Ulpius yields | `MPM_MQ_UlpiusYieldScript` | yes | 53 *Decide what to do with Brother Ulpius* | C7 |
| 54 | Quiet: the player lets him go | the end of that answer | | 54 *Read the Writ of the Elder Priests*, if it isn't read yet (1 Jan; also when Ulpius is killed and the player has the writ). Done at 55 | C7 |
| 55 | The player reads the Cult's writ | the writ's script (as the book's) | yes | 55 *Wait in Solvig's house until dark* (Solvig; not before Ulpius has yielded, 53) | C7 |
| 58 | That night: Jodanya's moth, and Solvig sends Luna away with the player | the end of `MPM_MQ_NightScene` | yes | 55 completed, 58 *Bring Luna to Solitude* and 59 *Find the lamp lit at noon* | C8, C9 |
| 59 | Quiet: on reaching Solitude with the player, Luna gives a hint. Objective 59's marker now points at the lamp | `MPM_MQ_PlayerSolitudeScript` | | | E4 |
| 60 | The player and Luna are at the lamp. Jodanya unlocks the door, and the library is public from now on | the trigger `MPM_MQ_LampTrigger` | yes | 60 *Speak with Jodanya* | E4 |
| 61 | Quiet: the talk at the door is over. It sets 62 at once | the end of either answer | | | E4 |
| 62 | Quiet: Luna and Jodanya go in | stage 61 | | | E4 |
| 63 | Quiet: Luna and Jodanya have had their talk in the library | the end of `MPM_MQ_LibraryScene` | | | E5 |
| 65 | Jodanya tells the player what she won't send by moth: a black book from the College, now with Nelacar at the inn in Winterhold | the end of her last line | yes | 65 *Ask Nelacar about the black book* (Nelacar) | E6 |
| 70 | Nelacar gives the player the black book, *Index of Lost Things* | the end of Nelacar's answer | yes | 70 *Read Index of Lost Things* (no marker: it is in the pack) | F1 |
| 72 | The player is in the Hall of Pinned Moths, in Apocrypha | the book's quest `MPM_MQ_Index`, as the player arrives | yes | 72 *Find the keeper of the index* (no marker: the Hall has one way to go) | F3 |
| 73 (quiet) | The talk with Hermaeus Mora is over: the player has agreed, or asked what happens on refusing | the answer to his offer, which stands in the black book (`MPM_MQ_Mora`) | | 73 *Read the book again to leave Apocrypha* (no marker: the book is in the pack) | F5 |
| 75 | Back from Apocrypha, the player has heard Luna's whisper: "Swamp-folk sing in the cold city." | the end of the whisper (`MPM_MQ_WakingScene`) | yes | 75 *Ask the Argonians of Windhelm about Black Marsh* (Shahvee) | F6 |
| 80 | The Argonians on Windhelm's docks sing about a blind girl off a boat | the end of the song's first verse (`MPM_MQ_DockSongScene1`) | yes | 80 *Ask Shahvee about the song* (Shahvee) | G1 |
| 82 | The player knows Kota-Wasseek's story and where the speaking-thing went: it is on the back of the song sheet | Shahvee's answer (or, if she is dead, another dockworker's), who gives the sheet, or reading the sheet. Both set 80 first if the song wasn't heard (`KnowStory` in `MPM_MQ_LexiconAliasScript`). If Calixto is dead, 82 comes together with 85, when they give the lexicon | yes | 82 *Get the Dwemer lexicon from Calixto's House of Curiosities* (marker: the lexicon on display, alias `Lexicon`, since G3); 80 also points at the teller (alias `Teller`) | G2 |
| 83 | Quiet: Calixto was talked down to 200 gold | his answer to the Persuade line, if the player's Speech is at least 50 (`MPM_MQ_CalixtoPersuade`) | no | | G3 |
| 85 | The player has the Dwemer lexicon | buying it from Calixto (500, or 200 after 83), taking it from his shelf, or Shahvee giving it when Calixto is dead (`MPM_MQ_LexiconAliasScript`) | yes | 85 *Find the Dwarven door where the water falls, south of Windhelm* (alias `Waterfall`: for now Broken Helm Hollow's map marker). Stops the song (`MPM_MQ_DockSong`) and switches the shelf's copy off | G3 |
| 87 | The player has the Elders' reply, from Ulpius on Windhelm's bridge, or from Severan's body | Ulpius gives it after he yields, or the player takes it from dead Severan (`MPM_MQ_BridgeScript`, quest `MPM_MQ_Bridge`, started at 85) | yes | none of its own: 85 stays. Three journal texts: Ulpius on the bridge, Ulpius below the waterfall, and one if he is dead | G5, H7 |
| 88 | Brother Ulpius gave the letter, and the player killed him all the same | his death in the last fight, or on his way while the place is still loaded (`MPM_MQ_BridgeScript`); not once stage 90 is done | yes | none of its own | G5, H7 (29 Dec) |
| 90 | The player stands at the door below the waterfall with the lexicon | the box before the door (`MPM_MQ_KagrDoorTrigger`) | yes | 90 *Open the door with the lexicon* | H1 |
| 91 | The player is in Kota-Wasseek's room | the box in her doorway, or reading her journal | yes | 91 *Read Kota-Wasseek's journal* | H2 |
| 93 | The player has read her journal | closing the journal | yes | 93 *Find the Scroll in the deepest room* (`Waterfall`, moved to the deepest room) | H2 |
| 95 | The way to the casing is free | the Centurion's death (`MPM_MQ_CenturionAliasScript`), or touching a dial while he lives | yes, two texts: he is dead, or he isn't | 95 *Open the casing* | H5, H6 |
| 97 | The casing is open and the player has the Scroll | the last right dial (`MPM_MQ_CasingScript`) | yes | 97 *Leave the ruin with the Scroll* (`Waterfall`, moved back to the outside door); done when 100 comes outside | H6 |
| 100 | The player is out of the ruin with the Scroll, and chooses | `MPM_MQ_PlayerChoiceScript`, on a change of place or on loading | yes | 100 *Read Index of Lost Things to bring the Scroll to Hermaeus Mora* and 101 *Bring the Scroll to Luna in Solitude* (alias `Luna`), together | I1 |
| 110 | Ending A: Hermaeus Mora has the open Scroll | the end of his last line | yes | 100 completed, 101 hidden | I1, I3 |
| 115 | Ending B: the Scroll is handed over in the library | the end of that talk | only by day (5:00 to 20:00) with the eye never turned: then the attack waits for the night, and the text says so | 101 completed, 100 hidden, 120 *Defend the library* | I1, I4 |
| 120 | Ending B: the attack begins | the first night in the library after 115 | yes, two versions: "That night", or "At once" by day with the eye turned | 120 stays | I1, I4 |
| 125 | Ending B: Velenne's farewell is over. Two journal texts: with 87 done, also why nobody burns Solvig's house | the end of the scene | yes | | I1, I4 |
| 130 | Ending C: Hermaeus Mora has the Scroll in its closed casing | the end of his last line | yes | 100 completed, 101 hidden, 130 *Tell Luna in Solitude* | I1, I2 |
| 135 | Ending C: Luna and Jodanya know | the end of the scene | yes | 130 completed | I1, I2 |
| 200 | The quest is complete, and keeps running | the end of each ending | the log entry *Complete Quest*, no text | all that show are completed | I2 to I5 |

**20, 22, 25 and 27** can come in any order, and do nothing once the player has reached Morthal (30).

**The plans used older numbers.** t46 says "stage 61" for the end of the library scene. The door talk took 61 and 62, so the library scene ends on **63**, and Jodanya's warning waits for 63.

**No "You feel rested" before the dream** (30 Dec, Wasarion's play-through). The notice and the bonus come from the game's own quest `PlayerSleepQuest` as a sleep ends, so the notice showed before the dream. In the dream's sleep `RestedNotice(False)` in `MPM_MQ_PlayerAliasScript` has that quest not hear the sleep; on waking from the dream, or from a sleep cut short, it hears the next ones again. So a dream sleep that is cut short gives no rested bonus either.

## What each stage changes in the world

| From stage | What |
|---|---|
| 30 | Luna, Solvig and their days in Morthal are part of the quest |
| 35 | The player is welcome in Solvig's house at any hour |
| 40 | Ulpius and three hired swords stand at Solvig's door |
| 58 to 62 | Luna follows the player |
| 60 | Solvig is up from her chair again (her bed until 30 Dec). The door by the lighthouse is unlocked, and stays so |
| 62 | Luna lives in the library |
| 65 to 70 | A copy of the black book lies on the counter in Nelacar's room in the Frozen Hearth, to look at only |
| 70 to 74 | Reading the black book pulls the player into the Hall. From 75 on it does nothing outside. Read in the Hall, it brings the player back, at any stage |
| 75 to 84 | Between 9 and 19 the Argonian dockworkers sing on Windhelm's docks while the player is there (`MPM_MQ_DockSong`, started by the box over the docks; stage 85 stops it) |
| 82 to 84 | If Calixto is alive, the lexicon and its card stand on his shelf in the House of Curiosities |
| 85 to 87 | Once the bridge's court is out of sight, Ulpius (or Severan) and three Lay Brothers wait there (`MPM_MQ_Bridge`). Not while the civil war's siege of Windhelm runs |
| 85 | `MPM_MQ_KagrBthar` runs. If 87 isn't done and the player comes near the falls, the men of the bridge wait there instead (its own stage 20, `MPM_MQ_WaterfallCultScript`) |
| 87 | If Ulpius gave the letter and the player let him go: he lives in Morthal, in front of Solvig's house from 8 to 20 and at Moorside Inn the rest of the time (`MPM_MQ_UlpiusMorthal`), until Part I |
| 90 | The door at the falls opens with the lexicon, and stays open |
| 95 | The Centurion is down, or a dial was touched |
| 97 | The Scroll and the casing are in the pack, as quest items. The Scroll can be read there |
| 100 | Until an ending begins: reading the black book pulls the player into the Hall again, and the casing can be closed on the Scroll for good (`MPM_MQ_KagrBthar`, own stage 30) |
| 110 | Luna lives in Morthal, and only the player knows her. Solvig brings her soup at 19:00. The black book has her entry, the Cult's writ is blank |
| 115 | Luna and Jodanya have the Scroll and stay in the library. The attack comes at night, or at once if the eye was turned |
| 125 | A bed for the player in the library |
| 130 | The Cult's writ is blank |
| 200 | Three days later Ulpius is gone from Morthal (`MPM_MQ_After`) |

How each piece is made is in its build sheet in this folder: [refusal](refusal.md), [Aurelian](aurelian.md), [ambush](ambush.md), [yield](yield.md), [bridge](bridge.md), [Ulpius](ulpius.md), [night](night.md), [road](road.md), [library](library.md), [Jodanya](jodanya.md), [door](door.md), [library scene](library-scene.md), [warning](warning.md), [the black book](index.md), [the Hall](hall.md), [Windhelm](windhelm.md), [Kagr-Bthar](kagr-bthar.md), [the casing](casing.md), [the endings](endings.md).

## Where Shelur fits

**Not built.** She is not in the plugin (31 Dec 2026). The idea from 4 Dec: she is part of this mod and can travel with the player when Luna is not. How the player meets her, and her role in the story, are open questions in the writing workspace.
