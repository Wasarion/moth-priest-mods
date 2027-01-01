# C8: that night (stage 58)

Build sheet, 14 Dec 2026 (plan t44, piece C8). The lines are the story's own (`quest.md`, "Stage 58, that night", and the Stages table row 58), in dusk-wing-writer.

After the fight, once Brother Ulpius yields, Solvig gets up from her wound, goes in and sits down in the chair by the table (in her bed until 30 Dec). When the player has read the writ (stage 55), the quest waits for full dark (20:00) and for the player to be in the house. Then a Duskwing Moth comes in out of the dark behind Luna and flies to her face. A woman's voice that nobody here knows whispers through it (Jodanya, Solitude's lamplighter, by Moth Whisper). Luna and Solvig talk, and Solvig sends Luna away with the player. The scene's end sets stage 58.

Not in this piece: Luna following the player to Solitude, and the objective's marker on Solitude (C9).

## The vanilla way

- **Waiting for dark:** as B5 waits (`MPM_MQ_LunaAliasScript`): one `RegisterForSingleUpdateGameTime`, and a retry on a real-time update while the Wait or Sleep menu is open.
- **A voice from nowhere:** as A2 and B5 do it: the `WhisperMarker` alias (an XMarker) is the scene's actor, and the line's **Speaker** is an NPC record that is never placed, for her voice type. Force Subtitle, and the audio override `SOMDialogue2D`. DA10 gives Molag Bal a voice the same way.
- **People in a scene don't sit:** a scene package for each for the whole scene (B5's lesson).
- **Lying hurt in bed:** the wounded soldiers in Whiterun's Temple of Kynareth: `WhiterunTempleWoundedSoldierRestingPackage` is a **Sit** package (template Sit) whose Sit Location and Search Criteria are a bed reference (`WRTempleHealingAltar01`, a furniture with a Sleep marker). Sitting in a bed is lying in it, awake.
- **Bandages:** the game's own `ClothesArmBandages` and `ClothesHeadBandages` (the civil war's wounded soldiers wear them, from `CWSoldierWoundedOutfit…BandagesList`).

## Stages

| Stage | Set by | Fragment |
|---|---|---|
| 53 (already there) | Ulpius yields | new: `(Alias_Solvig as MPM_MQ_SolvigNightScript).GetUp()`; since 24 Dec also objective 55, if the writ was read before he yielded |
| 55 (already there) | reading the writ | new: `(Alias_Luna as MPM_MQ_LunaNightScript).StartNightWait()`; since 24 Dec also objective 55, once the writ is closed |
| 58 (new) | the end of `MPM_MQ_NightScene` | objective 55 completed (since 24 Dec), objectives 58 and 59 shown |

