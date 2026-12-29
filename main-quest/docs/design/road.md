# C9: the road to Solitude (stage 58 to 60)

Build sheet, 16 Dec 2026 (plan t44, piece C9). The story (`quest.md`, stage 58 and the Stages table): Solvig sends Luna away with the player, and **Luna follows the player to Solitude**. She does not fight on the way (Wing Dust at the door was her one spell). The lamp lit at noon and what happens in Solitude are Part E (stage 60 on).

## The vanilla way

- **An escort who follows the player across Skyrim:** the Companions' rescue quest `CR08`. Its rescued victim gets `CR08VictimFollowPlayerPackage` on the quest alias (`Victim`): a package on the game's **Follow** template (`019B2C`), the target the player, Min Radius 256, Max Radius 400, speed Run, **Accompany? on**, Ride Horse off, Need LOS off, and one condition on the quest's stage. Barbas (`DA03BarbasFollowPlayer`) is the same package with other radii. The player takes the victim home on foot or by fast travel. USSEP changes neither package.
- **Accompany** is what lets her go with the player through load doors and on fast travel.
- **Where the marker points:** vanilla objectives point at a city through its map marker. Solitude's is `SolitudeMapmarkerRef` (04D0F4, in `SolitudeWorld`, inside the walls), the one fast travel takes the player to.
- **She doesn't fight (Wasarion, 16 Dec: "Keeps following"):** the package flag **Ignore Combat**, which vanilla uses on people who must keep doing their job in a fight (the arena's spectators, the Jorrvaskr brawl watchers, 576 packages in Skyrim.esm). While the package runs she keeps following, draws nothing and doesn't run off. If an enemy hits her she goes down on one knee (essential through the `Luna` alias) and gets up again. Her NPC record and C6's fight at the door are not touched. (The other way, vanilla's escorted people like Fjotra, is Confidence Cowardly on the NPC: she would run off in every fight, C6's too.)

## New records and changes

| Record | What |
|---|---|
| `MPM_MQ_LunaFollowRoad` | package, a copy of `CR08VictimFollowPlayerPackage` (rename alone first, save, then edit: the C6 way). Follow template, target the player, Min 256, Max 400, Run, Accompany on. **Flags: Ignore Combat** added. Owner quest `MPM_MQ_Quest`. Conditions: `GetStageDone MPM_MQ_Quest 58 == 1` AND `GetStage MPM_MQ_Quest < 60` (stage 60 doesn't exist yet, so GetStageDone on it can't be used; Part E adds it). |
| `Luna` alias | `MPM_MQ_LunaFollowRoad` added **at the top** of its packages, above `MPM_MQ_LunaMillForceGreet` (0AA) and `MPM_MQ_LunaStayHome` (0E0). The top valid package wins: StayHome (stage 40 to 200) would keep her home otherwise. |
| `SolitudeMarker` alias | new reference alias (ID 20), Specific Reference `SolitudeMapmarkerRef` (Skyrim.esm 04D0F4), Optional. |
| Objective 58 | "Bring Luna to Solitude": target `SolitudeMarker` (was the Luna alias). |
| Stage 58 fragment | before `SetObjectiveDisplayed(58)`: `Alias_SolitudeMarker.ForceRefTo(SolitudeMapmarkerRef)` and `Alias_Luna.GetActorRef().EvaluatePackage()`. New property `SolitudeMapmarkerRef` (ObjectReference, Auto-Fill by its Editor ID). |

Why the fragment fills the alias too: an alias added to a quest that is already running in a save stays empty in that save (rule 4: saves keep alias fills). The test saves have the quest running, so the stage that shows the objective fills its target first ("Fill the target alias before `SetObjectiveDisplayed`", 1 Quests). A new game fills it at the start anyway.

## Her 18:00 mill package can't win

Her packages, top first: the scene (none on the road), the `Luna` alias (`MPM_MQ_LunaFollowRoad`, then 0AA, then 0E0), then her NPC record's `MPM_MQ_LunaMillEvening18x6`. The follow is valid at every hour from stage 58 until 60, so the mill evening, the mill force-greet (stage 30 to 32 only) and StayHome never run. Stage 60 is Part E's: until it exists, Luna keeps following.

## What she says on the way (t54, 28 Dec)

