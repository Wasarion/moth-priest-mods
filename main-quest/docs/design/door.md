# The door: Luna's hint, the lamp's marker, stage 60 (plan t46, piece E4)

Build sheet, 18 Dec 2026. The story (`quest.md`, "Stage 60 and 65: the lamp lit at noon"): Luna and the player reach Solitude; at the lamp by a cellar door at the foot of the lighthouse the door opens before the player knocks, and Jodanya, the blind old lamplighter, is there. The door talk, then she takes them down into the hidden library. E1 built the library, E2 the door and the lamp, E3 Jodanya. E4 joins them into stage 60.

**Since 29 Dec the door and the lamp are in the lighthouse's porch, across from the keeper's door** (`library.md`, "The new entrance"). Where this page says cellar door, it means that door. Everything else here still holds.

## Luna's hint (question 1) and the lamp's marker

**Luna's line (new, Wasarion chose it 18 Dec):** "The moths say the lamp is down by the sea, under the tallest light of all."

- **When:** the first time the player comes into `SolitudeLocation` (the city, or a place in it) or the lighthouse's own location (0x10FE44: it belongs to Haafingar Hold, not to Solitude, so the script has a `LighthouseLocation` property and checks it on its own; found in the E4 test) after stage 58 and before 60, with Luna within 1,500 units and no fight on. The vanilla way: an `OnLocationChange` on the player alias, as our own Morthal check (`MPM_MQ_PlayerAliasScript`, stage 30) does it, with `IsChild` for places inside the city. A **new** script, `MPM_MQ_PlayerSolitudeScript`, on the `Player` alias (rule 4: the test saves hold the old script). If Luna isn't close yet (after fast travel she comes a moment later), it looks again every 3 seconds while the player is in Solitude.
- **Stage 59** (quiet, no journal) is the "done" flag (never Say Once). Its fragment fills the new alias `LampMarker` with the lamp (`MPM_MQ_Lamp`, 0x10C) and starts the one-line scene `MPM_MQ_LunaHintScene` (Luna's line).
- **The scene's End fragment** shows objective 59 again, now with its marker (`SetObjectiveDisplayed(59, True, True)`: the alias was filled first, as C9 did).
- **`LampMarker`**: a new reference alias, Optional, **no fill** (filled only by stage 59: a forced fill would put the marker on the lamp from stage 58 in a new game, before the hint). Objective 59 "Find the lamp lit at noon" targets it. (The quest doctor's "objective 59 has no target alias" goes away.)

## Stage 60: the lamp's trigger

- **`MPM_MQ_LampTriggerScript`** on the trigger box `MPM_MQ_LampTrigger` (0x114, E2): a copy of the game's `defaultSetStageTrigSCRIPT` (`myQuest`, `stage` 60, `prereqStageOPT` 58) with one more check: **Luna within 1,000 units of the box**. Without her nothing happens; while the player stands in the box it looks for her again every 2 seconds, so a player who waits at the lamp for her isn't stuck. Any hour (question 8). Properties: `myQuest` = `MPM_MQ_Quest`, `MPM_MQ_LunaRef`.
- **Stage 60's fragment**, in this order:
  1. objectives 58 and 59 completed;
  2. the cellar door `MPM_MQ_LibraryDoorOutside` (0x109) `Lock(False)`. Only unlocked: until 29 Dec it was also opened (`SetOpen`), and between its two halves the wall behind showed. The game's own doors between two places are never left standing open either;
  3. Jodanya `MoveTo` her door marker `MPM_MQ_JodanyaDoorMarker` (0x10A), only if she isn't loaded or stands more than 300 units from it;
  4. `Alias_Jodanya.ForceRefTo(MPM_MQ_JodanyaRef)` (the alias is empty in the test saves: rule 4), then `EvaluatePackage()` (her force-greet). **The move comes before the alias** (26 Dec 2026): the alias brings the greeting, and in the evening, when she is at her door already, the talk began at once and the move broke it off. In 11 of 14 evening rounds the talk failed and didn't come back within 40 seconds; with this order 0 of 14;
  5. the library cell `SetPublic(True)`: the player is her guest now. In E3 the player was a trespasser in it, and the game wouldn't Wait there. Public, the cell's things still belong to Jodanya, so taking them is still stealing (unlike adding the player to a household faction, which would make them the player's to take).
  6. objective 60 "Speak with Jodanya" on the `Jodanya` alias.
- **Journal 60** (the story's): "The lamp lit at noon hung in the porch of Solitude's lighthouse, by a door across from the keeper's. The lamplighter, Jodanya, an old High Elf and blind, opened it before I knocked. Down in the rock there is a library, and Luna is safe in it."

## The door talk

Jodanya force-greets the player (B4/C7's way: a ForceGreet package on her alias, a copy of `MPM_MQ_UlpiusForceGreet`), at most 4 lines per topic.

| Topic | Who | Line | Then |
|---|---|---|---|
| `MPM_MQ_JodanyaDoorLate` (force-greet) | Jodanya | "You're late. The moths told me noon." | the two answers below |
| `MPM_MQ_JodanyaDoorFast` | player: "We came as fast as we could." | Jodanya: "Everyone says that. Only the moths ever mean it." then, to Luna, gently: "And you must be the little moth. Come in, come in. Mind the third step. It's even older than I am, and I am very old." | **Goodbye**; end fragment: stage 61 |
| `MPM_MQ_JodanyaDoorWho` | player: "Who are you?" | Jodanya: "I am Jodanya. I light the lamps in this city. Some of them are even for people." then the same "And you must be the little moth…" line | **Goodbye**; end fragment: stage 61 |

All three in a branch `MPM_MQ_JodanyaDoorBranch`. Conditions on every info: `GetIsID MPM_MQ_Jodanya`, stage 60 done, stage 61 not done.

**A talk that was left** (25 Dec 2026, seen in the game). The branch is **Blocking**: E on Jodanya opens the same talk again. It was Normal at first, so only the force-greet could open it, and a player who left it with Tab for the second time couldn't speak to her any more: the quest stood still at stage 60 until they went away and came back. A fight closes the talk too: three horkers on the beach hunt a snow fox there (vanilla's own animals; measured on 26 Dec: 8 of 22 talks closed, 0 of 22 with fights switched off, and the talk began again by itself 8 of 8 times within 18 seconds of her first line), and Jodanya, who isn't brave, may run into her library. Once the fight is over she starts the talk again by herself (17 of 17 tries, 3 of them after she had run inside). The first line has `IsInDialogueWithPlayer == 1`, because a Blocking branch's first line is also the hello: without it she sometimes said "You're late" to a player she hadn't begun to talk to. The force-greet still works with that condition. *Hellos to player* is off in the package for the same reason.

**Stage 61** (quiet, no journal): the door talk is over (set by both answers' end fragment). Its fragment sets stage 62 at once.

**Stage 62** (quiet, no journal): both go in. Its fragment re-evaluates Luna and Jodanya, so they go in now. Luna's `MPM_MQ_LunaFollowRoad` runs until 62 and `MPM_MQ_LunaLibrary` waits for 62. Luna's packages wait for 62 rather than 61 because of the first E4 design (a scene between 61 and 62, below). E5's library scene ends on stage **63** (t46 said 61; E4 took 61 and 62; stages only go up).

**Jodanya's line to Luna is part of the talk** (the second response of both answers), not a scene. The first build had it in a scene, `MPM_MQ_DoorScene`, started by stage 61, and its line played in only about 1 game test in 5: by day almost never. The tests ruled out Luna walking through the door first (now held by stage 62), *Dialogue Pause*, a Travel package on Jodanya, and her idle chatter (a quiet stand package on both); live, both actors were in their scene packages next to the player, with no menu open, and the line still never started. Inside the talk the line always plays. The scene record stays, unused, with its End fragment (stage 62); its Dialogue Pause is off and both actors have `MPM_MQ_LunaNightStand`.

## The packages

| Package | On | What | Conditions |
|---|---|---|---|
| `MPM_MQ_LunaFollowRoad` (0x107, C9) | Luna alias | **changed:** `GetStage < 60` becomes `GetStage < 62` | she keeps following through the door talk and the door scene |
| `MPM_MQ_LunaLibrary` (new) | Luna alias, **above** StayHome (0x0E0) | Sandbox in the library (near `MPM_MQ_LibraryFloorMarker`, until 25 Dec Jodanya's bed; radius 1200, both floors), sleeping off. Through the door by herself (she travels into the cell) | `GetStageDone 62 == 1` (after the door scene) |
| `MPM_MQ_JodanyaDoorForceGreet` (new) | Jodanya alias | ForceGreet the player with `MPM_MQ_JodanyaDoorLate`, near her door marker | `GetStageDone 60 == 1`, `GetStageDone 61 == 0` |
| `MPM_MQ_JodanyaToDoor` (new) | **unused** (was for the first door scene) | Travel to `MPM_MQ_JodanyaDoorMarker`, radius 100 | — |

After the talk Jodanya needs no new package: her own day (E3) takes her back into the library (sandbox), to bed at 23:00, and to her door at 19:00.

Luna's bed and night (sleep in her bed, never walk to Morthal) are E5's, with the library scene.

## The night test fix from E3

`MPM_MQ_JodanyaActorScript` on her NPC record (`MPM_MQ_Jodanya`): `OnLoad` calls `EvaluatePackage()`. On her NPC, not on her alias: the alias is empty until stage 60. After a long Wait the game sometimes kept her dusk package at 02:00 (E3, 1 run in 3). Tested by rerunning E3's night test.

**She begins the talk herself when her package doesn't** (25 Dec 2026, seen in the game). From 19:00 to 22:00 she stands at her door already when the player and Luna arrive. She gets the greeting package at once, but sometimes it doesn't begin the talk (1 of 8 rounds; with stage 60's new order 3 of 8 with Luna beside the player, 0 of 8 with her on the player, and 0 of 14 after the real Wait; by day 0 of 16). E on her always opened it. The cause isn't known: a new `EvaluatePackage` didn't help (so the script leaves it out while she should greet), nor did taking RandomConversations, AllowIdleChatter and GreetCorpseBehavior out of the package. So from stage 60 to 61 the same script looks every 2 seconds (every 5 until 30 Dec: the player waited about 15 seconds). If she stands within 500 units of the player and says nothing three looks in a row, she opens the talk herself (`Activate`, as if the player had pressed E on her). Not in a fight, and not while the player talks to Luna. `OnPackageStart` starts the looks, because in the evening no `OnLoad` comes after stage 60.

## Voices

Six lines: Luna's hint, Jodanya's four, and the door scene's line. Real voices since 30 Dec (`architecture.md`, "Voice and sound").

## Tests (mod.json), from `MPM_E-Lamp`

1. **Luna's hint:** walk east into the lighthouse cell with Luna: her line plays, stage 59, objective 59 shown, `LampMarker` holds the lamp; stage 60 not set.
2. **Without Luna nothing; with her, the door (first answer):** Luna disabled, the player at the lamp: 20 seconds, no stage 60, the door still locked. Luna enabled and brought to the player: stage 60, the door unlocked, Jodanya by the door; she greets the player: "You're late…", answer "We came as fast as we could." → her reply, stage 61, the door scene's line; Luna and Jodanya in the library within 90 seconds; objective 60 shown.
3. **The second answer at 02:00:** as 2, with the real Wait to 02:00 first, then "Who are you?".
4. **E3's night test** again, 3 to 5 runs. E3's two tests now disable Luna first: they start at Jodanya's door marker, which stands in the lamp's trigger.


**Record numbers:** E4's 16 new records were first made as 0x350B–0x351A, past a light plugin's 0x000–0xFFF (the header's next object ID was wrong when the CK work began; `release --check` and `pull` stop on it). They were renumbered in the Spriggit text to 0xD72–0xD81, in order, and the voice files renamed to match. Fragment script names (`TIF__0500350F`, `SF_MPM_MQ_DoorScene_05003518`, `SF_MPM_MQ_LunaHintScene_05003515`) keep the old numbers: they are only names.