- **Journal 58** (the story's): "That night a moth came to Luna from Solitude, with a riddle: "Little moth of the marsh, come where the lamps never sleep. Find the one lit at noon." Solvig is hurt, but she sent Luna away with me."
- **Objective 58:** "Bring Luna to Solitude" (target: the Luna alias for now; C9 puts the marker on Solitude).
- **Objective 59:** "Find the lamp lit at noon" (no target: Part E).

## New records

| Record | What |
|---|---|
| `MPM_JodanyaVoice` | voice type, a copy of `MPM_VelenneVoice` (question 6) |
| `MPM_MQ_Jodanya` | NPC, a copy of `MPM_MQ_Velenne`: female, Unique, voice `MPM_JodanyaVoice`, name "Jodanya". Never placed: only the Speaker of the whisper. Part E finishes this same record. |
| `MPM_MQ_NightScene` | the scene (below) |
| `MPM_MQ_SolvigRest` | package on the Solvig alias (below) |
| `MPM_MQ_SolvigBed` | not a new record: the editor ID given to the double bed already in the house (ref 0x069 in `MPM_MQ_SolvigHouse`), so the package could point at it (until 30 Dec; now it points at `MPM_MQ_SolvigChair`) |
| `MPM_MQ_LunaNightStand` | scene package for Luna: a copy of `MPM_MQ_LunaDuskStand`, sandbox near her editor location (home), radius 150, with sitting, furniture, idle markers, eating, sleeping and conversation off |

## Solvig in the chair (30 Dec)

Wasarion's play-through: "Solvig talks to player while laying down sleeping." In her bed she was asleep for the game (`GetSleepState` 3), eyes shut, and talked all the same. So `MPM_MQ_SolvigRest` now points at the chair by the table, `MPM_MQ_SolvigChair` (ref 0x041, already in the house, now persistent so that a package can point at it). She sits there awake through the night's scene, and gets up at stage 60 as before. A save from between stages 53 and 60 keeps her in bed: the package it holds doesn't look at the new place.

What follows is how she lay in bed; the package is the same but for its place. (Its fragment runs when the package ends, not when it starts: `library-scene.md`.)

## Solvig in bed (until 30 Dec)

- `MPM_MQ_SolvigRest`, on the Solvig alias, above her other packages: she lies in her bed in the house, awake, conditions: stage 53 done, stage 200 not done. (200 for now, as `MPM_MQ_LunaStayHome` does: she stays in bed while Luna is away; Part E may change it.)
- A copy of `WhiterunTempleWoundedSoldierRestingPackage` (Sit), with Sit Location and Search Criteria set to her own bed in the house.
- In the scene, her action is the same package for all phases, so she stays lying while she talks.
- The vanilla package came with its own fragment, kept as `PF_MPM_MQ_SolvigRest_07000103`: `SetRestrained(True)` when it starts, so she can't get out of bed. Nothing sets it back yet: **when Solvig gets up again (Part E), call `SetRestrained(False)` on her.**

## The scene: `MPM_MQ_NightScene`

Actors: WhisperMarker, Luna, Solvig. Flags: none (not Begin on quest start). Its end fragment: `GetOwningQuest().SetStage(58)`.

| Phase | Who | Line |
|---|---|---|
| 1 | WhisperMarker (Speaker `MPM_MQ_Jodanya`; Force Subtitle; audio `SOMDialogue2D`) | Little moth of the marsh. Come where the lamps never sleep. Find the one lit at noon. |
| 2 | Luna | Lamps that never sleep... That must be a city, a big one. The moths say it's to the west, across the water. Solitude! |
| 3 | Solvig | You have to go, Luna. They know where you live now. I'll be here when you come back, like I always am. |
| 4 | Luna | Mother... |
| 5 | Solvig | Take your cloak, it's cold by the sea. And go with our friend here. They know the roads, and they've already fought for you once. |
| 6 (29 Dec) | Luna, to the player | I'm ready. You go first, and I'll follow the sound of your boots. It's a long way to Solitude. |

- Phase 1's end fragment: `(GetOwningQuest().GetAlias(0) as MPM_MQ_LunaNightScript).MothFliesOff()` (alias 0 is Luna, as in C6's Wing Dust scene).
- Luna: package action `MPM_MQ_LunaNightStand`, all phases. Solvig: package action `MPM_MQ_SolvigRest`, all phases.
- Luna's lines head-track Solvig, and Solvig's Luna.

## Scripts (new, on the aliases next to the old ones)

New scripts keep the scripts already in the test saves unchanged (rule 4).

- **`MPM_MQ_SolvigNightScript`** (Solvig alias): `GetUp()` stops her fight, ends her bleedout (`SetNoBleedoutRecovery(False)`, health back), takes the herb knife away, puts the game's arm and head bandages on her, and re-evaluates her packages.
- **`MPM_MQ_LunaNightScript`** (Luna alias): `StartNightWait()` waits for 20:00 (at once if it is already dark). Then, once the player, Luna and Solvig are in the same cell (the house), nobody fights and Solvig is up, a moth is placed 300 units behind Luna at head height (`MothFrom`) and flies to her face, the `WhisperMarker` moves to her head, and the scene starts. (A window marker was the first plan; starting behind Luna needs no new reference and works in any room.) Otherwise it looks again a quarter of an hour later (since 29 Dec sooner, see "No silent wait"). `MothFliesOff()` sends the moth away and removes it.