"You came back" (0xD68) ends at stage 58. On the road she has eight greetings (0x8C8 to 0x8CF, stage 58 to 60; the ones about her mother and the socks go on until 63, while they are at the lamp), and in the library three more (0x8D0 to 0x8D2, from stage 63). Two of those go on until the greetings of ending B or C take over. "Is there any news of the Scroll?" is only for stage 70 to 97: the player has been away, and does not have it yet. They are Random (not *Do all before repeating*: tried on 28 Dec, and with it the voice type's stock greetings, "What can I do for you?", came in between). Four are only for outdoors or for the day, and "The ground is dry here" only for outside Hjaalmarch, where the marsh is. The ones that can always be said come last, so there is always one.

## What she says by herself (29 Dec)

After the first play-through ("more idle comments"). Until then she only spoke when the player spoke to her.

- **How the game does it:** hired mercenaries comment on the road with one topic of the kind *Idle*, `HirelingIdles`. After each line `HirelingCommentScript` writes the earliest time for the next one into a global, about one game hour later (three minutes of play). Ours is built the same way, but waits half a game hour (a minute and a half): on the move she speaks less often than the pause allows.
- **The topic** `MPM_MQ_LunaRoadIdles` (0xEC1) has 17 lines (0xEC2 to 0xED2). Her follow package already allows idle chatter. All of them are Random and need: Luna, stage 58 to 60, the player neither sneaking nor in a fight, and the time in the global `MPM_MQ_LunaCommentNextAllowed` (0xEC0) passed.
- **The script** `MPM_MQ_LunaRoadCommentScript` is on every line and sets that time. It is a script of its own, on the lines, so saves with the quest already running need nothing.
- **What the lines are about:** six are general, or about the marsh and the sea (the player hears each once a day at most, and they come up only half the time, so that the others get a turn). The others wait for their moment: night (3), sun, rain, snow, Dragon Bridge, a town by day (not Morthal, where everybody knows her), the streets of Solitude by day, an inn, a dungeon.
- **Close to the player she greets instead.** With Luna nearer than about 150 units no line came in several minutes, only her greetings; from 180 on they came every 10 to 20 seconds (with the pause switched off). On open ground (the farms by Whiterun) she keeps farther away than that: four lines in two and a half minutes of running. A player who stands still with her right beside them hears only the greetings.
- She is blind: she only speaks of what she hears, smells and feels.

## Not in this piece

- Stage 60 (the lamp, the cellar door): Part E.
- Wait, follow and dismiss lines, and the follower system (`CurrentFollowerFaction`, `SetPlayerTeammate`): not wanted, she is an escort, not a follower. Not a player teammate, so she doesn't join fights either.
- Horses: Ride Horse stays off, as in CR08.

## The test save `MPM_C-Road`

From `MPM_C-Night`: the C8 test's steps (stage 55, the real Wait to 21:00, the scene, stage 58), then the player leaves the house by its door with Luna, and waits to the morning outside Solvig's house in Morthal. Made once with `mpm test-save` (question 1 allows it); the recipe is in mod.json. The recipe waits 10 s outside before the Wait: right after the door the game refused to open the Wait menu (16 Dec).

## Tests (mod.json), from `MPM_C-Road`

1. **The road:** Luna is near the player; in first person, facing south-southwest from the porch, the player walks (Shift+W), runs (W) and sprints (Alt+W) about 2,400 units to the marsh's edge, and she keeps up; through a load door (into Solvig's house and out again) she comes along; `Game.FastTravel` to `SolitudeMapmarkerRef` (the map's fast travel) and she is near the player in Solitude. Objective 58 shows, its alias holds the marker.
2. **A fight:** a hostile bandit is placed by the player (god mode on); Luna keeps following, draws no weapon and doesn't fight. Ignore Combat doesn't keep her out of combat: GetCombatState reads 1. It keeps her on her package, so the test checks `GetIsCurrentPackage MPM_MQ_LunaFollowRoad` (the console's, since the game keeps no editor IDs for packages), her weapon and her distance.
3. **18:00:** the real Wait past 18:00 and past 20:00, away from the mill: she stays with the player.
Then C3 to C8 again.

All three passed on 16 Dec: Luna arrived in Solitude 103 units from the player.

C3 to C8 again (16 Dec):
- C3/C4 and C8 pass.
- C5 passes once it finds Ulpius through his alias. The game had given his old ID (FF000B49) to a sword this time; the C7 tests got the same change.
- C6, both C7 tests and C2 stop at their first Wait ("the game wouldn't open the Wait menu"). They fail the same way with main's plugin, so C9 isn't the cause. Since mpm-devkit #110 the kit's time step uses the real Wait menu. In every test that begins with `resetquest MPM_MQ_Quest`, the game then ignores every key DevBench sends (T, J, Tab, W), though Papyrus says all controls are on. A kit follow-up.