Properties: `MPM_MQ_NightScene`, `WhisperMarker`, `Solvig`, `MPM_CritterMothDuskwing` (0xEF6), `GameHour`; and `IronDagger`, `ClothesArmBandages`, `ClothesHeadBandages` on the Solvig script.

## Question 7, and why inside only

Question 7's answer was: stage 58 also starts if the player is near the house, not only inside. That doesn't work in the game: Luna and Solvig are inside, and while the player is outside the house's interior isn't loaded, so their lines can't play. So the scene waits for the player to come in. Players may not think to go in, so since 24 Dec there is an objective: 55, *Wait in Solvig's house until dark* (*Go back to Solvig's house after dark* until 29 Dec). It shows once the writ is read (55) and Ulpius has yielded (53), until the night's scene is over (58).

## No silent wait (29 Dec)

In the first play-through the player stood in the house after dark and nothing happened. The quest looked only once in a quarter of a game hour, which is about 45 seconds. It wasn't clear either what to do before the scene and after it. Now:

- **Coming in:** Luna's `OnLoad` (the game loads her when the player comes into the house) has the wait look 3 seconds later. The moth then needs 3 seconds to reach her. If someone is busy (a fight, a talk with the player, Solvig still down), it looks again after 5 seconds. It does the same if the player is in before one of them, for example right after the fight. The quarter of a game hour stays as the safety net.
- **Before dark:** the first time the player is in the house with them, a small scene, `MPM_MQ_NightComingScene`, plays once:
  - Solvig: "Come in and shut the door. Would you stay with us until it's dark? I'd rest easier."
  - Luna: "Please stay. The moths are restless, and I think something is coming tonight."
- **After Solvig's last line:** `MPM_MQ_NightScene` has a sixth phase. Luna turns to the player: "I'm ready. You go first, and I'll follow the sound of your boots. It's a long way to Solitude." Then stage 58 comes, as before, and she follows.
- **Only inside:** the scene needs all three in the same *interior*. Before, it could have begun outside at the door, if the writ was read there at night while Luna and Solvig were still out.

The new script is `MPM_MQ_LunaNightComingScript` on the Luna alias. It holds the property for the new scene, because a property added to a script that a save already knows stays empty in that save. Real voices since 30 Dec (`architecture.md`, "Voice and sound").

## Solvig's house and the mill, after the play-through (30 Dec)

- **Solvig goes to bed at midnight** (1 Jan), with the game's `DefaultSleepEditorLoc0x7` (01CB1A, 0:00 to 7:00) instead of `DefaultSleepEditorLoc22x7`. She had walked off to bed in the middle of a talk at 21:44. The game's clock probably reached 22:00 meanwhile, as 16 game minutes are 48 seconds.
- **Asleep is asleep** ("Could wake Solveig up in the middle of the night to get the supper."). The game lets the player press E on somebody in bed and talk to them where they lie. `MPM_MQ_SolvigAsleepScript` on the Solvig alias blocks her own activation, so every E on her comes to the script first. If she sleeps, `MPM_MQ_SolvigAsleepMessage` (0xF55) says "Solvig is fast asleep. Come back in the morning." If she is up, the talk opens as always. A save from between stages 53 and 60, where she still lies in bed all day, is let through. She sleeps from 0:00 to 7:00 (22:00 to 5:00 until 1 Jan). Only Solvig has this, nobody else.
- **The alchemy table is behind the house** ("Cramped around the alchemy table in Solveigs hut."). The one inside (ref 0x07D) is gone. The new one, 0xF54, stands against the back wall (turned round and put on a platform on 31 Dec, *The house put right*).
- **Luna faces the player at the mill** ("Luna turns away from the player. A bit weird."). `MPM_MQ_LunaAliasScript` calls `SetLookAt(player, True)` as the moths come: she stands up, turns to the player and stays so while Velenne speaks. `MothsFlyOff` ends it, or the next look if a fight broke the scene off. Luna's own two lines in `MPM_MQ_DuskScene` have the scene flags *Face Target* and *Headtrack Player*.

## The house put right (31 Dec)

Three more notes from the play-through, with pictures (4310 to 4312).

- **The alchemy corner behind the house (4310).** The game puts the player on the south side of `CraftingAlchemyWorkbench` at turn 0, which was between the table and the wall. The table is turned round (180), with its back to the wall, and stands on a platform: one piece of the game's walkway (`Walkway01`, `MPM_MQ_AlchemyPlatform`), with a step (`WalkwayStairs1`) in the east, where one comes round the corner from the porch. Beside it stands a side table with ingredients, two potions, a bowl with a pestle, a knife and a lit lantern. `MPM_MQ_Pestle` is our own record with the mesh the game's people hold when they grind.
- **The porch (4311)** has a bench (`CommonBench01`, `MPM_MQ_PorchBench`) under the wall right of the door, a lantern on the post by the stairs, and a basket.
- **Luna's table (4312).** Its alchemy things are the ones on the side table outside now, lying as they lay. In their place: *Pension of the Ancestor Moth* (a book of the game's, about the moths), ink, a quill and the game's *Moth in a Jar*. The purse stays.
- **The things outside belong to Solvig's house** (`MPM_MQ_SolvigHouseFaction`), like those inside: taking them is stealing. Those on Luna's table belong to the house through the cell.
- **The walking paths:** one corner (129) of the outside navmesh moved north and west, round the platform, and the lists of triangles in its grid were filled up to match. Nobody but the player needs the platform, so it has no paths of its own.

## The test save `MPM_C-Night`

Made once with `mpm test-save` (question 1 allows it): from `MPM_C-Glade`, the quest run again as in C7's "let go" test to stage 54 (Ulpius gone), then the player in the house at 17:30, before dark (the steps and why are in the recipe's note in mod.json). The writ is in the pack; stage 55 is not set yet, so the test sets it.

## Tests (mod.json)

"That night: the moth, Jodanya's whisper, Solvig sends Luna away (C8)", from `MPM_C-Night`:
- Solvig is up (not bleeding out).
- `setstage 55`: a few seconds later stage 58 is still not done (it isn't dark).
- Time passes to 21:00 with the game's Wait menu (the kit's `"time"` step presses T, Right and Enter). Not with DevBench's own wait, which froze the game here (see below).
- The whisper and the five lines are heard, in order (before dark, since 29 Dec, also the two that ask the player to stay); stage 58 is done; objectives 58 and 59 show; screenshots of the moth and of the talk.

"That night, come in after dark: the moth comes within seconds (C8)" (29 Dec), from the same save: outside at 22:00 nothing happens; then the player comes in by the door, the whisper is heard within 15 seconds, and Luna's last line and stage 58 follow.

## What the test found (15 Dec), and what's left for the Creation Kit

*Both fixed in C8 part 2 (15 Dec evening); see "C8 part 2" at the end.*

The test ran to the end of the talk: the moth came in, Jodanya's whisper and all four lines played. Two things are wrong, and both need the Creation Kit:

1. **The player trespasses in Solvig's house at night.** The house belongs to `MPM_MQ_SolvigHouseFaction` (Solvig and Luna are in it). After hours the player inside is trespassing: a 5 gold bounty, Luna attacks the player, and the game refuses the Wait. Tried by hand in the game: adding the player to `MPM_MQ_SolvigHouseFaction` ends all three. **Fix:** when the fight is over (stage 53, where `MPM_MQ_SolvigNightScript.GetUp` runs), add the player to the faction: a `Faction` property on `MPM_MQ_SolvigNightScript`, filled in the CK, and `Game.GetPlayer().AddToFaction(...)` in `GetUp`. Until then the test save does it by console (marked STAND-IN in mod.json).
2. **The scene doesn't end, so stage 58 is never set.** Luna's package action (`MPM_MQ_LunaNightStand`, a copy of B5's sandbox-stand) never finishes, and a phase waits for every action that ends in it: with the action to phase 5 the scene stays in phase 5 after Solvig's last line; with it to phase 4 (a scratch test build only) phase 4 ended, but then Solvig's last line in phase 5 didn't start within 30 s. **Fix to try in the CK:** a completion condition on phase 5 (`IsSceneActionComplete MPM_MQ_NightScene 5 == 1`), as the knowledge base describes, keeping Luna's package to phase 5; or a package that ends (a Simultaneous node with a Wait).

## C8 part 2 (15 Dec evening): the fixes, and what the tests show

- **Trespass, fixed.** (Since 24 Dec the player is welcome from stage 35 on, before the supper at 37: a guest who stayed after it got a bounty and a guard at the table.) `MPM_MQ_SolvigNightScript` has a new property `MPM_MQ_SolvigHouseFaction`, filled in the CK on the Solvig alias, and `GetUp` (stage 53) adds the player to that faction. Checked in the game: after C7's test reached stage 53 from `MPM_C-Glade`, `IsInFaction` on the player returned true. The test save's recipe no longer adds the player by console: it checks the faction instead.
- **The scene's end, fixed.** `MPM_MQ_NightScene`'s last phase (phase 5) now ends on a condition: `IsSceneActionComplete MPM_MQ_NightScene 5 == 1` (Solvig's last line), so Luna's never-ending stand package no longer holds it. The C8 test passes: the moth, the whisper, the four lines, stage 58, objectives 58 and 59.
- **B5's dusk scene** had the same never-ending package action to its last phase (`MPM_MQ_LunaDuskStand`); it had no End fragment, so nothing showed, but the scene may have kept playing and kept Luna in that package. Its last phase (phase 3) now ends on `IsSceneActionComplete MPM_MQ_DuskScene 3 == 1`. The B5 tests were not run again.
- **Stray masters removed** with xEdit's Clean Masters (through `mpm xedit`): `GSQTutorial.esp` and `Moth Priest - Dialogue Probe.esp`. The masters are now Skyrim, Update, Dawnguard, What the Lamp Saw and Duskwing Moth. xEdit's save also reordered some lists in the Spriggit text (regions of six vanilla cells we override, the navmesh info map, one quest's script order) and cleared an unused bit in those cells' grid flags (bit 0x400, outside the land-hiding bits). The navmesh map's lines are the same when sorted.
- **The test's Wait froze the game again** in Solvig's house (the game stopped answering at step 8 of the C8 test; see the next point for why). C6 and C7's 2-hour Wait after stage 40 at the door went fine. The C8 test now passes time at timescale 360, as the test save's recipe does.
- **Found later that evening: the freeze is DevBench's wait, not the game's.** The kit's `"time"` step uses DevBench's `wait hours`, which runs the wait itself without the menu. From `MPM_C-Night`:

  | | DevBench `wait hours` | The real Wait menu (T, then Enter, pressed through DevBench's input) |
  |---|---|---|
  | stage 55 set (Luna's night timer waiting, `RegisterForSingleUpdateGameTime`) | froze the game 2 of 2 times, already on a 1-hour wait (17:30 to 18:30) | worked 3 of 3 times: 17:38 to 18:39 to 19:43, then across 20:00; the scene started once the menu closed and set stage 58 |
  | before stage 55, or after 58 (no timer waiting) | worked 4 of 4 times | |

  The Papyrus log showed nothing from our scripts when it froze. So a player's Wait is fine and the mod needs no change. Since mpm-devkit #110 the kit's `"time"` step presses the keys in the real menu, and the C8 test uses it again (`{"time": "21:00"}`): it passed on 15 Dec, 17:33 to 21:34, then the scene and stage 58. The test save's recipe (`MPM_C-Night`) still passes its time at timescale 360; it wasn't made again.
- **Tests run on 15 Dec evening:** C8, C3/C4, C5, C6, both C7 tests: all 6 pass. `MPM_C-Night` was not made again: it already has the player in the faction (by the old console step), so the C8 test runs the same from it.
